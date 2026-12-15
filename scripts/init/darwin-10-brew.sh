#!/usr/bin/env bash
set -euo pipefail

# ============================================================
# XCODE COMMAND LINE TOOLS
# ============================================================

if ! xcode-select -p &>/dev/null; then
    echo "Installing Xcode Command Line Tools..."

    xcode-select --install

    echo "Complete the installation dialog, then run:"
    echo "chezmoi apply"

    exit 1
fi

# ============================================================
# HOMEBREW
# ============================================================

if ! command -v brew &>/dev/null; then
    echo "Installing Homebrew..."

    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# ============================================================
# HOMEBREW PATH
# ============================================================

if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
fi

echo "Darwin Homebrew setup complete."
