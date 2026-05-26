-- Expressions can be used to place a floating window in a specific place (it seems)

--[[
 - This section is all of the programs that have custom rules
]]

-- Steam (Main)
hl.window_rule({
  match = {
    class = "steam"
  },
  workspace = "3 silent"
})

-- Steam (Friends)
hl.window_rule({
  match = {
    class = "steam",
    title = "Friends List"
  },
  workspace = "3 silent",
  float = true,
})

-- Steam (Settings)
hl.window_rule({
  match = {
    class = "steam",
    title = "Steam Settings"
  },
  workspace = "3 silent",
  float = true,
})

-- Spotify
hl.window_rule({
  match = {
    class = "Spotify"
  },
  workspace = "4 silent"
})


-- waybar audio popup panel
hl.window_rule({
    name = "Custom volume control panel for Waybar",
    match = {
        title = "Volume Control"
    },
    float = true,
    -- 20 is gap out (gap between window and monitor border), 33 is waybar height
    move = { "monitor_w - window_w - 20 ", "(monitor_h / window_h) + 33 + 20" },
    no_initial_focus = true,
})

--[[
--Add different applications to different places depending on how many monitors are connected
]]
local monitors = hl.get_monitors()  -- Get a list of monitors                                    
local num_monitors = #monitors      -- Get the number of monitors from the list                  

--hl.notification.create({ text = "Total monitors: " .. num_monitors, duration = 10000 })

if num_monitors == 0 then                                                                         
    hl.window_rule({
      match = {
        class = "discord"
      },
      workspace = "4 silent"
    })
else
    hl.window_rule({
      match = {
        class = "discord"
      },
      workspace = "5 silent"
    })
end



--[[
-- This section is for killing specific windows if they've lost focus
]]
hl.on("window.active", function(window)
    -- hl.notification.create({ text = "Window focused: " .. window.title, timeout = 2000 })

    -- Volume Control panel for waybar
    if window.title == "Volume Control" then
        -- Don't forget escape characters, `\`
        hl.exec_cmd("fish -c \"/home/dannyf/.config/hypr/scripts/kill_after_focus_loss 'Volume Control'\"")
    end    

end)



