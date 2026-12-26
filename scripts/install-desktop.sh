#!/usr/bin/env bash
set -euo pipefail

packages=(
  hyprland
  hyprland-guiutils
  hyprpaper
  xdg-desktop-portal-hyprland
  xdg-desktop-portal-gtk
  wayland-protocols
  libnotify-bin
)

if [[ $EUID -ne 0 ]]; then
  if command -v sudo >/dev/null 2>&1; then
    SUDO=(sudo)
  else
    echo "sudo is required to install desktop packages" >&2
    exit 1
  fi
else
  SUDO=()
fi

if command -v add-apt-repository >/dev/null 2>&1; then
  if ! grep -Rqs '^deb .* universe' /etc/apt/sources.list /etc/apt/sources.list.d 2>/dev/null; then
    echo "Enabling Ubuntu universe repository for desktop packages..."
    "${SUDO[@]}" add-apt-repository -y universe
  fi
fi

echo "Updating apt metadata for desktop packages..."
"${SUDO[@]}" apt-get update

echo "Installing desktop packages: ${packages[*]}"
"${SUDO[@]}" apt-get install -y "${packages[@]}"
