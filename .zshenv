#!/usr/bin/env zsh
# .zshenv - sourced by every Zsh shell.
#
# Sets the Zsh configuration directory.

export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"

typeset -U path PATH
