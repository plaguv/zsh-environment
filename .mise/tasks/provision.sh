#!/usr/bin/env bash
#MISE description="Install packages and tools, configure services and set up SSH"
#MISE raw=true

set -euo pipefail

exec mise -C "$HOME" bootstrap
