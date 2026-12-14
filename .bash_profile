#!/usr/bin/env bash
# .bash_profile - sourced by Bash login shells
#
# Initialises the environment and loads interactive configuration.

# Shared environment
[[ -r "$HOME/.profile" ]] && source "$HOME/.profile"

# Interactive configuration
if [[ $- == *i* ]]; then
    [[ -r "$HOME/.bashrc" ]] && source "$HOME/.bashrc"
fi
