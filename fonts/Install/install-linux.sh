#!/bin/bash
# Pomeri Fonts - install for the current user: bash install-linux.sh
set -e
cd "$(dirname "$0")/../Desktop"
mkdir -p "$HOME/.local/share/fonts/pomeri"
find . -name '*.ttf' -exec cp {} "$HOME/.local/share/fonts/pomeri/" \;
fc-cache -f "$HOME/.local/share/fonts/pomeri" >/dev/null
echo "Installed $(ls "$HOME/.local/share/fonts/pomeri" | wc -l) Pomeri fonts."
