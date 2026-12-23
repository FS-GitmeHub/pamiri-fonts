#!/bin/bash
# Pomeri Fonts - install for the current user: bash install-linux.sh
set -e
cd "$(dirname "$0")/../Desktop"
# Fonts renamed in 1.4: remove copies installed under the old names
for o in PomeriMetricSerif PomeriMetricSans PomeriOfficeSans PomeriOfficeSerif PomeriMetricMono PomeriSans PomeriSerif PomeriGrotesk PomeriHumanist PomeriInterface PomeriBook PomeriWarmSans PomeriSansMono PomeriGroteskMono PomeriGroteskCondensed PomeriInterfaceTight PomeriTextSans PomeriTextSansCondensed PomeriElegantSans PomeriPlainSans PomeriDisplaySerif PomeriScreenSerif PomeriStorySerif PomeriCivicSans PomeriCivicSerif; do rm -f "$HOME/.local/share/fonts/pomeri"/"$o"-*.ttf; done
mkdir -p "$HOME/.local/share/fonts/pomeri"
find . -name '*.ttf' -exec cp {} "$HOME/.local/share/fonts/pomeri/" \;
fc-cache -f "$HOME/.local/share/fonts/pomeri" >/dev/null
echo "Installed $(ls "$HOME/.local/share/fonts/pomeri" | wc -l) Pomeri fonts."
