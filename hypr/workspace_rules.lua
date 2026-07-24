--[[

This file is responsible for storing all of my custom workspace rules, and their relevant
keybinds.

Version: 7-20-26

--]]

--local utils = require("utils")

local monitors = hl.get_monitors()
local num_monitors = #monitors


 ---------------------------------
---| Custom Workspaces / Rules |---
 ---------------------------------

-- Workspace 1 lives exclusively on the left monitor
hl.workspace_rule({
  workspace = "1",
  monitor = "DP-3",
})

-- TODO Make the game tab a cyclic scrolling workspace
hl.workspace_rule({
    workspace = "2",
    layout = "scrolling",
    monitor = "DP-3",
})


--if utils.num_monitors >= 1 then
if num_monitors >= 1 then
    -- Move Discord and Spotify to the second monitor
    hl.workspace_rule({
      workspace = "3",
      layout = "scrolling",
      monitor = "DP-2",
    })
end


hl.workspace_rule({
    workspace = "4",
    -- layout = "lua:cyclic",
    layout = "scrolling",
    on_created_empty = "fish -c \"/home/dannyf/.config/hypr/scripts/open_firefox.fish\"",
    
})
