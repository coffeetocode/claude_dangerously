#!/usr/bin/env bash
set -euo pipefail

if [ ! -f /.dockerenv ]; then
    echo "Error: must be run inside a Docker container." >&2
    exit 1
fi

IS_SANDBOX=1 claude --dangerously-skip-permissions