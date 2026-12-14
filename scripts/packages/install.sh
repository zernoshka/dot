#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

reference="$DIR/Brewfile.reference"
brewfile="$DIR/Brewfile"

if [[ ! -f "$brewfile" ]]; then
    cp "$reference" "$brewfile"

    echo "Created Brewfile from reference."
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
