#!/bin/bash

###############################################################################
# IDArb Inference
#
# Description:
#   Run inference on the example dataset using a single GPU.
#
# Requirements:
#   - Conda environment: idarb
#   - NVIDIA GPU
#
# Usage:
#   sbatch 1_inference_slurm.sh
###############################################################################

#SBATCH --job-name=IDArb-inference
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --gres=gpu:1,VRAM:24GB
#SBATCH --mem=50G
#SBATCH --time=3:00:00
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=go73keq@tum.de
#SBATCH --output=logs/slurm_%j.out
#SBATCH --exclude=node22


PROJECT_DIR="$SLURM_SUBMIT_DIR"
CONDA_DIR="/home/stud/mexi/storage/user/mexi/miniconda3"      #1. TODO: change to your conda directory

echo "Running on: $(hostname)"
echo "Project dir: $PROJECT_DIR"
date

nvidia-smi

cd "$PROJECT_DIR" || exit 1
echo "Now in: $(pwd)"
ls

source "$CONDA_DIR/bin/activate" idarb

#2. TODO: change example/sss to your own input path and output/sss to your own output path
python main.py \
  --data_dir example/sss \
  --output_dir output/sss \
  --input_type single
