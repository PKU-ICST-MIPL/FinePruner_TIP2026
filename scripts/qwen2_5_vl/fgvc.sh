export CUDA_VISIBLE_DEVICES=0

echo " **************************** bird **************************** "

echo "lambda = 0.6"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset bird-200 \
    --prompt-query 'Which of these birds is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/bird_200 \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-bird \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.6, 0.36, 0.216]' \
    --image-token-ratio 1

echo "lambda = 0.5"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset bird-200 \
    --prompt-query 'Which of these birds is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/bird_200 \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-bird \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.5, 0.25, 0.125]' \
    --image-token-ratio 1

echo "lambda = 0.4"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset bird-200 \
    --prompt-query 'Which of these birds is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/bird_200 \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-bird \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.4, 0.16, 0.064]' \
    --image-token-ratio 1

echo "lambda = 0.3"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset bird-200 \
    --prompt-query 'Which of these birds is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/bird_200 \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-bird \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.3, 0.09, 0.027]' \
    --image-token-ratio 1

echo "lambda = 0.2"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset bird-200 \
    --prompt-query 'Which of these birds is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/bird_200 \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-bird \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.2, 0.04, 0.008]' \
    --image-token-ratio 1

echo " **************************** aircraft **************************** "

echo "lambda = 0.6"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset fgvc_aircraft \
    --prompt-query 'Which of these aircrafts is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/fgvc-aircraft-2013b \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-aircraft \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.6, 0.36, 0.216]' \
    --image-token-ratio 1

echo "lambda = 0.5"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset fgvc_aircraft \
    --prompt-query 'Which of these aircrafts is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/fgvc-aircraft-2013b \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-aircraft \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.5, 0.25, 0.125]' \
    --image-token-ratio 1

echo "lambda = 0.4"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset fgvc_aircraft \
    --prompt-query 'Which of these aircrafts is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/fgvc-aircraft-2013b \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-aircraft \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.4, 0.16, 0.064]' \
    --image-token-ratio 1

echo "lambda = 0.3"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset fgvc_aircraft \
    --prompt-query 'Which of these aircrafts is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/fgvc-aircraft-2013b \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-aircraft \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.3, 0.09, 0.027]' \
    --image-token-ratio 1

echo "lambda = 0.2"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset fgvc_aircraft \
    --prompt-query 'Which of these aircrafts is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/fgvc-aircraft-2013b \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-aircraft \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.2, 0.04, 0.008]' \
    --image-token-ratio 1

echo " **************************** flower **************************** "

echo "lambda = 0.6"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset flowers102 \
    --prompt-query 'Which of these flowers is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/flowers102 \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-flower \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.6, 0.36, 0.216]' \
    --image-token-ratio 1

echo "lambda = 0.5"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset flowers102 \
    --prompt-query 'Which of these flowers is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/flowers102 \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-flower \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.5, 0.25, 0.125]' \
    --image-token-ratio 1

echo "lambda = 0.4"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset flowers102 \
    --prompt-query 'Which of these flowers is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/flowers102 \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-flower \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.4, 0.16, 0.064]' \
    --image-token-ratio 1

echo "lambda = 0.3"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset flowers102 \
    --prompt-query 'Which of these flowers is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/flowers102 \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-flower \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.3, 0.09, 0.027]' \
    --image-token-ratio 1

echo "lambda = 0.2"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset flowers102 \
    --prompt-query 'Which of these flowers is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/flowers102 \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-flower \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.2, 0.04, 0.008]' \
    --image-token-ratio 1

echo " **************************** pet **************************** "

echo "lambda = 0.6"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset oxford_pet \
    --prompt-query 'Which of these pets is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/oxford_pet \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-pet \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.6, 0.36, 0.216]' \
    --image-token-ratio 1

echo "lambda = 0.5"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset oxford_pet \
    --prompt-query 'Which of these pets is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/oxford_pet \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-pet \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.5, 0.25, 0.125]' \
    --image-token-ratio 1

echo "lambda = 0.4"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset oxford_pet \
    --prompt-query 'Which of these pets is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/oxford_pet \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-pet \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.4, 0.16, 0.064]' \
    --image-token-ratio 1

echo "lambda = 0.3"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset oxford_pet \
    --prompt-query 'Which of these pets is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/oxford_pet \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-pet \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.3, 0.09, 0.027]' \
    --image-token-ratio 1

echo "lambda = 0.2"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset oxford_pet \
    --prompt-query 'Which of these pets is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/oxford_pet \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-pet \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.2, 0.04, 0.008]' \
    --image-token-ratio 1

echo " **************************** car **************************** "

echo "lambda = 0.6"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset stanford_cars \
    --prompt-query 'Which of these cars is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/stanford_cars \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-car \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.6, 0.36, 0.216]' \
    --image-token-ratio 1

echo "lambda = 0.5"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset stanford_cars \
    --prompt-query 'Which of these cars is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/stanford_cars \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-car \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.5, 0.25, 0.125]' \
    --image-token-ratio 1

echo "lambda = 0.4"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset stanford_cars \
    --prompt-query 'Which of these cars is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/stanford_cars \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-car \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.4, 0.16, 0.064]' \
    --image-token-ratio 1

echo "lambda = 0.3"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset stanford_cars \
    --prompt-query 'Which of these cars is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/stanford_cars \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-car \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.3, 0.09, 0.027]' \
    --image-token-ratio 1

echo "lambda = 0.2"

python -m qwen.eval.model_vqa_foci \
    --model-path /data/wangzishuo/mllm/Qwen2.5-VL-7B-Instruct \
    --dataset stanford_cars \
    --prompt-query 'Which of these cars is shown in the image?' \
    --image-folder /data/wangzishuo/datasets/stanford_cars \
    --results-output-folder ./playground/data/eval/foci/answers/qwen2.5-vl-7b-wzs-car \
    --temperature 0 \
    --layer-list '[7,14,21]' \
    --target_layer_list '[-1,0,1]' \
    --image-token-ratio-list '[0.2, 0.04, 0.008]' \
    --image-token-ratio 1