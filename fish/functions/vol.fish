function vol
    # standard "get volume" check
    if test (count $argv) -eq 0
        wpctl get-volume @DEFAULT_AUDIO_SINK@
        
        # toggle mute
    else if contains -- $argv[1] mute unmute
        wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle 2> /dev/null
        
        # set volume (e.g. vol 0.5, vol 50%, vol 0)
    else
        wpctl set-volume @DEFAULT_AUDIO_SINK@ $argv 2> /dev/null
    end
end
