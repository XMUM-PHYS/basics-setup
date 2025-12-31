#!/usr/bin/env bash
set -e

echo "🚀 Data Science Course – Full Setup"

bash scripts/setup_system_tools.sh
bash scripts/setup_git.sh
bash scripts/setup_mamba.sh
bash scripts/create_env.sh
bash scripts/setup_jupyter.sh

echo "✅ Setup complete!"
