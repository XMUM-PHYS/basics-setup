#!/usr/bin/env bash
set -e

source $HOME/miniforge3/bin/activate ds-course

jupyter lab --generate-config || true

CONFIG="$HOME/.jupyter/jupyter_lab_config.py"

echo "c.ServerApp.open_browser = True" >> $CONFIG
echo "c.ServerApp.ip = '127.0.0.1'" >> $CONFIG

echo "✅ Jupyter configured"
