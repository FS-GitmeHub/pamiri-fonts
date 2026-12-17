# Pomeri Fonts - install for the current user (no administrator rights needed).
# Run: right-click this file -> "Run with PowerShell", or:  powershell -ExecutionPolicy Bypass -File install-windows.ps1
$ErrorActionPreference = "Stop"
$src  = Join-Path $PSScriptRoot "..\Desktop"
$dest = Join-Path $env:LOCALAPPDATA "Microsoft\Windows\Fonts"
$reg  = "HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
if (-not (Test-Path $reg)) { New-Item -Path $reg -Force | Out-Null }
Add-Type -AssemblyName PresentationCore
$n = 0
Get-ChildItem -Path $src -Recurse -Filter *.ttf | ForEach-Object {
  $target = Join-Path $dest $_.Name
  Copy-Item $_.FullName $target -Force
  $gtf = New-Object System.Windows.Media.GlyphTypeface([Uri]$target)
  $name = $gtf.Win32FamilyNames[[Globalization.CultureInfo]::GetCultureInfo("en-US")] + " " + $gtf.Win32FaceNames[[Globalization.CultureInfo]::GetCultureInfo("en-US")]
  Set-ItemProperty -Path $reg -Name ("$name (TrueType)") -Value $target
  $n++
}
Write-Host "Installed $n Pomeri fonts for $env:USERNAME. Restart open programs to see them."
