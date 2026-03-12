#!/usr/bin/env bash
set -euo pipefail

CONTAINER_NAME="claude-dangerously"
HOST_DIR="$(cd "$(dirname "$0")" && pwd)"
CONTAINER_DIR="/workspace"

# Check if container exists
if docker ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
    # Start it if stopped
    if ! docker ps --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
        echo "Restarting existing container..."
        docker start "${CONTAINER_NAME}"
    fi
    echo "Attaching to existing container..."
    docker exec -it "${CONTAINER_NAME}" bash
else
    echo "Creating new container..."
    docker run -it \
        --name "${CONTAINER_NAME}" \
        --volume "${HOST_DIR}:${CONTAINER_DIR}" \
        --workdir "${CONTAINER_DIR}" \
        ubuntu:24.04 \
        bash
fi
