echo "lambda = 0.6"

cd /data/wangzishuo/mllm/VScan-wzs-wzs

python -m qwen.eval.model_vqa_loader \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/MME/llava_mme.jsonl \
    --image-folder ./playground/data/eval/MME/MME_Benchmark_release_version/MME_Benchmark \
    --answers-file ./playground/data/eval/MME/answers/qwen2.5-vl-7b.jsonl \
    --temperature 0 \
    --prune_layer_list '[7, 14, 21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.6, 0.36, 0.216]' \
    --image-token-ratio 1

cd ./playground/data/eval/MME

python convert_answer_to_mme.py --experiment qwen2.5-vl-7b

cd eval_tool

python calculation.py --results_dir answers/qwen2.5-vl-7b

echo "lambda = 0.5"

cd /data/wangzishuo/mllm/VScan-wzs-wzs

python -m qwen.eval.model_vqa_loader \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/MME/llava_mme.jsonl \
    --image-folder ./playground/data/eval/MME/MME_Benchmark_release_version/MME_Benchmark \
    --answers-file ./playground/data/eval/MME/answers/qwen2.5-vl-7b.jsonl \
    --temperature 0 \
    --prune_layer_list '[7, 14, 21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.5, 0.25, 0.125]' \
    --image-token-ratio 1

cd ./playground/data/eval/MME

python convert_answer_to_mme.py --experiment qwen2.5-vl-7b

cd eval_tool

python calculation.py --results_dir answers/qwen2.5-vl-7b

echo "lambda = 0.4"

cd /data/wangzishuo/mllm/VScan-wzs-wzs

python -m qwen.eval.model_vqa_loader \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/MME/llava_mme.jsonl \
    --image-folder ./playground/data/eval/MME/MME_Benchmark_release_version/MME_Benchmark \
    --answers-file ./playground/data/eval/MME/answers/qwen2.5-vl-7b.jsonl \
    --temperature 0 \
    --prune_layer_list '[7, 14, 21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.4, 0.16, 0.064]' \
    --image-token-ratio 1

cd ./playground/data/eval/MME

python convert_answer_to_mme.py --experiment qwen2.5-vl-7b

cd eval_tool

python calculation.py --results_dir answers/qwen2.5-vl-7b

echo "lambda = 0.3"

cd /data/wangzishuo/mllm/VScan-wzs-wzs

python -m qwen.eval.model_vqa_loader \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/MME/llava_mme.jsonl \
    --image-folder ./playground/data/eval/MME/MME_Benchmark_release_version/MME_Benchmark \
    --answers-file ./playground/data/eval/MME/answers/qwen2.5-vl-7b.jsonl \
    --temperature 0 \
    --prune_layer_list '[7, 14, 21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.3, 0.09, 0.027]' \
    --image-token-ratio 1

cd ./playground/data/eval/MME

python convert_answer_to_mme.py --experiment qwen2.5-vl-7b

cd eval_tool

python calculation.py --results_dir answers/qwen2.5-vl-7b

echo "lambda = 0.2"

cd /data/wangzishuo/mllm/VScan-wzs-wzs

python -m qwen.eval.model_vqa_loader \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --question-file ./playground/data/eval/MME/llava_mme.jsonl \
    --image-folder ./playground/data/eval/MME/MME_Benchmark_release_version/MME_Benchmark \
    --answers-file ./playground/data/eval/MME/answers/qwen2.5-vl-7b.jsonl \
    --temperature 0 \
    --prune_layer_list '[7, 14, 21]' \
    --target_layer_list '[-1,0,1]' \
    --prune_token_list '[0.2, 0.04, 0.008]' \
    --image-token-ratio 1

cd ./playground/data/eval/MME

python convert_answer_to_mme.py --experiment qwen2.5-vl-7b

cd eval_tool

python calculation.py --results_dir answers/qwen2.5-vl-7b