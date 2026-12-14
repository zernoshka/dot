# ~/.zshenv
# Keep Zsh configuration in its own directory.

export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"

typeset -U path PATH

# Shared environment
[[ -r "$HOME/.profile" ]] && emulate sh -c '. "$HOME/.profile"'
