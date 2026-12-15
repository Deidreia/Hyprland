--[[
-- This file holds the display configuration for a 2021 Asus Tuf Dash f15
--
-- @Author Deidreia
-- @Version 12-14-26
--]]



-- Laptop display
hl.monitor({
  output = "Chimei Innolux Corporation 0x153C",
  mode = "1920x1080@144",
})


-- HDMI
hl.monitor({
  output = "HDMI-A-1",
  mirror = "eDP-1",
})


-- Ultra Wide
hl.monitor({
  output = "desc: Samsung Electric Company Odyssey G95C HNTY900662",
  -- mode = "5120x1440",
  -- mode = "2560x1440@240",
  mode = "5120x1440@60",
  position = "0x0",
  scale = auto,
  -- supports_hdr = -1
})
