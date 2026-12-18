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
[DllImport("user32.dll", CharSet = CharSet.Unicode)] public static extern IntPtr SendMessageTimeoutW(IntPtr hWnd, uint msg, IntPtr wParam, IntPtr lParam, uint flags, uint timeout, out IntPtr result);
'@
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
