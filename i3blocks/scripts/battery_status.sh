#!/bin/bash
#

# Get battery percentage
PERC=$(cat /sys/class/power_supply/BAT0/capacity)
STATUS=$(cat /sys/class/power_supply/BAT0/status)

# Choose color based on percentage
if [ "$PERC" -ge 80 ]; then
    COLOR="#a6e3a1"   # green
elif [ "$PERC" -ge 40 ]; then
    COLOR="#f9e2af"   # yellow
else
    COLOR="#f38ba8"   # red
fi

# Print output for i3blocks
# 1st line = text
# 2nd line = short text (optional)
# 3rd line = color
echo "  $PERC% ($STATUS)"
echo
echo "$COLOR"

## old code 
# battery_path="/sys/class/power_supply/BAT0"
# ac_path="/sys/class/power_supply/ADP0"
# 
# # Detect alternative paths if needed
# [ ! -e "$battery_path/capacity" ] && battery_path="/sys/class/power_supply/BAT1"
# [ ! -e "$ac_path/online" ] && ac_path="/sys/class/power_supply/ACAD"
# 
# if [ ! -f "$battery_path/capacity" ]; then
#   echo "Battery Info Not Found"
#   exit 1
# fi
# 
# capacity=$(cat "$battery_path/capacity")
# status=$(cat "$battery_path/status")
# ac_online=$(cat "$ac_path/online" 2>/dev/null)
# 
# # Friendly status label
# if [[ "$status" == "Charging" ]]; then
#     icon=""
#     readable="Charging"
# elif [[ "$status" == "Discharging" ]]; then
#     icon=""
#     readable="Discharging"
# elif [[ "$status" == "Full" ]]; then
#     icon=""
#     readable="Fully Charged"
# elif [[ "$status" == "Not charging" && "$ac_online" == "1" ]]; then
#     icon=""
#     readable="Plugged In"
# else
#     icon=""
#     readable="$status"
# fi
# 
# echo "$icon $capacity% ($readable)"
# 
