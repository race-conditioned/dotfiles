#!/bin/bash

# Check if waybar is running
if pgrep -x "waybar" > /dev/null; then
    # Kill all waybars
    pkill waybar
else
    # Launch both bars
    waybar & 
    waybar --config ~/.config/HyprV/waybar/conf/v4-config-bottom.jsonc &
fi

