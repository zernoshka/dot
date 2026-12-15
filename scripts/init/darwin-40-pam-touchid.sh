#!/usr/bin/env bash
# Enable Touch ID authentication for sudo, including inside tmux.
set -euo pipefail

brew install pam-reattach

PAM_REATTACH="$(brew --prefix)/lib/pam/pam_reattach.so"

if [[ ! -f "$PAM_REATTACH" ]]; then
    echo "pam_reattach module not found: $PAM_REATTACH" >&2
    exit 1
fi

printf '%s\n' \
    '# sudo_local: local config file which survives system update and is included for sudo' \
    '# uncomment following line to enable Touch ID for sudo' \
    "auth       optional       $PAM_REATTACH ignore_ssh" \
    'auth       sufficient     pam_tid.so' \
    | sudo tee /etc/pam.d/sudo_local >/dev/null

# Restart tmux so new sessions use the updated PAM configuration.
tmux kill-server 2>/dev/null || true

# Require Touch ID for FIDO2 authentication.
defaults write com.apple.security.FIDO2 TouchIDRequired -bool true
