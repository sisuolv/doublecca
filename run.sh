# python main.py --dataset waterbirds --load_base_model clip_ViTL14 --eps 0.5 --beta 0.5 --num_ts 50 --llm_name L12-v2 --dim 8 --lam 100 --cca

# python main.py --dataset waterbirds --load_base_model clip_ViTL14 --eps 0.5 --beta 0.5 --num_ts 50 --llm_name t5-base --dim 8 --debias --lam 100 --cca

# python main.py --dataset waterbirds --load_base_model clip_RN50 --eps 0.5 --beta 0.5 --num_ts 50 --llm_name t5-base --dim 8 --debias --lam 100 --cca

# python main.py --dataset waterbirds --load_base_model clip_RN50 --eps 0.5 --beta 0.8 --num_ts 50 --llm_name L12-v2 --dim 8 --debias --lam 1000 --cca

# python main.py --dataset waterbirds --load_base_model clip_ViTL14 --eps 0.5 --beta 0.5 --num_ts 50 --llm_name L12-v2 --dim 8 --lam 100 --cca

# python main.py --dataset waterbirds --load_base_model clip_RN50 --eps 0.5 --beta 0.8 --num_ts 50 --llm_name L12-v2 --dim 8 --debias --lam 1000 --cca

# python main.py --dataset celebA --load_base_model clip_ViTL14 --cca --eps 1.0 --beta 0.5 --num_ts 10 --llm_name L12-v2 --dim 8 --lam 1000 --debias

python main.py --dataset waterbirds --load_base_model clip_ViTL14  --debias 
