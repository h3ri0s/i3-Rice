#!/bin/bash

# Battery device
BAT="/sys/class/power_supply/BAT0"
LEVEL=$(cat "$BAT/capacity")
STATUS=$(cat "$BAT/status")

notify() {
    /usr/bin/notify-send -u critical "🔋 Battery Alert" "$1"
}

if [ "$STATUS" == "Discharging" ]; then
    if [ "$LEVEL" -eq 50 ]; then
        notify "Battery at 50%."
    elif [ "$LEVEL" -eq 20 ]; then
        notify "Battery low: 20% left!"
    elif [ "$LEVEL" -le 10 ]; then
        notify "Battery critical: $LEVEL% left! Plug in charger ⚠️"
    fi
fi

