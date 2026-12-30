#!/usr/bin/env bash

STATE_FILE="/tmp/.sketchybar_theme"
CURRENT=$(defaults read -g AppleInterfaceStyle 2>/dev/null || echo "Light")
LAST=$(cat "$STATE_FILE" 2>/dev/null || echo "")

[ "$CURRENT" = "$LAST" ] && exit 0
echo "$CURRENT" > "$STATE_FILE"

sketchybar --reload
