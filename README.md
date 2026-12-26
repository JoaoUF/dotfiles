# dotfiles

Starter layout for a fresh Ubuntu desktop/dev setup.

This repo currently focuses on the **config layer** only: Hyprland, kitty,
Neovim, tmux, Zsh, and the symlink flow that connects them.

## Structure

- `bootstrap/` - first-run system setup for Ubuntu
- `config/` - app configs to symlink/copy into `~/.config`
- `packages/` - package lists grouped by installer/source
- `scripts/` - helper scripts for install/update/check flows

## Current goal

Keep the repo small and testable in a VM first.

## First-stage focus

- window manager: Hyprland
- terminal: kitty
- editor: Neovim
- terminal multiplexer: tmux
- shell: zsh
- Wayland desktop: Hyprland
- install flow: symlink configs into your home directory
- visual style: Rose Pine
- prompt: starship
- system info: fastfetch
- wallpaper: hyprpaper

## Stack map

See [`docs/stack.md`](docs/stack.md) for a one-page overview of how the layers fit together.

## First test loop

```bash
./scripts/setup.sh
```

This installs the core apt packages, links the configs, and then runs a lightweight verification check.

It also tries to set Zsh as your default login shell, so new terminals open Zsh automatically.
Packages unavailable in Ubuntu's configured repositories are skipped with a warning.

## Hyprland launch test

From a TTY, run:

```bash
./scripts/start-hyprland.sh
```

It prints the log file path and keeps the output saved under `~/.local/state/dotfiles/hyprland/`.
