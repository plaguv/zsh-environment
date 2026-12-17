#!/usr/bin/env bash

set -euo pipefail

# Environment resolution must also work before installation or VM startup.
case "$OSTYPE" in
    linux*)
        [[ ${XDG_RUNTIME_DIR:-} == /* ]] || exit 0
        socket="$XDG_RUNTIME_DIR/podman/podman.sock"
        ;;
    darwin*)
        socket=$(podman machine inspect \
            --format '{{if eq .State "running"}}{{.ConnectionInfo.PodmanSocket.Path}}{{end}}' \
            2>/dev/null) || exit 0
        ;;
    *) exit 0 ;;
esac

if [[ $socket == /* && -S $socket ]]; then
    printf 'unix://%s\n' "$socket"
fi
