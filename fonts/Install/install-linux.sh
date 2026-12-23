#!/bin/bash
# Pomeri Fonts - install for the current user: bash install-linux.sh
set -e
cd "$(dirname "$0")/../Desktop"
# Fonts renamed in 1.4 and 1.5: remove copies installed under old names
for o in AlbertSansPomeri AntonPomeri ArchivoBlackPomeri BarlowCondensedPomeri BarlowPomeri BarlowSemiCondensedPomeri BartangCondensed BeVietnamProPomeri BodoniModaPomeri BricolageGrotesquePomeri CaveatPomeri CinzelPomeri CormorantGaramondPomeri CormorantPomeri DMMonoPomeri DMSansPomeri DarwozMono EBGaramondPomeri EpiloguePomeri Exo2Pomeri FigtreePomeri FrauncesPomeri FredokaPomeri GeistMonoPomeri GeistPomeri GhundTight GreatVibesPomeri HankenGroteskPomeri InconsolataPomeri InstrumentSansPomeri InstrumentSerifPomeri Ishkashim JostPomeri ManropePomeri MontserratAlternatesPomeri MontserratPomeri MulishPomeri Murgab MurgabCondensed MurgabMono NunitoPomeri NunitoSansPomeri OnestPomeri OswaldPomeri OutfitPomeri PacificoPomeri PlusJakartaSansPomeri Pomeri PomeriCivicSans PomeriCivicSerif PomeriCode PomeriDevMono PomeriDisplaySerif PomeriElegantSans PomeriGothic PomeriGrotesk PomeriGroteskCondensed PomeriGroteskMono PomeriHighwaySans PomeriHumanist PomeriInterface PomeriInterfaceTight PomeriMetricMono PomeriMetricSans PomeriMetricSerif PomeriOfficeSans PomeriOfficeSerif PomeriPlainSans PomeriPlainSerif PomeriSans PomeriSansMono PomeriScreenSerif PomeriSerif PomeriStorySerif PomeriTextSans PomeriTextSansCondensed PomeriWarmSans PublicSansPomeri RedHatDisplayPomeri RedHatTextPomeri RubikPomeri SchibstedGroteskPomeri SmoochSansPomeri SoraPomeri SpaceGroteskPomeri SpaceMonoPomeri TitilliumWebPomeri UnboundedPomeri UrbanistPomeri WorkSansPomeri; do rm -f "$HOME/.local/share/fonts/pomeri"/"$o"-*.ttf; done
mkdir -p "$HOME/.local/share/fonts/pomeri"
find . -name '*.ttf' -exec cp {} "$HOME/.local/share/fonts/pomeri/" \;
fc-cache -f "$HOME/.local/share/fonts/pomeri" >/dev/null
echo "Installed $(ls "$HOME/.local/share/fonts/pomeri" | wc -l) Pomeri fonts."
