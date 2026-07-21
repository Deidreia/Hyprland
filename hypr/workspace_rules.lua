--[[

This file is responsible for storing all of my custom workspace rules, and their relevant
keybinds.

Version: 7-20-26

--]]

local monitors = hl.get_monitors()
local num_monitors = #monitors


 ---------------------------------
---| Custom Workspaces / Rules |---
 ---------------------------------

 -- Make the game tab a cyclic scrolling workspace
hl.workspace_rule({
    workspace = "2",
    layout = "scrolling",
})


if num_monitors >= 1 then
    -- Move Discord and Spotify to the second monitor
    hl.workspace_rule({
      workspace = "3",
      monitor = "DP-2",
    })
end


hl.workspace_rule({
    workspace = "4",
    -- layout = "lua:cyclic",
    layout = "scrolling",
    on_created_empty = "fish -c \"/home/dannyf/.config/hypr/scripts/make_email.fish\"",
    
})
