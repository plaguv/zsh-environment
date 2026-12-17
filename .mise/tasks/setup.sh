#!/usr/bin/env bash
#MISE description="Deploy dotfiles and provision the workstation"
#MISE raw=true

set -euo pipefail

mise run deploy
exec mise run provision
