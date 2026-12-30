#!/bin/bash

app=$INFO
focused_app=$(aerospace list-windows --focused --format '%{app-name}' 2>/dev/null)

# Docker Desktop can focus its window without a macOS app activation event.
case "$focused_app" in
  "Docker" | "Docker Desktop") app=$focused_app ;;
esac

if [ -z "$app" ]; then
  app=$(lsappinfo info -only name "$(lsappinfo front)" | sed -n 's/^"LSDisplayName"="\(.*\)"$/\1/p')
fi

if [ -z "$app" ]; then
  sketchybar --set "$NAME" icon.drawing=off label.drawing=off
else
  icon=$("$CONFIG_DIR/plugins/icon_map.sh" "$app")
  sketchybar --set "$NAME" icon="$icon" label="$app" icon.drawing=on label.drawing=on
fi
