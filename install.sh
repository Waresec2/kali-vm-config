#!/bin/bash
set -e
here=$(cd "$(dirname "$0")" && pwd)

# Vim with clipboard support, plus your config (old one kept as ~/.vim.bak)
sudo apt-get update
sudo apt-get install -y vim-gtk3
if [[ -e ~/.vim && ! -L ~/.vim ]]; then mv -T --backup=numbered ~/.vim ~/.vim.bak; fi
ln -sfn "$here/vim" ~/.vim

# Super+Left/Right switches workspace, Shift brings the window along
key() { xfconf-query -c xfce4-keyboard-shortcuts -p "/xfwm4/custom/$1" -n -t string -s "$2"; }
key '<Super>Left'         left_workspace_key
key '<Super>Right'        right_workspace_key

# Xfce only honours one shortcut per action.
for k in Left Right; do
  xfconf-query -c xfce4-keyboard-shortcuts -p "/xfwm4/custom/<Primary><Alt>$k" -r 2>/dev/null || true
  xfconf-query -c xfce4-keyboard-shortcuts -p "/xfwm4/custom/<Super>$k" -r 2>/dev/null || true
done

key '<Shift><Super>Left'  move_window_left_workspace_key
key '<Shift><Super>Right' move_window_right_workspace_key
xfconf-query -c xfwm4 -p /general/workspace_count -n -t int -s 4
xfconf-query -c xfwm4 -p /general/wrap_cycle -n -t bool -s true
