echo "lambda = 0.6"

python -m qwen.eval.model_vqa_loader \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/textvqa/llava_textvqa_val_v051_ocr.jsonl \
    --image-folder ./playground/data/eval/textvqa/train_images \
    --answers-file ./playground/data/eval/textvqa/answers/Qwen2.5-VL-7B-Instruct.jsonl \
    --temperature 0 \
    --prune_layer_list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.6,0.36,0.216]' \
    --image-token-ratio 1 

python -m llava.eval.eval_textvqa \
    --annotation-file ./playground/data/eval/textvqa/TextVQA_0.5.1_val.json \
    --result-file ./playground/data/eval/textvqa/answers/Qwen2.5-VL-7B-Instruct.jsonl

echo "lambda = 0.5"

python -m qwen.eval.model_vqa_loader \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/textvqa/llava_textvqa_val_v051_ocr.jsonl \
    --image-folder ./playground/data/eval/textvqa/train_images \
    --answers-file ./playground/data/eval/textvqa/answers/Qwen2.5-VL-7B-Instruct.jsonl \
    --temperature 0 \
    --prune_layer_list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.5,0.25,0.125]' \
    --image-token-ratio 1 

python -m llava.eval.eval_textvqa \
    --annotation-file ./playground/data/eval/textvqa/TextVQA_0.5.1_val.json \
    --result-file ./playground/data/eval/textvqa/answers/Qwen2.5-VL-7B-Instruct.jsonl

echo "lambda = 0.4"

python -m qwen.eval.model_vqa_loader \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/textvqa/llava_textvqa_val_v051_ocr.jsonl \
    --image-folder ./playground/data/eval/textvqa/train_images \
    --answers-file ./playground/data/eval/textvqa/answers/Qwen2.5-VL-7B-Instruct.jsonl \
    --temperature 0 \
    --prune_layer_list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.4,0.16,0.064]' \
    --image-token-ratio 1 

python -m llava.eval.eval_textvqa \
    --annotation-file ./playground/data/eval/textvqa/TextVQA_0.5.1_val.json \
    --result-file ./playground/data/eval/textvqa/answers/Qwen2.5-VL-7B-Instruct.jsonl

echo "lambda = 0.3"

python -m qwen.eval.model_vqa_loader \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/textvqa/llava_textvqa_val_v051_ocr.jsonl \
    --image-folder ./playground/data/eval/textvqa/train_images \
    --answers-file ./playground/data/eval/textvqa/answers/Qwen2.5-VL-7B-Instruct.jsonl \
    --temperature 0 \
    --prune_layer_list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.3,0.09,0.027]' \
    --image-token-ratio 1 

python -m llava.eval.eval_textvqa \
    --annotation-file ./playground/data/eval/textvqa/TextVQA_0.5.1_val.json \
    --result-file ./playground/data/eval/textvqa/answers/Qwen2.5-VL-7B-Instruct.jsonl

echo "lambda = 0.2"

python -m qwen.eval.model_vqa_loader \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/textvqa/llava_textvqa_val_v051_ocr.jsonl \
    --image-folder ./playground/data/eval/textvqa/train_images \
    --answers-file ./playground/data/eval/textvqa/answers/Qwen2.5-VL-7B-Instruct.jsonl \
    --temperature 0 \
    --prune_layer_list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.2,0.04,0.008]' \
    --image-token-ratio 1 

python -m llava.eval.eval_textvqa \
    --annotation-file ./playground/data/eval/textvqa/TextVQA_0.5.1_val.json \
    --result-file ./playground/data/eval/textvqa/answers/Qwen2.5-VL-7B-Instruct.jsonl