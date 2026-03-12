#!/usr/bin/env bash
set -euo pipefail

if [ ! -f /.dockerenv ]; then
    echo "Error: must be run inside a Docker container." >&2
    exit 1
fi

export DEBIAN_FRONTEND=noninteractive

if ! command -v npm &>/dev/null; then
    apt-get update -y
    apt-get install -y npm
fi

if ! command -v claude &>/dev/null; then
    npm install -g @anthropic-ai/claude-code
fi
