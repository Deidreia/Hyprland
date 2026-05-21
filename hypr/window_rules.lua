-- Expressions can be used to place a floating window in a specific place (it seems)

--[[
 - This section is all of the programs that have custom rules
]]

-- Steam
hl.window_rule({
  match = {
    class = "steam"
  },
  workspace = "3 silent"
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
    --20 is gap out, 33 is waybar height
    move = { "monitor_w - window_w - 20 ", "(monitor_h / window_h)" },
    focus_on_activate = true,    
})

-- Add different applications to different places depending on how many monitors are connected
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
hl.on("window.active", function(window)
    hl.exec_cmd("fish -c ~.config/hypr/close_after_focus_loss.sh")


    local activated = false
    local app_to_kill = "Nothing"

    if window.title == "Volume Control" then
        activated = true
        app_to_kill = window.title
    end

[
    hl.notification.create({ text = "App to kill: " .. app_to_kill, duration = 3000, icon = 5 })

    if activated == true then
        hl.notification.create({ text = "activated: true", duration = 3000, icon = 5 })
    else
        hl.notification.create({ text = "activated: false", duration = 3000, icon = 5 })
    end


    -- Check to make sure the current window isn't one of the ones you want to kill
    if window.title == app_to_kill and focus == false then
        -- Check to see if what you want to kill is running
        --hl.notification.create({ text = "active window" .. window.title, duration = 3000, icon = 5 })
        --hl.dispatch(hl.dsp.window.close("org.pulseaudio.pavucontrol"))
        
    end

end)

]]

