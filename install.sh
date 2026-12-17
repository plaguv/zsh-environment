#!/usr/bin/env bash

set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
export PATH="$PATH:${XDG_BIN_HOME:-$HOME/.local/bin}:$HOME/.local/bin"

die() {
    printf 'install.sh: %s\n' "$*" >&2
    exit 1
}

apt_has_candidate() {
    LC_ALL=C apt-cache policy mise 2>/dev/null |
        awk '$1 == "Candidate:" && $2 != "(none)" { found = 1 } END { exit !found }'
}

(( EUID != 0 )) || die 'Run as your regular user, without sudo.'

case "$(uname -s)" in
    Darwin)
        command -v brew >/dev/null || die 'Install Homebrew and put brew on PATH.'
        command -v mise >/dev/null || brew install mise
        ;;
    Linux)
        [[ -r /etc/os-release ]] || die 'Cannot identify this Linux distribution.'
        # shellcheck disable=SC1091
        . /etc/os-release
        case "${ID:-}" in
            debian|ubuntu) ;;
            *) die 'Supported Linux distributions: Debian and Ubuntu.' ;;
        esac
        if ! command -v mise >/dev/null; then
            sudo apt-get update
            if ! apt_has_candidate; then
                sudo apt-get install -y extrepo
                sudo extrepo enable mise
                sudo apt-get update
                apt_has_candidate || die 'No mise candidate in the configured APT repositories.'
            fi
            sudo apt-get install -y mise
        fi
        ;;
    *) die "Unsupported operating system: $(uname -s)." ;;
esac

mise trust mise.toml
exec mise run setup
