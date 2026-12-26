# Interactive Zsh configuration

setopt autocd
setopt append_history
setopt hist_ignore_dups
setopt hist_reduce_blanks
setopt share_history
setopt interactive_comments

HISTSIZE=10000
SAVEHIST=10000
HISTFILE="${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history"

mkdir -p "$(dirname "$HISTFILE")"

autoload -Uz compinit
if [[ -n "${ZSH_COMPDUMP:-}" ]]; then
  compinit -d "$ZSH_COMPDUMP"
else
  compinit
fi

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

bindkey -e

autoload -U colors && colors

function _source_if_exists() {
  local file
  for file in "$@"; do
    [[ -r "$file" ]] && source "$file" && return 0
  done
  return 1
}

_source_if_exists \
  /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh \
  /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh \
  /usr/share/zsh-autosuggestions/zsh-autosuggestions.plugin.zsh

_source_if_exists \
  /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
  /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

_source_if_exists \
  /usr/share/doc/fzf/examples/key-bindings.zsh \
  /usr/share/fzf/key-bindings.zsh \
  /usr/share/fzf/shell/key-bindings.zsh

_source_if_exists \
  /usr/share/doc/fzf/examples/completion.zsh \
  /usr/share/fzf/completion.zsh \
  /usr/share/fzf/shell/completion.zsh

_source_if_exists \
  /usr/share/zsh/site-functions/_zsh_completions \
  /usr/share/zsh-completions/zsh-completions.zsh

if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
fi

if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
else
  PROMPT='%F{#c4a7e7}%n@%m%f:%F{#9ccfd8}%~%f %# '
fi

export STARSHIP_CONFIG="$HOME/.config/starship.toml"

if [[ -o interactive ]] && command -v fastfetch >/dev/null 2>&1 && [[ -z "${TMUX:-}" ]]; then
  fastfetch
fi

alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias ..='cd ..'
alias ...='cd ../..'

alias cat='batcat'

alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
