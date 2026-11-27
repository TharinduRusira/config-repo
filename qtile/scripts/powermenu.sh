#!/usr/bin/env bash

options="
    󰤄  Sleep
    󰒲  Hibernate
    󰑓  Reboot
    󰐥  Shutdown
    󰍃  Logout"

choice=$(echo -e "$options" | rofi -dmenu -i -p "Power" -theme-str 'window {width: 220px;}')

case "$choice" in
    *Sleep)     systemctl suspend-then-hibernate ;;
    *Hibernate)  systemctl hibernate ;;
    *Reboot)    systemctl reboot ;;
    *Shutdown)   systemctl poweroff ;;
    *Logout)    qtile cmd-obj -o cmd -f shutdown ;;
esac

