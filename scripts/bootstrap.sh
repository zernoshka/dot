#!/usr/bin/env bash
set -euo pipefail

# Make our other scripts user executable
find "$HOME/scripts" -maxdepth 1 -type f ! -perm -u+x -exec chmod u+x {} +

case "$(uname -s)" in
    Darwin)
        scripts=(bootstrap/darwin-*.sh bootstrap/shared.sh)
        ZSH="/opt/homebrew/bin/zsh"
        ;;
    Linux)
        scripts=(bootstrap/linux-*.sh bootstrap/shared.sh)
        ZSH="/bin/zsh"
        ;;
    *)
        echo "Unsupported OS" >&2
        exit 1
        ;;
esac

for script in "${scripts[@]}"; do
    bash "$script"
done

# Set Zsh as the user's default terminal
if [[ -x "$ZSH" ]]; then
    if ! grep -qxF "$ZSH" /etc/shells; then
        echo "$ZSH" | sudo tee -a /etc/shells
    fi

    if [[ "$SHELL" != "$ZSH" ]]; then
        chsh -s "$ZSH"

        if [[ "$(uname -s)" == Darwin ]]; then
            sudo dscl . -change "/Users/$USER" UserShell /bin/zsh "$ZSH"
        fi
    fi
fi
