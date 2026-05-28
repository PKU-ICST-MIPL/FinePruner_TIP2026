<!-- PROJECT LOGO -->

<p align="center">
  <h1 align="center">FinePruner: Unbiased Attention-Head-Level Fine-grained Token Reduction for Efficient Inference of Large Vision-Language Models</h1>
  <p align="center">
    <a href="https://wangzishuo029.github.io"><strong>Zishuo Wang</strong></a>
    ·
    <a href="http://mipl.pku.edu.cn/news/news.php?id=EGzhengxiangtian"><strong>Xiangtian Zheng</strong></a>
    ·
    <a href="http://mipl.pku.edu.cn/yuxinpeng/"><strong>Yuxin Peng</strong></a>
  </p>
  <h2 align="center">IEEE TIP 2026</h2>
  <h3 align="center"><a href="http://mipl.pku.edu.cn/download_paper.php?fileId=202609">Paper</a></h3>
<div align="center"></div>


## 📖 **Introduction**
This is the official PyTorch implementation of **FinePruner** (IEEE TIP 2026). 

<div align="center">
<img src="figures/pipeline.pdf" alt="Method" width="940"/>
</div>

## 💾 Installation

Clone this repository and move to the project working directory.

```shell
git clone https://github.com/PKU-ICST-MIPL/FinePruner_TIP2026.git
cd FinePruner_TIP2026
```
Create a working environment. FinePruner supports LLaVA-1.5 and Qwen2.5-VL. We create separate Anaconda environments for each of these models.

For LLaVA-1.5:

```shell
conda create -n finepruner-llava python=3.10 -y
conda activate finepruner-llava

pip install --upgrade pip
pip install -e .
```
For Qwen2.5-VL:

```shell
conda create -n finepruner-qwen python=3.10 -y
conda activate finepruner-qwen

pip install --upgrade pip
pip install -e .

# Additional steps for Qwen2.5-VL
pip install transformers==4.51.3 accelerate==1.8.1
pip install qwen-vl-utils[decord]
```

Try the following step to install FlashAttention (which never works):

```shell
pip install flash-attn --no-build-isolation
```

Download a built wheel compatible with your python, torch, and cuda from [FlashAttention Releases](https://github.com/Dao-AILab/flash-attention/releases), and install it using the following command:

```shell
pip install flash_attn-2.7.4.post1+cu12torch2.7cxx11abiFALSE-cp310-cp310-linux_x86_64.whl --no-build-isolation
```

## 📦 Datasets Preparation

Our FinePruner is evaluated across 5 FGVC datasets ([CUB-200-2011](https://www.kaggle.com/datasets/wenewone/cub2002011), [Stanford Cars](https://www.kaggle.com/datasets/cyizhuo/stanford-cars-by-classes-folder), [FGVC-Aircraft](https://www.robots.ox.ac.uk/~vgg/data/fgvc-aircraft/), [Oxford-Flower](https://www.robots.ox.ac.uk/~vgg/data/flowers/102/), and [Oxford-Pet](https://www.robots.ox.ac.uk/~vgg/data/pets/)) and 6 VQA datasets (MME, GQA, MMBench, POPE, Science QA, and TextVQA).

The download links of the FGVC datasets are provided. We follow [FOCI](https://github.com/gregor-ge/FOCI-Benchmark) to construct questions saved in json files. We have already prepared the json files in our repository, so you don't have to download the original datasets yourself. To download the VQA datasets, please refer to LLaVA/docs/Evaluation.md at main · haotian-liu/LLaVA](https://github.com/haotian-liu/LLaVA/blob/main/docs/Evaluation.md).

After downloading, unzip and organize the directory like the following and we are ready to go:
```
FinePruner_TIP2026/
├─ data/
│  ├─ fgvc_aircraft-ViT-L-14-laion2b_s32b_b82k-4.json
│  ├─ stanford_cars-ViT-L-14-laion2b_s32b_b82k-4.json
│  ├─ bird-200-ViT-L-14-laion2b_s32b_b82k-4.json
│  ├─ flowers102-ViT-L-14-laion2b_s32b_b82k-4.json
│  ├─ oxford_pet-ViT-L-14-laion2b_s32b_b82k-4.json
└─ playground/
   └─ data/
      └─ eval/
         ├─ gqa/
         ├─ mmbench/
         ├─ MME/
         ├─ pope/
         └─ textvqa/
```


## 📋 Evaluation

#### Evaluation on LLaVA-1.5-7B 
We have prepared evaluation scripts for 4 VQA benchmarks at different retention rate as follows:

```shell
bash scripts/llava1_5/mme.sh

bash scripts/llava1_5/gqa.sh

bash scripts/llava1_5/mmbench.sh

bash scripts/llava1_5/mmbench_cn.sh
```

#### Evaluation on Qwen2.5-VL-7B

We have prepared evaluation scripts for FGVC benchmarks and VQA benchmarks at different retention rate as follows:

```shell
bash scripts/qwen2_5_vl/fgvc.sh  # including birds, aircraft, cars, flowers, and pets

bash scripts/qwen2_5_vl/mme.sh

bash scripts/qwen2_5_vl/gqa.sh

bash scripts/qwen2_5_vl/pope.sh

bash scripts/qwen2_5_vl/sqa.sh

bash scripts/qwen2_5_vl/textvqa
```

## 🚩 Acknowledgments
Our code is mainly built upon [VScan]([SelfEvolvingAgent/VScan at main · Tencent/SelfEvolvingAgent](https://github.com/Tencent/SelfEvolvingAgent/tree/main/VScan)) for the support of Qwen models. We sincerely thank their great efforts.
