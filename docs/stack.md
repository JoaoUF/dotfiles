# Stack map

## UI / desktop layer

- **Hyprland**: Wayland compositor and window manager

## Terminal layer

- **kitty**: terminal emulator
- **zsh** or **bash** or **fish**: shell
- **tmux**: terminal multiplexer

## Prompt / shell customization layer

- **oh-my-zsh**: Zsh framework for plugins/themes
- **starship**: cross-shell prompt

## Terminal apps

- **nvim**: text editor
- **yazi**: file browser

## Typical flow

```txt
Hyprland
  └── kitty
        └── zsh
              └── tmux
                    ├── nvim
                    ├── yazi
                    └── CLI tools
```

## Rules of thumb

- use **kitty** for the window
- use **zsh** for interactive shell behavior
- use **tmux** for persistent sessions and panes
- use **oh-my-zsh** only if you want a plugin-heavy Zsh setup
- use **starship** if you want a prompt without tying yourself to one shell
