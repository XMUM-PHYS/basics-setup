#!/usr/bin/env bash
set -e

echo "🔧 Setting up Git..."

if ! command -v git &> /dev/null; then
  if [[ "$OSTYPE" == "darwin"* ]]; then
    xcode-select --install || true
  else
    sudo apt update && sudo apt install -y git
  fi
fi

git config --global init.defaultBranch main
git config --global pull.rebase false

echo "Git version: $(git --version)"

if ! command -v gh &> /dev/null; then
  echo "Installing GitHub CLI..."
  if [[ "$OSTYPE" == "darwin"* ]]; then
    brew install gh || echo "⚠️ Install Homebrew first"
  else
    sudo apt install -y gh
  fi
fi

echo "✅ Git setup done"
