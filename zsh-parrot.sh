# Enable colors and completion
autoload -U colors && colors
autoload -Uz compinit && compinit

# Prompt personalizado com cores fortes e destacadas
PROMPT='%F{red}┌─[%F{82}%n%f@%F{45}%m%F{red}][%F{82}%~%f%F{red}]
└──╼ %F{226}%(!.#.$)%f '

# Corrige digitação automática
setopt CORRECT

# Histórico
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt INC_APPEND_HISTORY SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_REDUCE_BLANKS

# Autocompletar inteligente
zstyle ':completion:*' menu select
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{226}-- %d --%f'

# Aliases úteis
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# Cores fortes para o LS (opcional)
export LS_COLORS='di=1;36:ln=1;35:so=1;32:pi=1;33:ex=1;31:bd=34;46:cd=34;43:su=30;41:sg=30;46:tw=30;42:ow=30;43'

# Plugins
if [ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
  source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=45'  # Azul claro para autosuggestions
fi

if [ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then
  source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
  # Cores fortes para syntax highlighting
  ZSH_HIGHLIGHT_STYLES[default]=fg=82
  ZSH_HIGHLIGHT_STYLES[unknown-token]=fg=196
  ZSH_HIGHLIGHT_STYLES[reserved-word]=fg=45
  ZSH_HIGHLIGHT_STYLES[alias]=fg=82
  ZSH_HIGHLIGHT_STYLES[builtin]=fg=45
  ZSH_HIGHLIGHT_STYLES[function]=fg=82
  ZSH_HIGHLIGHT_STYLES[command]=fg=82
  ZSH_HIGHLIGHT_STYLES[precommand]=fg=45
  ZSH_HIGHLIGHT_STYLES[commandseparator]=fg=226
  ZSH_HIGHLIGHT_STYLES[hashed-command]=fg=82
  ZSH_HIGHLIGHT_STYLES[path]=fg=45
  ZSH_HIGHLIGHT_STYLES[globbing]=fg=226
  ZSH_HIGHLIGHT_STYLES[history-expansion]=fg=45
  ZSH_HIGHLIGHT_STYLES[single-hyphen-option]=fg=226
  ZSH_HIGHLIGHT_STYLES[double-hyphen-option]=fg=226
  ZSH_HIGHLIGHT_STYLES[back-quoted-argument]=fg=45
  ZSH_HIGHLIGHT_STYLES[single-quoted-argument]=fg=226
  ZSH_HIGHLIGHT_STYLES[double-quoted-argument]=fg=226
  ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]=fg=45
  ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]=fg=45
  ZSH_HIGHLIGHT_STYLES[assign]=fg=45
fi