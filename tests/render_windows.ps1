# Windows engine: WPF text stack (DirectWrite-era OpenType shaping). Renders every test string
# with each font loaded from file. Usage: powershell -Sta -File render_windows.ps1 FONTS_DIR strings.txt OUT_ROOT
param([string]$FontsDir, [string]$Strings, [string]$OutRoot)
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName PresentationCore, PresentationFramework, WindowsBase
$lines = [IO.File]::ReadAllLines((Resolve-Path $Strings), [Text.Encoding]::UTF8)
$en = [Globalization.CultureInfo]::GetCultureInfo("en-us")
foreach ($ttf in Get-ChildItem -Path $FontsDir -Recurse -Filter *.ttf) {
  $out = Join-Path $OutRoot $ttf.BaseName; New-Item -ItemType Directory -Force -Path $out | Out-Null
  $gt = New-Object System.Windows.Media.GlyphTypeface([Uri]$ttf.FullName)
  $famName = $gt.Win32FamilyNames[$en]
  $dirUri = New-Object Uri(($ttf.DirectoryName.TrimEnd('\') + '\'))
  $family = New-Object System.Windows.Media.FontFamily($dirUri, "./#" + $famName)
  $tf = New-Object System.Windows.Media.Typeface($family, $gt.Style, $gt.Weight, $gt.Stretch)
  $meta = @()
  for ($i = 0; $i -lt $lines.Length; $i++) {
    $s = $lines[$i]; if ($s -eq "") { continue }
    $ft = New-Object System.Windows.Media.FormattedText($s, $en, [Windows.FlowDirection]::LeftToRight, $tf, 120.0, [Windows.Media.Brushes]::Black, 1.0)
    $dv = New-Object System.Windows.Media.DrawingVisual; $dc = $dv.RenderOpen()
    $dc.DrawRectangle([Windows.Media.Brushes]::White, $null, (New-Object Windows.Rect(0, 0, 600, 480)))
    $dc.DrawText($ft, (New-Object Windows.Point(60, (330 - $ft.Baseline)))); $dc.Close()
    $bmp = New-Object System.Windows.Media.Imaging.RenderTargetBitmap(600, 480, 96, 96, [Windows.Media.PixelFormats]::Pbgra32)
    $bmp.Render($dv)
    $enc = New-Object System.Windows.Media.Imaging.PngBitmapEncoder
    $enc.Frames.Add([System.Windows.Media.Imaging.BitmapFrame]::Create($bmp))
    $fs = [IO.File]::Create((Join-Path $out ("{0:D4}.png" -f $i))); $enc.Save($fs); $fs.Close()
    # fallback check: every code point of the string must be in this font's cmap
    $missing = $false
    foreach ($c in $s.ToCharArray()) { if (-not $gt.CharacterToGlyphMap.ContainsKey([int]$c)) { $missing = $true } }
    $meta += @{ glyphs = -1; notdef = $missing; fallback = $missing }
  }
  ($meta | ConvertTo-Json -Compress) | Set-Content -Path (Join-Path $out "meta.json") -Encoding UTF8
  Write-Host "rendered $($ttf.BaseName)"
}
