--[[

This file is responsible for storing all of the layouts, and documentation about them.
Version: 6-2-26

--]]

 ------------------------
---| Built In Layouts |---
 ------------------------

-- Dwindle layout
-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
    dwindle = {
        -- 0 -> split follows mouse (Default)
        -- 1 -> always split to the left (new = left or top) 
        -- 2 -> always split to the right (new = right or bottom)
        force_split = 0,  -- int

        -- if enabled, the split (side/top) will not change regardless 
        -- of what happens to the container. (Default = false)
        preserve_split = false, 

        -- if enabled, allows a more precise control over the window split direction based on 
        -- the cursor’s position. The window is conceptually divided into four triangles, 
        -- and cursor’s triangle determines the split direction. This feature also 
        -- turns on preserve_split. (Default = false)
        smart_split = true,

        -- if enabled, resizing direction will be determined by the mouse’s position on the 
        -- window (nearest to which corner). Else, it is based on the window’s tiling position.
        smart_resizing = true,

        -- if enabled, makes the preselect direction persist until either this mode is 
        -- turned off, another direction is specified, or a non-direction is 
        -- specified (anything other than l,r,u/t,d/b)
        permanent_direction_override = false,

        -- specifies the scale factor of windows on the special workspace 
        -- (Float [0 - 1]) (Default = 1)
        special_scale_factor = 1,

        -- specifies the auto-split width multiplier. Multiplying window size is useful on 
        -- widescreen monitors where window W > H even after several splits. (Default = true)
        split_width_multiplier = true,

        -- whether to prefer the active window or the mouse position for splits (Default = true)
        use_active_for_splits = true,

        -- the default split ratio on window open. 1 means even 50/50 split. [0.1 - 1.9]
        -- (Default = 1)
        default_split_ratio = 1.0,

        -- specifies which window will receive the split ratio. 
        -- 0 -> directional (the top or left window) (Default)
        -- 1 -> the current window
        split_bias = 0,


        -- bindm movewindow will drop the window more precisely depending on where your mouse is.
        -- (Default = false)
        precise_mouse_move = false,
    },
})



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

mainMod = "SUPER"                                                                                    
hl.bind(mainMod .. " + period", hl.dsp.layout("move +col"))
hl.bind(mainMod .. " + comma", hl.dsp.layout("move -col"))

-- Change the size of the column
hl.bind(mainMod .. " + space", hl.dsp.layout("colresize +conf")) 

 ----------------------
---| Custom Layouts |---
 ----------------------

-- Cyclic tape ("lua:cyclic" to use)
-- WIP

hl.layout.register("cyclic", {
    recalculate = function(ctx)
        local num_windows = #ctx.targets

        hl.notification.create({ text = "cyclic test", duration = 3000})

        for i, target in ipairs(ctx.targets) do
            target:place(ctx:column(i, num_windows))
        end

    end,
})

