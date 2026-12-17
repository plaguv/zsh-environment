#!/usr/bin/env bash
#MISE description="Set up SSH authentication and signing keys"
#MISE raw=true

set -euo pipefail

exec mise run ssh:setup
