 ------------------------
  --- Default Values ---
 ------------------------

-- Define a local table to containerize code
local default_values = {}

  monitors = hl.get_monitors()
  num_monitors = #monitors

  -- Default values in the table
  default_values.monitors = monitors
  default_values.num_monitors = num_monitors
   
return default_values

 --------------------------                                                                          
  --- Helper Functions ---                                                                           
 --------------------------                                                                          
-- TODO Send a regular notification
-- TODO Make a debug notification
-- TODO Send a custom animation

--[[
local function notify(msg)
  print("Hi")
end
]]
 -- TODO Make a debug file output
 -- TODO Make a debug notification and file output


