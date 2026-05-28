echo "===============lambda=0.85, c-c-p, target_layer=[-1,0,1]==============="

cd /sda/wangzishuo/mllm/TokenReduction/FinePruner

SPLIT="mmbench_dev_cn_20231003"

python -m llava.eval.model_vqa_mmbench \
    --model-path /sda/wangzishuo/mllm/llava-v1.5-7b \
    --question-file /sda/wangzishuo/mllm/playground/data/eval/mmbench/$SPLIT.tsv \
    --answers-file ./playground/data/eval/mmbench/answers/$SPLIT/llava-v1.5-7b-finepruner-lambda-0.85.jsonl \
    --lang cn \
    --single-pred-prompt \
    --temperature 0 \
    --layer_list '[]' \
    --image_token_list '[]' \
    --cluster_layer_list '[8,16]' \
    --cluster_k_list '[48,41]' \
    --prune_layer_list '[24]' \
    --prune_token_list '[348]' \
    --target_layer_list '[-1,0,1]' \
    --visual_token_num 576 \
    --conv-mode vicuna_v1

mkdir -p ./playground/data/eval/mmbench/answers_upload/$SPLIT

python scripts/convert_mmbench_for_submission.py \
    --annotation-file /sda/wangzishuo/mllm/playground/data/eval/mmbench/$SPLIT.tsv \
    --result-dir ./playground/data/eval/mmbench/answers/$SPLIT \
    --upload-dir ./playground/data/eval/mmbench/answers_upload/$SPLIT \
    --experiment llava-v1.5-7b-finepruner-lambda-0.85

echo "===============lambda=0.77 c-c-p, target_layer=[-1,0,1]==============="

cd /sda/wangzishuo/mllm/TokenReduction/FinePruner

SPLIT="mmbench_dev_cn_20231003"

python -m llava.eval.model_vqa_mmbench \
    --model-path /sda/wangzishuo/mllm/llava-v1.5-7b \
    --question-file /sda/wangzishuo/mllm/playground/data/eval/mmbench/$SPLIT.tsv \
    --answers-file ./playground/data/eval/mmbench/answers/$SPLIT/llava-v1.5-7b-finepruner-lambda-0.77.jsonl \
    --lang cn \
    --single-pred-prompt \
    --temperature 0 \
    --layer_list '[]' \
    --image_token_list '[]' \
    --cluster_layer_list '[8,16]' \
    --cluster_k_list '[44,34]' \
    --prune_layer_list '[24]' \
    --prune_token_list '[263]' \
    --target_layer_list '[-1,0,1]' \
    --visual_token_num 576 \
    --conv-mode vicuna_v1

mkdir -p ./playground/data/eval/mmbench/answers_upload/$SPLIT

python scripts/convert_mmbench_for_submission.py \
    --annotation-file /sda/wangzishuo/mllm/playground/data/eval/mmbench/$SPLIT.tsv \
    --result-dir ./playground/data/eval/mmbench/answers/$SPLIT \
    --upload-dir ./playground/data/eval/mmbench/answers_upload/$SPLIT \
    --experiment llava-v1.5-7b-finepruner-lambda-0.77

echo "===============lambda=0.66 c-c-p, target_layer=[-1,0,1]==============="

cd /sda/wangzishuo/mllm/TokenReduction/FinePruner

SPLIT="mmbench_dev_cn_20231003"

python -m llava.eval.model_vqa_mmbench \
    --model-path /sda/wangzishuo/mllm/llava-v1.5-7b \
    --question-file /sda/wangzishuo/mllm/playground/data/eval/mmbench/$SPLIT.tsv \
    --answers-file ./playground/data/eval/mmbench/answers/$SPLIT/llava-v1.5-7b-finepruner-lambda-0.66.jsonl \
    --lang cn \
    --single-pred-prompt \
    --temperature 0 \
    --layer_list '[]' \
    --image_token_list '[]' \
    --cluster_layer_list '[8,16]' \
    --cluster_k_list '[38,25]' \
    --prune_layer_list '[24]' \
    --prune_token_list '[165]' \
    --target_layer_list '[-1,0,1]' \
    --visual_token_num 576 \
    --conv-mode vicuna_v1

mkdir -p ./playground/data/eval/mmbench/answers_upload/$SPLIT

python scripts/convert_mmbench_for_submission.py \
    --annotation-file /sda/wangzishuo/mllm/playground/data/eval/mmbench/$SPLIT.tsv \
    --result-dir ./playground/data/eval/mmbench/answers/$SPLIT \
    --upload-dir ./playground/data/eval/mmbench/answers_upload/$SPLIT \
    --experiment llava-v1.5-7b-finepruner-lambda-0.66

echo "===============lambda=0.54 c-c-p, target_layer=[-1,0,1]==============="

cd /sda/wangzishuo/mllm/TokenReduction/FinePruner

SPLIT="mmbench_dev_cn_20231003"

python -m llava.eval.model_vqa_mmbench \
    --model-path /sda/wangzishuo/mllm/llava-v1.5-7b \
    --question-file /sda/wangzishuo/mllm/playground/data/eval/mmbench/$SPLIT.tsv \
    --answers-file ./playground/data/eval/mmbench/answers/$SPLIT/llava-v1.5-7b-finepruner-lambda-0.54.jsonl \
    --lang cn \
    --single-pred-prompt \
    --temperature 0 \
    --layer_list '[]' \
    --image_token_list '[]' \
    --cluster_layer_list '[8,16]' \
    --cluster_k_list '[31,17]' \
    --prune_layer_list '[24]' \
    --prune_token_list '[90]' \
    --target_layer_list '[-1,0,1]' \
    --visual_token_num 576 \
    --conv-mode vicuna_v1

mkdir -p ./playground/data/eval/mmbench/answers_upload/$SPLIT

python scripts/convert_mmbench_for_submission.py \
    --annotation-file /sda/wangzishuo/mllm/playground/data/eval/mmbench/$SPLIT.tsv \
    --result-dir ./playground/data/eval/mmbench/answers/$SPLIT \
    --upload-dir ./playground/data/eval/mmbench/answers_upload/$SPLIT \
    --experiment llava-v1.5-7b-finepruner-lambda-0.54

echo "===============lambda=0.39, c-c-p, target_layer=[-1,0,1]==============="

cd /sda/wangzishuo/mllm/TokenReduction/FinePruner

SPLIT="mmbench_dev_cn_20231003"

python -m llava.eval.model_vqa_mmbench \
    --model-path /sda/wangzishuo/mllm/llava-v1.5-7b \
    --question-file /sda/wangzishuo/mllm/playground/data/eval/mmbench/$SPLIT.tsv \
    --answers-file ./playground/data/eval/mmbench/answers/$SPLIT/llava-v1.5-7b-finepruner-lambda-0.39.jsonl \
    --lang cn \
    --single-pred-prompt \
    --temperature 0 \
    --layer_list '[]' \
    --image_token_list '[]' \
    --cluster_layer_list '[8,16]' \
    --cluster_k_list '[22,9]' \
    --prune_layer_list '[24]' \
    --prune_token_list '[34]' \
    --target_layer_list '[-1,0,1]' \
    --visual_token_num 576 \
    --conv-mode vicuna_v1

mkdir -p ./playground/data/eval/mmbench/answers_upload/$SPLIT

python scripts/convert_mmbench_for_submission.py \
    --annotation-file /sda/wangzishuo/mllm/playground/data/eval/mmbench/$SPLIT.tsv \
    --result-dir ./playground/data/eval/mmbench/answers/$SPLIT \
    --upload-dir ./playground/data/eval/mmbench/answers_upload/$SPLIT \
    --experiment llava-v1.5-7b-finepruner-lambda-0.39

echo "===============lambda=0.17, c-c-p, target_layer=[-1,0,1]==============="

cd /sda/wangzishuo/mllm/TokenReduction/FinePruner

SPLIT="mmbench_dev_cn_20231003"

python -m llava.eval.model_vqa_mmbench \
    --model-path /sda/wangzishuo/mllm/llava-v1.5-7b \
    --question-file /sda/wangzishuo/mllm/playground/data/eval/mmbench/$SPLIT.tsv \
    --answers-file ./playground/data/eval/mmbench/answers/$SPLIT/llava-v1.5-7b-finepruner-lambda-0.17.jsonl \
    --lang cn \
    --single-pred-prompt \
    --temperature 0 \
    --layer_list '[]' \
    --image_token_list '[]' \
    --cluster_layer_list '[8,16]' \
    --cluster_k_list '[10,2]' \
    --prune_layer_list '[24]' \
    --prune_token_list '[3]' \
    --target_layer_list '[-1,0,1]' \
    --visual_token_num 576 \
    --conv-mode vicuna_v1

mkdir -p ./playground/data/eval/mmbench/answers_upload/$SPLIT

python scripts/convert_mmbench_for_submission.py \
    --annotation-file /sda/wangzishuo/mllm/playground/data/eval/mmbench/$SPLIT.tsv \
    --result-dir ./playground/data/eval/mmbench/answers/$SPLIT \
    --upload-dir ./playground/data/eval/mmbench/answers_upload/$SPLIT \
    --experiment llava-v1.5-7b-finepruner-lambda-0.17