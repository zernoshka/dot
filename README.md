# dotfiles

Personal configuration for Bash, Zsh, and CLI tools.

## Goals

- **Portability**: Consistent environments across macOS and Linux.
- **Minimal assumptions**: Avoid platform-specific dependencies.
- **Simplicity**: Prefer native features and lightweight tools.
- **Graceful degradation**: Work without optional dependencies.
- **Reproducibility**: Keep setup simple and repeatable.
- **Maintainability**: Keep configurations modular and customisable.

## Why `$HOME`?

The repository lives directly in `$HOME`, mirroring the filesystem. This allows configurations to be version-controlled in place without symlinks or dotfile managers, simplifying setup and maintenance.

## Tooling

Prefer modern CLI tools for meaningful gains in speed and ergonomics, with native fallbacks to keep the environment usable on minimal systems.

| Tool | Purpose | Rationale |
|---|---|---|
| [Starship](https://starship.rs/) | Shell prompt | Fast, minimal, and cross-shell. Falls back to the standard shell prompt. |
| [fzf](https://github.com/junegunn/fzf) | Fuzzy finding and history search | Improves command-line navigation without replacing native shell history. Falls back to built-in history bindings. |
| [just](https://just.systems/) | Command runner | Provides a simple, cross-platform way to organise and run common maintenance and setup tasks. The underlying Bash scripts remain available to run without just. |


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
- `~/.config/homebrew/` — Homebrew package catalogues.
- `~/scripts/` — Maintenance and utility scripts.

## Packages

Homebrew manages most CLI tools, applications, and fonts through a Brewfile.

A reference catalogue is provided. Run the installation script to create and customise your machine's Brewfile, then optionally install the selected packages:

```bash
~/scripts/install.sh
```

Because it is not available on Homebrew, Alacritty can be configured using a setup script:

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
