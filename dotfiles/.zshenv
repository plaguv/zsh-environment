# XDG Base Directories
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"

# Additional XDG like user-defined directories
export XDG_BIN_HOME="${XDG_BIN_HOME:-$HOME/.local/bin}"
export XDG_OPT_HOME="${XDG_OPT_HOME:-$HOME/.local/opt}"

# System
export LESSHISTFILE="$XDG_STATE_HOME/less"
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"

# Keep user-installed executables discoverable
typeset -U path
path=(
  "$XDG_BIN_HOME"
  "$HOME/.local/bin"
  "$HOME/.local/bin/wrappers"
  "$HOME/.local/bin/scripts"
  $path
)
export PATH
