#!/usr/bin/env bash
# creates a Brewfile from reference and optionally installs packages
set -euo pipefail
brewfile="${HOMEBREW_BUNDLE_FILE:-${XDG_CONFIG_HOME:-$HOME/.config}/homebrew/Brewfile}"
example="${brewfile}.example"
mkdir -p "$(dirname "$brewfile")"

if [[ ! -f "$brewfile" ]]; then
    cp "$example" "$brewfile"

    echo "Created Brewfile from example."
    echo "Select the packages you want to install."
fi

"${EDITOR:-nvim}" "$brewfile"

echo
read -r -p "Install selected packages? [y/N] " answer

if [[ "$answer" =~ ^[Yy]$ ]]; then
    brew bundle install --file="$brewfile"
else
    echo "Installation cancelled."
fi
