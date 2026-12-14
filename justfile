default:
    @just --list

# Setup machine
init:
    ./scripts/bootstrap.sh

# Install packages
install:
    ./scripts/packages/install.sh

cleanup:
    ./scripts/cleanup.sh
