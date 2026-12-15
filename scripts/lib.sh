#!/usr/bin/env bash
# Central command dispatcher and documentation generator.

set -euo pipefail

SCRIPTS_DIR="$HOME/scripts"
LIB_NAME="lib.sh"

# Parse documented functions from a category file.
parse_script() {
    local script="$1"
    local category
    category="$(basename "$script" .sh)"

    awk -v category="$category" '
        FNR == 1 && /^#!/ { next }

        /^#/ {
            line = substr($0, 2)
            sub(/^ /, "", line)

            if (line ~ /^@help /)
                help = substr(line, 7)
            else if (line ~ /^@usage /)
                usage = substr(line, 8)
            else if (line ~ /^@arg /)
                args = args (args ? "\n" : "") "  " substr(line, 6)
            else if (line ~ /^@option /)
                options = options (options ? "\n" : "") "  " substr(line, 9)
            else if (line ~ /^@example /)
                examples = examples (examples ? "\n" : "") "  " substr(line, 10)

            next
        }

        /^[[:space:]]*$/ {
            next
        }

        /^[[:space:]]*[a-zA-Z_][a-zA-Z0-9_]*[[:space:]]*\(\)/ {
            name = $0
            sub(/^[[:space:]]*/, "", name)
            sub(/[[:space:]]*\(.*/, "", name)

            if (help != "") {
                printf "%s\t%s\t%s\t%s\t%s\t%s\t%s\n", \
                    category, name, help, usage, args, options, examples
            }

            help = usage = args = options = examples = ""
            next
        }

        {
            help = usage = args = options = examples = ""
        }
    ' "$script"
}

# Discover sibling category files. No recursion.
discover_commands() {
    local script

    for script in "$SCRIPTS_DIR"/*.sh; do
        [[ -f "$script" ]] || continue
        [[ "$(basename "$script")" == "$LIB_NAME" ]] && continue

        parse_script "$script"
    done
}

# Display all categories and commands.
list_commands() {
    local previous=""

    printf '\nUsage: scripts <category> <command> [arguments]\n'
    printf '\nAvailable categories:\n\n'

    while IFS=$'\t' read -r category command help usage args options examples; do
        if [[ "$category" != "$previous" ]]; then
            [[ -z "$previous" ]] || printf '\n'
            printf '  \033[1;36m%s\033[0m\n' "$category"
            previous="$category"
        fi

        printf '    \033[36m%-20s\033[0m %s\n' "$command" "$help"
    done < <(discover_commands | sort -t $'\t' -k1,1 -k2,2)

    printf "\nRun 'scripts <category> --help' for category help.\n"
    printf "Run 'scripts <category> <command> --help' for command help.\n\n"
}

# Display commands within a category.
show_category() {
    local target="$1"
    local found=0

    printf '\nUsage: scripts %s <command> [arguments]\n' "$target"
    printf '\nCommands:\n\n'

    while IFS=$'\t' read -r category command help usage args options examples; do
        [[ "$category" == "$target" ]] || continue

        printf '  \033[36m%-20s\033[0m %s\n' "$command" "$help"
        found=1
    done < <(discover_commands | sort -t $'\t' -k2,2)

    if (( found == 0 )); then
        printf 'No documented commands in category: %s\n' "$target" >&2
        return 1
    fi

    printf '\n'
}

# Display detailed command documentation.
show_help() {
    local target_category="$1"
    local target_command="$2"
    local found=0

    while IFS=$'\t' read -r category command help usage args options examples; do
        [[ "$category" == "$target_category" ]] || continue
        [[ "$command" == "$target_command" ]] || continue

        printf '\n%s\n' "$help"

        printf '\nUsage:\n  scripts %s %s' "$category" "$command"
        [[ -z "$usage" ]] || printf ' %s' "$usage"
        printf '\n'

        if [[ -n "$args" ]]; then
            printf '\nArguments:\n%s\n' "$args"
        fi

        if [[ -n "$options" ]]; then
            printf '\nOptions:\n%s\n' "$options"
        fi

        if [[ -n "$examples" ]]; then
            printf '\nExamples:\n%s\n' "$examples"
        fi

        printf '\n'

        found=1
        break
    done < <(discover_commands)

    if (( found == 0 )); then
        printf 'Unknown command: %s %s\n' "$target_category" "$target_command" >&2
        return 1
    fi
}

# Resolve a unique command name to its category.
resolve_command() {
    local target="$1"
    local category=""
    local count=0

    while IFS=$'\t' read -r found_category command help usage args options examples; do
        [[ "$command" == "$target" ]] || continue

        category="$found_category"
        ((count += 1))
    done < <(discover_commands)

    if (( count == 1 )); then
        printf '%s\n' "$category"
    elif (( count > 1 )); then
        printf 'Ambiguous command: %s. Specify its category.\n' "$target" >&2
        return 1
    else
        printf 'Unknown command: %s\n' "$target" >&2
        return 1
    fi
}

# Execute a command.
run_command() {
    local category="$1"
    local command="$2"
    shift 2

    local script="$SCRIPTS_DIR/$category.sh"

    if [[ ! -f "$script" ]]; then
        printf 'Unknown category: %s\n' "$category" >&2
        return 1
    fi

    source "$script"

    if ! declare -F "$command" >/dev/null; then
        printf 'Command not found: %s %s\n' "$category" "$command" >&2
        return 1
    fi

    "$command" "$@"
}

# Main dispatcher.
main() {
    if (( $# == 0 )); then
        list_commands
        return
    fi

    local first="$1"
    shift

    case "$first" in
        -h|--help|help)
            list_commands
            return
            ;;
    esac

    # Category-level dispatch.
    if [[ -f "$SCRIPTS_DIR/$first.sh" && "$first" != "lib" ]]; then
        if (( $# == 0 )); then
            show_category "$first"
            return
        fi

        local command="$1"
        shift

        case "${1:-}" in
            -h|--help)
                show_help "$first" "$command"
                return
                ;;
        esac

        run_command "$first" "$command" "$@"
        return
    fi

    # Shorthand command dispatch.
    local category
    category="$(resolve_command "$first")" || return 1

    case "${1:-}" in
        -h|--help)
            show_help "$category" "$first"
            return
            ;;
    esac

    run_command "$category" "$first" "$@"
}

main "$@"
