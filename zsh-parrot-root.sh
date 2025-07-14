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

PROMPT='%F{red}┌─[%F{red}%n%f@%F{38;5;81}%m%f%F{red}][%F{green}%~%f%F{red}]%f
%F{red}└──╼ %F{yellow}#%f '

# Histórico aprimorado
HISTFILE=~/.zsh_history
HISTSIZE=5000
SAVEHIST=5000

setopt INC_APPEND_HISTORY          # Salva cada comando assim que executado
setopt SHARE_HISTORY               # Compartilha histórico entre abas
setopt HIST_IGNORE_ALL_DUPS        # Remove duplicatas
setopt HIST_REDUCE_BLANKS          # Remove espaços em branco extras
setopt HIST_VERIFY                 # Permite editar antes de executar do hist
setopt EXTENDED_HISTORY            # Salva tempo de execução

# Autocomplete inteligente
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Syntax highlighting
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Aliases úteis
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh

EOF

source ~/.zshrc
