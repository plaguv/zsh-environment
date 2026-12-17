#!/usr/bin/env bash
#MISE description="Set up SSH keys and refresh command wrappers"
#MISE depends=["ssh:setup"]

set -euo pipefail

exec mise reshim
