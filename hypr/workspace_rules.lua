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

--- Workspace 1 lives exclusively on the left monitor
hl.workspace_rule({
  workspace = "1",
  monitor = "DP-3",
  default = true,
})

--- Workspace 2
-- TODO Make the game tab a cyclic scrolling workspace
hl.workspace_rule({
  workspace = "2",
  layout = "scrolling",
  monitor = "DP-3",
})

--- Workspace 3
hl.workspace_rule({
    workspace = "3",
    layout = "scrolling",
    monitor = "DP-2",
  })

--- Workspace 4
hl.workspace_rule({
  workspace = "4",
  -- layout = "lua:cyclic",
  layout = "scrolling",
  on_created_empty = "fish -c \"/home/dannyf/.config/hypr/scripts/open_firefox.fish\"",
})

-- Workspace 5
hl.workspace_rule({
  workspace = "5",
  layout = "lua:cyclic",  
})

-- Workspace 10 (Games)
hl.workspace_rule({
  workspace = "10",
  monitor = "DP-3"
})

-- TODO When workspace 4 is selected, check to see if you have both instances (home/wcu) running,
-- if you're missing one, spawn it in. CHECK ALL WORKSPACES
-- TODO make it so that workspace 4 goes to whatever monitor the mouse is on
