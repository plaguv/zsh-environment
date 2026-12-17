# Configuration

Deployment copies files. Edit shared settings in [`dotfiles/`](../../dotfiles/), commit them and pull the changes on the other machine. Run `mise run deploy` there to apply them.

## Modules

[`config.toml`](../../dotfiles/.config/mise/config.toml) holds common settings. The `env` list in [`miserc.toml`](../../dotfiles/.config/mise/miserc.toml) selects modules from [`conf.d/`](../../dotfiles/.config/mise/conf.d/).

| Category | Enabled by default | Optional |
| --- | --- | --- |
| System | `system`, `fonts` | |
| Utilities | `cli`, `ai` | |
| Languages | `go`, `java`, `node`, `python`, `rust` | |
| Infrastructure | `podman` | `k8s`, `k8s-gcp`, `k8s-openshift` |
| Editors | `nvim`, `zed` | |

For a smaller setup, change the list in the checkout before installation:

```toml
env = ["system", "fonts", "cli", "node", "python", "nvim"]
```

Run `mise run setup` after changing modules. Check active files with `mise config`. Removing a module stops loading its tools and variables; previously installed packages and copied files remain.

## Local settings

Paths below use the [XDG defaults](STRUCTURE.md#xdg-directories).

| Location | What survives deployment |
| --- | --- |
| `~/.config/mise/config.local.toml` | Machine-specific mise settings. Deployment excludes `*.local.toml`. |
| `~/.config/nvim/init.local.lua` | Local overrides loaded after the shared Neovim configuration. |
| `~/.ssh/config`, `~/.config/git/{config,ignore}` | Existing SSH and Git settings, including identity and key choices. |
| `~/.config/zed/settings.json`, `~/.config/opencode/opencode.json`, `~/.config/maven/settings.xml` | Existing settings. Deployment creates each file only if missing. |

The `zed` module installs the app on Apple Silicon macOS only. The `ai` module refreshes bundled OpenCode agents and skills on deployment.
