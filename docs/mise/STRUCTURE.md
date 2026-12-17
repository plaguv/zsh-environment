# Repository structure

| Path | Purpose |
| --- | --- |
| [`install.sh`](../../install.sh) | Installs mise if needed, trusts the checkout and starts setup. |
| [`mise.toml`](../../mise.toml) | Maps source files to destinations and sets overwrite rules by profile. |
| [`.mise/tasks/`](../../.mise/tasks/) | Checkout tasks: `setup`, `deploy` and `provision`. |
| [`dotfiles/.zshenv`](../../dotfiles/.zshenv) | Sets XDG defaults and points Zsh at `$XDG_CONFIG_HOME/zsh`. |
| [`dotfiles/.config/`](../../dotfiles/.config/) | Shared application settings, including the shell, editors and Git. |
| [`dotfiles/.config/mise/`](../../dotfiles/.config/mise/) | Global settings, module selection, tool definitions and workstation tasks. |
| [`dotfiles/.ssh/`](../../dotfiles/.ssh/) | Initial SSH client configuration. Keys are generated locally. |
| [`.github/renovate.json`](../../.github/renovate.json) | Groups mise tool updates into Renovate pull requests. |
| [`docs/`](../README.md) | Guides and screenshots. |

## XDG directories

Zsh keeps existing values and uses these defaults when unset or empty:

| Variable | Default | Example |
| --- | --- | --- |
| `XDG_CONFIG_HOME` | `~/.config` | `starship/starship.toml` |
| `XDG_DATA_HOME` | `~/.local/share` | `maven/repository/` |
| `XDG_STATE_HOME` | `~/.local/state` | `less` history |
| `XDG_CACHE_HOME` | `~/.cache` | `starship/` |

The OS manages `XDG_RUNTIME_DIR`. The shell also defines two project conventions: `XDG_BIN_HOME` (`~/.local/bin`) and `XDG_OPT_HOME` (`~/.local/opt`).
