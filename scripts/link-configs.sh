#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
HOME_DIR="${HOME}"

link_dir() {
  local source="$1"
  local target="$2"

  mkdir -p "$(dirname "$target")"
  ln -sfn "$source" "$target"
}

link_file() {
  local source="$1"
  local target="$2"

  mkdir -p "$(dirname "$target")"
  ln -sfn "$source" "$target"
}

link_dir "$ROOT_DIR/config/hypr" "$HOME_DIR/.config/hypr"
link_dir "$ROOT_DIR/config/kitty" "$HOME_DIR/.config/kitty"
link_dir "$ROOT_DIR/config/nvim" "$HOME_DIR/.config/nvim"
link_dir "$ROOT_DIR/config/tmux" "$HOME_DIR/.config/tmux"
link_file "$ROOT_DIR/config/tmux/tmux.conf" "$HOME_DIR/.tmux.conf"
link_dir "$ROOT_DIR/config/zsh" "$HOME_DIR/.config/zsh"
link_file "$ROOT_DIR/config/zsh/.zshrc" "$HOME_DIR/.zshrc"
link_file "$ROOT_DIR/config/zsh/.zshenv" "$HOME_DIR/.zshenv"
link_file "$ROOT_DIR/config/starship.toml" "$HOME_DIR/.config/starship.toml"
link_dir "$ROOT_DIR/config/fastfetch" "$HOME_DIR/.config/fastfetch"
link_file "$ROOT_DIR/config/hypr/hyprpaper.conf" "$HOME_DIR/.config/hypr/hyprpaper.conf"

mkdir -p "$HOME_DIR/Pictures/Wallpapers"
cp -f "$ROOT_DIR/assets/wallpapers/wind-rises.png" "$HOME_DIR/Pictures/Wallpapers/wind-rises.png"

echo "Linked config files into $HOME_DIR"
