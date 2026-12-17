#!/bin/bash
# Pomeri Fonts - install for the current user. Double-click, or run: bash install-macos.command
set -e
cd "$(dirname "$0")/../Desktop"
mkdir -p "$HOME/Library/Fonts"
n=0; while IFS= read -r -d '' f; do cp "$f" "$HOME/Library/Fonts/"; n=$((n+1)); done < <(find . -name '*.ttf' -print0)
echo "Installed $n Pomeri fonts. Restart open programs to see them."
