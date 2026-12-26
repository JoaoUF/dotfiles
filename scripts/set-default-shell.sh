#!/usr/bin/env bash
set -euo pipefail

ZSH_PATH="$(command -v zsh || true)"

if [[ -z "$ZSH_PATH" ]]; then
  echo "zsh is not installed yet; cannot set it as the default shell." >&2
  exit 1
fi

CURRENT_SHELL="$(getent passwd "$USER" | cut -d: -f7 || true)"

if [[ "$CURRENT_SHELL" == "$ZSH_PATH" ]]; then
  echo "Default shell is already zsh ($ZSH_PATH)"
  exit 0
fi

echo "Setting default shell to: $ZSH_PATH"
if chsh -s "$ZSH_PATH" "$USER"; then
  echo "Default shell updated. Log out and back in for it to take effect."
else
  echo "Could not change the default shell automatically." >&2
  echo "Run this manually:" >&2
  echo "  chsh -s \"$ZSH_PATH\" \"$USER\"" >&2
  exit 1
fi
