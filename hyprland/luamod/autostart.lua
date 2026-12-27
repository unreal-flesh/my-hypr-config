-------------------
---- AUTOSTART ----
-------------------

   hl.on("hyprland.start", function () 
     hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
     hl.exec_cmd("awww-daemon")
     -- hl.exec_cmd("swaync") Its already called from waybar --
     hl.exec_cmd("hypridle")
     hl.exec_cmd("pypr")
     hl.exec_cmd("nm-applet")
     hl.exec_cmd("bash ~/.config/waybar/scripts/launch.sh")
   end)
