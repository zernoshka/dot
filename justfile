default:
    @just --list

# Setup machine
init:
    ./scripts/bootstrap.sh

# Install packages
install:
    ./scripts/packages/install.sh

# Install Alacritty
install-alacritty:
    ./scripts/packages/setup-alacritty.sh

[group('generate')]
starship:
    ./scripts/generate/generate-starship.sh

cleanup:
    ./scripts/cleanup.sh
