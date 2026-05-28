echo "lambda = 0.6"

python -m qwen.eval.model_vqa_science \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/scienceqa/llava_test_CQM-A.json \
    --image-folder ./playground/data/eval/scienceqa/images/test \
    --answers-file ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct.jsonl \
    --single-pred-prompt \
    --temperature 0 \
    --prune_layer_list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.6,0.36,0.216]' \
    --image-token-ratio 1

python llava/eval/eval_science_qa.py \
    --base-dir ./playground/data/eval/scienceqa \
    --result-file ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct.jsonl \
    --output-file ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct_output.jsonl \
    --output-result ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct_result.json


echo "lambda = 0.5"

python -m qwen.eval.model_vqa_science \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/scienceqa/llava_test_CQM-A.json \
    --image-folder ./playground/data/eval/scienceqa/images/test \
    --answers-file ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct.jsonl \
    --single-pred-prompt \
    --temperature 0 \
    --prune_layer_list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.5,0.25,0.125]' \
    --image-token-ratio 1

python llava/eval/eval_science_qa.py \
    --base-dir ./playground/data/eval/scienceqa \
    --result-file ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct.jsonl \
    --output-file ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct_output.jsonl \
    --output-result ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct_result.json

echo "lambda = 0.4"

python -m qwen.eval.model_vqa_science \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/scienceqa/llava_test_CQM-A.json \
    --image-folder ./playground/data/eval/scienceqa/images/test \
    --answers-file ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct.jsonl \
    --single-pred-prompt \
    --temperature 0 \
    --prune_layer_list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.4,0.16,0.064]' \
    --image-token-ratio 1

python llava/eval/eval_science_qa.py \
    --base-dir ./playground/data/eval/scienceqa \
    --result-file ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct.jsonl \
    --output-file ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct_output.jsonl \
    --output-result ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct_result.json

echo "lambda = 0.3"

python -m qwen.eval.model_vqa_science \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/scienceqa/llava_test_CQM-A.json \
    --image-folder ./playground/data/eval/scienceqa/images/test \
    --answers-file ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct.jsonl \
    --single-pred-prompt \
    --temperature 0 \
    --prune_layer_list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.3,0.09,0.027]' \
    --image-token-ratio 1

python llava/eval/eval_science_qa.py \
    --base-dir ./playground/data/eval/scienceqa \
    --result-file ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct.jsonl \
    --output-file ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct_output.jsonl \
    --output-result ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct_result.json

echo "lambda = 0.2"

python -m qwen.eval.model_vqa_science \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/scienceqa/llava_test_CQM-A.json \
    --image-folder ./playground/data/eval/scienceqa/images/test \
    --answers-file ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct.jsonl \
    --single-pred-prompt \
    --temperature 0 \
    --prune_layer_list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.2,0.04,0.008]' \
    --image-token-ratio 1

python llava/eval/eval_science_qa.py \
    --base-dir ./playground/data/eval/scienceqa \
    --result-file ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct.jsonl \
    --output-file ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct_output.jsonl \
    --output-result ./playground/data/eval/scienceqa/answers/Qwen2.5-VL-7B-Instruct_result.json