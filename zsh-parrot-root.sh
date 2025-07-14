#!/bin/bash
cat << 'EOF' > ~/.zshrc
autoload -U colors && colors
setopt prompt_subst

LIGHT_BLUE=$'%{\e[38;5;81m%}'

precmd () {
  if [[ $? -eq 0 ]]; then
    STATUS=""
  else
    STATUS="%F{red}[✗]%f"
  fi
}

PROMPT=$'%F{red}┌─${STATUS}[%F{red}%n%f@'${LIGHT_BLUE}'%m%f%F{red}][%F{green}%~%f%F{red}]\n└──╼ %F{yellow}#%f '

HISTFILE=~/.zsh_history
HISTSIZE=1000
SAVEHIST=1000

alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

setopt CORRECT
autoload -Uz compinit && compinit
EOF

source ~/.zshrc
