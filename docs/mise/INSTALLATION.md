# Installation

Run as your regular user with Git and `sudo` access. Back up existing dotfiles first: deployment can overwrite managed files.

| Workstation | Before setup |
| --- | --- |
| Windows 11 · WSL2 · Debian 13 | Clone and run inside Debian. The default Podman module needs a systemd user session with `XDG_RUNTIME_DIR` set. |
| macOS · Apple Silicon | Install native ARM64 [Homebrew](https://brew.sh/) and put `brew` on `PATH`. |

## Quick install

Clone the repository, review the [default modules](CONFIGURATION.md) and run from the checkout root:

```sh
./install.sh
```

The [installer](../../install.sh) uses APT or Homebrew to install mise if missing, trusts `mise.toml` and runs `mise run setup`.

## Manual install

With [mise](https://mise.jdx.dev/getting-started.html) 2026.10.25 or newer on `PATH`, run the two setup stages separately from the checkout:

```sh
mise trust mise.toml
mise dot diff
mise run deploy
mise -C "$HOME" bootstrap --dry-run
mise run provision
```

`mise dot diff` uses the currently active profiles. Deployment copies the new module selection first, so additional files may apply when profiles change.

## After setup

- **Shell:** start `zsh`. The installer leaves your login shell unchanged.
- **Git:** set `user.name` and `user.email` in `$XDG_CONFIG_HOME/git/config`. The supplied config enables SSH signing.
- **SSH:** register `~/.ssh/id_ed25519_auth.pub` for authentication and `~/.ssh/id_ed25519_sign.pub` for signing with your Git host.
- **Podman:** Linux setup starts the user socket. On macOS, run `podman machine init` once, then `podman machine start`. Verify with `podman info`.

## Updating

Pull changes and run `mise run deploy` for configuration only or `mise run setup` for a full refresh. See the [task reference](TASKS.md).

When upgrading older installations, back up local edits and move obsolete files out of `~/.config/mise/` before setup. Copies can leave old `conf.d/*.toml` files, `config.podman.toml` or `tasks/ssh/setup` active. To reuse older SSH keys, rename `id_ed25519` to `id_ed25519_auth` and `id_ed25519_signing` to `id_ed25519_sign`, including their `.pub` files, only if the destinations are free.
