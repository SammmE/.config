function battery
    set cap (cat /sys/class/power_supply/BAT0/capacity)
    set state (cat /sys/class/power_supply/BAT0/status)
    echo "🔋 $cap% ($state)"
end
