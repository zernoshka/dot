#!/usr/bin/env bash
# upgrade - run system and software update scripts

set -o pipefail

nvim-purge() {
  echo "Purging Neovim config and plugin directories"
  rm -rf ~/.config/nvim && echo "Purged config"
  rm -rf ~/.local/share/nvim/lazy && echo "Purged lazy packages"
  rm -rf ~/.local/share/nvim/mazon && echo "Purged mason packages"
}

nvim-purge
