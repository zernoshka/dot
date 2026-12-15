# ~/.profile is a shell-agnostic environment variables file that can be sourced by any shell

export OS="$(uname -s | tr '[:upper:]' '[:lower:]')"
export CODE_DIR="${HOME}/Code"
export GIT_WORKSPACE="${CODE_DIR}/gh/zernoshka"

# Make sure XDG Base Directory is defined
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"

# Homebrew
if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -x /usr/local/bin/brew ]; then
    eval "$(/usr/local/bin/brew shellenv)"
elif [ -x /home/linuxbrew/.linuxbrew/bin/brew ]; then
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
elif command -v brew >/dev/null 2>&1; then
    eval "$(brew shellenv)"
fi
export HOMEBREW_BUNDLE_FILE="${XDG_CONFIG_HOME}/homebrew/Brewfile"
export HOMEBREW_NO_ANALYTICS=1

export VISUAL="${VISUAL:-nvim}"
export EDITOR="${EDITOR:-$VISUAL}"
export GIT_EDITOR="${GIT_EDITOR:-$VISUAL}"

export LANG="${LANG:-en_AU.UTF-8}"
export COLORTERM="${COLORTERM:-truecolor}"

# Pagers
export LESS="${LESS:--FRX}"
mkdir -p "$XDG_STATE_HOME/less" && export LESSHISTFILE="${XDG_STATE_HOME}/less/history"
export MANPAGER="${MANPAGER:-less}"

# Makes GTK apps dark-mode by default
export GTK_THEME="${GTK_THEME:-Adwaita:dark}"

# Force some applications to use XDG spec
export RUSTUP_HOME="${XDG_DATA_HOME}/rustup"
export CARGO_HOME="${XDG_DATA_HOME}/cargo"
export GOPATH="${XDG_DATA_HOME}/go"
export WINEPREFIX="${XDG_DATA_HOME}/wine"
export SQLITE_HISTORY="${XDG_DATA_HOME}/sqlite_history"
export W3M_DIR="${XDG_DATA_HOME}/w3m"
export NVM_DIR="${XDG_DATA_HOME}/nvm"
export NODE_REPL_HISTORY="${XDG_DATA_HOME}/node_repl_history"
export VSCODE_EXTENSIONS="${XDG_DATA_HOME}/code-oss/extensions"
export BOB_CONFIG="${XDG_CONFIG_HOME}/bob/config.toml"

# Config location overrides
export DOCKER_CONFIG="${XDG_CONFIG_HOME}/docker"
export NPM_CONFIG_USERCONFIG="${XDG_CONFIG_HOME}/npm/npmrc"

# PATH
# Helpers to deduplicate PATH entries, especially if ~/.profile is sourced multiple times.
path_append() {
    [ -n "$1" ] || return

    case ":${PATH:-}:" in
        *":$1:"*) ;;
        *)
            PATH="${PATH:+$PATH:}$1"
            ;;
    esac
}

# User binaries
path_append "$HOME/scripts"
path_append "$HOME/.local/bin"
path_append "$HOME/bin"
path_append "$CARGO_HOME/bin"
# path_append "$HOME/.bun"
# path_append "$HOME/.atuin/bin"
# path_append "$GOPATH/bin"
# path_append "$XDG_DATA_HOME/npm/bin"
path_append "$XDG_CONFIG_HOME/git/bin"
# path_append "$XDG_DATA_HOME/uv/tools"
path_append "$XDG_DATA_HOME/bob/nvim-bin"

# System binaries
path_append "/snap/bin"

# Homebrew formula binaries
if [ -n "${HOMEBREW_PREFIX:-}" ]; then
    path_append "$HOMEBREW_PREFIX/opt/rustup/bin"
    # path_append "$HOMEBREW_PREFIX/opt/clamav/bin"
    # path_append "$HOMEBREW_PREFIX/opt/omnisharp/bin"
    # path_append "$HOMEBREW_PREFIX/opt/postgresql@17/bin"
    # path_append "$HOMEBREW_PREFIX/opt/mysql-client/bin"
fi

export PATH
