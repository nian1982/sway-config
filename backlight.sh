#!/usr/bin/env bash

BRIGHT=$(/usr/bin/brightnessctl g 2>/dev/null) || exit 0
MAX=$(/usr/bin/brightnessctl m 2>/dev/null) || exit 0
PERC=$((BRIGHT * 100 / MAX))

ICON=""
echo "${ICON}  ${PERC}%"

case "$BLOCK_BUTTON" in
    1) /usr/bin/brightnessctl set +10% ;;
    4) /usr/bin/brightnessctl set +5% ;;
    5) /usr/bin/brightnessctl set 5%- ;;
esac
