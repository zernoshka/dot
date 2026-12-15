#!/usr/bin/env bash
# clean nvim
set -o pipefail

echo "Cleaning Neovim config and plugin directories"
rm -rf ~/.config/nvim && echo "Purged config"
rm -rf ~/.local/share/nvim/lazy && echo "Purged lazy packages"
rm -rf ~/.local/share/nvim/mazon && echo "Purged mason packages"
