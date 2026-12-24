#!/bin/bash
set -e
here=$(cd "$(dirname "$0")" && pwd)

# Vim with clipboard support, plus my config (old one kept as ~/.vim.bak)
sudo apt-get update
sudo apt-get install -y vim-gtk3
if [[ -e ~/.vim && ! -L ~/.vim ]]; then mv -T --backup=numbered ~/.vim ~/.vim.bak; fi
ln -sfn "$here/vim" ~/.vim

"$here/keys.sh"
