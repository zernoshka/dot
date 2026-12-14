#!/usr/bin/env bash
set -euo pipefail

# ============================================================
# DEPENDENCIES
# ============================================================

if ! command -v brew &>/dev/null; then

    if [[ -f /etc/debian_version ]]; then
        echo "Installing Homebrew dependencies (Debian/Ubuntu)..."

        sudo apt-get update
        sudo apt-get install -y build-essential procps curl file git
    elif command -v dnf &>/dev/null; then
        echo "Installing Homebrew dependencies (Fedora)..."

        sudo dnf group install -y development-tools
        sudo dnf install -y procps-ng curl file git
    elif command -v pacman &>/dev/null; then
        echo "Installing Homebrew dependencies (Arch)..."

        sudo pacman -Sy --needed --noconfirm base-devel procps-ng curl file git
    else
        echo "Unsupported Linux distribution."
        echo "Install Homebrew dependencies manually."
        exit 1
    fi

    # ========================================================
    # HOMEBREW
    # ========================================================

    echo "Installing Homebrew..."

    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# ============================================================
# HOMEBREW PATH
# ============================================================

if [[ -x /home/linuxbrew/.linuxbrew/bin/brew ]]; then
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

echo "Linux Homebrew setup complete."

# ============================================================
# Set homebrew's zsh as the default shell
# ============================================================


BREW_ZSH="/bin/zsh"

if [[ -x "$BREW_ZSH" ]]; then
    if ! grep -qxF "$BREW_ZSH" /etc/shells; then
        echo "$BREW_ZSH" | sudo tee -a /etc/shells
    fi

    if [[ "$SHELL" != "$BREW_ZSH" ]]; then
        chsh -s "$BREW_ZSH"
    fi
fi
