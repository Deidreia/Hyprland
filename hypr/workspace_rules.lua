--[[

This file is responsible for storing all of my custom workspace rules, and their relevant
keybinds.

Version: 6-2-26

--]]

 ---------------------------------
---| Custom Workspaces / Rules |---
 ---------------------------------
-- Make the game tab a cyclic scrolling workspace
hl.workspace_rule({
    workspace = "2",
    layout = "scrolling",
})

hl.workspace_rule({
    workspace = "4",
    layout = "lua:cyclic",
})
