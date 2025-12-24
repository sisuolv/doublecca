# Improving Foundation Model Group Robustness with Auxiliary Sentence Embeddings
![doublecca](doublecca.png)

## Datasets
Waterbirds: https://nlp.stanford.edu/data/dro/waterbird_complete95_forest2water2.tar.gz

CelebA: https://www.kaggle.com/datasets/jessicali9530/celeba-dataset

## Prerequisites
- Python 3.6
- PyTorch 1.10.1
- PIL
- diffuser
- scikit-learn
- clip
- transformers

## Quick Start
### 1. Basic Zero-Shot Evaluation

python main.py --dataset waterbirds --load_base_model clip_RN50

### 2. With Debiasing

python main.py --dataset waterbirds --load_base_model clip_RN50 --debias --lam 1000

### 3. With DoubleCCA Fusion

python main.py --dataset celebA --load_base_model clip_ViTL14 --cca --llm_name gte-base --beta 0.5

### 4. Debiasing + DoubleCCA (Recommended)

python main.py --dataset waterbirds --load_base_model clip_ViTL14 --debias --cca --lam 1000 --llm_name gte-base --beta 0.5

## Usage

| Argument            | Description                          |    Default | Options / Notes                              |
| ------------------- | ------------------------------------ | ---------: | -------------------------------------------- |
| `--dataset`         | dataset name                         |          - | `waterbirds`, `celebA`, `cmnist`, ...        |
| `--load_base_model` | CLIP backbone                        |          - | `clip_RN50`, `clip_ViTL14`, ...              |
| `--debias`          | enable debias module                 |    `False` | flag                                         |
| `--cca`             | enable DoubleCCA                     |    `False` | flag                                         |
| `--llm_name`        | auxiliary sentence embedding model   | `gte-base` | e.g., `L12-v2`, `t5-base`, `bge-base`, `hit` |
| `--lam`             | debias strength                      |     `1000` | float                                        |
| `--beta`            | fusion weight / merge coefficient    |      `0.5` | `[0.0, 1.0]`                                 |
| `--eps`             | auxiliary embedding weight (if used) |      `0.5` | `[0.0, 1.0]`                                 |

