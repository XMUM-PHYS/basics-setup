#!/usr/bin/env bash
set -e

echo "🐍 Installing Miniforge (mamba)..."

if command -v mamba &> /dev/null; then
  echo "Mamba already installed"
  exit 0
fi

ARCH=$(uname -m)
OS=$(uname)

if [[ "$OS" == "Darwin" ]]; then
  INSTALLER="Miniforge3-MacOSX-${ARCH}.sh"
else
  INSTALLER="Miniforge3-Linux-${ARCH}.sh"
fi

curl -LO https://github.com/conda-forge/miniforge/releases/latest/download/$INSTALLER
bash $INSTALLER -b -p $HOME/miniforge3

echo 'export PATH="$HOME/miniforge3/bin:$PATH"' >> ~/.bashrc
echo 'export PATH="$HOME/miniforge3/bin:$PATH"' >> ~/.zshrc

source $HOME/miniforge3/bin/activate

conda config --set auto_activate_base false

echo "✅ Miniforge installed"
