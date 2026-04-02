#!/bin/bash

tree=$(swaymsg -t get_tree)

swaymsg -t get_workspaces | jq -c 'sort_by(.num)[]' | while read -r ws; do
    num=$(echo "$ws" | jq '.num')
    focused=$(echo "$ws" | jq '.focused')

    app=$(echo "$tree" | jq -r "
        .. | objects |
        select(.type? == \"workspace\" and .num == $num) |
        .. | objects |
        select(.app_id != null) |
        .app_id" | head -n1)

    case "$app" in
        kitty) icon="" ;;
        codium) icon="" ;;
        librewolf) icon="" ;;
        firefox) icon="" ;;
        thunar) icon="" ;;
        *) icon="" ;;
    esac

    if [ "$focused" = "true" ]; then
        # activo (color claro + fondo)
        printf "<span foreground='#cdd6f4' background='#313244'> %s </span>   " "$icon"
    else
        # inactivo (gris)
        printf "<span foreground='#6c7086'>%s</span>   " "$icon"
    fi
done

echo ""