# ~/.zshenv
# keep zsh config in its own directory
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"

ZDOTDIR="$HOME/.config/zsh"
typeset -U path PATH

# Shared environment
[[ -f "$HOME/.profile" ]] && emulate sh -c 'source "$HOME/.profile"'
