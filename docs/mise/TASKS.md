# mise tasks

Run `mise tasks --extended` to see available tasks and their source files.

## [Checkout tasks](../../.mise/tasks/)

Run from the repository root or a subdirectory.

| Command | Purpose |
| --- | --- |
| `mise run setup` | Run `deploy`, then `provision` for a full install or refresh. |
| `mise run deploy` | Copy mise configuration, then apply dotfiles for the selected profiles. |
| `mise run provision` | Run `mise -C "$HOME" bootstrap` to provision the workstation from deployed settings. |

## [Global tasks](../../dotfiles/.config/mise/tasks/)

Available from any directory after deployment.

| Command | Purpose |
| --- | --- |
| `mise run bootstrap` | Run `ssh:setup`, the final step of mise’s built-in `mise bootstrap` command. |
| `mise run ssh:setup` | Create missing Ed25519 authentication and signing keys or recover missing public keys. Preserve complete pairs. |
| `mise run cert:bundle` | Build `ca-bundle.pem` from local CA certificates. Requires `openssl`. |
| `mise run cert:import-keystore` | Import local CA certificates into the active JDK’s `cacerts`. Requires `JAVA_HOME` and `keytool`. The old name `java:import-keystore` remains an alias. |

Both tasks read `.crt`, `.cer`, `.pem` and `.der` files from `ca-certificates/certs/` under `$XDG_DATA_HOME` (default: `~/.local/share`). The bundle is written to `ca-certificates/ca-bundle.pem` under the same data directory. Rerun `cert:bundle` after adding or removing certificates. Run the keystore import once per JDK; it skips existing aliases.
