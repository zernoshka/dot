#!/usr/bin/env bash
set -euo pipefail

case "${1:-}" in
    -h|--help) echo "Usage: $0 [--execute]"; exit 0 ;;
    --execute) EXECUTE=true ;;
    "")        EXECUTE=false ;;
    *)         echo "Unknown option: $1" >&2; exit 1 ;;
esac

DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

source "$DIR/packages/shared.sh"

case "$(uname -s)" in
    Darwin) source "$DIR/packages/darwin.sh" ;;
    Linux)  source "$DIR/packages/linux.sh" ;;
    *) echo "Unsupported OS" >&2; exit 1 ;;
esac

missing=()

install_packages() {
    local -a command=()
    local -a packages=()

    while [[ "$1" != "--" ]]; do
        command+=("$1")
        shift
    done
    shift

    packages=("$@")

    ((${#packages[@]})) || return 0

    if [[ "$EXECUTE" == true ]] && ! command -v "${command[0]}" &>/dev/null; then
        missing+=("${command[0]} (required for ${#packages[@]} packages)")
        return 0
    fi

    for package in "${packages[@]}"; do
        if [[ "$EXECUTE" == true ]]; then
            echo "Installing $package..."
            "${command[@]}" "$package" || missing+=("$package")
        else
            printf '%q ' "${command[@]}" "$package"
            echo
        fi
    done
}

install_packages brew install -- "${brew[@]}"
install_packages brew install --cask -- "${brew_cask[@]}"
install_packages cargo install -- "${cargo[@]}"
install_packages cargo install --git -- "${cargo_git[@]}"
install_packages mas install -- "${mas[@]}"
install_packages flatpak install -y flathub -- "${flatpak[@]}"

if ((${#missing[@]})); then
    echo
    echo "The following packages could not be installed:"
    printf '  - %s\n' "${missing[@]}"
    exit 1
fi
