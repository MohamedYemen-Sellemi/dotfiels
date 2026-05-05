#!/bin/bash

# Simple Rofi Power Menu

options="\n\n\n"
chosen=$(echo -e "$options" | rofi -dmenu \
  -p "Power" \
  -theme ~/.config/rofi/powermenu/type-2/powermenu.rasi)

case "$chosen" in
"") systemctl poweroff ;;
"") systemctl reboot ;;
"") hyprctl dispatch exit ;;
"") systemctl suspend ;;
esac
