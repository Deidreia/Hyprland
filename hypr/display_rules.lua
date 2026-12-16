--[[
-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
This file gets your current computers

Template:
hl.monitor({
    output = "DP-1",
    mode = "1920x1080@144",
    position = "0x0",
    scale = 1,
})


Version 12-14-26
]]

-- Debugging
-- hl.notification.create({
--   text = device_name,
--   duration = 3000
-- })

  -----------------------------
--| Select the correct machine |--
  -----------------------------
-- Laptop
  if string.match(DEVICE_NAME, "F15") then
  require("displays/f15")

-- Desktop (escape - with %)
elseif string.match(DEVICE_NAME, "MS%-7D67") then
  require("displays/desktop")

-- Something new?
else
  require("displays/default")
end


-- Universal changes --

-- Unscale XWayland (fix blurry applications)
hl.config({
    xwayland = { force_zero_scaling = true }
})

-- Toolkit-specific scale
