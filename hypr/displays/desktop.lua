--[[
-- This file holds the display configuration for my current display setup on my desktop
-- 
-- Current desktop setup: 2 2k displays
--  QD OLED on left, other on right
--
-- @Author Deidreia
-- @Version 12-14-26
--]]



-- QD OLED
hl.monitor({
  output = "DP-3",
  mode = "2560x1440@239.99",
  position = "0x0",
  scale = 1.00,
})

-- Nano IPS
hl.monitor({
  output = "DP-2",
  mode = "2560x1440@144",
  position = "2560x0",
  scale = 1.00,
})
