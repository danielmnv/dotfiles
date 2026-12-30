#!/bin/bash

case "$(defaults read -g AppleInterfaceStyle 2>/dev/null || echo Light)" in
  Dark)
    # Catppuccin Mocha
    THM_BASE="#1e1e2e"; THM_SURFACE0="#313244"; THM_SURFACE1="#45475a"
    THM_TEXT="#cdd6f4"; THM_SUBTEXT="#9399b2"
    THM_RED="#f38ba8"; THM_BLUE="#89b4fa"; THM_ORANGE="#fab387"
    ;;
  *)
    # Catppuccin Latte
    THM_BASE="#eff1f5"; THM_SURFACE0="#ccd0da"; THM_SURFACE1="#bcc0cc"
    THM_TEXT="#4c4f69"; THM_SUBTEXT="#7c7f93"
    THM_RED="#d20f39"; THM_BLUE="#1e66f5"; THM_ORANGE="#fe640b"
    ;;
esac

argb()   { echo "0xff${1#'#'}"; }
argb_a() { echo "0x${2}${1#'#'}"; }

export TRANSPARENT=0x00000000
export RED=$(argb "$THM_RED")
export BLUE=$(argb "$THM_BLUE")
export WHITE=$(argb "$THM_TEXT")
export GREY=$(argb "$THM_SUBTEXT")
export ORANGE=$(argb "$THM_ORANGE")

export ICON_COLOR=$(argb "$THM_TEXT")
export LABEL_COLOR=$(argb "$THM_TEXT")
export BACKGROUND_1=$(argb_a "$THM_SURFACE0" "90")
export BACKGROUND_2=$(argb_a "$THM_SURFACE1" "90")
export POPUP_BACKGROUND_COLOR=$(argb "$THM_BASE")
export POPUP_BORDER_COLOR=$(argb "$THM_TEXT")
