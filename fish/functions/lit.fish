function lit
    if test (count $argv) -eq 0
        sudo brightnessctl i | grep "Current" # Check status
    else
        sudo brightnessctl s $argv # Usage: lit 50%, lit +10%, lit -10%
    end
end
