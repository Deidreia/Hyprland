-- Things to do on hyprland shutdown                                                                 
hl.on("hyprland.shutdown", function ()
    -- Send a notification that you're checking for files to upload
    hl.notification.create({ 
      text = "Checking for dot files to upload",
      timeout = 500,
      icon = ""
    })

    -- Script to check if we need to upload

end)
