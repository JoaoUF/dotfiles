#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
HOME_DIR="${HOME}"

ok() { printf '[OK] %s\n' "$1"; }
warn() { printf '[WARN] %s\n' "$1"; }
fail() { printf '[FAIL] %s\n' "$1"; exit 1; }

check_link() {
  local target="$1"
  local expected="$2"

  if [[ ! -L "$target" ]]; then
    fail "$target is not a symlink"
  fi

  local actual
  actual="$(readlink -f "$target")"
  if [[ "$actual" != "$expected" ]]; then
    fail "$target points to $actual, expected $expected"
  fi

  ok "$target -> $actual"
}

echo "Checking linked config files..."

check_link "$HOME_DIR/.config/hypr" "$ROOT_DIR/config/hypr"
check_link "$HOME_DIR/.config/kitty" "$ROOT_DIR/config/kitty"
check_link "$HOME_DIR/.config/nvim" "$ROOT_DIR/config/nvim"
check_link "$HOME_DIR/.config/tmux" "$ROOT_DIR/config/tmux"
check_link "$HOME_DIR/.tmux.conf" "$ROOT_DIR/config/tmux/tmux.conf"
check_link "$HOME_DIR/.config/zsh" "$ROOT_DIR/config/zsh"
check_link "$HOME_DIR/.zshrc" "$ROOT_DIR/config/zsh/.zshrc"
check_link "$HOME_DIR/.zshenv" "$ROOT_DIR/config/zsh/.zshenv"
check_link "$HOME_DIR/.config/starship.toml" "$ROOT_DIR/config/starship.toml"
check_link "$HOME_DIR/.config/fastfetch" "$ROOT_DIR/config/fastfetch"
check_link "$HOME_DIR/.config/hypr/hyprpaper.conf" "$ROOT_DIR/config/hypr/hyprpaper.conf"

for file in \
  "$ROOT_DIR/config/hypr/hyprland.conf" \
  "$ROOT_DIR/config/kitty/kitty.conf" \
  "$ROOT_DIR/config/nvim/init.lua" \
  "$ROOT_DIR/config/tmux/tmux.conf" \
  "$ROOT_DIR/config/zsh/.zshrc" \
  "$ROOT_DIR/config/zsh/.zshenv" \
  "$ROOT_DIR/config/hypr/hyprpaper.conf" \
  "$ROOT_DIR/config/fastfetch/config.jsonc"
do
  [[ -s "$file" ]] || fail "$file is missing or empty"
  ok "$file exists"
done

[[ -s "$ROOT_DIR/assets/wallpapers/wind-rises.png" ]] || fail "$ROOT_DIR/assets/wallpapers/wind-rises.png is missing or empty"
ok "$ROOT_DIR/assets/wallpapers/wind-rises.png exists"

for cmd in zsh tmux nvim kitty starship zoxide fastfetch Hyprland hyprpaper; do
  if command -v "$cmd" >/dev/null 2>&1; then
    ok "found $cmd"
  else
    warn "$cmd is not installed yet"
  fi
done

echo "Config checks passed."
