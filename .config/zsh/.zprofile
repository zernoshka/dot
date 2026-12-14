#!/usr/bin/env zsh
# .zprofile - sourced by Zsh login shells
#
# Loads the shared environment.

[[ -r "$HOME/.profile" ]] && emulate sh -c '. "$HOME/.profile"'
