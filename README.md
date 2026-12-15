# dotfiles

Personal configuration files for Bash, Zsh, and various CLI tools.

- Degrade gracefully in environments where some tools cannot be installed.

## Installation

Clone the repository directly into your home directory:

```bash
git clone https://github.com/zernoshka/dot.git ~
~/scripts/bootstrap.sh
```

## Structure

Configuration follows the XDG Base Directory specification where practical.

- `~/.config/bash/` — Bash configuration.
- `~/.config/zsh/` — Zsh configuration.
- `~/.config/shell/` — Shared shell aliases and functions.
- `~/.config/Homebrew/` — Homebrew package catalogues.
- `~/scripts/` — Maintenance and utility scripts.

## Packages

Homebrew manages most CLI tools, applications, and fonts through a Brewfile.

A reference catalogue is provided. Run the installation script to create and customise your machine's Brewfile, then optionally install the selected packages:

```bash
~/scripts/install.sh
```

Because it is not available on Homebrew, a script can setup Alacritty, the terminal emulator:

```bash
~/scripts/setup-alacritty.sh
```

## Maintenance

Maintenance tasks are implemented as standalone shell scripts in `~/scripts/`.

A Justfile provides convenient shortcuts:

```bash
just --list
just upgrade
just install
just cache
```

Just is optional. Scripts can also be executed directly.

## Updating

Pull the latest changes:

```bash
cd ~
git pull
```
