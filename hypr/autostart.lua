--[[
This file contains the programs you wish to start as soon as hyprland starts

 Template:
hl.on("hyprland.start", function () 
    hl.exec_cmd(terminal)
    hl.exec_cmd("nm-applet")
    --hl.exec_cmd("waybar & hyprpaper & firefox") -- Execute waybar, hyprpaper, firefox
end)

Version: 8-1-26
]]

hl.on("hyprland.start", function ()
  -- My stuff
  hl.exec_cmd("/usr/bin/steam") -- Launch Steam
  hl.exec_cmd("discord")  -- Launch discord

  -- Launch spotify after discord opens to ensure it will be discord on the left, and 
  -- spotify on the right
  hl.on("window.open", function (window)
    -- Check to see if discord opened
    if window.title == "Discord" then
      hl.exec_cmd("spotify")
    end
  end)

  -- hl.exec_cmd("kdeconnect")


  -- QOL
  hl.exec_cmd("waybar")   -- Status bar
  hl.exec_cmd("swaync")   -- Notification Daemon
  hl.exec_cmd("/usr/lib/hyprpolkitagent/hyprpolkitagent")     -- GUI polkit

  -- Hyprprograms
  -- hl.exec_cmd("hyprpolkitagent")  -- Authentication Daemon
  hl.exec_cmd("hyprpaper")        -- Desktop Background
  hl.exec_cmd("hyprsunset")       -- Bluelight filter at night
  hl.exec_cmd("hypridle")         -- Start the Idling daemon to save power

end) -- End to the hyprland.start function. DON'T DELETE IT
