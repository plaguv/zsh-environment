#!/usr/bin/env bash
#MISE description="Create or recover the SSH authentication and signing keys"
#MISE raw=true

set -euo pipefail
umask 077

die() {
    printf 'ssh:setup: %s\n' "$*" >&2
    exit 1
}

ssh_dir="$HOME/.ssh"
tmp_dir=""
mkdir -p -- "$ssh_dir"
trap 'if [[ -n "$tmp_dir" ]]; then rm -rf -- "$tmp_dir"; fi' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

for key_name in id_ed25519_auth id_ed25519_sign; do
    private_key="$ssh_dir/$key_name"
    public_key="$private_key.pub"

    for key_file in "$private_key" "$public_key"; do
        if [[ ( -e "$key_file" || -L "$key_file" ) && ! -f "$key_file" ]]; then
            die "Not a regular SSH key file: $key_file"
        fi
    done
    if [[ -f "$private_key" && -f "$public_key" ]]; then
        continue
    fi

    command -v ssh-keygen >/dev/null 2>&1 || die 'ssh-keygen is required to set up SSH keys.'
    if [[ -z "$tmp_dir" ]]; then
        tmp_dir="$(mktemp -d "$ssh_dir/.install-keys.XXXXXXXX")"
    fi
    tmp_key="$tmp_dir/$key_name"

    if [[ -f "$private_key" ]]; then
        printf '  Restoring public key %s.\n' "$public_key"
        ssh-keygen -y -f "$private_key" > "$tmp_key.pub" || die "Could not read SSH private key: $private_key"
    else
        [[ ! -f "$public_key" ]] || die "Private key missing for $public_key. Restore it or move the orphaned public key before retrying."
        printf '  Creating %s. Choose a passphrase when prompted.\n' "$private_key"
        ssh-keygen -q -t ed25519 -f "$tmp_key" || die "Could not generate SSH private key: $private_key"
        # Publish the private key first so a retry can recover its public key.
        ln -- "$tmp_key" "$private_key" || die "Could not save $private_key. Check for an existing file before retrying."
    fi
    ln -- "$tmp_key.pub" "$public_key" || die "Could not save $public_key. Check for an existing file before retrying."
done
