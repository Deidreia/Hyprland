-- Expressions can be used to place a floating window in a specific place (it seems)

--[[
 - This section is all of the programs that have custom rules
]]

-- TODO custom rules for steam for items on the bottom/top halves of the page

-- Steam (Main)
hl.window_rule({
  match = {
    class = "steam",
  },
  workspace = "2 silent",
  float = false,
  suppress_event = "activate"
})


-- Steam (Main 2); The updater doesn't have a class?
hl.window_rule({
  match = {
    title = "Steam"
  },
  workspace = "2 silent",
})


-- Steam (Everything else)
hl.window_rule({
    match = {
        class = "steam",
        title = "negative:Steam"
    },
    float = true,
    --move = { "cursor_x", "monitor_h / 2" }
})


-- Steam (Settings)
hl.window_rule({
  match = {
    class = "steam",
    title = "Steam Settings"
  },
  move = { "cursor_x", "cursor_y" }
})


-- Steam (Friends list)
hl.window_rule({
  match = {
    class = "steam",
    title = "Friends List",
  },
  move = { "cursor_x - window_w", "cursor_y - window_h" }
})


-- Steam (Games)
hl.window_rule({
    match = {
        class = "steam_app_[0-9]+"
    },
    workspace = "10",
})



-- Spotify
hl.window_rule({
  match = {
    class = "Spotify"
  },
  workspace = "3 silent", 
  move = {"monitor_w / 10", "monitor_h"}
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
    pin = true,
})


-- Calculator
hl.window_rule({
    match = {
        title = "KCalc"
    },
    float = true,
    move = { "cursor_x - (window_w / 2)", "cursor_y / 2" },
})


-- GUI file explorer
hl.window_rule({
  match = {
    class = "org.kde.dolphin"
  },
  float = true,
  move = { "cursor_x", "monitor_h / 3"}
})

-- Every preconfigured floating window
--[[
-- This actually applies to EVERY window, it seems
hl.window_rule({
    match = {
        title = "[a-zA-A0-9]+"
    },
    float = true,
    move = { "cursor_x - (window_w / 2)", "cursor_y / 2" },
})


--[[
 - Add different applications to different places depending on how many monitors are connected
]]
local monitors = hl.get_monitors()  -- Get a list of monitors                                    
local num_monitors = #monitors      -- Get the number of monitors from the list                  

--hl.notification.create({ text = "Total monitors: " .. num_monitors, duration = 10000 })

if num_monitors == 0 then
    hl.window_rule({
      match = {
        class = "discord"
      },
      workspace = "3 silent"
    })
else
    hl.window_rule({
      match = {
        class = "discord"
      },
      workspace = "4 silent"
    })
end



--[[
 - This section is for when certain windows come into or go out of focus after their creation
 - Don't forget escape characters, `\`
--]]
hl.on("window.open", function(window)
    -- Kill the Volume Control panel for waybar after focus loss
    if window.title == "Volume Control" then
      hl.exec_cmd("fish -c \"/home/dannyf/.config/hypr/scripts/kill_after_focus_loss 'Volume Control'\"")
    end

end)



--[[
 - This section is for when certain windows are shutdown.
--]]
hl.on("window.close", function(window)
    -- Move back to steam after killing a steam game
    if string.find(window.class, "steam_app_") then
      hl.dispatch(hl.dsp.focus({ workspace = "2" }))
    end

end)

