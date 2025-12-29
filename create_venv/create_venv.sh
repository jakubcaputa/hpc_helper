#!/bin/bash -l
#SBATCH --job-name=venv_creation
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --gpus-per-node=1
#SBATCH --cpus-per-task=16
#SBATCH --mem-per-gpu=32G
#SBATCH --time=0:20:00
#SBATCH --account=plgdyplomanci7-gpu-a100
#SBATCH --partition=plgrid-gpu-a100
#SBATCH --output=logs/out_%j.out

PYTHON_CMD=${PYTHON:-python3}

VENV_DIR="$SCRATCH/venvs/spiking_jelly_venv"


ml CUDA/11.8
$PYTHON_CMD -m venv "$VENV_DIR"

#pip install --no-cache torch==2.9.0 torchvision==0.24.0 torchaudio==2.9.0 --index-url https://download.pytorch.org/whl/cu128

source "$VENV_DIR/bin/activate"
echo "Upgrading pip..."
pip install --upgrade pip

echo "Installing requirements from requirements.txt..."
pip install -r requirements.txt