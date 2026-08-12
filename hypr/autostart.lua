--[[
This file contains the programs you wish to start as soon as hyprland starts

 Template:
hl.on("hyprland.start", function () 
    hl.exec_cmd(terminal)
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("waybar & hyprpaper & firefox") -- Execute waybar, hyprpaper, firefox
end)

Version: 8-1-26
]]

hl.on("hyprland.start", function ()
  -- My stuff
  hl.exec_cmd("steam")    -- Lanuch Steam
  hl.exec_cmd("discord")  -- Launch discord

  -- Launch spotify after discord opens to ensure it will be discord on the left, and 
  -- spotify on the right
  hl.on("window.open", function (window)
    -- Check to see if discord opened
    if window.title == "Discord" then
      hl.exec_cmd("spotify")
    end
  end)

  hl.exec_cmd("kdeconnect")
  

  -- QOL
  hl.exec_cmd("waybar")   -- Status bar
  hl.exec_cmd("swaync")   -- Notification Daemon
  hl.exec_cmd("/usr/lib/hyprpolkitagent/hyprpolkitagent")     -- GUI polkit

  -- Hyprprograms
  hl.exec_cmd("hyprpolkitagent")  -- Authentication Daemon
  hl.exec_cmd("hyprpaper")        -- Desktop Background
  hl.exec_cmd("hyprsunset")       -- Bluelight filter at night
  hl.exec_cmd("hypridle")         -- Start the Idling daemon to save power
  hl.exec_cmd("hyprpolkitagent")  -- Polkit agent for GUI applications

  -- Email clients
  --hl.exec_cmd("firefox -private-window 'github.com'")
    
end) -- End to the hyprland.start function. DON'T DELETE IT





-- Commented out to show syntax, and not use resources everytime a window is opened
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
