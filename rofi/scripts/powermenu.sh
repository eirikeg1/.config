#!/bin/bash

# A simple Rofi-based power menu

options="Reboot\nShutdown\nLogout\nSuspend"

selected_option=$(echo -e "$options" | rofi -dmenu -i -p "Power Menu")

case "$selected_option" in
    "Shutdown")
        systemctl poweroff
        ;;
    "Reboot")
        systemctl reboot
        ;;
    "Logout")
        i3-msg exit
        ;;
    "Suspend")
        systemctl suspend
        ;;
esac
