default:
    @just --list

# Setup machine
init:
    ./scripts/bootstrap.sh

# Install packages
install:
    ./scripts/packages.sh

cleanup:
    ./scripts/cleanup.sh
