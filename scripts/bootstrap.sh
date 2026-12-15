#!/usr/bin/env bash
#
# @category Development
# @help Bootstrap a new machine or development environment.
# @usage bootstrap <machine> [options]
# @arg machine  Target machine name.
# @option --force  Skip confirmation prompts.
# @example bootstrap macbook
# @example bootstrap macbook --force
#
set -euo pipefail

# @help Mark all scripts and binaries as executable.
# @usage
# @example
ux() {
    find "$HOME/scripts" -maxdepth 7 -type f -name '*.sh' ! -perm -u+x -exec chmod u+x {} +
    find "$HOME/.local/bin" -maxdepth 1 -type f ! -perm -u+x -exec chmod u+x {} +
}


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
