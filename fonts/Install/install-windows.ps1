# Pomeri Fonts - install for the current user (no administrator rights needed).
# Run: right-click this file -> "Run with PowerShell", or:  powershell -ExecutionPolicy Bypass -File install-windows.ps1
# Copies each font to your personal Fonts folder, registers it the way Windows does,
# and makes it available at once (no restart of Windows needed; restart open programs).
$ErrorActionPreference = "Stop"
$src  = Join-Path $PSScriptRoot "..\Desktop"
$dest = Join-Path $env:LOCALAPPDATA "Microsoft\Windows\Fonts"
$reg  = "HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
if (-not (Test-Path $reg)) { New-Item -Path $reg -Force | Out-Null }
Add-Type -Namespace PomeriInstall -Name Native -MemberDefinition @'
[DllImport("gdi32.dll", CharSet = CharSet.Unicode)] public static extern int AddFontResourceW(string file);
[DllImport("gdi32.dll", CharSet = CharSet.Unicode)] public static extern int RemoveFontResourceW(string file);
[DllImport("user32.dll", CharSet = CharSet.Unicode)] public static extern IntPtr SendMessageTimeoutW(IntPtr hWnd, uint msg, IntPtr wParam, IntPtr lParam, uint flags, uint timeout, out IntPtr result);
'@
# Fonts renamed in 1.4 and 1.5: remove copies installed under old names, so they don't show twice.
$oldNames = @("AlbertSansPomeri", "AntonPomeri", "ArchivoBlackPomeri", "BarlowCondensedPomeri", "BarlowPomeri", "BarlowSemiCondensedPomeri", "BartangCondensed", "BeVietnamProPomeri", "BodoniModaPomeri", "BricolageGrotesquePomeri", "CaveatPomeri", "CinzelPomeri", "CormorantGaramondPomeri", "CormorantPomeri", "DMMonoPomeri", "DMSansPomeri", "DarwozMono", "EBGaramondPomeri", "EpiloguePomeri", "Exo2Pomeri", "FigtreePomeri", "FrauncesPomeri", "FredokaPomeri", "GeistMonoPomeri", "GeistPomeri", "GhundTight", "GreatVibesPomeri", "HankenGroteskPomeri", "InconsolataPomeri", "InstrumentSansPomeri", "InstrumentSerifPomeri", "Ishkashim", "JostPomeri", "ManropePomeri", "MontserratAlternatesPomeri", "MontserratPomeri", "MulishPomeri", "Murgab", "MurgabCondensed", "MurgabMono", "NunitoPomeri", "NunitoSansPomeri", "OnestPomeri", "OswaldPomeri", "OutfitPomeri", "PacificoPomeri", "PlusJakartaSansPomeri", "Pomeri", "PomeriCivicSans", "PomeriCivicSerif", "PomeriCode", "PomeriDevMono", "PomeriDisplaySerif", "PomeriElegantSans", "PomeriGothic", "PomeriGrotesk", "PomeriGroteskCondensed", "PomeriGroteskMono", "PomeriHighwaySans", "PomeriHumanist", "PomeriInterface", "PomeriInterfaceTight", "PomeriMetricMono", "PomeriMetricSans", "PomeriMetricSerif", "PomeriOfficeSans", "PomeriOfficeSerif", "PomeriPlainSans", "PomeriPlainSerif", "PomeriSans", "PomeriSansMono", "PomeriScreenSerif", "PomeriSerif", "PomeriStorySerif", "PomeriTextSans", "PomeriTextSansCondensed", "PomeriWarmSans", "PublicSansPomeri", "RedHatDisplayPomeri", "RedHatTextPomeri", "RubikPomeri", "SchibstedGroteskPomeri", "SmoochSansPomeri", "SoraPomeri", "SpaceGroteskPomeri", "SpaceMonoPomeri", "TitilliumWebPomeri", "UnboundedPomeri", "UrbanistPomeri", "WorkSansPomeri")
$removed = 0
foreach ($o in $oldNames) {
  foreach ($old in Get-ChildItem -Path $dest -Filter "$o-*.ttf" -ErrorAction SilentlyContinue) {
    try {
      [void][PomeriInstall.Native]::RemoveFontResourceW($old.FullName)
      Remove-ItemProperty -Path $reg -Name ($old.BaseName + " (TrueType)") -ErrorAction SilentlyContinue
      Remove-Item $old.FullName -Force
      $removed++
    } catch { }
  }
}
if ($removed -gt 0) { Write-Host "Removed $removed fonts installed under their old names." }
$n = 0; $failed = @()
foreach ($f in Get-ChildItem -Path $src -Recurse -Filter *.ttf) {
  $target = Join-Path $dest $f.Name
  try {
    Copy-Item $f.FullName $target -Force
    Set-ItemProperty -Path $reg -Name ($f.BaseName + " (TrueType)") -Value $target
    [void][PomeriInstall.Native]::AddFontResourceW($target)
    $n++
  } catch {
    $failed += $f.Name
  }
}
$r = [IntPtr]::Zero
[void][PomeriInstall.Native]::SendMessageTimeoutW([IntPtr]0xffff, 0x001D, [IntPtr]::Zero, [IntPtr]::Zero, 2, 1000, [ref]$r)
Write-Host "Installed $n Pomeri fonts for $env:USERNAME. Restart open programs to see them."
if ($failed.Count -gt 0) {
  Write-Host ("Could not install " + $failed.Count + " file(s), probably open in a program. Close programs and run again: " + ($failed -join ", ")) -ForegroundColor Yellow
  exit 1
}
