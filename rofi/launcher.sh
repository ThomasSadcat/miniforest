#!/bin/bash

# 1. Fetch live system stats
HOST=$(uname -n)
UPTIME=$(uptime -p | sed 's/up //')
RAM=$(free -h | awk '/^Mem:/ {print $3 " / " $2}')
PKGS=$(pacman -Q | wc -l)

# 2. Format the output (the \n creates the line breaks)
SYS_TEXT="󰣇  Arch Linux\n󰒋  $HOST\n󰔛  Uptime: $UPTIME\n󰍛  RAM: $RAM\n󰏗  Pkgs: $PKGS"

# 3. Launch Rofi and dynamically overwrite the placeholder text
pkill rofi || rofi -show drun -theme-str "textbox-sys { content: \"$SYS_TEXT\"; }"
