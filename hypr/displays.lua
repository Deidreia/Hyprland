--[[
This file contains all of the displays that you will connect to

Template:
hl.monitor({
    output = "DP-1",
    mode = "1920x1080@144",
    position = "0x0",
    scale = 1,
})


Version 7-20-26

]]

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

-- Ultra Wide
hl.monitor({
  output = "DP-4",
  mode = "3840x1080@60",
  position = "0x0",
  scale = 1.25,
  supports_hdr = -1
})


-- Unscale XWayland (fix blurry applications)
hl.config({
    xwayland = { force_zero_scaling = true }
})

-- Toolkit-specific scale
