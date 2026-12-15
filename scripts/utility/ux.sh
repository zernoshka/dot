#!/usr/bin/env bash
set -euo pipefail

# Mark scripts as user executable
mkdir -p $HOME/scripts
find "$HOME/scripts" -maxdepth 7 -type f -name '*.sh' ! -perm -u+x -exec chmod u+x {} +

# Mark binaries as user executable
mkdir -p $HOME/local/bin
find "$HOME/.local/bin" -maxdepth 1 -type f ! -perm -u+x -exec chmod u+x {} +
