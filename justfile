default:
    @just --list

bootstrap:
    ./scripts/bootstrap.sh

# Install packages
packages:
    ./scripts/packages.sh

macos:
    ./scripts/macos.sh

symlinks:
    ./scripts/symlinks.sh

cleanup:
    ./scripts/cleanup.sh

setup: packages macos symlinks
