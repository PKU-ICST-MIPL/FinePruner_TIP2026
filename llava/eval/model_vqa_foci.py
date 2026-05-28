import argparse
import torch
import os
import json
from tqdm import tqdm
import math
from PIL import Image
from torch.utils.data import Dataset, DataLoader

from llava.constants import IMAGE_TOKEN_INDEX, DEFAULT_IMAGE_TOKEN, DEFAULT_IM_START_TOKEN, DEFAULT_IM_END_TOKEN
from llava.conversation import conv_templates, SeparatorStyle
from llava.model.builder import load_pretrained_model
from llava.utils import disable_torch_init
from llava.mm_utils import tokenizer_image_token, process_images, get_model_name_from_path

from llava.eval.foci_data.loaders import DATASET_TO_LOADER
from llava.eval.foci_data.options_generation import generate_options, generate_options_idx
from llava.eval.foci_data.dataset import prepare_prompt

import time

def parse_generated_prediction(predictions, choice_enumeration="ABCD"):
    parsed = []
    for prediction in predictions:
        match = False
        for letter in choice_enumeration:
            if prediction.lower().startswith(letter.lower()):
                parsed.append(letter)
                match = True
                break
        if not match:
            parsed.append(f"NA ### {prediction}")
    return parsed

class CustomDataset(Dataset):
    def __init__(self, args, image_folder, tokenizer, image_processor, model_config):
        dataset = args.dataset
        loader = DATASET_TO_LOADER[dataset]
        label2paths = loader(args.image_folder)
        label_options = generate_options(label2paths, image_root=args.image_folder, 
                                       output_folder=args.data_output_folder, dataset_name=dataset)
        self.examples = []
        max_per_label = args.max_examples
        for label, options in label_options.items():
            for example in options[:max_per_label]:
                self.examples.append(example)
        
        self.image_folder = image_folder
        self.tokenizer = tokenizer
        self.image_processor = image_processor
        self.model_config = model_config
        self.args = args

    def __getitem__(self, index):
        example = self.examples[index]
        image_file = example['image']
        options = example['options']
        groundtruth = example['groundtruth']
        
        image = Image.open(os.path.join(self.image_folder, image_file)).convert('RGB')
        
        prompt, label, mapping = prepare_prompt(self.args.model_path, options, 
                                               task=self.args.task, 
                                               prompt_query=self.args.prompt_query)
        
        if self.model_config.mm_use_im_start_end:
            qs = DEFAULT_IM_START_TOKEN + DEFAULT_IMAGE_TOKEN + DEFAULT_IM_END_TOKEN + '\n' + prompt
        else:
            qs = prompt

        conv = conv_templates[self.args.conv_mode].copy()
        conv.append_message(conv.roles[0], qs)
        conv.append_message(conv.roles[1], None)
        prompt = conv.get_prompt()

        image_tensor, images_pil = process_images([image], self.image_processor, self.model_config)
        image_tensor = image_tensor[0]
        
        input_ids = tokenizer_image_token(prompt, self.tokenizer, IMAGE_TOKEN_INDEX, return_tensors='pt')

        return input_ids, image_tensor, image.size, label, mapping, image_file

    def __len__(self):
        return len(self.examples)

def collate_fn(batch):
    input_ids, image_tensors, image_sizes, labels, mappings, image_files = zip(*batch)
    input_ids = torch.stack(input_ids, dim=0)
    image_tensors = torch.stack(image_tensors, dim=0)
    return input_ids, image_tensors, image_sizes, labels, mappings, image_files

def create_data_loader(args, image_folder, tokenizer, image_processor, model_config, batch_size=1, num_workers=4):
    assert batch_size == 1, "batch_size must be 1"
    dataset = CustomDataset(args, image_folder, tokenizer, image_processor, model_config)
    data_loader = DataLoader(dataset, batch_size=batch_size, 
                           num_workers=num_workers, shuffle=False, 
                           collate_fn=collate_fn)
    return data_loader

def eval_model(args):
    # Model initialization
    disable_torch_init()
    model_path = os.path.expanduser(args.model_path)
    model_name = get_model_name_from_path(model_path)
    
    # Load model with potential pruning configurations
    selected_indices = []
    llm_pruning = args.layer_list is not None
    
    tokenizer, model, image_processor, context_len = load_pretrained_model(
        model_path, 
        args.model_base, 
        model_name,
        llm_pruning,
        use_flash_attn=False,
        visual_token_num=args.visual_token_num,
        selected_indices=selected_indices
    )
    
    if llm_pruning:
        model.model.layer_list = eval(args.layer_list)
        model.model.cluster_layer_list = eval(args.cluster_layer_list)
        model.model.cluster_k_list = eval(args.cluster_k_list)
        model.model.prune_layer_list = eval(args.prune_layer_list)
        model.model.prune_token_list = eval(args.prune_token_list)
        model.model.image_token_list = eval(args.image_token_list)
        model.model.target_layer_list = eval(args.target_layer_list)
        model.model.image_token_list.insert(0, args.visual_token_num)
        model.model.head_ratio = args.head_ratio
        model.model.init_random_vectors()

    # Create data loader
    data_loader = create_data_loader(args, args.image_folder, tokenizer, image_processor, model.config)
    
    results = []
    correct = 0
    generation_failures = 0
    attention_weights = []

    print("=========================Start Evaluating ...=========================")
    print(args)

    start = time.time()
    
    for input_ids, image_tensor, image_sizes, labels, mappings, image_files in tqdm(data_loader, desc="Evaluating"):
        input_ids = input_ids.to(device='cuda', non_blocking=True)
        image_tensor = image_tensor.to(dtype=torch.float16, device='cuda', non_blocking=True)
        
        # Generate output
        with torch.inference_mode():
            output_ids = model.generate(
                input_ids,
                images=image_tensor,
                image_sizes=image_sizes,
                do_sample=True if args.temperature > 0 else False,
                temperature=args.temperature,
                top_p=args.top_p,
                num_beams=args.num_beams,
                max_new_tokens=args.max_new_tokens,
                use_cache=True
            )

            output = model(
                input_ids,
                images=image_tensor,
                image_sizes=image_sizes,
                return_dict=True,
            )

        outputs = tokenizer.batch_decode(output_ids, skip_special_tokens=True)[0].strip()
        
        # Parse and evaluate predictions
        prediction_parsed = parse_generated_prediction([outputs], args.choice_enumeration)[0]
        
        if prediction_parsed.startswith("NA"):
            generation_failures += 1
        elif prediction_parsed == labels[0]:
            correct += 1
            
        predicted = mappings[0].get(prediction_parsed, prediction_parsed)
        results.append({
            "image": image_files[0],
            "predicted": predicted,
            "predicted_raw": outputs,
            "correct": mappings[0][labels[0]],
            "options": list(mappings[0].values()),
            "attention_weights": output.attention_weights[0][0].tolist() if output.attention_weights is not None else None
        })

    end = time.time()
    
    # Calculate and save metrics
    metrics = {
        "generation_failures": generation_failures/len(results),
        "accuracy": correct/len(results)
    }
    output = {"metrics": metrics, "predictions": results, "config": vars(args)}
    
    print(args.dataset, args.model_path)
    print(metrics)
    print(f"Time taken: {end - start} seconds")
    print("#################################")
    
    os.makedirs(os.path.join(args.results_output_folder, args.task), exist_ok=True)
    
    revision_filename = ""
    if args.model_revision != 'main':
        revision_filename = '-' + args.model_revision
    
    json.dump(output,
             open(f"{args.results_output_folder}/{args.task}/{args.task+'--' if args.task != 'mc' else ''}{args.dataset}--{args.model_path.replace('/', '_')}{revision_filename}.json", "w"), 
             indent=4)

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    # Model configuration
    parser.add_argument("--model-path", type=str, required=True)
    parser.add_argument("--model-base", type=str, default=None)
    parser.add_argument("--conv-mode", type=str, default="llava_v1")
    parser.add_argument("--visual-token-num", type=int, default=576)
    
    # FOCI benchmark configuration
    parser.add_argument("--dataset", type=str, required=True)
    parser.add_argument("--image-folder", type=str, required=True)
    parser.add_argument("--results-output-folder", type=str, default="./results")
    parser.add_argument("--data-output-folder", type=str, default="./data")
    parser.add_argument("--prompt-query", type=str, default="Which of these choices is shown in the image?")
    parser.add_argument("--max-examples", type=int, default=9999)
    parser.add_argument("--task", type=str, default="mc")
    parser.add_argument("--choice-enumeration", type=str, default="ABCD")
    parser.add_argument("--model-revision", type=str, default="main")
    
    # Generation parameters
    parser.add_argument("--temperature", type=float, default=0.2)
    parser.add_argument("--top_p", type=float, default=None)
    parser.add_argument("--num_beams", type=int, default=1)
    parser.add_argument("--max-new-tokens", type=int, default=128)
    
    # Pruning parameters
    parser.add_argument("--llm_pruning", action='store_true')
    parser.add_argument("--visual_token_num", type=int, default=576)

    parser.add_argument("--layer_list", type=str, default='[]')
    parser.add_argument("--image_token_list", type=str, default='[]')

    parser.add_argument("--cluster_layer_list", type=str, default='[]')
    parser.add_argument("--cluster_k_list", type=str, default='[]')
    parser.add_argument("--prune_layer_list", type=str, default='[]')
    parser.add_argument("--prune_token_list", type=str, default='[]')
    parser.add_argument("--target_layer_list", type=str, default='[0]')
    parser.add_argument("--head_ratio", type=float, default=0.5)
    
    args = parser.parse_args()

    eval_model(args)