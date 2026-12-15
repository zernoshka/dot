#!/usr/bin/env bash
set -euo pipefail

# @describe Personal machine setup and maintenance CLI

# @cmd Initialize the entire machine
init() {
    bootstrap::all
    packages::install
    generate::all
}

# @cmd Bootstrap commands
bootstrap() {
    :
}

# @cmd Run all bootstrap scripts
bootstrap::all() {
    bash ./bootstrap.sh
}

# @cmd Install Homebrew on macOS
bootstrap::darwin-brew() {
    bash ./bootstrap/darwin-brew.sh
}

# @cmd Configure macOS
bootstrap::darwin-config() {
    bash ./bootstrap/darwin-config.sh
}

# @cmd Configure macOS Dock
bootstrap::darwin-dock() {
    bash ./bootstrap/darwin-dock.sh
}

# @cmd Configure Touch ID for sudo
bootstrap::darwin-pam-touchid() {
    bash ./bootstrap/darwin-pam-touchid.sh
}

# @cmd Install Homebrew on Linux
bootstrap::linux-brew() {
    bash ./bootstrap/linux-brew.sh
}

# @cmd Package management commands
packages() {
    :
}

# @cmd Install packages
packages::install() {
    bash ./packages/install.sh
}

# @cmd Upgrade packages
packages::upgrade() {
    bash ./packages/upgrade.sh
}

# @cmd Install a DMG package
packages::install-dmg() {
    bash ./packages/install-dmg.sh "$@"
}

# @cmd Configure Alacritty
packages::setup-alacritty() {
    bash ./packages/setup-alacritty.sh
}

# @cmd Configure tmux
packages::setup-tmux() {
    bash ./packages/setup-tmux.sh
}

# @cmd Cleanup commands
cleanup() {
    :
}

# @cmd Run all cleanup scripts
cleanup::all() {
    bash ./cleanup.sh
}

# @cmd Clean Neovim
cleanup::nvim() {
    bash ./cleanup/clean-nvim.sh
}

# @cmd Run shared cleanup
cleanup::shared() {
    bash ./cleanup/shared-cleanup.sh
}

# @cmd Generation commands
generate() {
    :
}

# @cmd Generate all configurations
generate::all() {
    generate::starship
}

# @cmd Generate Starship configuration
generate::starship() {
    bash ./generate/generate-starship.sh
}

eval "$(argc --argc-eval "$0" "$@")"
