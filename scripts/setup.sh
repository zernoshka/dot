#!/usr/bin/env bash
set -euo pipefail
shopt -s nullglob

# @describe Personal machine setup and maintenance CLI
export OS="$(uname -s | tr '[:upper:]' '[:lower:]')"
export KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Mark scripts as user executable
mkdir -p $HOME/scripts
find "$HOME/scripts" -maxdepth 7 -type f -name '*.sh' ! -perm -u+x -exec chmod u+x {} +

# Mark binaries as user executable
mkdir -p $HOME/local/bin
find "$HOME/.local/bin" -maxdepth 1 -type f ! -perm -u+x -exec chmod u+x {} +

for script in $KIT_DIR/setup/"${OS}"-*.sh; do
    bash "$script" "$@"
done

ensure_paths=(
    "$GIT_WORKSPACE"
    "$XDG_CACHE_HOME"
    "$XDG_DATA_HOME"
    "$XDG_STATE_HOME"
    "${XDG_STATE_HOME:-$HOME/.local/state}/bash"
    "${XDG_STATE_HOME:-$HOME/.local/state}/zsh"
)

for dir in "${ensure_paths[@]}"; do
    [[ -n "$dir" ]] && mkdir -p "$dir"
done

if ! command -v just >/dev/null 2>&1; then
    brew install just
fi
