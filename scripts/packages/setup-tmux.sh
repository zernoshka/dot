#!/usr/bin/env bash
set -euo pipefail

XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"

# Will install tmux if it isn't already
brew install tmux

TPM_DIR="$XDG_CONFIG_HOME/tmux/plugins/tpm"
if [[ ! -d "$TPM_DIR" ]]; then
  mkdir -p "$(dirname "$TPM_DIR")"
  git clone https://github.com/tmux-plugins/tpm.git "$TPM_DIR"
fi

tmux start-server
tmux source "$XDG_CONFIG_HOME/tmux/tmux.conf"
