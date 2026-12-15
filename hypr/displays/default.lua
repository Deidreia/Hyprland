--[[
-- This file contains the default display settings for new device (yes it's supposed to be)
--
-- @Author Deidreia
-- @Version 12-14-26
--]]

hl.notification.create({
  text = "Default monitor layout loaded",
  duration = 5000
})

hl.monitor({
  output = "",
  mode = "prefered",
  position = "auto",
  scale = 1
})
