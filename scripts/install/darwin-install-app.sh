#!/usr/bin/env bash
# Installs a DMG to the user applications directory on macOS
set -Eeuo pipefail

DMG_URL="${1:?Usage: install-dmg.sh <dmg-url> <app-name>}"
APP_NAME="${2:?Usage: install-dmg.sh <dmg-url> <app-name>}"

DMG="$(mktemp -t install).dmg"
MOUNT_POINT="$(mktemp -d)"

cleanup() {
    hdiutil detach "$MOUNT_POINT" -quiet 2>/dev/null || true
    rm -rf "$MOUNT_POINT" "$DMG"
}

trap cleanup EXIT
trap 'echo "❌ Error on line $LINENO: $BASH_COMMAND" >&2' ERR

echo "Downloading $APP_NAME..."
curl -fsSL "$DMG_URL" -o "$DMG"

echo "Installing $APP_NAME..."
hdiutil attach "$DMG" -nobrowse -quiet -mountpoint "$MOUNT_POINT"

mkdir -p "$HOME/Applications"
ditto "$MOUNT_POINT/$APP_NAME" "$HOME/Applications/$APP_NAME"

echo "✅ Installed $APP_NAME to user Applications directory"
