#!/usr/bin/env bash
# Set Zsh as the user's default terminal
if [[ -x "$ZSH" ]]; then
    if ! grep -qxF "$ZSH" /etc/shells; then
        echo "$ZSH" | sudo tee -a /etc/shells
    fi

    if [[ "$SHELL" != "$ZSH" ]]; then
        chsh -s "$ZSH"

        if [[ "$(uname -s)" == Darwin ]]; then
            sudo dscl . -change "/Users/$USER" UserShell /bin/zsh "$ZSH"
        fi
    fi
fi
