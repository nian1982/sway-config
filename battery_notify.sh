#!/bin/bash

BAT=$(ls /sys/class/power_supply/ | grep BAT | head -n1)

if [ -z "$BAT" ]; then
    exit 0
fi

LEVEL=$(cat /sys/class/power_supply/$BAT/capacity)
STATUS=$(cat /sys/class/power_supply/$BAT/status)

STATE_FILE="/tmp/waybar-battery-notify.state"
COOLDOWN_SEC=900
NOW=$(date +%s)
LAST=0

if [ -f "$STATE_FILE" ]; then
    read -r LAST < "$STATE_FILE"
fi

if [ "$LEVEL" -le 10 ] && [ "$STATUS" = "Discharging" ]; then
    if [ $((NOW - LAST)) -ge $COOLDOWN_SEC ]; then
        notify-send "Bateria baja" "Conecta el cargador ($LEVEL%)"
        echo "$NOW" > "$STATE_FILE"
    fi
else
    echo 0 > "$STATE_FILE"
fi

exit 0
