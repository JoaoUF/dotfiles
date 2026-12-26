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

if command -v add-apt-repository >/dev/null 2>&1; then
  if ! grep -Rqs '^deb .* universe' /etc/apt/sources.list /etc/apt/sources.list.d 2>/dev/null; then
    echo "Enabling Ubuntu universe repository..."
    "${SUDO[@]}" add-apt-repository -y universe
  fi
fi

echo "Updating apt metadata..."
"${SUDO[@]}" apt-get update

available_packages=()
missing_packages=()

for pkg in "${packages[@]}"; do
  candidate="$(apt-cache policy "$pkg" 2>/dev/null | awk -F': ' '/Candidate:/ {print $2; exit}')"
  if [[ -n "$candidate" && "$candidate" != "(none)" ]]; then
    available_packages+=("$pkg")
  else
    missing_packages+=("$pkg")
  fi
done

if [[ ${#missing_packages[@]} -gt 0 ]]; then
  echo "Skipping unavailable apt packages: ${missing_packages[*]}"
fi

if [[ ${#available_packages[@]} -eq 0 ]]; then
  echo "No available apt packages to install from $APT_FILE"
  exit 0
fi

echo "Installing core packages: ${available_packages[*]}"
"${SUDO[@]}" apt-get install -y "${available_packages[@]}"
