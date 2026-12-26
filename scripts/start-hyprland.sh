#!/usr/bin/env bash
set -euo pipefail

STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/dotfiles/hyprland"
mkdir -p "$STATE_DIR"

STAMP="$(date +%Y%m%d-%H%M%S)"
LOG_FILE="$STATE_DIR/hyprland-$STAMP.log"

export XDG_CURRENT_DESKTOP=Hyprland
export XDG_SESSION_TYPE=wayland
export XDG_SESSION_DESKTOP=Hyprland

echo "Starting Hyprland with log: $LOG_FILE"
echo "Use Ctrl+Alt+F3 to return to TTY if needed."

if command -v start-hyprland >/dev/null 2>&1; then
  start-hyprland 2>&1 | tee "$LOG_FILE"
elif command -v Hyprland >/dev/null 2>&1; then
  Hyprland 2>&1 | tee "$LOG_FILE"
else
  echo "Neither start-hyprland nor Hyprland was found on PATH." | tee -a "$LOG_FILE" >&2
  exit 1
fi
