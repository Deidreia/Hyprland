--[[

This file is responsible for storing all of my custom workspace rules, and their relevant
keybinds.

Version: 12-14-26

--]]


-- local monitors = hl.get_monitors()
-- local num_monitors = #monitors
-- local workspaces = hl.get_workspaces()
-- local num_workspaces = #workspaces

local left_monitor = "desc: Microstep MAG 271QPX E2"
local right_monitor = "desc: LG Electronics 27GL850 006NTBK5D877"

 ---------------------------------
---| Custom Workspaces / Rules |---
 ---------------------------------

--- Workspace 1 lives exclusively on the left monitor
hl.workspace_rule({
  workspace = "1",
  monitor = left_monitor,
  default = true,
})

--- Workspace 2
-- TODO Make the game tab a cyclic scrolling workspace
hl.workspace_rule({
  workspace = "2",
  layout = "scrolling",
  monitor = left_monitor,
})

--- Workspace 3
hl.workspace_rule({
    workspace = "3",
    layout = "scrolling",
    monitor = right_monitor,
  })

--- Workspace 4
hl.workspace_rule({
  workspace = "4",
  -- layout = "lua:cyclic",
  layout = "scrolling",
})

-- When the 4th workspace is opened, and it is empty, open firefox
hl.on("workspace.created", function(ws)
  if ws.name == "4" and ws.is_empty then
    os.execute("fish -c \"/home/dannyf/.config/hypr/scripts/open_firefox.fish\"")
  end
end
)


-- Workspace 5
hl.workspace_rule({
  workspace = "5",
  layout = "lua:cyclic",
})

-- Workspace 10 (Games)
hl.workspace_rule({
  workspace = "10",
  -- monitor = "DP-7"
})

-- TODO When workspace 4 is selected, check to see if you have both instances (home/wcu) running,
-- if you're missing one, spawn it in. CHECK ALL WORKSPACES
-- TODO make it so that workspace 4 goes to whatever monitor the mouse is on


-- Move the selected workspace (via keybind) the the selected diplay (via mouse)
for curr_workspace = 0, 9 do
  hl.bind("SUPER + T + " .. curr_workspace, function()
    local curr_monitor = hl.get_monitor_at_cursor()
    local move

    -- Check to make sure we have our cursor on a monitor
    if curr_monitor~= nil then
      -- Check to see if we can perform the move
      move = hl.dsp.workspace.move({
        workspace = curr_workspace,
        monitor = curr_monitor.name
      })
    end

    -- Move the selected workspace to the current monitor if the move is valid
    if move ~= nil then
      hl.dispatch(move)

      -- Focus on the newly moved workspace
      hl.dispatch(hl.dsp.focus({ workspace = curr_workspace }))
    end

  end)
end
