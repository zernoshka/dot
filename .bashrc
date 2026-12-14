#!/usr/bin/env bash
# .bashrc - sourced by interactive non-login Bash shells
#
# Inherits the parent environment; no need to source .profile.

# Interactive configuration
[[ $- == *i* ]] || return

[[ -r "${XDG_CONFIG_HOME:-$HOME/.config}/bash/starship.bash" ]] &&
    source "${XDG_CONFIG_HOME:-$HOME/.config}/bash/starship.bash"
