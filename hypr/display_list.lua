--[[
This file contains all of the displays that you will connect to

Template:
hl.monitor({
    output = "DP-1",
    mode = "1920x1080@144",
    position = "0x0",
    scale = 1,
})


Version 5-13-26

]]



-- Ultra Wide
hl.monitor({
  output = "DP-3",
  mode = "5120x1440@239.76",
  position = "0x0",
  scale = 1.25,
})


-- Unscale XWayland (fix blurry applications)
hl.config({
    xwayland = { force_zero_scaling = true }
})

-- Toolkit-specific scale
