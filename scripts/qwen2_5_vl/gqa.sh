echo "lambda = 0.6"

cd /data/wangzishuo/mllm/VScan-wzs

gpu_list="${CUDA_VISIBLE_DEVICES:-0}"
IFS=',' read -ra GPULIST <<< "$gpu_list"

CHUNKS=${#GPULIST[@]}

CKPT="Qwen2.5-VL-7B-Instruct"
SPLIT="llava_gqa_testdev_balanced"
GQADIR="/data/wangzishuo/mllm/VScan/playground/data/eval/gqa"

for IDX in $(seq 0 $((CHUNKS-1))); do
    CUDA_VISIBLE_DEVICES=${GPULIST[$IDX]} python -m qwen.eval.model_vqa_loader \
        --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
        --question-file /data/wangzishuo/mllm/VScan/playground/data/eval/gqa/$SPLIT.jsonl \
        --image-folder ./playground/data/eval/gqa/images \
        --answers-file ./playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl \
        --num-chunks $CHUNKS \
        --chunk-idx $IDX \
        --temperature 0 \
        --prune_layer_list '[7, 14, 21]' \
        --target_layer_list '[-1,0,1]' \
        --prune_token_list '[0.6, 0.36, 0.216]' \
        --image-token-ratio 1 &
done

wait

output_file=./playground/data/eval/gqa/answers/$SPLIT/$CKPT/merge.jsonl

# Clear out the output file if it exists.
> "$output_file"

# Loop through the indices and concatenate each file.
for IDX in $(seq 0 $((CHUNKS-1))); do
    cat ./playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl >> "$output_file"
done

python scripts/convert_gqa_for_eval.py --src $output_file --dst $GQADIR/testdev_balanced_predictions.json

cd $GQADIR
python eval.py --tier testdev_balanced

echo "lambda = 0.5"

cd /data/wangzishuo/mllm/VScan-wzs

gpu_list="${CUDA_VISIBLE_DEVICES:-0}"
IFS=',' read -ra GPULIST <<< "$gpu_list"

CHUNKS=${#GPULIST[@]}

CKPT="Qwen2.5-VL-7B-Instruct"
SPLIT="llava_gqa_testdev_balanced"
GQADIR="/data/wangzishuo/mllm/VScan/playground/data/eval/gqa"

for IDX in $(seq 0 $((CHUNKS-1))); do
    CUDA_VISIBLE_DEVICES=${GPULIST[$IDX]} python -m qwen.eval.model_vqa_loader \
        --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
        --question-file /data/wangzishuo/mllm/VScan/playground/data/eval/gqa/$SPLIT.jsonl \
        --image-folder ./playground/data/eval/gqa/images \
        --answers-file ./playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl \
        --num-chunks $CHUNKS \
        --chunk-idx $IDX \
        --temperature 0 \
        --prune_layer_list '[7, 14, 21]' \
        --target_layer_list '[-1,0,1]' \
        --prune_token_list '[0.5, 0.25, 0.125]' \
        --image-token-ratio 1 &
done

wait

output_file=./playground/data/eval/gqa/answers/$SPLIT/$CKPT/merge.jsonl

# Clear out the output file if it exists.
> "$output_file"

# Loop through the indices and concatenate each file.
for IDX in $(seq 0 $((CHUNKS-1))); do
    cat ./playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl >> "$output_file"
done

python scripts/convert_gqa_for_eval.py --src $output_file --dst $GQADIR/testdev_balanced_predictions.json

cd $GQADIR
python eval.py --tier testdev_balanced

echo "lambda = 0.4"

cd /data/wangzishuo/mllm/VScan-wzs

gpu_list="${CUDA_VISIBLE_DEVICES:-0}"
IFS=',' read -ra GPULIST <<< "$gpu_list"

CHUNKS=${#GPULIST[@]}

CKPT="Qwen2.5-VL-7B-Instruct"
SPLIT="llava_gqa_testdev_balanced"
GQADIR="/data/wangzishuo/mllm/VScan/playground/data/eval/gqa"

for IDX in $(seq 0 $((CHUNKS-1))); do
    CUDA_VISIBLE_DEVICES=${GPULIST[$IDX]} python -m qwen.eval.model_vqa_loader \
        --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
        --question-file /data/wangzishuo/mllm/VScan/playground/data/eval/gqa/$SPLIT.jsonl \
        --image-folder ./playground/data/eval/gqa/images \
        --answers-file ./playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl \
        --num-chunks $CHUNKS \
        --chunk-idx $IDX \
        --temperature 0 \
        --prune_layer_list '[7, 14, 21]' \
        --target_layer_list '[-1,0,1]' \
        --prune_token_list '[0.4, 0.16, 0.064]' \
        --image-token-ratio 1 &
done

wait

output_file=./playground/data/eval/gqa/answers/$SPLIT/$CKPT/merge.jsonl

# Clear out the output file if it exists.
> "$output_file"

# Loop through the indices and concatenate each file.
for IDX in $(seq 0 $((CHUNKS-1))); do
    cat ./playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl >> "$output_file"
done

python scripts/convert_gqa_for_eval.py --src $output_file --dst $GQADIR/testdev_balanced_predictions.json

cd $GQADIR
python eval.py --tier testdev_balanced

echo "lambda = 0.3"

cd /data/wangzishuo/mllm/VScan-wzs

gpu_list="${CUDA_VISIBLE_DEVICES:-0}"
IFS=',' read -ra GPULIST <<< "$gpu_list"

CHUNKS=${#GPULIST[@]}

CKPT="Qwen2.5-VL-7B-Instruct"
SPLIT="llava_gqa_testdev_balanced"
GQADIR="/data/wangzishuo/mllm/VScan/playground/data/eval/gqa"

for IDX in $(seq 0 $((CHUNKS-1))); do
    CUDA_VISIBLE_DEVICES=${GPULIST[$IDX]} python -m qwen.eval.model_vqa_loader \
        --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
        --question-file /data/wangzishuo/mllm/VScan/playground/data/eval/gqa/$SPLIT.jsonl \
        --image-folder ./playground/data/eval/gqa/images \
        --answers-file ./playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl \
        --num-chunks $CHUNKS \
        --chunk-idx $IDX \
        --temperature 0 \
        --prune_layer_list '[7, 14, 21]' \
        --target_layer_list '[-1,0,1]' \
        --prune_token_list '[0.3, 0.09, 0.027]' \
        --image-token-ratio 1 &
done

wait

output_file=./playground/data/eval/gqa/answers/$SPLIT/$CKPT/merge.jsonl

# Clear out the output file if it exists.
> "$output_file"

# Loop through the indices and concatenate each file.
for IDX in $(seq 0 $((CHUNKS-1))); do
    cat ./playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl >> "$output_file"
done

python scripts/convert_gqa_for_eval.py --src $output_file --dst $GQADIR/testdev_balanced_predictions.json

cd $GQADIR
python eval.py --tier testdev_balanced

echo "lambda = 0.2"

cd /data/wangzishuo/mllm/VScan-wzs

gpu_list="${CUDA_VISIBLE_DEVICES:-0}"
IFS=',' read -ra GPULIST <<< "$gpu_list"

CHUNKS=${#GPULIST[@]}

CKPT="Qwen2.5-VL-7B-Instruct"
SPLIT="llava_gqa_testdev_balanced"
GQADIR="/data/wangzishuo/mllm/VScan/playground/data/eval/gqa"

for IDX in $(seq 0 $((CHUNKS-1))); do
    CUDA_VISIBLE_DEVICES=${GPULIST[$IDX]} python -m qwen.eval.model_vqa_loader \
        --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
        --question-file /data/wangzishuo/mllm/VScan/playground/data/eval/gqa/$SPLIT.jsonl \
        --image-folder ./playground/data/eval/gqa/images \
        --answers-file ./playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl \
        --num-chunks $CHUNKS \
        --chunk-idx $IDX \
        --temperature 0 \
        --prune_layer_list '[7, 14, 21]' \
        --target_layer_list '[-1,0,1]' \
        --prune_token_list '[0.2, 0.04, 0.008]' \
        --image-token-ratio 1 &
done

wait

output_file=./playground/data/eval/gqa/answers/$SPLIT/$CKPT/merge.jsonl

# Clear out the output file if it exists.
> "$output_file"

# Loop through the indices and concatenate each file.
for IDX in $(seq 0 $((CHUNKS-1))); do
    cat ./playground/data/eval/gqa/answers/$SPLIT/$CKPT/${CHUNKS}_${IDX}.jsonl >> "$output_file"
done

python scripts/convert_gqa_for_eval.py --src $output_file --dst $GQADIR/testdev_balanced_predictions.json

cd $GQADIR
python eval.py --tier testdev_balanced