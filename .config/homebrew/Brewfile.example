# ============================================================
# BREWFILE
#
# This file is a package catalogue, not an installable Brewfile.
# Copy to Brewfile and uncomment the packages you want.
# ============================================================
ENV["XDG_CONFIG_HOME"] = File.join(Dir.home, ".config")
ENV["BOB_CONFIG"] ||= "#{Dir.home}/.config/bob/config.toml"
# Linux: Homebrew Cask fonts
if OS.linux?
  ENV["HOMEBREW_CASK_OPTS"] = "--fontdir=#{File.join(Dir.home, ".local/share/fonts")}"
end
#
# # Shell
# brew "bash"
# brew "zsh"
# brew "tmux", postinstall: "#{Dir.home}/install/setup-tmux.sh"
# brew "starship"
#
# # CLI utilities
# brew "fzf"
# brew "fd"
# brew "bat"
# brew "ripgrep"
# brew "jq"
# brew "eza"
#
# # TUI Programs
# brew "btop"
# cargo "yazi-build"
#
# # Git
# brew "gh"
# brew "git-delta"
# brew "jesseduffield/lazygit/lazygit", trusted: true
#
# # File Management
# brew "sevenzip"
# brew "zoxide"
# brew "zola"
#
# # New version of Neovim
# brew "neovim", conflicts_with: ["bob"]
#
# Version manager for Neovim
# brew "bob",
#   conflicts_with: ["neovim"],
#   postinstall: "BOB_CONFIG='#{ENV["BOB_CONFIG"]}' bob use 0.11.6"
#
# # Rust
# cargo "cargo-generate"
# cargo "cargo-update"
# cargo "argc"
#
# # Security
# brew "rage"
#
# cargo "dicephrase",
#   source: "https://github.com/zernoshka/dicephrase"
#
# cargo "kestrel",
#   source: "https://github.com/zernoshka/kestrel"
#
#
## ============================================================
# FONTS
# ============================================================

# cask "font-ioskeley-mono-term-nerd-font"
# cask "font-jetbrains-mono-nerd-font"
# cask "font-caskaydia-cove-nerd-font"
# ============================================================
# DARWIN
# ============================================================
if OS.mac?
# cask "iina"
# cask "spotify"
# cask "zed"
# cask "obsidian"
# cask "scrivener"
# cask "calibre"
# cask "cryptomator"
# cask "bitwarden"
#
# # Install mas
# brew "mas" if OS.mac?
#
# # Personal
# mas "Uplock", id: 6469049274
# mas "Things 3", id: 904280696
# mas "Everlog", id: 1519935634
#
# # Utilities
# mas "Amphetamine", id: 937984704
# mas "LocalSend", id: 1661733229
# mas "Parachute Backup", id: 6748614170
# mas "Color Picker", id: 1545870783
#
# # Safari
# mas "uBlock Origin Lite", id: 6745342698
# mas "Dark Reader for Safari", id: 1438243180
# mas "Hush", id: 1544743900
# mas "SingleFile", id: 6444322545
# mas "SocialFocus", id: 1661093205
# mas "Baking Soda", id: 1601151613
# mas "Vinegar", id: 1591303229
end
# ============================================================
# LINUX
# ============================================================
if OS.linux?
# # Linux: desktop
# brew "xclip", conflicts_with: ["xsel"]
# # Linux: containers and servers
# brew "xsel"
#
# flatpak "com.discordapp.Discord"
# flatpak "com.spotify.Client"
# flatpak "org.localsend.localsend_app"
end
