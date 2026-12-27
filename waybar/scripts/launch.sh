#!/bin/bash

#------Segun claude esta mmda no va-----#
#killall -9 waybar 
#killall -9 swaync 

#waybar &

#waybar -c ~/.config/waybar/config_dock.jsonc &

#swaync &
#------Segun claude esta mmda no va-----#

killall waybar 2>/dev/null
systemctl --user reset-failed swaync 2>/dev/null
systemctl --user start swaync

#sleep 1

waybar &
