#!/usr/bin/env bash
# Inspect macOS per-app NSNavLastRootDirectory values across common browsers, chat apps, and IDEs.
# Demonstrates why macOS remembers only a single folder per bundle identifier.

set -euo pipefail

APPS=(
  "com.apple.Safari:Safari"
  "com.google.Chrome:Google Chrome"
  "company.thebrowser.Browser:Arc"
  "com.brave.Browser:Brave"
  "com.microsoft.edgemac:Microsoft Edge"
  "org.mozilla.firefox:Firefox"
  "com.tinyspeck.slackmacgap:Slack"
  "com.hnc.Discord:Discord"
  "ru.keepcoder.Telegram:Telegram"
  "com.tencent.xinWeChat:WeChat"
  "com.electron.lark:Lark / Feishu"
  "com.microsoft.VSCode:VS Code"
  "com.todesktop.230313mzl4w4u92:Cursor"
  "com.figma.Desktop:Figma"
)

printf "%-20s %-35s %s\n" "APP" "BUNDLE ID" "NSNavLastRootDirectory"
printf "%-20s %-35s %s\n" "--------------------" "-----------------------------------" "------------------------------"

for entry in "${APPS[@]}"; do
  bundle="${entry%%:*}"
  label="${entry#*:}"
  val=$(defaults read "$bundle" NSNavLastRootDirectory 2>/dev/null || echo "(not set)")
  printf "%-20s %-35s %s\n" "$label" "$bundle" "$val"
done
