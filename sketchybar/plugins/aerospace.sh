#!/usr/bin/env bash

source "$CONFIG_DIR/colors.sh"
source "$CONFIG_DIR/icons.sh"

FOCUSED=${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused)}

if [ "$1" = "$FOCUSED" ]; then
    sketchybar --set $NAME icon=$DOT icon.color=$ICON_COLOR label.color=$LABEL_COLOR background.drawing=on
else
    sketchybar --set $NAME icon=$1 icon.color=$(argb_a "$THM_SUBTEXT" "50") label.color=$(argb_a "$THM_SUBTEXT" "50") background.drawing=off
fi

APPS=$(aerospace list-windows --workspace "$1" --format '%{app-name}' 2>/dev/null | sort -u)
ICONS=""
while IFS= read -r app; do
    [ -z "$app" ] && continue
    icon=$($CONFIG_DIR/plugins/icon_map.sh "$app")
    ICONS="$ICONS $icon"
done <<< "$APPS"

if [ -z "$ICONS" ]; then
    sketchybar --set $NAME label="" label.drawing=off label.background.drawing=off
else
    sketchybar --set $NAME label="$ICONS" label.drawing=on label.background.drawing=on
fi
