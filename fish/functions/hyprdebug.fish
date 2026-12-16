function hyprdebug
  hyprctl rollinglog -f | grep "\[Lua\]"
end
