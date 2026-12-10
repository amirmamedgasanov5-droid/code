#!/bin/sh
# Linux: ~/.local/share/fonts   macOS: ~/Library/Fonts
set -e
cd "$(dirname "$0")"
if [ "$(uname)" = "Darwin" ]; then D="$HOME/Library/Fonts"; else D="$HOME/.local/share/fonts"; fi
mkdir -p "$D"; cp font/KFGQPC-UthmanicScriptHafs-Regular.otf "$D/"
command -v fc-cache >/dev/null && fc-cache -f "$D"
echo "Шрифт установлен в $D"
