#!/usr/bin/env bash

set -euo pipefail

# Prints DOCKER_HOST by default. With --mount it prints the socket path that
# containers can bind-mount, which on macOS lives inside Podman Machine.
mode=${1:-host}

# Environment resolution must also work before installation or VM startup.
case "$OSTYPE" in
    linux*)
        [[ ${XDG_RUNTIME_DIR:-} == /* ]] || exit 0
        socket="$XDG_RUNTIME_DIR/podman/podman.sock"
        [[ -S $socket ]] || exit 0
        ;;
    darwin*)
        socket=$(podman machine inspect \
            --format '{{if eq .State "running"}}{{.ConnectionInfo.PodmanSocket.Path}}{{end}}' \
            2>/dev/null) || exit 0
        [[ $socket == /* && -S $socket ]] || exit 0
        if [[ $mode == --mount ]]; then
            socket=$(podman info --format '{{.Host.RemoteSocket.Path}}' 2>/dev/null) || exit 0
            socket=${socket#unix://}
        fi
        ;;
    *) exit 0 ;;
esac

if [[ $socket == /* ]]; then
    if [[ $mode == --mount ]]; then
        printf '%s\n' "$socket"
    else
        printf 'unix://%s\n' "$socket"
    fi
fi
