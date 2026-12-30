#!/bin/bash

front_app=(
  script="$PLUGIN_DIR/front_app.sh"
  icon.color=$WHITE
  icon.font="sketchybar-app-font:Regular:16.0"
  icon.drawing=on
  label.drawing=on
  label.color=$GREY
  label.font="$SF_FONT:Black:12.0"
  padding_left=15
  padding_right=10
  #associated_display=active
)

sketchybar --add event aerospace_focus_change \
           --add item front_app left \
           --set front_app "${front_app[@]}" \
           --subscribe front_app front_app_switched aerospace_focus_change
