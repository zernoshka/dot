#!/usr/bin/env bash
set -euo pipefail
	
case "$(uname -s)" in
    Darwin) scripts=(bootstrap/darwin-*.sh bootstrap/shared.sh) ;;
    Linux)  scripts=(bootstrap/linux-*.sh bootstrap/shared.sh) ;;
    *) echo "Unsupported OS"; exit 1 ;;
esac

for script in "${scripts[@]}"; do
    bash "$script"
done
