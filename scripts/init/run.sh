#!/usr/bin/env bash
export OS="$(uname -s | tr '[:upper:]' '[:lower:]')"
for script in ./"${OS}"-*.sh; do
    bash "$script" "$@"
done
