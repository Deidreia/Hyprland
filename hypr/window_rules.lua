-- Expressions can be used to place a floating window in a specific place (it seems)


hl.window_rule({
  match = {
    class = "steam"
  },
  workspace = "3 silent"
})

hl.window_rule({
  match = {
    class = "Spotify"
  },
  workspace = "4 silent"
})


-- Add different applications to different places depending on how many monitors are connected   
local monitors = hl.get_monitors()  -- Get a list of monitors                                    
local num_monitors = #monitors      -- Get the number of monitors from the list                  

if num_monitors == 1 then                                                                         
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

