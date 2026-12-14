#!/usr/bin/env bash
set -euo pipefail

BREW_ZSH="/bin/zsh"

if [[ -x "$BREW_ZSH" ]]; then
    if ! grep -qxF "$BREW_ZSH" /etc/shells; then
        echo "$BREW_ZSH" | sudo tee -a /etc/shells
    fi

    if [[ "$SHELL" != "$BREW_ZSH" ]]; then
        chsh -s "$BREW_ZSH"
    fi
fi
