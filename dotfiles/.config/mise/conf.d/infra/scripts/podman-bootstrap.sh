#!/usr/bin/env bash

set -euo pipefail

# Podman Machine is started manually on macOS.
[[ $OSTYPE == linux* ]] || exit 0

if [[ ! -d "${XDG_RUNTIME_DIR:-}" ]] || ! systemctl --user show-environment >/dev/null; then
    printf '%s\n' 'Podman needs a running systemd user manager and XDG_RUNTIME_DIR. On WSL2, enable systemd and start a new user session.' >&2
    exit 1
fi

exec systemctl --user enable --now podman.socket
