sketchybar --add event aerospace_workspace_change

spaces=()

for sid in $(aerospace list-workspaces --all); do
    space=(
        icon=$sid
        icon.padding_left=10
        icon.padding_right=7
        padding_left=2
        padding_right=2
        label.padding_left=6
        label.padding_right=8
        icon.highlight_color=$RED
        label.font="sketchybar-app-font:Regular:16.0"
        label.background.height=26
        label.background.drawing=on
        label.background.color=$BACKGROUND_2
        label.background.corner_radius=8
        label.background.padding_left=4
        label.drawing=on
        click_script="aerospace workspace $sid"
        script="SID=$sid $CONFIG_DIR/plugins/aerospace.sh $sid"
    )

  sketchybar --add item space.$sid left    \
             --set space.$sid "${space[@]}" \
             --subscribe space.$sid aerospace_workspace_change
done

spaces=(
  background.color=$BACKGROUND_1
  background.border_color=$BACKGROUND_2
  background.border_width=2
  background.drawing=on
)

sketchybar --add bracket spaces '/space\..*/' \
           --set spaces "${spaces[@]}"        \

sketchybar --add item space_poller q \
           --set space_poller drawing=off updates=on update_freq=3 \
           script="sketchybar --trigger aerospace_workspace_change"