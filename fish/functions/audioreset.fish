function audioreset
    # 1. Force kill all audio related processes
    pkill -KILL -u $USER pipewire
    pkill -KILL -u $USER wireplumber
    pkill -KILL -u $USER pipewire-pulse
    
    # 2. Clear WirePlumber state (fixes the "assertion" crash you saw)
    rm -rf ~/.local/state/wireplumber
end
