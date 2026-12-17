# Zsh Environment

A portable shell environment for my workstations. It uses [Zsh](https://www.zsh.org/) as the shell, [Starship](https://starship.rs/) for the prompt, and [mise](https://mise.jdx.dev/) to deploy dotfiles and manage language runtimes and command-line tools.

## Install

Simply clone the repository and run the installer:

```sh
./install.sh
```

The installer installs mise if needed, trusts the checkout and runs `mise run setup`. For subsequent updates, run `mise run deploy` to apply dotfiles or `mise run setup` to also provision the workstation. See the [installation guide](docs/INSTALLATION.md) for prerequisites and upgrade steps.

## Custom mise tasks

See the [task reference](docs/TASKS.md) for each command, what it does and whether it runs from the checkout or anywhere on the workstation.

## Terminal preview

![Terminal preview](docs/terminal-banner.png)

## Neovim preview

![Neovim preview](docs/nvim-banner.png)
