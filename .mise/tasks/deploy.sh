#!/usr/bin/env bash
#MISE description="Deploy mise configuration, then the selected profiles' dotfiles"
#MISE raw=true

set -euo pipefail
umask 077

# A fresh mise process reads the module selection deployed in the first pass.
mise dot apply "${MISE_CONFIG_DIR:-${XDG_CONFIG_HOME:-$HOME/.config}/mise}"
mise dot apply
