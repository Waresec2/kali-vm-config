#!/bin/bash
# Apply my i3 keybinds (the i3-keys file) to Kali's Xfce desktop.
# Run from a terminal on the Kali desktop. Safe to run again.
cd "$(dirname "$0")" || exit 1
q() { xfconf-query -c xfce4-keyboard-shortcuts "$@"; }

# drop every shortcut in a group (xfwm4 or commands) that does this action
drop() {
  q -lv | awk -v p="/$1/custom/" -v a="$2" \
    'index($1, p) == 1 { k = $1; $1 = ""; sub(/^ +/, ""); if ($0 == a) print k }' |
    while read -r path; do q -p "$path" -r -R; done
}
# bind xfwm4|commands KEY ACTION: frees the key, and leaves one key per action
bind() {
  drop "$1" "$3"
  q -p "/commands/custom/$2" -r -R 2>/dev/null
  q -p "/xfwm4/custom/$2" -r -R 2>/dev/null
  q -p "/$1/custom/$2" -n -t string -s "$3"
}

# --- clean up Kali defaults ---
q -p /commands/custom/Super_L -r 2>/dev/null
for a in add_workspace_key del_workspace_key; do drop xfwm4 $a; done
for n in 5 6 7 8 9 10 11 12; do
  drop xfwm4 workspace_${n}_key; drop xfwm4 move_window_workspace_${n}_key
done

# --- workspaces (the host keeps Super+number) ---
xfconf-query -c xfwm4 -p /general/workspace_count -n -t int -s 4
xfconf-query -c xfwm4 -p /general/wrap_cycle -n -t bool -s true
bind xfwm4 '<Super>Left'         left_workspace_key
bind xfwm4 '<Super>Right'        right_workspace_key
bind xfwm4 '<Shift><Super>Left'  move_window_left_workspace_key
bind xfwm4 '<Shift><Super>Right' move_window_right_workspace_key

# --- import from i3 ---
while read -r word combo action; do
  [[ $word == bindsym && $combo == '$mod+'* ]] || continue
  key=${combo#'$mod+'}
  case "$key" in *Left|*Right|*Up|*Down) continue ;; esac
  case "$key" in
    Shift+*) key="<Shift><Super>${key#Shift+}" ;;
    *)       key="<Super>$key" ;;
  esac
  case "$action" in
    exec*alacritty*)      bind commands "$key" 'exo-open --launch TerminalEmulator' ;;
    exec*rofi*)           bind commands "$key" 'xfce4-appfinder' ;;
    exec*lock-session*)   bind commands "$key" 'xflock4' ;;
    kill)                 bind xfwm4 "$key" close_window_key ;;
    'fullscreen toggle')  bind xfwm4 "$key" fullscreen_key ;;
    'mode "resize"')      bind xfwm4 "$key" resize_window_key ;;
    'move left'|'move right'|'move up'|'move down')
                          bind xfwm4 "$key" "tile_${action#move }_key" ;;
    'move container to workspace number $ws'[1-4])
                          bind xfwm4 "$key" "move_window_workspace_${action: -1}_key" ;;
    *) continue ;;
  esac
  echo "$key  ->  $action"
done < i3-keys
