# Installation

This guide uses the GitHub repository [`plaguv/zsh-environment`](https://github.com/plaguv/zsh-environment).

## Automated setup

### Prerequisites

- `sudo` access.
- On macOS: Apple Silicon and native ARM64 Homebrew.

When upgrading, back up local edits and move superseded files outside the active
mise directory before running either setup path. In particular, old
`config.podman.toml` can still start the socket during environment loading.
Move the old extensionless `tasks/ssh/setup` aside so it does not shadow
`tasks/ssh/setup.sh`. Directory copies leave renamed files behind.

Clone the repository and run the installer from its directory:

```sh
./install.sh
```

Run as your regular user. The installer detects the OS, installs mise if needed,
trusts the checkout and runs `mise run setup`. Zsh need not be installed
beforehand. With Podman selected on Linux, run from a systemd user session
with `XDG_RUNTIME_DIR` set.

Bootstrap runs `ssh:setup` to create two independent Ed25519 key pairs in `~/.ssh`: `id_ed25519_auth` for authentication and `id_ed25519_sign` for signing. It leaves complete pairs untouched and can recover a missing `.pub` file from its private key, prompting for the passphrase if needed. If only a `.pub` file remains, restore its private key or move the orphaned file before retrying. The initial deploy seeds `~/.ssh/config` only if it is missing.

Register each public key with your Git hosting service for its respective purpose. If a key pair was regenerated, register the new public key. The deployed SSH config selects `~/.ssh/id_ed25519_auth`, and Git's `user.signingKey` points to `~/.ssh/id_ed25519_sign.pub`. The installer does not load keys into an SSH agent.

To keep keys from an earlier install, rename `id_ed25519` to `id_ed25519_auth` and `id_ed25519_signing` to `id_ed25519_sign`, along with their corresponding `.pub` files, before running the installer. Do not overwrite keys that already exist at the new paths.

Edit shared configuration in the checkout. `mise.toml` deploys files by profile, including Zsh and Starship. Review `mise dot diff` before applying: changes made directly to managed copies will be replaced.

The installer does not change your login shell. Once setup finishes, start a Zsh session with `zsh` or set Zsh as your login shell using your operating system's usual method.

## Run setup directly with mise

If mise is already installed, run:

```sh
git clone https://github.com/plaguv/zsh-environment.git
cd zsh-environment
mise trust mise.toml
mise dot diff
mise run setup
```

`setup` runs two checkout tasks from `.mise/tasks/` in order. You can also run them separately:

- `mise run deploy` copies mise configuration first, then starts a fresh
  `mise dot apply` so the new module selection controls profile-specific files.
- `mise run provision` runs `mise -C "$HOME" bootstrap` using the deployed
  configuration. Preview it with `mise -C "$HOME" bootstrap --dry-run`.

## Shared configuration and machine modules

`~/.config/mise/config.toml` holds shared settings. Global tasks, including
`bootstrap` and `ssh:setup`, live in `~/.config/mise/tasks/`.
Packages, tool versions, and environment variables live in
`conf.d/<category>/mise.<module>.toml` and load only when their module is selected.

The shared [`miserc.toml`](../dotfiles/.config/mise/miserc.toml) lists the defaults.
Before running bootstrap, edit the checkout's `miserc.toml` and redeploy to
change the selection. For example, a Mac:

```toml
env = ["system", "cli", "ai", "node", "python"]
```

A Debian workstation can instead select:

```toml
env = ["system", "ai", "cli", "go", "java", "node", "python", "rust", "podman", "k8s"]
```

`env = []` selects only the base config. Keep shared defaults in the checkout.
For machine-specific mise settings, use `~/.config/mise/config.local.toml`
on the destination machine. Deployment excludes `*.local.toml` files.

Inspect the active files with `mise config`, or try a selection for one command
with `mise -E node,python config`. After changing the selection, run
`mise -C "$HOME" bootstrap`.
Deselecting a module stops loading its tools and variables but does not uninstall
already downloaded tools.

When migrating an existing installation, remove the old deployed `conf.d/*.toml`
fragments for `ai`, `cli`, `go`, `java`, `node`, `python`, `rust`, and
`virtualization` after saving any machine-specific edits into `config.local.toml`.
Otherwise they continue enabling every tool regardless of the selected modules.
Review `mise dot diff` before applying.

See mise's [machine modules](https://mise.jdx.dev/bootstrap/modules.html) and
[configuration](https://mise.jdx.dev/configuration.html) documentation.

## Podman and Kubernetes modules

The shared `miserc.toml` selects `podman` by default. Select `k8s` separately
if needed. After preserving any local changes, move the old
`~/.config/mise/config.podman.toml` out of the active config tree and remove
obsolete deployed `~/.config/mise/config.docker.toml` and
`~/.config/mise/config.virtualization.toml`; directory copies may leave old
files behind. Remove the old Compose plugin launcher at
`~/.config/docker/cli-plugins/docker-compose` if it came from this repository.

The Podman module installs the full runtime through APT on Debian/Ubuntu or
Homebrew on macOS. mise selects `podman-compose` as the
provider for `podman compose`; Docker CLI, Docker Engine, Colima and a Docker
service declaration are no longer part of this module. Existing installations,
Docker services, images and containers are not removed or migrated automatically.

Podman already uses `$XDG_CONFIG_HOME/containers` for rootless configuration
and `$XDG_DATA_HOME/containers` for rootless persistent data. Its machine
configuration also follows XDG paths. On macOS, container storage is inside
the Linux VM. The module sets `REGISTRY_AUTH_FILE` to
`$XDG_CONFIG_HOME/containers/auth.json` so registry logins persist across
reboots. Runtime files stay in the
OS-managed runtime directory; do not redirect `XDG_RUNTIME_DIR` to persistent
storage. These user paths do not relocate rootful Podman storage.

After enabling the modules in the checkout, run:

```sh
mise run deploy
mise -C "$HOME" bootstrap --dry-run
mise run provision
```

On macOS, initialize a machine once, then start it:

```sh
podman machine init
podman machine start
```

On Linux, bootstrap enables and starts the packaged `podman.socket` after
installing packages. Run bootstrap from a working systemd user session on
WSL2; standalone `mise bootstrap services` does not run the package hook.

### Docker API discovery (Testcontainers and k3d)

The Podman module replaces inherited `DOCKER_HOST` and `DOCKER_SOCK` values.
`conf.d/infra/scripts/podman-bootstrap.sh` handles Linux socket activation
during bootstrap. `podman-socket.sh` only discovers the client endpoint and
returns an empty value when no socket is available.

- **Linux:** discovery uses `$XDG_RUNTIME_DIR/podman/podman.sock` only when it
  exists as a Unix socket. `DOCKER_SOCK` is the same path without `unix://`.
- **macOS:** discovery uses `podman machine inspect` to find the forwarded
  socket of a running default machine. It does not start the machine. Set
  k3d's `DOCKER_SOCK` in the project configuration to the VM-side socket path, not the
  forwarded host path. Configure `TESTCONTAINERS_DOCKER_SOCKET_OVERRIDE`
  separately if your project needs it.

These settings do not start the service or VM. Run clients from a mise-activated
shell or use `mise exec -- <command>`. GUI-launched IDEs need to inherit this
environment or have it configured explicitly.

For **rootless Podman**, the [Testcontainers Java guidance](https://java.testcontainers.org/supported_docker_environment/#podman)
requires disabling Ryuk. Set this only for the relevant project/test command,
for example in its `mise.local.toml`:

```toml
[env]
TESTCONTAINERS_RYUK_DISABLED = "true"
```

This is deliberately not a global default: disabling Ryuk removes its automatic
resource cleanup, so tests must clean up their containers and networks. Other
Testcontainers language implementations may have different requirements.

[k3d's Podman support](https://k3d.io/stable/usage/advanced/podman/) remains
experimental. Socket discovery alone does not satisfy rootless Kubernetes
requirements; cgroup v2/controller delegation and networking may need host/VM
configuration. These modules do not install k3d or configure that delegation.

For a local Unix socket, verify the Docker-compatible endpoint after starting
the socket service or machine:

```sh
printf 'DOCKER_HOST=%s\nDOCKER_SOCK=%s\n' "$DOCKER_HOST" "$DOCKER_SOCK"
curl --unix-socket "${DOCKER_HOST#unix://}" http://localhost/_ping
```

Rootless Linux also requires subordinate UID/GID mappings for your user in
`/etc/subuid` and `/etc/subgid`; check these if the host does not provision them
when creating users. Bootstrap installs packages but does not edit these mappings.

Use `podman info` and `podman compose version` to verify the setup. Commands
are named `podman` and `podman compose`; no Docker compatibility alias is added.

The optional `k8s` module supplies `kubectl`, Helm, Kustomize, and k3d.
Provision a cluster separately. The module replaces inherited `KUBECONFIG`
and `KUBECACHEDIR` with XDG paths. It sets `KUBERC` to the XDG kuberc file
when present and clears it otherwise. Use `kubectl` directly in an activated
shell or with `mise exec`.

## Java certificates

Place trusted `.crt`, `.cer`, `.pem` or `.der` files in `${XDG_DATA_HOME:-$HOME/.local/share}/cert`.
With the intended JDK active, run `mise run java:import-keystore` to import
them into its `cacerts` store. The filename without its extension is the alias.
Existing aliases are skipped. Run this manually for each new JDK.

## Maven settings

The `java` profile creates `$XDG_CONFIG_HOME/maven/settings.xml` only if missing.
Existing files, including credentials and repository settings, are preserved.
For an existing file, set `<localRepository>${env.MAVEN_USER_HOME}/repository</localRepository>`
inside `<settings>` to use the same XDG repository as a fresh installation.
In a new shell, run `mvn` directly. The Java module replaces inherited
`MAVEN_USER_HOME` and `MAVEN_ARGS` values and always points `--settings`
at the deployed file. The XML puts the repository in
`$MAVEN_USER_HOME/repository` (normally `~/.local/share/maven/repository`).
Existing artifacts are not moved.

Maven 3.10.2 uses the first settings argument, so appending `-s` does not
override the module's selection.
`-Dmaven.repo.local=/path/to/repository` still overrides the XML.
Project wrappers launching Maven before 3.9 may ignore `MAVEN_ARGS`.

When upgrading from the old workstation wrapper, run `mise -C "$HOME" reshim`
once after deployment to clear stale shims. The old `~/.local/bin/wrappers/mvnw`
copy can be removed. Keep project `./mvnw` scripts.

## Machine-specific settings

- SSH: existing `~/.ssh/config` is preserved, including host and key selections.
- OpenCode: `mise.toml` adds missing defaults on every workstation without replacing MCP servers or connections.
- Neovim: move machine-specific keymaps and settings into `$XDG_CONFIG_HOME/nvim/init.local.lua` before applying. It loads after the shared configuration.
- Zed: the editor module installs the app on macOS and leaves its settings alone.

Git config uses an INI edit with `merge = "missing"`. `mise dot apply` fills in missing keys from
`dotfiles/.config/git/config` while retaining existing values, including
`user.name`, `user.email`, and machine-specific overrides. Subsequent changes
to repository defaults only affect keys that are still absent on the machine.
