#!/usr/bin/env bash

set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
platform=""
privilege=()

die() {
    printf 'install.sh: %s\n' "$*" >&2
    exit 1
}

run_stage() {
    local stage_number="$1"
    local description="$2"
    shift 2

    printf '\n[%s/4] - %s\n' "$stage_number" "$description"
    "$@"
    printf '[%s/4] - Complete\n' "$stage_number"
}

check_prerequisites() {
    if (( EUID == 0 )) && [[ -n "${SUDO_USER:-}" ]]; then
        die 'Run install.sh as your user without sudo. APT requests sudo when needed; mise must use your user home.'
    fi

    case "$(uname -s)" in
        Darwin)
            platform="macos"
            printf '  Detected macOS.\n'
            command -v brew >/dev/null 2>&1 || die 'Homebrew is required on macOS. Install it first and put brew on PATH.'
            ;;
        Linux)
            [[ -r /etc/os-release ]] || die 'Cannot identify this Linux distribution.'
            # shellcheck disable=SC1091
            . /etc/os-release
            case "${ID:-}" in
                debian|ubuntu) printf '  Detected %s Linux.\n' "$ID" ;;
                *) die "Unsupported Linux distribution: ${ID:-unknown}. Supported distributions are Debian and Ubuntu." ;;
            esac
            platform="linux"
            command -v apt-get >/dev/null 2>&1 && command -v apt-cache >/dev/null 2>&1 ||
                die 'apt-get and apt-cache are required on Debian/Ubuntu.'
            if (( EUID != 0 )); then
                command -v sudo >/dev/null 2>&1 || die 'sudo is required for APT setup.'
                privilege=(sudo)
            fi
            ;;
        *)
            die "Unsupported operating system: $(uname -s)."
            ;;
    esac

    local legacy_config="${MISE_CONFIG_DIR:-${XDG_CONFIG_HOME:-$HOME/.config}/mise}/config.podman.toml"
    if [[ -e "$legacy_config" || -L "$legacy_config" ]]; then
        die "Back up and move $legacy_config outside the active mise config tree before retrying; it can load the old Podman activation script."
    fi
}

apt_has_candidate() {
    LC_ALL=C apt-cache policy mise 2>/dev/null |
        awk '$1 == "Candidate:" && $2 != "(none)" { found = 1 } END { exit !found }'
}

ensure_mise() {
    export PATH="$PATH:${XDG_BIN_HOME:-$HOME/.local/bin}:$HOME/.local/bin"
    if ! command -v mise >/dev/null 2>&1; then
        case "$platform" in
            macos)
                brew install mise || die 'Homebrew could not install mise.'
                ;;
            linux)
                "${privilege[@]}" apt-get update || die 'Could not refresh APT package lists.'
                if ! apt_has_candidate; then
                    printf '  Enabling the mise APT repository through extrepo.\n'
                    "${privilege[@]}" apt-get install -y extrepo || die 'Could not install extrepo.'
                    "${privilege[@]}" extrepo enable mise || die 'Could not enable the mise APT repository.'
                    "${privilege[@]}" apt-get update || die 'Could not refresh APT after enabling the mise repository.'
                fi
                apt_has_candidate || die 'No mise candidate in the configured APT repositories.'
                "${privilege[@]}" apt-get install -y mise || die 'APT could not install mise.'
                ;;
        esac
    fi
    mise --version || die 'mise is not usable on PATH.'
}

import_config() {
    local mise_config_dir="${MISE_CONFIG_DIR:-${XDG_CONFIG_HOME:-$HOME/.config}/mise}"
    mise -C "$repo_dir" trust "$repo_dir/mise.toml" || die 'Could not trust the checkout mise config.'
    (umask 077; mise -C "$repo_dir" dot apply "$mise_config_dir") || die 'Could not deploy the shared mise configuration.'
    (umask 077; mise -C "$repo_dir" dot apply) || die 'Could not deploy dotfiles for the selected modules.'
}

bootstrap_home() {
    mise -C "$HOME" bootstrap || die 'Home bootstrap failed. Review the mise output above.'
}

run_stage 1 'Checking OS and prerequisites' check_prerequisites
run_stage 2 'Installing or verifying mise' ensure_mise
run_stage 3 'Trusting the checkout and applying dotfiles' import_config
run_stage 4 'Bootstrapping the home configuration' bootstrap_home
printf '\nAll setup stages completed. Start zsh to use the installed shell configuration.\n'
