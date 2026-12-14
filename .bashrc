#!/usr/bin/env bash
# .bashrc - sourced by interactive non-login Bash shells
#
# Inherits the parent environment; no need to source .profile.

# Interactive configuration
[[ $- == *i* ]] || return

[[ -r "${XDG_CONFIG_HOME:-$HOME/.config}/bash/starship.bash" ]] &&
    source "${XDG_CONFIG_HOME:-$HOME/.config}/bash/starship.bash"

# Shared functions
[[ -r "$HOME/.config/shell/functions.sh" ]] &&
    source "$HOME/.config/shell/funtions.sh"

# Shared aliases
[[ -r "$HOME/.config/shell/aliases.sh" ]] &&
    source "$HOME/.config/shell/aliases.sh"

# User can prepend a space before a command to censor it from history
HISTCONTROL=ignoreboth:erasedups
