#!/bin/bash

# Sanitize app name
app_name=$(echo "$@" | LC_CTYPE=C sed 's/\xe2\x80\x8e//g' | xargs)

case "$app_name" in
"1Password")
  icon_result=":one_password:"
  ;;
"Activity Monitor")
  icon_result=":activity_monitor:"
  ;;
"AirPort Utility")
  icon_result=":airport_utility:"
  ;;
"Android Studio")
  icon_result=":android_studio:"
  ;;
"App Store")
  icon_result=":app_store:"
  ;;
"Antigravity")
  icon_result=":antigravity:"
  ;;
"Audacity")
  icon_result=":audacity:"
  ;;
"Books")
  icon_result=":book:"
  ;;
"Calculator")
  icon_result=":calculator:"
  ;;
"Calendar")
  icon_result=":calendar:"
  ;;
"ChatGPT" | "ChatGPT Classic")
  icon_result=":openai:"
  ;;
"Claude" | "Claude Desktop" | "Claude Duet")
  icon_result=":claude:"
  ;;
"CleanMyMac" | "CleanMyMac X" | "CleanMyMac_5")
  icon_result=":cleanmymac:"
  ;;
"Clock")
  icon_result=":clock:"
  ;;
"Code" | "Code - Insiders")
  icon_result=":code:"
  ;;
"Comet")
  icon_result=":comet_browser:"
  ;;
"Console")
  icon_result=":console:"
  ;;
"Contacts")
  icon_result=":contacts:"
  ;;
"Cursor")
  icon_result=":cursor:"
  ;;
"DataGrip")
  icon_result=":datagrip:"
  ;;
"Default")
  icon_result=":default:"
  ;;
"Disk Utility")
  icon_result=":disk_utility:"
  ;;
"Docker" | "Docker Desktop")
  icon_result=":docker:"
  ;;
"FaceTime")
  icon_result=":face_time:"
  ;;
"Figma")
  icon_result=":figma:"
  ;;
"Find My")
  icon_result=":find_my:"
  ;;
"Finder")
  icon_result=":finder:"
  ;;
"Font Book")
  icon_result=":font_book:"
  ;;
"GitHub Copilot")
  icon_result=":github_copilot:"
  ;;
"Helium")
  icon_result=":helium:"
  ;;
"Herdr")
  icon_result=":herdr:"
  ;;
"Dia")
  icon_result=":dia:"
  ;;
"Ghostty")
  icon_result=":ghostty:"
  ;;
"Goodnotes")
  icon_result=":goodnotes:"
  ;;
"Home")
  icon_result=":home:"
  ;;
"iPhone Mirroring")
  icon_result=":iphone_mirroring:"
  ;;
"JetBrains Toolbox")
  icon_result=":jetbrains_toolbox:"
  ;;
"Kaset")
  icon_result=":youtube_music:"
  ;;
"Keychain Access")
  icon_result=":keychain_access:"
  ;;
"Keynote")
  icon_result=":keynote:"
  ;;
"Linear")
  icon_result=":linear:"
  ;;
"LM Studio")
  icon_result=":lm_studio:"
  ;;
"Mail")
  icon_result=":mail:"
  ;;
"Maps")
  icon_result=":maps:"
  ;;
"Messages")
  icon_result=":messages:"
  ;;
"Music")
  icon_result=":music:"
  ;;
"Notion")
  icon_result=":notion:"
  ;;
"Spark Desktop" | "Spark")
  icon_result=":spark:"
  ;;
"Notes")
  icon_result=":notes:"
  ;;
"Numbers")
  icon_result=":numbers:"
  ;;
"Ollama")
  icon_result=":ollama:"
  ;;
"OpenCode")
  icon_result=":opencode:"
  ;;
"OpenVPN Connect")
  icon_result=":openvpn_connect:"
  ;;
"Orca")
  icon_result=":orca:"
  ;;
"Pages")
  icon_result=":pages:"
  ;;
"Phone")
  icon_result=":phone:"
  ;;
"Photos")
  icon_result=":photos:"
  ;;
"Podcasts")
  icon_result=":podcasts:"
  ;;
"Preview")
  icon_result=":preview:"
  ;;
"QuickTime Player")
  icon_result=":quicktime:"
  ;;
"Reminders")
  icon_result=":reminders:"
  ;;
"Safari" | "Safari Technology Preview")
  icon_result=":safari:"
  ;;
"SF Symbols" | "SF Symbols Beta")
  icon_result=":sf_symbols:"
  ;;
"Shortcuts")
  icon_result=":shortcuts:"
  ;;
"Siri")
  icon_result=":siri:"
  ;;
"Slack")
  icon_result=":slack:"
  ;;
"Spotlight")
  icon_result=":spotlight:"
  ;;
"Spotify")
  icon_result=":spotify:"
  ;;
"System Information")
  icon_result=":system_information:"
  ;;
"System Preferences" | "System Settings" | "UserNotificationCenter")
  icon_result=":gear:"
  ;;
"T3 Code" | "T3 Code (Alpha)" | "T3 Code (Beta)" | "T3 Code (Nightly)")
  icon_result=":t3_code:"
  ;;
"Terminal")
  icon_result=":terminal:"
  ;;
"TextEdit")
  icon_result=":textedit:"
  ;;
"Time Machine")
  icon_result=":time_machine:"
  ;;
"Toggl Track")
  icon_result=":toggl_track:"
  ;;
"TV")
  icon_result=":apple_tv:"
  ;;
"Warp")
  icon_result=":warp:"
  ;;
"Weather")
  icon_result=":weather:"
  ;;
"WezTerm")
  icon_result=":wezterm:"
  ;;
"WhatsApp" | "WhatsApp Desktop")
  icon_result=":whats_app:"
  ;;
"Windows App")
  icon_result=":windows_app:"
  ;;
"Xcode")
  icon_result=":xcode:"
  ;;
"Yaak")
  icon_result=":yaak:"
  ;;
"Zed")
  icon_result=":zed:"
  ;;
"Zoom" | "zoom.us")
  icon_result=":zoom:"
  ;;
*)
  icon_result=":default:"
  ;;
esac

echo $icon_result
