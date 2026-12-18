# Pomeri Fonts - Windows test
# Renders all 119 Pamiri letter forms in every font with Windows' own text engine (WPF / DirectWrite)
# and checks: the letter appears, no character is missing from the font, and no accent touches its letter.
# The same script runs in the downloadable test kit (double-click RUN-TEST.bat) and on GitHub.
param([string]$FontsDir = "", [string]$OutDir = "", [string]$ControlDir = "", [switch]$NoOpen)
$ErrorActionPreference = "Stop"
$here = $PSScriptRoot
function First([string[]]$c) { foreach ($p in $c) { if ($p -and (Test-Path $p)) { return (Resolve-Path $p).Path } }; return $null }
$engine = First @((Join-Path $here "engine\PomeriTest.cs"), (Join-Path $here "PomeriTest.cs"))
$forms  = First @((Join-Path $here "forms.tsv"), (Join-Path $here "..\forms.tsv"))
if (-not $FontsDir)   { $FontsDir = Join-Path $here "fonts" }
if (-not $OutDir)     { $OutDir = Join-Path $here "results" }
if (-not $ControlDir) { $ControlDir = Join-Path $here "control" }
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

Add-Type -AssemblyName PresentationCore, PresentationFramework, WindowsBase, System.Xaml
$refs = @(
  [System.Windows.Media.Brushes].Assembly.Location,
  [System.Windows.Rect].Assembly.Location,
  [System.Windows.Window].Assembly.Location,
  [System.Xaml.XamlSchemaContext].Assembly.Location
)
Add-Type -Path $engine -ReferencedAssemblies $refs -IgnoreWarnings

Write-Host "Testing Pomeri fonts. This takes a few minutes..." -ForegroundColor Cyan
$main = [PomeriTest]::Run((Resolve-Path $FontsDir).Path, $forms, $OutDir, "Pomeri fonts")
$ctl = ""
if (Test-Path $ControlDir) {
  Write-Host "Control test: original Charis SIL (it SHOULD fail on f-caron, which proves the test works)" -ForegroundColor Cyan
  $ctl = [PomeriTest]::Run((Resolve-Path $ControlDir).Path, $forms, (Join-Path $OutDir "control"), "Control, original Charis SIL")
}
$os = Get-CimInstance Win32_OperatingSystem
$text = @(
  "POMERI FONTS - WINDOWS TEST RESULTS",
  ("Windows: " + $os.Caption + " " + $os.Version),
  ("Date: " + (Get-Date -Format "yyyy-MM-dd HH:mm")),
  "", $main, $ctl,
  "Picture of every font: the 'sheets' folder next to this file."
) -join "`r`n"
$file = Join-Path $OutDir "RESULTS.txt"
[IO.File]::WriteAllText($file, $text, (New-Object Text.UTF8Encoding($true)))
$lines = $main -split "`r?`n"
$md = @("## windows (WPF/DirectWrite, " + $os.Caption + "): " + $lines[0], "") + ($lines | Select-Object -Skip 1)
[IO.File]::WriteAllText((Join-Path $OutDir "summary-windows.md"), (($md -join "`n") + "`n"), (New-Object Text.UTF8Encoding($false)))
Write-Host $lines[0] -ForegroundColor Green
if ($ctl) { Write-Host (($ctl -split "`r?`n")[0]) -ForegroundColor Yellow }
if (-not $NoOpen) { Start-Process notepad.exe $file }
