# Custom mise tasks

Run `mise tasks --extended` to see which tasks are available in the current directory and where they're defined.

## Repository tasks

Run these from the checkout or a subdirectory. They live in [`.mise/tasks/`](../.mise/tasks/) and are available before deployment. On a new machine, start with [`./install.sh`](INSTALLATION.md) to install mise if needed, trust the checkout and run `setup`.

| Command | When to use it | What it does |
| --- | --- | --- |
| `mise run setup` | First setup or a full refresh after pulling changes | Runs `deploy`, then `provision`. |
| `mise run deploy` | After editing dotfiles or changing the module selection | Copies the mise configuration first, then applies dotfiles for the selected profiles. |
| `mise run provision` | When the deployed configuration is current but packages, tools or services need updating | Runs `mise -C "$HOME" bootstrap` using the deployed configuration, including the global `bootstrap` task below. |

## Global tasks

Available from any directory after `deploy` copies the [global task scripts](../dotfiles/.config/mise/tasks/) into your mise configuration directory.

| Command | When to use it | What it does |
| --- | --- | --- |
| `mise run bootstrap` | To rerun only the final setup steps | Runs `ssh:setup`, then `mise reshim` to refresh command wrappers. |
| `mise run ssh:setup` | To create authentication and signing keys or recover missing public keys | Creates missing Ed25519 key pairs, rebuilds public keys from existing private keys and leaves complete pairs untouched. |
| `mise run java:import-keystore` | Manually, after adding trusted certificates or switching JDKs | Imports certificates from `${XDG_DATA_HOME:-$HOME/.local/share}/cert` into the active JDK's `cacerts`, skipping existing aliases. Requires `JAVA_HOME` and `keytool`. |

**`mise bootstrap` vs. `mise run bootstrap`:** The first is mise's built-in provisioning command. The second runs only the custom task that mise calls at the end of provisioning.
