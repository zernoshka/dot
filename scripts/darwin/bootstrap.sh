#!/usr/bin/env bash

set -euo pipefail

# ============================================================
# XCODE COMMAND LINE TOOLS
# ============================================================

if ! xcode-select -p &>/dev/null; then
    echo "Installing Xcode Command Line Tools..."

    xcode-select --install

    echo "Complete the installation dialog, then run:"
    echo "chezmoi apply"

    exit 1
fi

# ============================================================
# HOMEBREW
# ============================================================

if ! command -v brew &>/dev/null; then
    echo "Installing Homebrew..."

    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# ============================================================
# HOMEBREW PATH
# ============================================================

if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
fi

echo "Darwin Homebrew setup complete."


echo "Configuring macOS..."

# ============================================================
# APPEARANCE & GENERAL
# ============================================================

defaults write NSGlobalDomain AppleInterfaceStyle -string "Dark"
defaults write NSGlobalDomain AppleICUForce24HourTime -bool true
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write NSGlobalDomain AppleActionOnDoubleClick -string "Maximize"
defaults write NSGlobalDomain AppleMiniaturizeOnDoubleClick -bool false

# Reduce transparency throughout macOS
defaults write com.apple.universalaccess reduceTransparency -bool true

# ============================================================
# LANGUAGE & REGION
# ============================================================

defaults write NSGlobalDomain AppleLanguages -array "en-AU"
defaults write NSGlobalDomain AppleLocale -string "en_AU"
defaults write NSGlobalDomain NSPreferredSpellServerLanguage -string "en_AU"
defaults write NSGlobalDomain NSSpellCheckerAutomaticallyIdentifiesLanguages -bool false

# ============================================================
# KEYBOARD
# ============================================================

# Vim-friendly key repeat
# Delay before repeating begins (lower = faster)
defaults write NSGlobalDomain InitialKeyRepeat -int 15

# Repeat speed (lower = faster)
defaults write NSGlobalDomain KeyRepeat -int 2

# Disable macOS accent popup when holding keys
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false

# Disable automatic text modifications
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
defaults write NSGlobalDomain NSAutomaticInlinePredictionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
defaults write NSGlobalDomain WebAutomaticSpellingCorrectionEnabled -bool false

# ============================================================
# FINDER
# ============================================================

defaults write com.apple.finder AppleShowAllExtensions -bool true
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"
defaults write com.apple.finder FXRemoveOldTrashItems -int 1
defaults write com.apple.finder FXEnableExtensionChangeWarning -int 0
defaults write com.apple.finder _FXSortFoldersFirst -int 1

# Show hidden files
defaults write com.apple.finder AppleShowAllFiles -bool true

# Show path bar
defaults write com.apple.finder ShowPathbar -bool true

# Show status bar
defaults write com.apple.finder ShowStatusBar -bool true

# Search current folder by default
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"

# Don't show files on Desktop
defaults write com.apple.finder "CreateDesktop" -bool "false"

# ============================================================
# TRACKPAD
# ============================================================

# Force click
defaults write NSGlobalDomain com.apple.trackpad.forceClick -bool true

# Tap to click
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1

# Three-finger drag
defaults write com.apple.AppleMultitouchTrackpad TrackpadThreeFingerDrag -bool true
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadThreeFingerDrag -bool true

# Disable shake for cursor magnification
defaults write NSGlobalDomain CGDisableCursorLocationMagnification -bool true

# Two-finger tap/click for right-click
defaults write com.apple.AppleMultitouchTrackpad TrackpadRightClick -bool true
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadRightClick -bool true

# ============================================================
# DOCK
# ============================================================

defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock showDesktopGestureEnabled -bool false
# defaults write com.apple.dock showLaunchpadGestureEnabled -bool false
# defaults write com.apple.dock showMissionControlGestureEnabled -bool false

# Don't automatically rearrange Spaces
defaults write com.apple.dock mru-spaces -bool false

# ============================================================
# WINDOW MANAGEMENT
# ============================================================

# Disable automatic window tiling
defaults write NSGlobalDomain AppleWindowTabbingMode -string "manual"

# ============================================================
# SCREENSHOTS
# ============================================================

mkdir -p "$HOME/Downloads" && defaults write com.apple.screencapture location "$HOME/Downloads"
defaults write com.apple.screencapture type -string "png"
defaults write com.apple.screencapture disable-shadow -bool true
defaults write com.apple.screencapture show-thumbnail -bool false

# ============================================================
# TextEdit.app
# ============================================================

# force TextEdit settings (plain text + wrap)
defaults write com.apple.TextEdit RichText -bool false
defaults write com.apple.TextEdit PlainTextEncoding -int 4
defaults write com.apple.TextEdit PlainTextEncodingForWrite -int 4
defaults write com.apple.TextEdit WrapToWindow -bool true

# ============================================================
# RELOAD SETTINGS
# ============================================================

killall Finder 2>/dev/null || true
killall Dock 2>/dev/null || true
killall SystemUIServer 2>/dev/null || true

echo "macOS configuration complete."
echo "Some settings may require logout or restart."


python3 <<'PY'
import plistlib
import subprocess

remove_labels = {
    "Launchpad",
    "Maps",
    "Photos",
    "FaceTime",
    "Contacts",
    "Freeform",
    "TV",
    "Music",
    "Keynote",
    "Numbers",
    "Pages",
    "App Store",
}

domain = "com.apple.dock"

result = subprocess.run(
    ["defaults", "export", domain, "-"],
    check=True,
    capture_output=True,
)

dock = plistlib.loads(result.stdout)

apps = dock.get("persistent-apps", [])

filtered = [
    app for app in apps
    if app.get("tile-data", {}).get("file-label") not in remove_labels
]

if len(filtered) != len(apps):
    dock["persistent-apps"] = filtered

    subprocess.run(
        ["defaults", "import", domain, "-"],
        input=plistlib.dumps(dock),
        check=True,
    )

    subprocess.run(["killall", "Dock"], check=False)

print("Dock configuration updated.")
PY


BREW_ZSH="/opt/homebrew/bin/zsh"

if [[ -x "$BREW_ZSH" ]]; then
    if ! grep -qxF "$BREW_ZSH" /etc/shells; then
        echo "$BREW_ZSH" | sudo tee -a /etc/shells
    fi

    if [[ "$SHELL" != "$BREW_ZSH" ]]; then
        chsh -s "$BREW_ZSH"
        sudo dscl . -change /Users/$USER UserShell /bin/zsh /opt/homebrew/bin/zsh
    fi
fi
