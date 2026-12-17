# Dotfiles

[![mise](https://img.shields.io/badge/mise-7257D5?style=flat-square)](https://mise.jdx.dev/)
[![Zsh](https://img.shields.io/badge/Zsh-F15A24?style=flat-square&logo=zsh&logoColor=white)](https://www.zsh.org/)
[![Starship](https://img.shields.io/badge/Starship-DD0B78?style=flat-square&logo=starship&logoColor=white)](https://starship.rs/)
[![Neovim](https://img.shields.io/badge/Neovim-478832?style=flat-square&logo=neovim&logoColor=white)](https://neovim.io/)
[![Zed](https://img.shields.io/badge/Zed-084CCF?style=flat-square&logo=zedindustries&logoColor=white)](https://zed.dev/)
[![Renovate](https://img.shields.io/badge/Renovate-1A6599?style=flat-square&logo=renovate&logoColor=white)](.github/renovate.json)

Repository I use to keep my workstations in sync and set up new ones quickly. Feel free to borrow whatever works for you.

My main editors are [Zed](https://zed.dev/) and [Neovim](https://neovim.io/). I use [mise](https://mise.jdx.dev/) to deploy shared settings, install packages and pin tool versions. [Renovate](https://docs.renovatebot.com/) opens pull requests when updates are available, so most things should be up-to-date.

The setup follows the [XDG Base Directory Specification](https://specifications.freedesktop.org/basedir/latest/) wherever possible, with room for [local settings](docs/mise/CONFIGURATION.md#local-settings) on each machine.

## Quick start

On Debian or macOS, clone this repository and run the following from its root:

```sh
./install.sh
```

The script installs mise if needed, trusts the checkout and runs `mise run setup`.

After pulling changes, run `mise run deploy` to refresh just the dotfiles or `mise run setup` to update packages and tools as well.

[Installation](docs/mise/INSTALLATION.md) · [Repository structure](docs/mise/STRUCTURE.md) · [Configuration](docs/mise/CONFIGURATION.md) · [Tasks](docs/mise/TASKS.md)

## Terminal

![Zsh terminal with the Starship prompt](docs/banner/terminal-banner.png)

## Neovim

![Neovim editor preview](docs/banner/nvim-banner.png)

## Zed

![Zed editor preview](docs/banner/zed-banner.png)
