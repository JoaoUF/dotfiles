#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

"$SCRIPT_DIR/install-packages.sh"
$SCRIPT_DIR/install-desktop.sh
"$SCRIPT_DIR/set-default-shell.sh"
"$SCRIPT_DIR/link-configs.sh"
"$SCRIPT_DIR/check.sh"
