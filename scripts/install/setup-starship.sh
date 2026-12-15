#!/usr/bin/env bash
# generates starship eval for both bash and zsh
set -euo pipefail

config="${XDG_CONFIG_HOME:-$HOME/.config}"

generate() {
    local shell="$1"
    local dir="$config/$shell"
    local output="$dir/starship.$shell"
    local tmp

    mkdir -p "$dir"

    if ! command -v starship >/dev/null 2>&1; then
        rm -f "$output"
        return
    fi

    tmp=$(mktemp "$dir/.starship.XXXXXX")
    starship init "$shell" --print-full-init > "$tmp"
    mv "$tmp" "$output"
}

generate bash
generate zsh
