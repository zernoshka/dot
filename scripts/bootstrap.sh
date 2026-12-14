#!/usr/bin/env bash
set -euo pipefail
	
case "$(uname -s)" in
    Darwin) darwin/bootstrap.sh;;
    Linux) darwin/bootstrap.sh;;
esac
