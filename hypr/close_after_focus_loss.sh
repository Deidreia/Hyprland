#!/usr/bin/env fish

# Set the variable client to the shell command "hyprctl clients"
set client (hyprctl clients)

#echo $client | string match -r "Volume Control"

# TODO figure out how to run this from a lua file
# TODO send what we want to kill as an argument


# Get pid of what you want to kill
set found false
set pid ""
set app_to_kill ""
for item in $client
    echo "$item"


    # TODO figure out why you use `and` here and `&&` for the next one
    # If you find what you're looking for, mark that you have found it
    if string match -q "*title: Volume Control*" $item and $found = "false"
        set found "true"
        echo found to $found
    end

    # If you have found your item, look for its pid
    if string match -q "*pid*" $item && $found = "true"

        # Reset found to false so we don't keep replacing the pid
        set found "false"
        echo "Found something"

        # Manipulate the string to just get a pid
        set pid_value (string trim "$item")
        set pid (string trim -c "pid: " $pid_value)
        echo "new pid $pid"
        echo "found's new value $found"
    end

end


echo $found
echo $pid

# Test to see if anything happened
notify-send "Test title" "$found $pid"


# Kill the pid we want to kill
kill -9 "$pid"
