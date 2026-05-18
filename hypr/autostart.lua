--[[
This file contains the programs you wish to start as soon as hyprland starts

 Template:
hl.on("hyprland.start", function () 
    hl.exec_cmd(terminal)
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("waybar & hyprpaper & firefox") -- Execute waybar, hyprpaper, firefox
end)

Version: 5-13-26
]]


hl.on("hyprland.start", function ()
    hl.exec_cmd("mpd")      -- Music Player Daemon
    hl.exec_cmd("waybar")   -- Status bar
    hl.exec_cmd("swaync")   -- Notification Daemon
    hl.exec_cmd("hyprpolkitagent")      -- Authentication Daemon
    hl.exec_cmd("hyprpaper")        -- Desktop Background
    hl.exec_cmd("hyprsunset")       -- Bluelight filter at night
end)
