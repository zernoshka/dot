#!/usr/bin/env bash
set -euo pipefail

# We need to have these empty before we fill them
brew=()
brew_cask=()
cargo=()
cargo_git=()
mas=()
flatpak=()

DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

case "${1:-}" in
    -h|--help)
        echo "Usage: $0"
        exit 0
        ;;
    "")
        ;;
    *)
        echo "Unknown option: $1" >&2
        exit 1
        ;;
esac

source "$DIR/packages/shared.sh"

case "$(uname -s)" in
    Darwin) source "$DIR/packages/darwin.sh" ;;
    Linux)  source "$DIR/packages/linux.sh" ;;
    *) echo "Unsupported OS" >&2; exit 1 ;;
esac

# Create temporary installation script
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT

cat > "$tmp" <<'EOF'
#!/usr/bin/env bash

failed=0

run() {
    echo "Installing: $*"
    "$@" || {
        echo "Failed: $*" >&2
        failed=1
    }
}

EOF

# Append installation commands
write_packages() {
    local label="$1"
    shift

    local -a command=()

    while [[ "$1" != "--" ]]; do
        command+=("$1")
        shift
    done
    shift

    (("$#")) || return 0

    {
        printf '\n# %s\n' "$label"

        for package in "$@"; do
            printf 'run'
            printf ' %q' "${command[@]}" "$package"
            echo
        done
    } >> "$tmp"
}

write_packages "Homebrew" brew install -- "${brew[@]}"
write_packages "Homebrew Casks" brew install --cask -- "${brew_cask[@]}"
write_packages "Cargo" cargo install -- "${cargo[@]}"
write_packages "Cargo Git" cargo install --git --force -- "${cargo_git[@]}"
write_packages "Mac App Store" mas install -- "${mas[@]}"
write_packages "Flatpak" flatpak install -y flathub -- "${flatpak[@]}"

cat >> "$tmp" <<'EOF'

echo
if [[ "$failed" -eq 1 ]]; then
    echo "Some packages failed to install." >&2
    exit 1
fi

echo "All packages installed successfully."
EOF

# Open editor
"${VISUAL:-${EDITOR:-vi}}" "$tmp"

# Confirm installation
echo
echo "Review complete."
read -r -p "Install these packages? [y/N] " answer

if [[ ! "$answer" =~ ^[Yy]$ ]]; then
    echo "Installation cancelled."
    exit 0
fi

echo
bash "$tmp"
