#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PKG_DIR="$SCRIPT_DIR/../packages"

OS="$(uname)"

echo "🧰 Installing system-wide development tools..."

# -------------------------
# macOS (Homebrew)
# -------------------------
if [[ "$OS" == "Darwin" ]]; then
  echo "🍎 Detected macOS"

  # Xcode CLI
  if ! xcode-select -p &>/dev/null; then
    echo "Installing Xcode Command Line Tools..."
    xcode-select --install || true
  fi

  # Homebrew
  if ! command -v brew &>/dev/null; then
    echo "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi

  brew update

  PKG_FILE="$PKG_DIR/macos.txt"

  if [[ ! -f "$PKG_FILE" ]]; then
    echo "❌ Package list not found: $PKG_FILE"
    exit 1
  fi

  echo "📦 Installing packages from macos.txt"
  grep -vE '^\s*$|^\s*#' "$PKG_FILE" | xargs brew install

  echo "✅ macOS system tools installed"
fi

# -------------------------
# Linux (Debian / Ubuntu)
# -------------------------
if [[ "$OS" == "Linux" ]]; then
  echo "🐧 Detected Linux"

  if ! command -v apt &>/dev/null; then
    echo "❌ This script supports Debian/Ubuntu only"
    exit 1
  fi

  sudo apt update

  PKG_FILE="$PKG_DIR/debian.txt"

  if [[ ! -f "$PKG_FILE" ]]; then
    echo "❌ Package list not found: $PKG_FILE"
    exit 1
  fi

  echo "📦 Installing packages from debian.txt"
  grep -vE '^\s*$|^\s*#' "$PKG_FILE" | xargs sudo apt install -y

  echo "✅ Linux system tools installed"
fi

echo "🎉 System setup complete"
