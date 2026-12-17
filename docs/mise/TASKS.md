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
| `mise run java:import-keystore` | Import trusted certificates from `$XDG_DATA_HOME/cert` into the active JDK’s `cacerts`. Requires `JAVA_HOME` and `keytool`. |

Run the Java task once per JDK. It accepts `.crt`, `.cer`, `.pem` and `.der` files and skips existing aliases.
