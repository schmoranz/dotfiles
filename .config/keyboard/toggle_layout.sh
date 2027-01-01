#!/bin/bash
set -euo pipefail
export DISPLAY=${DISPLAY:-:0}
export XAUTHORITY=${XAUTHORITY:-$HOME/.Xauthority}

state_file="$HOME/.cache/kbd_layout_state"

current="se"

if [ -f "$state_file" ]; then
  read -r current < "$state_file" || current="se"
fi

if [ "$current" != "se" && "$current" != "jp" ]; then
  current="se"
fi

if [ "$current" = "se" ]; then
  target="jp"
else
  target="se"
fi

if [ "$target" = "jp" ]; then
  setxkbmap jp
  fcitx-remote -c
  notify-send "jp"
else
  setxkbmap se
  fcitx-remote -o
  notify-send "se"
fi

tmp="${state_file}.tmp"
printf '%s\n' "$target" > "$tmp"
mv "$tmp" "$state_file"
