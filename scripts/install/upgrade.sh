#!/usr/bin/env bash
# upgrade - run system and software updates

set -o pipefail

pids=()
names=()

prefix() {
    local tag="$1"
    awk -v tag="$tag" '{printf "%-8s | %s\n", tag, $0; fflush()}'
}

run_async() {
    local name="$1"
    shift

    "$@" 2>&1 | prefix "$name" &

    pids+=("$!")
    names+=("$name")
}

run_if_available() {
    local name="$1"
    local cmd="$2"
    shift 2

    if command -v "$cmd" >/dev/null 2>&1; then
        run_async "$name" "$cmd" "$@"
    fi
}

run_upgrade() {
    echo "Starting system and software upgrades..."

    # System packages
    if [[ -f /etc/os-release ]]; then
        . /etc/os-release

        case "$ID" in
            bluefin|bazzite)
                run_if_available system ujust upgrade
                ;;
            debian)
                run_async system bash -c \
                    'sudo apt update && sudo apt upgrade -y'
                ;;
        esac
    fi

    # Homebrew: try upgrade from the brewfile, if not just run brew upgrade
	if command -v brew >/dev/null 2>&1; then
    	if [[ -f "$HOMEBREW_BUNDLE_FILE" ]]; then
        	run_async brew brew bundle upgrade
    	else
        	run_async brew brew upgrade
    	fi
	fi

    # Mise
    run_if_available mise mise upgrade

    # Rust toolchain
    run_if_available rustup rustup update

    # Python tools (if not managed by Brew Bundle)
    run_if_available pipx pipx upgrade-all

    # Bun (if installed independently of Homebrew)
    run_if_available bun bun upgrade

    # Collect results
    local failed=0

    echo
    echo "Waiting for upgrades to finish..."

    for i in "${!pids[@]}"; do
        if wait "${pids[$i]}"; then
            echo "✓ ${names[$i]} completed"
        else
            echo "✗ ${names[$i]} failed"
            failed=1
        fi
    done

    echo

    if (( failed )); then
        echo "Some upgrades failed."
        return 1
    fi

    echo "✓ All updates completed."
    echo "If you have AppImages, use Gear Lever to upgrade them."
}

run_upgrade "$@"
