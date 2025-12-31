#!/usr/bin/env bash
set -e

echo "📦 Creating course environment..."

source $HOME/miniforge3/bin/activate

if conda env list | grep ds-course; then
  echo "Environment exists. Skipping."
else
  mamba env create -f env/environment.yml
fi

conda activate ds
python -m ipykernel install --user --name ds --display-name "DS Course"

echo "✅ Environment ready"
