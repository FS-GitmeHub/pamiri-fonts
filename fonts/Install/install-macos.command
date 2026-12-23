#!/bin/bash
# Pomeri Fonts - install for the current user. Double-click, or run: bash install-macos.command
set -e
cd "$(dirname "$0")/../Desktop"
# Fonts renamed in 1.4: remove copies installed under the old names
for o in PomeriMetricSerif PomeriMetricSans PomeriOfficeSans PomeriOfficeSerif PomeriMetricMono PomeriSans PomeriSerif PomeriGrotesk PomeriHumanist PomeriInterface PomeriBook PomeriWarmSans PomeriSansMono PomeriGroteskMono PomeriGroteskCondensed PomeriInterfaceTight PomeriTextSans PomeriTextSansCondensed PomeriElegantSans PomeriPlainSans PomeriDisplaySerif PomeriScreenSerif PomeriStorySerif PomeriCivicSans PomeriCivicSerif; do rm -f "$HOME/Library/Fonts"/"$o"-*.ttf; done
mkdir -p "$HOME/Library/Fonts"
n=0; while IFS= read -r -d '' f; do cp "$f" "$HOME/Library/Fonts/"; n=$((n+1)); done < <(find . -name '*.ttf' -print0)
echo "Installed $n Pomeri fonts. Restart open programs to see them."
