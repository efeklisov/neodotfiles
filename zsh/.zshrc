export EDITOR='nvim'

HISTSIZE=200000
SAVEHIST=200000
HISTFILE=~/.zsh_history

setopt APPEND_HISTORY
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_FIND_NO_DUPS

alias v="nvim"

alias git="git.exe"
alias lazygit="lazygit.exe"

PROMPT='%F{magenta}%~%f %F{blue}%#%f '

source <(fzf --zsh)
