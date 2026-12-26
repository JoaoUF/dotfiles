#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APT_FILE="$ROOT_DIR/packages/apt.txt"

if [[ ! -f "$APT_FILE" ]]; then
  echo "Missing package list: $APT_FILE" >&2
  exit 1
fi

mapfile -t packages < <(grep -vE '^[[:space:]]*#|^[[:space:]]*$' "$APT_FILE")

if [[ ${#packages[@]} -eq 0 ]]; then
  echo "No apt packages listed in $APT_FILE"
  exit 0
fi

if [[ $EUID -ne 0 ]]; then
  if command -v sudo >/dev/null 2>&1; then
    SUDO=(sudo)
  else
    echo "sudo is required to install packages" >&2
    exit 1
  fi
else
  SUDO=()
fi

echo "Updating apt metadata..."
"${SUDO[@]}" apt-get update

echo "Installing core packages: ${packages[*]}"
"${SUDO[@]}" apt-get install -y "${packages[@]}"
