echo "===============lambda=0.85, c-c-p, target_layer=[-1,0,1]==============="

cd /sda/wangzishuo/mllm/TokenReduction/FinePruner

gpu_list="${CUDA_VISIBLE_DEVICES:-0}"
IFS=',' read -ra GPULIST <<< "$gpu_list"

CHUNKS=${#GPULIST[@]}

CKPT="llava-v1.5-7b-finepruner"
SPLIT="llava_gqa_testdev_balanced"
GQADIR="/sda/wangzishuo/mllm/playground/data/eval/gqa"

for IDX in $(seq 0 $((CHUNKS-1))); do
    CUDA_VISIBLE_DEVICES=${GPULIST[$IDX]} python -m llava.eval.model_vqa_loader \
        --model-path /sda/wangzishuo/mllm/llava-v1.5-7b \
        --question-file /sda/wangzishuo/mllm/playground/data/eval/gqa/$SPLIT.jsonl \
        --image-folder /sda/wangzishuo/mllm/playground/data/eval/gqa/images \
        --answers-file /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl \
        --num-chunks $CHUNKS \
        --chunk-idx $IDX \
        --temperature 0 \
        --cluster_layer_list '[8,16]' \
        --cluster_k_list '[48,41]' \
        --prune_layer_list '[24]' \
        --prune_token_list '[348]' \
        --target_layer_list '[-1,0,1]' \
        --visual_token_num 576 \
        --conv-mode vicuna_v1 &
done

wait

output_file=/sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa/answers/$SPLIT/$CKPT/merge.jsonl

# Clear out the output file if it exists.
> "$output_file"

# Loop through the indices and concatenate each file.
for IDX in $(seq 0 $((CHUNKS-1))); do
    cat /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl >> "$output_file"
done

python scripts/convert_gqa_for_eval.py --src $output_file --dst $GQADIR/testdev_balanced_predictions.json

cd $GQADIR
python eval.py --tier testdev_balanced

echo "===============lambda=0.77, c-c-p, target_layer=[-1,0,1]==============="

cd /sda/wangzishuo/mllm/TokenReduction/FinePruner

gpu_list="${CUDA_VISIBLE_DEVICES:-0}"
IFS=',' read -ra GPULIST <<< "$gpu_list"

CHUNKS=${#GPULIST[@]}

CKPT="llava-v1.5-7b-finepruner"
SPLIT="llava_gqa_testdev_balanced"
GQADIR="/sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa"

for IDX in $(seq 0 $((CHUNKS-1))); do
    CUDA_VISIBLE_DEVICES=${GPULIST[$IDX]} python -m llava.eval.model_vqa_loader \
        --model-path /sda/wangzishuo/mllm/llava-v1.5-7b \
        --question-file /sda/wangzishuo/mllm/playground/data/eval/gqa/$SPLIT.jsonl \
        --image-folder /sda/wangzishuo/mllm/playground/data/eval/gqa/images \
        --answers-file /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl \
        --num-chunks $CHUNKS \
        --chunk-idx $IDX \
        --temperature 0 \
        --cluster_layer_list '[8,16]' \
        --cluster_k_list '[44,34]' \
        --prune_layer_list '[24]' \
        --prune_token_list '[263]' \
        --target_layer_list '[-1,0,1]' \
        --visual_token_num 576 \
        --conv-mode vicuna_v1 &
done

wait

output_file=/sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa/answers/$SPLIT/$CKPT/merge.jsonl

# Clear out the output file if it exists.
> "$output_file"

# Loop through the indices and concatenate each file.
for IDX in $(seq 0 $((CHUNKS-1))); do
    cat /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl >> "$output_file"
done

python scripts/convert_gqa_for_eval.py --src $output_file --dst $GQADIR/testdev_balanced_predictions.json

cd $GQADIR
python eval.py --tier testdev_balanced

echo "===============lambda=0.66, c-c-p, target_layer=[-1,0,1]==============="

cd /sda/wangzishuo/mllm/TokenReduction/FinePruner

gpu_list="${CUDA_VISIBLE_DEVICES:-0}"
IFS=',' read -ra GPULIST <<< "$gpu_list"

CHUNKS=${#GPULIST[@]}

CKPT="llava-v1.5-7b-finepruner"
SPLIT="llava_gqa_testdev_balanced"
GQADIR="/sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa"

for IDX in $(seq 0 $((CHUNKS-1))); do
    CUDA_VISIBLE_DEVICES=${GPULIST[$IDX]} python -m llava.eval.model_vqa_loader \
        --model-path /sda/wangzishuo/mllm/llava-v1.5-7b \
        --question-file /sda/wangzishuo/mllm/playground/data/eval/gqa/$SPLIT.jsonl \
        --image-folder /sda/wangzishuo/mllm/playground/data/eval/gqa/images \
        --answers-file /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl \
        --num-chunks $CHUNKS \
        --chunk-idx $IDX \
        --temperature 0 \
        --cluster_layer_list '[8,16]' \
        --cluster_k_list '[38,25]' \
        --prune_layer_list '[24]' \
        --prune_token_list '[165]' \
        --target_layer_list '[-1,0,1]' \
        --visual_token_num 576 \
        --conv-mode vicuna_v1 &
done

wait

output_file=/sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa/answers/$SPLIT/$CKPT/merge.jsonl

# Clear out the output file if it exists.
> "$output_file"

# Loop through the indices and concatenate each file.
for IDX in $(seq 0 $((CHUNKS-1))); do
    cat /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl >> "$output_file"
done

python scripts/convert_gqa_for_eval.py --src $output_file --dst $GQADIR/testdev_balanced_predictions.json

cd $GQADIR
python eval.py --tier testdev_balanced

echo "===============lambda=0.54, c-c-p, target_layer=[-1,0,1]==============="

cd /sda/wangzishuo/mllm/TokenReduction/FinePruner

gpu_list="${CUDA_VISIBLE_DEVICES:-0}"
IFS=',' read -ra GPULIST <<< "$gpu_list"

CHUNKS=${#GPULIST[@]}

CKPT="llava-v1.5-7b-finepruner"
SPLIT="llava_gqa_testdev_balanced"
GQADIR="/sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa"

for IDX in $(seq 0 $((CHUNKS-1))); do
    CUDA_VISIBLE_DEVICES=${GPULIST[$IDX]} python -m llava.eval.model_vqa_loader \
        --model-path /sda/wangzishuo/mllm/llava-v1.5-7b \
        --question-file /sda/wangzishuo/mllm/playground/data/eval/gqa/$SPLIT.jsonl \
        --image-folder /sda/wangzishuo/mllm/playground/data/eval/gqa/images \
        --answers-file /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl \
        --num-chunks $CHUNKS \
        --chunk-idx $IDX \
        --temperature 0 \
        --cluster_layer_list '[8,16]' \
        --cluster_k_list '[31,17]' \
        --prune_layer_list '[24]' \
        --prune_token_list '[90]' \
        --target_layer_list '[-1,0,1]' \
        --visual_token_num 576 \
        --conv-mode vicuna_v1 &
done

wait

output_file=/sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa/answers/$SPLIT/$CKPT/merge.jsonl

# Clear out the output file if it exists.
> "$output_file"

# Loop through the indices and concatenate each file.
for IDX in $(seq 0 $((CHUNKS-1))); do
    cat /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl >> "$output_file"
done

python scripts/convert_gqa_for_eval.py --src $output_file --dst $GQADIR/testdev_balanced_predictions.json

cd $GQADIR
python eval.py --tier testdev_balanced

echo "===============lambda=0.39, c-c-p, target_layer=[-1,0,1]==============="

cd /sda/wangzishuo/mllm/TokenReduction/FinePruner

gpu_list="${CUDA_VISIBLE_DEVICES:-0}"
IFS=',' read -ra GPULIST <<< "$gpu_list"

CHUNKS=${#GPULIST[@]}

CKPT="llava-v1.5-7b-finepruner"
SPLIT="llava_gqa_testdev_balanced"
GQADIR="/sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa"

for IDX in $(seq 0 $((CHUNKS-1))); do
    CUDA_VISIBLE_DEVICES=${GPULIST[$IDX]} python -m llava.eval.model_vqa_loader \
        --model-path /sda/wangzishuo/mllm/llava-v1.5-7b \
        --question-file /sda/wangzishuo/mllm/playground/data/eval/gqa/$SPLIT.jsonl \
        --image-folder /sda/wangzishuo/mllm/playground/data/eval/gqa/images \
        --answers-file /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl \
        --num-chunks $CHUNKS \
        --chunk-idx $IDX \
        --temperature 0 \
        --cluster_layer_list '[8,16]' \
        --cluster_k_list '[22,9]' \
        --prune_layer_list '[24]' \
        --prune_token_list '[34]' \
        --target_layer_list '[-1,0,1]' \
        --visual_token_num 576 \
        --conv-mode vicuna_v1 &
done

wait

output_file=/sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa/answers/$SPLIT/$CKPT/merge.jsonl

# Clear out the output file if it exists.
> "$output_file"

# Loop through the indices and concatenate each file.
for IDX in $(seq 0 $((CHUNKS-1))); do
    cat /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl >> "$output_file"
done

python scripts/convert_gqa_for_eval.py --src $output_file --dst $GQADIR/testdev_balanced_predictions.json

cd $GQADIR
python eval.py --tier testdev_balanced

echo "===============lambda=0.17, c-c-p, target_layer=[-1,0,1]==============="

cd /sda/wangzishuo/mllm/TokenReduction/FinePruner

gpu_list="${CUDA_VISIBLE_DEVICES:-0}"
IFS=',' read -ra GPULIST <<< "$gpu_list"

CHUNKS=${#GPULIST[@]}

CKPT="llava-v1.5-7b-finepruner"
SPLIT="llava_gqa_testdev_balanced"
GQADIR="/sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa"

for IDX in $(seq 0 $((CHUNKS-1))); do
    CUDA_VISIBLE_DEVICES=${GPULIST[$IDX]} python -m llava.eval.model_vqa_loader \
        --model-path /sda/wangzishuo/mllm/llava-v1.5-7b \
        --question-file /sda/wangzishuo/mllm/playground/data/eval/gqa/$SPLIT.jsonl \
        --image-folder /sda/wangzishuo/mllm/playground/data/eval/gqa/images \
        --answers-file /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl \
        --num-chunks $CHUNKS \
        --chunk-idx $IDX \
        --temperature 0 \
        --cluster_layer_list '[8,16]' \
        --cluster_k_list '[10,2]' \
        --prune_layer_list '[24]' \
        --prune_token_list '[3]' \
        --target_layer_list '[-1,0,1]' \
        --visual_token_num 576 \
        --conv-mode vicuna_v1 &
done

wait

output_file=/sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa/answers/$SPLIT/$CKPT/merge.jsonl

# Clear out the output file if it exists.
> "$output_file"

# Loop through the indices and concatenate each file.
for IDX in $(seq 0 $((CHUNKS-1))); do
    cat /sda/wangzishuo/mllm/TokenReduction/FinePruner/playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl >> "$output_file"
done

python scripts/convert_gqa_for_eval.py --src $output_file --dst $GQADIR/testdev_balanced_predictions.json

cd $GQADIR
python eval.py --tier testdev_balanced