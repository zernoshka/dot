#!/usr/bin/env bash
# .bashrc - sourced by interactive non-login Bash shells
#
# Inherits the parent environment; no need to source .profile.

# Interactive configuration
[[ $- == *i* ]] || return

# History
HISTFILE="${XDG_STATE_HOME:-$HOME/.local/state}/bash/history"
HISTSIZE=10000
HISTFILESIZE=10000
HISTCONTROL=ignoreboth:erasedups
# Ignore repetitive commands
HISTIGNORE='ls:ll:la:l:pwd:clear:cls:reset:exit:logout:history:which *:type *'
mkdir -p "${HISTFILE%/*}"

# Append history instead of overwriting it
shopt -s histappend

# Preserve multiline commands
shopt -s cmdhist
shopt -s lithist

# Shared configuration
for file in \
    "$XDG_CONFIG_HOME/shell/aliases.sh" \
    "$XDG_CONFIG_HOME/shell/functions.sh"
do
    [[ -r "$file" ]] && source "$file"
done

# Bash options
shopt -s autocd           # Change directory by typing its name
shopt -s cdspell          # Correct minor directory spelling mistakes
shopt -s dirspell         # Correct directory names during completion
shopt -s checkwinsize     # Update LINES and COLUMNS after commands

[[ -r "${XDG_CONFIG_HOME:-$HOME/.config}/bash/starship.bash" ]] &&
    source "${XDG_CONFIG_HOME:-$HOME/.config}/bash/starship.bash"

# use fzf to search history on ^R or up arrow
# gracefull fallback to default if not available
# History search: Ctrl+K and Up arrow
if command -v fzf >/dev/null 2>&1; then
    source <(fzf --bash --history-size 10000)

    # Ctrl+K and Up arrow invoke FZF history search
    bind -m emacs-standard '"\C-k": "\C-r"'
    bind -m emacs-standard '"\e[A": "\C-r"'
    bind -m emacs-standard '"\eOA": "\C-r"'
else
    # Native Readline fallback
    bind -m emacs-standard '"\C-k": reverse-search-history'
    bind -m emacs-standard '"\e[A": previous-history'
    bind -m emacs-standard '"\eOA": previous-history'
fi

if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init bash)"
fi
