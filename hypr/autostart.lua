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
    hl.exec_cmd("spotify", {workspace = "4 silent"})    -- Launch spotify in the 4th workspace
end)

-- Commented out to show syntax, and not use resources
--[[
-- Even that happens on a window getting opened
hl.on("window.open", function (window)
  -- Check to see if a newly created window is spotify
  if string.find(window.title, "Spotify") then
    hl.notification.create({ text = window.title .. " launched", duration = 3000, icon = 5 })
--    hl.dispatch(hl.dsp.window.float({ action = "set" }))
--    hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
  end
end)
]]

