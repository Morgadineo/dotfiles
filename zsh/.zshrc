# =============================================================================
# EXPORTAÇÃO DE VARIÁVEIS DE AMBIENTE E PATH
# =============================================================================

export ZSH="$HOME/.oh-my-zsh"
export EDITOR="nvim"

# Garantir ordem e precedência no PATH
export PATH="$HOME/.local/bin:$HOME/bin:$PATH"

DISABLE_AUTO_TITLE="true"
HIST_STAMPS="dd/mm/yyyy"

# Desativar tema padrão do Oh My Zsh para não conflitar com Oh-My-Posh
ZSH_THEME=""

# =============================================================================
# OH MY ZSH & PLUGINS
# =============================================================================

plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

# Configuração de cores para auto-completion
zstyle ':completion:*' list-colors "${(@s.:.)LS_COLORS}"
autoload -Uz compinit
compinit

# =============================================================================
# ALIASES
# =============================================================================

alias back='function _back() { for ((i=0; i<$1; i++)); do ..; done; }; _back'
alias py='python3'
alias mat="cd /mnt/Malamute\ do\ Alaska/Estudos/Materias/"
alias grv="/usr/local/bin/grv"
alias c='printf "\\033c"'
alias lib="cd /mnt/Malamute\ do\ Alaska/Estudos/Livros"
alias tw="taskwarrior-tui"
alias init="nvim ~/.config/nvim/init.lua"
alias vi="nvim"
alias run="c && python3"
alias lg="lazygit"

# =============================================================================
# TOKENS, SENHAS ou CHAVES
# =============================================================================
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

# =============================================================================
# GERENCIADORES DE AMBIENTE (NVM / SDKMAN)
# =============================================================================

# NVM
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# SDKMAN
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

# =============================================================================
# INICIALIZAÇÃO DO PROMPT (DEVE SER A ÚLTIMA LINHA)
# =============================================================================
eval "$(oh-my-posh init zsh --config https://github.com/JanDeDobbeleer/oh-my-posh/blob/main/themes/tonybaloney.omp.json)"
