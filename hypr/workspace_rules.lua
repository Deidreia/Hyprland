--[[

This file is responsible for storing all of my custom workspace rules
Version: 6-2-26

--]]


 ----------------------
---| Layout Manager |---
 ----------------------

-- Default Scrolling layout
-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
-- comment, followed by {type}: {default value}, followed by rule
hl.config({
    scrolling = {
        -- When enabled, a single column on a workspace will always span the entire screen.  
            --bool: true
        fullscreen_on_one_column = false,

        -- The default width of a column, [0.1 - 1.0]
            -- Float: 0.5
        column_width = 1,

        -- When a column is focused, what method should be used to bring it into view.
            -- int: (0 | 1)
            -- 0 = center, 1 = fit
        focus_fit_method = 0,

        -- when a window is focused, should the layout move to bring it into view automatically	
            --Bool: true
        follow_focus = true,

        -- when a window is focused, require that at least a given fraction of it is visible 
        -- for focus to follow. Hard input (e.g. binds, clicks) will always follow. [0.0 - 1.0]
            -- Float: 0.4
        follow_min_visible = 0.4,

        -- A comma-separated list of preconfigured widths for colresize +conf/-conf
            -- Str: "0.333, 0.5, 0.667, 1.0"
        explicit_column_widths = "0.333, 0.5, 0.667, 1.0",

        -- When enabled, causes hl.dsp.layout("focus l/r") to wrap around at the beginning and end.
            -- Bool: true
        wrap_focus = true,

        -- When enabled, causes hl.dsp.layout("swapcol l/r") to wrap around at the 
        -- beginning and end.
           -- Bool: true            
        wrap_swapcol = true,

        -- Direction in which new windows appear and the layout scrolls. "left"/"right"/"down"/"up"
            -- Str: "right"
        direction = "right",
    },
})



 ----------------
---| Keybinds |---
 ----------------

mainMod = "SUPER"
hl.bind(mainMod .. " + period", hl.dsp.layout("move +col"))
hl.bind(mainMod .. " + comma", hl.dsp.layout("move -col"))

-- Change the size of the
hl.bind(mainMod .. " + space", hl.dsp.layout("colresize +conf"))

 -------------------------
---| Custom Workspaces |---
 -------------------------
-- Make the game tab a cyclic scrolling workspace
-- TODO add an exception to make steam take up a whole window
hl.workspace_rule({
    workspace = "2",
    layout = "scrolling",
})

