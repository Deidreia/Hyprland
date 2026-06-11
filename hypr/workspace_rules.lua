--[[

This file is responsible for storing all of my custom workspace rules
Version: 6-2-26

--]]

 ---------------------------------
---| Custom Workspaces / Rules |---
 ---------------------------------
-- Make the game tab a cyclic scrolling workspace
-- TODO add an exception to make steam take up a whole window
hl.workspace_rule({
    workspace = "2",
    layout = "scrolling",
})


 ----------------
---| Keybinds |---
 ----------------

mainMod = "SUPER"
hl.bind(mainMod .. " + period", hl.dsp.layout("move +col"))
hl.bind(mainMod .. " + comma", hl.dsp.layout("move -col"))

-- Change the size of the column
hl.bind(mainMod .. " + space", hl.dsp.layout("colresize +conf"))
