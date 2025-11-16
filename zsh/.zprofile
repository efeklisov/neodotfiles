[[ -f ~/.zshrc ]] && . ~/.zshrc

export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"
eval "$(pyenv virtualenv-init -)"

export PATH="$HOME/.local/share/bob/nvim-bin:$PATH"

source /usr/share/nvm/init-nvm.sh
