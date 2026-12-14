# ~/.profile is a shell-agnostic environment variables file that can be sourced by any shell

# Make sure XDG Base Directory is defined
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"

export VISUAL="${VISUAL:-nvim}"
export EDITOR="${EDITOR:-$VISUAL}"
export GIT_EDITOR="${GIT_EDITOR:-$VISUAL}"

export LANG="${LANG:-en_AU.UTF-8}"
export COLORTERM="${COLORTERM:-truecolor}"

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
  case ":$PATH:" in
    *":$1:"*) ;;
    *) PATH="$PATH:$1" ;;
  esac
}

# User binaries
path_append "$HOME/.local/bin"
path_append "$HOME/bin"
path_append "$CARGO_HOME/bin"
path_append "$HOME/.bun"
path_append "$HOME/.atuin/bin"
path_append "$XDG_CONFIG_HOME/git/bin"
path_append "$XDG_DATA_HOME/uv/tools"
path_append "$GOPATH/bin"
path_append "$XDG_DATA_HOME/npm/bin"
path_append "$XDG_DATA_HOME/bob/nvim-bin"

# System binaries
path_append "/usr/local/go/bin"
path_append "/snap/bin"
path_append "/usr/bin"
path_append "/usr/local/bin"
path_append "/bin"
path_append "/usr/sbin"
path_append "/sbin"

# Cargo environment
if [ -f "$CARGO_HOME/env" ]; then
  . "$CARGO_HOME/env"
fi

export PATH
