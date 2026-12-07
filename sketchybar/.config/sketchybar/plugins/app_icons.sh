#!/usr/bin/env bash

# App-name -> glyph mapping for sketchybar-app-font (~/Library/Fonts/sketchybar-app-font.ttf).
# Uses the font's :name: ligatures rather than raw codepoints, because the
# codepoints shift whenever the font is updated with new icons.

icon_for() {
  case "$1" in
    "Ghostty") echo ":ghostty:" ;;
    "iTerm2") echo ":iterm:" ;;
    "Terminal") echo ":terminal:" ;;
    "WezTerm") echo ":wezterm:" ;;
    "Alacritty") echo ":alacritty:" ;;
    "Supacode") echo ":code:" ;;
    "Firefox") echo ":firefox:" ;;
    "Brave Browser") echo ":brave_browser:" ;;
    "Safari") echo ":safari:" ;;
    "Google Chrome") echo ":google_chrome:" ;;
    "Arc") echo ":arc:" ;;
    "Sublime Text") echo ":sublime_text:" ;;
    "Code") echo ":code:" ;;
    "IntelliJ IDEA") echo ":idea:" ;;
    "Xcode") echo ":xcode:" ;;
    "Fork") echo ":fork:" ;;
    "Docker Desktop") echo ":docker:" ;;
    "Calendar") echo ":calendar:" ;;
    "Slack") echo ":slack:" ;;
    "Microsoft Teams") echo ":microsoft_teams:" ;;
    "Mail") echo ":mail:" ;;
    "Proton Mail") echo ":proton_mail:" ;;
    "Proton Drive") echo ":proton_drive:" ;;
    "Proton Pass") echo ":proton_pass:" ;;
    "Proton VPN") echo ":proton_vpn:" ;;
    "Luki") echo ":default:" ;;
    "Music") echo ":music:" ;;
    "Claude") echo ":claude:" ;;
    "Finder") echo ":finder:" ;;
    "System Settings") echo ":gear:" ;;
    "Notes") echo ":notes:" ;;
    "Obsidian") echo ":obsidian:" ;;
    "Notion") echo ":notion:" ;;
    "Discord") echo ":discord:" ;;
    "Spotify") echo ":spotify:" ;;
    "App Store") echo ":app_store:" ;;
    "WhatsApp") echo ":whats_app:" ;;
    "Zoom") echo ":zoom:" ;;
    "Passwords") echo ":passwords:" ;;
    "Activity Monitor") echo ":activity_monitor:" ;;
    "Preview") echo ":preview:" ;;
    "Maps") echo ":maps:" ;;
    "Photos") echo ":photos:" ;;
    "Reminders") echo ":reminders:" ;;
    "Freeform") echo ":freeform:" ;;
    "TextEdit") echo ":textedit:" ;;
    *) echo ":default:" ;;
  esac
}
