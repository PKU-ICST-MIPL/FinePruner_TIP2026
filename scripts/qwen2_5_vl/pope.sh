echo "lambda = 0.6"

CKPT="Qwen2.5-VL-7B-Instruct"

python -m qwen.eval.model_vqa_loader \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/pope/llava_pope_test.jsonl \
    --image-folder ./playground/data/eval/pope/val2014 \
    --answers-file ./playground/data/eval/pope/answers/$CKPT.jsonl \
    --temperature 0 \
    --prune_layer_list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.6,0.36,0.216]' \
    --image-token-ratio 1

python llava/eval/eval_pope.py \
    --annotation-dir ./playground/data/eval/pope/coco \
    --question-file ./playground/data/eval/pope/llava_pope_test.jsonl \
    --result-file ./playground/data/eval/pope/answers/$CKPT.jsonl

echo "lambda = 0.5"

CKPT="Qwen2.5-VL-7B-Instruct"

python -m qwen.eval.model_vqa_loader \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/pope/llava_pope_test.jsonl \
    --image-folder ./playground/data/eval/pope/val2014 \
    --answers-file ./playground/data/eval/pope/answers/$CKPT.jsonl \
    --temperature 0 \
    --prune_layer_list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.5,0.25,0.125]' \
    --image-token-ratio 1

python llava/eval/eval_pope.py \
    --annotation-dir ./playground/data/eval/pope/coco \
    --question-file ./playground/data/eval/pope/llava_pope_test.jsonl \
    --result-file ./playground/data/eval/pope/answers/$CKPT.jsonl

echo "lambda = 0.4"

CKPT="Qwen2.5-VL-7B-Instruct"

python -m qwen.eval.model_vqa_loader \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/pope/llava_pope_test.jsonl \
    --image-folder ./playground/data/eval/pope/val2014 \
    --answers-file ./playground/data/eval/pope/answers/$CKPT.jsonl \
    --temperature 0 \
    --prune_layer_list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.4,0.16,0.064]' \
    --image-token-ratio 1

python llava/eval/eval_pope.py \
    --annotation-dir ./playground/data/eval/pope/coco \
    --question-file ./playground/data/eval/pope/llava_pope_test.jsonl \
    --result-file ./playground/data/eval/pope/answers/$CKPT.jsonl

echo "lambda = 0.3"

CKPT="Qwen2.5-VL-7B-Instruct"

python -m qwen.eval.model_vqa_loader \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/pope/llava_pope_test.jsonl \
    --image-folder ./playground/data/eval/pope/val2014 \
    --answers-file ./playground/data/eval/pope/answers/$CKPT.jsonl \
    --temperature 0 \
    --prune_layer_list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.3,0.09,0.027]' \
    --image-token-ratio 1

python llava/eval/eval_pope.py \
    --annotation-dir ./playground/data/eval/pope/coco \
    --question-file ./playground/data/eval/pope/llava_pope_test.jsonl \
    --result-file ./playground/data/eval/pope/answers/$CKPT.jsonl

echo "lambda = 0.2"

CKPT="Qwen2.5-VL-7B-Instruct"

python -m qwen.eval.model_vqa_loader \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/pope/llava_pope_test.jsonl \
    --image-folder ./playground/data/eval/pope/val2014 \
    --answers-file ./playground/data/eval/pope/answers/$CKPT.jsonl \
    --temperature 0 \
    --prune_layer_list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.2,0.04,0.008]' \
    --image-token-ratio 1

python llava/eval/eval_pope.py \
    --annotation-dir ./playground/data/eval/pope/coco \
    --question-file ./playground/data/eval/pope/llava_pope_test.jsonl \
    --result-file ./playground/data/eval/pope/answers/$CKPT.jsonl