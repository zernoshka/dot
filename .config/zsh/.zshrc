# .zshrc
#
# .zshrc is executed for interactive shells

# History
HISTFILE="${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history"
HISTSIZE=10000
SAVEHIST=10000

mkdir -p "${HISTFILE:h}"

setopt APPEND_HISTORY
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY
setopt EXTENDED_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS

# Filter commands from history
_zsh_history_filter() {
    local line="${1%%$'\n'}"

    local -a patterns=(
        '^(yt-dlp|yd-dlp)( |$)'
        '^(bw|pass|dicephrase)( |$)'
        '^(op|secret-tool) (read|item get)( |$)'
        '^(aws|gcloud|az) configure( |$)'
        '^(aws|gcloud|az) .*password'
        '^(security find-generic-password)'
        '^(export|unset) .*(_TOKEN|_KEY|_SECRET|_PASSWORD|_CREDENTIALS)='
        '^gh auth (login|refresh|setup-git)'
        '^gh secret (set|delete)'
        '^gh variable set'
        '^aws configure'
        '^aws .*--password'
        '^aws .*--secret-access-key'
        '^aws .*--session-token'
        '^aws .*--client-secret'
        '^aws .*put-parameter.*--value'
        '^aws .*put-secret-value'
        '^ssh-keygen.*-N'
        '^sshpass '
        '^curl .*Authorization:'
        '^curl .*--user'
        '^curl .*--header.*[Tt]oken'
        '^(mysql|psql|mongosh).*password'
        '^(export|env) .*DATABASE_URL='
    )

    for pattern in "${patterns[@]}"; do
        [[ "$line" =~ $pattern ]] && return 1
    done

    return 0
}

autoload -Uz add-zsh-hook
add-zsh-hook zshaddhistory _zsh_history_filter

[ -f $XDG_CONFIG_HOME/shell/aliases.sh ] && . $XDG_CONFIG_HOME/shell/aliases.sh
[ -f $XDG_CONFIG_HOME/shell/functions.sh ] && . $XDG_CONFIG_HOME/shell/functions.sh
[ -f $XDG_CONFIG_HOME/zsh/.zfunctions ] && . $XDG_CONFIG_HOME/zsh/.zfunctions
[ -f $XDG_CONFIG_HOME/zsh/.zaliases ] && . $XDG_CONFIG_HOME/zsh/.zaliases


unsetopt BG_NICE		# Do not nice background commands
setopt CORRECT			# command CORRECTION
setopt MENUCOMPLETE

# ZSH Options
# https://zsh.sourceforge.io/Intro/intro_16.html
# General options
setopt NOTIFY             # Report background job status immediately
setopt GLOBDOTS           # Include dotfiles in glob patterns
setopt PUSHD_TO_HOME      # Allow `pushd` without arguments to go home
setopt CDABLE_VARS        # Allow cd to directories named by variables
setopt AUTO_LIST          # Automatically list ambiguous completions
setopt CORRECT            # Suggest corrections for misspelled commands
setopt CORRECT_ALL        # Correct spelling of all arguments
setopt AUTO_CD            # Change directory by typing its name
setopt REC_EXACT          # Recognise exact matches during completion
setopt LONG_LIST_JOBS     # List jobs in long format
setopt AUTO_RESUME        # Resume suspended jobs by typing their name
setopt PUSHD_SILENT       # Suppress directory stack output
setopt AUTO_PUSHD         # Automatically push directories onto stack
setopt PUSHD_MINUS        # Swap meanings of + and - in directory stack
setopt EXTENDED_GLOB      # Enable extended globbing
setopt RC_QUOTES          # Allow '' inside single-quoted strings
setopt MAIL_WARNING       # Warn when mail file has changed

unsetopt BG_NICE          # Don't lower priority of background jobs
unsetopt AUTOPARAMSLASH   # Don't automatically append / to parameter expansions

# zmodload -a lazy loads modules
zmodload -a zsh/stat stat
zmodload -a zsh/zpty zpty
zmodload -a zsh/zprof zprof

# Set terminal title automatically
precmd() { print -Pn "\e]0;%n@%m: %~\a" }

# On slow systems, checking the cached .zcompdump file to see if it must be
# regenerated adds a noticable delay to zsh startup.  This little hack restricts
# it to once a day.  It should be pasted into your own completion file.
#
# The globbing is a little complicated here:
# - '#q' is an explicit glob qualifier that makes globbing work within zsh's [[ ]] construct.
# - 'N' makes the glob pattern evaluate to nothing when it doesn't match (rather than throw a globbing error)
# - '.' matches "regular files"
# - 'mh+24' matches files (or directories or whatever) that are older than 24 hours.
#
# From: https://gist.github.com/ctechols/ca1035271ad134841284
autoload -Uz compinit
if [[ -n ${ZDOTDIR}/.zcompdump(#qN.mh+24) ]]; then
	compinit;
else
	compinit -C;
fi;

# use fzf to search history on ^R or up arrow
# gracefull fallback to default if not available
# History search: Ctrl+R and Up arrow
if (( $+commands[fzf] )); then
    source <(fzf --zsh --history-size 10000)

    bindkey -M emacs '^K' fzf-history-widget
    bindkey -M viins '^K' fzf-history-widget
    bindkey -M vicmd '^K' fzf-history-widget

    bindkey -M emacs '^[[A' fzf-history-widget
    bindkey -M emacs '^[OA' fzf-history-widget
    bindkey -M viins '^[[A' fzf-history-widget
    bindkey -M viins '^[OA' fzf-history-widget
    bindkey -M vicmd '^[[A' fzf-history-widget
    bindkey -M vicmd '^[OA' fzf-history-widget
else
    bindkey -M emacs '^K' history-incremental-search-backward
    bindkey -M viins '^K' history-incremental-search-backward
    bindkey -M vicmd '^K' history-incremental-search-backward

    bindkey -M emacs '^[[A' up-line-or-history
    bindkey -M emacs '^[OA' up-line-or-history
    bindkey -M viins '^[[A' up-line-or-history
    bindkey -M viins '^[OA' up-line-or-history
    bindkey -M vicmd '^[[A' up-line-or-history
    bindkey -M vicmd '^[OA' up-line-or-history
fi
# zsh-autosuggestions
ZSH_AUTOSUGGEST_STRATEGY=(history)

[[ -r "$XDG_CONFIG_HOME/zsh/starship.zsh" ]] &&
    source "$XDG_CONFIG_HOME/zsh/starship.zsh"

if (( $+commands[yazi] )); then
    function y() {
        local tmp cwd
        tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
        command yazi "$@" --cwd-file="$tmp"
        IFS= read -r -d '' cwd < "$tmp"
        [[ "$cwd" != "$PWD" && -d "$cwd" ]] && builtin cd -- "$cwd"
        command rm -f -- "$tmp"
    }
fi

# zoxide
if (( $+commands[zoxide] )); then
    eval "$(zoxide init zsh)"
fi
