#!/bin/bash

power_status=$(bluetoothctl show | grep "Powered" | awk '{print $2}')
connected_device=$(bluetoothctl info | grep "Name" | awk -F': ' '{print $2}')

if [[ "$power_status" == "yes" ]]; then
    if [[ -n "$connected_device" ]]; then
        echo "ON ($connected_device)"
    else
        echo "ON (No device)"
    fi
else
    echo "OFF"
fi

