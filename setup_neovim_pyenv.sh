#!/bin/sh

paru -S neovim ripgrep unzip nvm pyenv pyenv-virtualenv --needed --noconfirm

source /usr/share/nvm/init-nvm.sh

nvm install --lts
nvm use --lts
npm install -g neovim

export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"
eval "$(pyenv virtualenv-init -)"

pyenv install 3.13
pyenv virtualenv 3.13 neovim-3.13
pyenv activate neovim-3.13
pip install pynvim
pyenv deactivate neovim-3.13
