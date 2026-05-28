echo "===============lambda=0.85, c-c-p, target_layer=[-1,0,1], head_ratio=0.5==============="

cd /sda/wangzishuo/mllm/TokenReduction/FinePruner

python -m llava.eval.model_vqa_loader \
    --model-path /sda/wangzishuo/mllm/llava-v1.5-7b \
    --question-file /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/MME/llava_mme.jsonl \
    --image-folder /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/MME/MME_Benchmark_release_version/MME_Benchmark \
    --answers-file /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/MME/answers/llava-v1.5-7b_finepruner.jsonl \
    --temperature 0 \
    --layer_list '[]' \
    --image_token_list '[]' \
    --cluster_layer_list '[8,16]' \
    --cluster_k_list '[48,41]' \
    --prune_layer_list '[24]' \
    --prune_token_list '[348]' \
    --target_layer_list '[-1,0,1]' \
    --visual_token_num 576 \
    --head_ratio 0.5 \
    --conv-mode vicuna_v1

echo "===============lambda=0.77, c-c-p, target_layer=[-1,0,1], head_ratio=0.5==============="

cd /sda/wangzishuo/mllm/TokenReduction/FinePruner

python -m llava.eval.model_vqa_loader \
    --model-path /sda/wangzishuo/mllm/llava-v1.5-7b \
    --question-file /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/MME/llava_mme.jsonl \
    --image-folder /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/MME/MME_Benchmark_release_version/MME_Benchmark \
    --answers-file /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/MME/answers/llava-v1.5-7b_finepruner.jsonl \
    --temperature 0 \
    --layer_list '[]' \
    --image_token_list '[]' \
    --cluster_layer_list '[8,16]' \
    --cluster_k_list '[44,34]' \
    --prune_layer_list '[24]' \
    --prune_token_list '[263]' \
    --target_layer_list '[-1,0,1]' \
    --visual_token_num 576 \
    --head_ratio 0.5 \
    --conv-mode vicuna_v1

echo "===============lambda=0.66, c-c-p, target_layer=[-1,0,1], head_ratio=0.5==============="

cd /sda/wangzishuo/mllm/TokenReduction/FinePruner

python -m llava.eval.model_vqa_loader \
    --model-path /sda/wangzishuo/mllm/llava-v1.5-7b \
    --question-file /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/MME/llava_mme.jsonl \
    --image-folder /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/MME/MME_Benchmark_release_version/MME_Benchmark \
    --answers-file /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/MME/answers/llava-v1.5-7b_finepruner.jsonl \
    --temperature 0 \
    --layer_list '[]' \
    --image_token_list '[]' \
    --cluster_layer_list '[8,16]' \
    --cluster_k_list '[38,25]' \
    --prune_layer_list '[24]' \
    --prune_token_list '[165]' \
    --target_layer_list '[-1,0,1]' \
    --visual_token_num 576 \
    --head_ratio 0.5 \
    --conv-mode vicuna_v1

echo "===============lambda=0.54, c-c-p, target_layer=[-1,0,1], head_ratio=0.5==============="

cd /sda/wangzishuo/mllm/TokenReduction/FinePruner

python -m llava.eval.model_vqa_loader \
    --model-path /sda/wangzishuo/mllm/llava-v1.5-7b \
    --question-file /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/MME/llava_mme.jsonl \
    --image-folder /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/MME/MME_Benchmark_release_version/MME_Benchmark \
    --answers-file /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/MME/answers/llava-v1.5-7b_finepruner.jsonl \
    --temperature 0 \
    --layer_list '[]' \
    --image_token_list '[]' \
    --cluster_layer_list '[8,16]' \
    --cluster_k_list '[31,17]' \
    --prune_layer_list '[24]' \
    --prune_token_list '[90]' \
    --target_layer_list '[-1,0,1]' \
    --visual_token_num 576 \
    --head_ratio 0.5 \
    --conv-mode vicuna_v1

echo "===============lambda=0.39, c-c-p, target_layer=[-1,0,1], head_ratio=0.5==============="

cd /sda/wangzishuo/mllm/TokenReduction/FinePruner

python -m llava.eval.model_vqa_loader \
    --model-path /sda/wangzishuo/mllm/llava-v1.5-7b \
    --question-file /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/MME/llava_mme.jsonl \
    --image-folder /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/MME/MME_Benchmark_release_version/MME_Benchmark \
    --answers-file /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/MME/answers/llava-v1.5-7b_finepruner.jsonl \
    --temperature 0 \
    --layer_list '[]' \
    --image_token_list '[]' \
    --cluster_layer_list '[8,16]' \
    --cluster_k_list '[22,9]' \
    --prune_layer_list '[24]' \
    --prune_token_list '[34]' \
    --target_layer_list '[-1,0,1]' \
    --visual_token_num 576 \
    --head_ratio 0.5 \
    --conv-mode vicuna_v1

echo "===============lambda=0.17, c-c-p, target_layer=[-1,0,1], head_ratio=0.5==============="

cd /sda/wangzishuo/mllm/TokenReduction/FinePruner

python -m llava.eval.model_vqa_loader \
    --model-path /sda/wangzishuo/mllm/llava-v1.5-7b \
    --question-file /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/MME/llava_mme.jsonl \
    --image-folder /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/MME/MME_Benchmark_release_version/MME_Benchmark \
    --answers-file /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/MME/answers/llava-v1.5-7b_finepruner.jsonl \
    --temperature 0 \
    --layer_list '[]' \
    --image_token_list '[]' \
    --cluster_layer_list '[8,16]' \
    --cluster_k_list '[10,2]' \
    --prune_layer_list '[24]' \
    --prune_token_list '[3]' \
    --target_layer_list '[-1,0,1]' \
    --visual_token_num 576 \
    --head_ratio 0.5 \
    --conv-mode vicuna_v1