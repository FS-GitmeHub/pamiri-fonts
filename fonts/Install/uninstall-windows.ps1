# Pomeri Fonts - remove every Pomeri font from this computer (all versions, old and new names).
# Run: double-click Uninstall-Windows.bat, or:  powershell -ExecutionPolicy Bypass -File uninstall-windows.ps1
# Finds Pomeri fonts by what is written inside each font file, not by file name, so fonts
# installed by hand ("Install" / "Install for all users") are found too. Other fonts are not touched.
# Fonts in the Windows system folder need administrator rights: Windows will ask once.
param([switch]$Elevated)
$ErrorActionPreference = "Continue"
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
$sysDir  = Join-Path $env:WINDIR "Fonts"
$userDir = Join-Path $env:LOCALAPPDATA "Microsoft\Windows\Fonts"
$hkcu = "HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts"
$hklm = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Fonts"
Add-Type -Namespace PomeriUninstall -Name Native -MemberDefinition @'
[DllImport("gdi32.dll", CharSet = CharSet.Unicode)] public static extern int RemoveFontResourceW(string file);
[DllImport("user32.dll", CharSet = CharSet.Unicode)] public static extern IntPtr SendMessageTimeoutW(IntPtr hWnd, uint msg, IntPtr wParam, IntPtr lParam, uint flags, uint timeout, out IntPtr result);
'@

# Every Pomeri font, from version 1.2 on, says "; Pomeri 1." in its version string, or
# "New Pamiri (Pomeri)" in its description. We read only the font's name table.
$markers = @("; Pomeri 1.", "New Pamiri (Pomeri)")
function Test-PomeriFont([string]$path) {
  try {
    $fs = [IO.File]::Open($path, 'Open', 'Read', 'ReadWrite')
    try {
      $br = New-Object IO.BinaryReader($fs)
      function U16 { $b = $br.ReadBytes(2); return ([int]$b[0] -shl 8) -bor $b[1] }
      function U32 { $b = $br.ReadBytes(4); return ([uint32]$b[0] -shl 24) -bor ([uint32]$b[1] -shl 16) -bor ([uint32]$b[2] -shl 8) -bor $b[3] }
      $tag = $br.ReadBytes(4)
      $fs.Position = 4; $num = U16; $fs.Position = 12
      for ($i = 0; $i -lt $num; $i++) {
        $t = [Text.Encoding]::ASCII.GetString($br.ReadBytes(4)); [void](U32); $off = U32; $len = U32
        if ($t -eq "name") {
          if ($len -gt 2000000) { return $false }
          $fs.Position = $off; $data = $br.ReadBytes([int]$len)
          # compare raw bytes: Latin-1 maps each byte to one character, so text at any offset is found
          $lat = [Text.Encoding]::GetEncoding(28591)
          $text = $lat.GetString($data)
          foreach ($m in $markers) {
            if ($text.Contains($m)) { return $true }
            if ($text.Contains($lat.GetString([Text.Encoding]::BigEndianUnicode.GetBytes($m)))) { return $true }
          }
          return $false
        }
      }
      return $false
    } finally { $fs.Close() }
  } catch { return $false }
}

function Remove-PomeriFonts([string]$dir, [string]$reg) {
  $count = 0; $locked = @()
  if (-not (Test-Path $dir)) { return @(0, $locked) }
  $values = @{}
  if (Test-Path $reg) { $p = Get-ItemProperty -Path $reg; foreach ($prop in $p.PSObject.Properties) { if ($prop.Name -notlike "PS*") { $values[$prop.Name] = [string]$prop.Value } } }
  foreach ($f in Get-ChildItem -Path $dir -File -ErrorAction SilentlyContinue | Where-Object { $_.Extension -in ".ttf", ".otf" }) {
    if (-not (Test-PomeriFont $f.FullName)) { continue }
    [void][PomeriUninstall.Native]::RemoveFontResourceW($f.FullName)
    foreach ($k in @($values.Keys)) {
      $v = $values[$k]
      if ($v -ieq $f.FullName -or $v -ieq $f.Name) { Remove-ItemProperty -Path $reg -Name $k -ErrorAction SilentlyContinue }
    }
    try { Remove-Item $f.FullName -Force -ErrorAction Stop; $count++ } catch { $locked += $f.Name }
  }
  return @($count, $locked)
}

Write-Host "Looking for Pomeri fonts..."
$u = Remove-PomeriFonts $userDir $hkcu
$s = @(0, @()); $sysSkipped = $false
if ($isAdmin) {
  $s = Remove-PomeriFonts $sysDir $hklm
} else {
  $hasSys = $false
  foreach ($f in Get-ChildItem -Path $sysDir -File -ErrorAction SilentlyContinue | Where-Object { $_.Extension -in ".ttf", ".otf" }) {
    if (Test-PomeriFont $f.FullName) { $hasSys = $true; break }
  }
  if ($hasSys) {
    Write-Host "Some Pomeri fonts are installed for all users. Windows will ask for permission to remove them."
    try {
      $pr = Start-Process powershell.exe -Verb RunAs -Wait -PassThru -ArgumentList @("-NoProfile", "-ExecutionPolicy", "Bypass", "-File", "`"$PSCommandPath`"", "-Elevated")
    } catch { $sysSkipped = $true }
  }
}
$r = [IntPtr]::Zero
[void][PomeriUninstall.Native]::SendMessageTimeoutW([IntPtr]0xffff, 0x001D, [IntPtr]::Zero, [IntPtr]::Zero, 2, 1000, [ref]$r)
$total = $u[0] + $s[0]
$locked = @($u[1]) + @($s[1]) | Where-Object { $_ }
if ($Elevated) { Write-Host "Removed $total Pomeri fonts installed for all users."; Start-Sleep -Seconds 3; exit 0 }
Write-Host "Removed $total Pomeri fonts."
if ($sysSkipped) { Write-Host "Fonts installed for all users were not removed (permission was not given). Run this again and click Yes." -ForegroundColor Yellow }
if ($locked.Count -gt 0) {
  Write-Host ("" + $locked.Count + " font(s) are in use and could not be deleted. Restart the computer and run this again: " + ($locked -join ", ")) -ForegroundColor Yellow
  exit 1
}
Write-Host "Done. Restart the computer so Word and other programs forget the old fonts."
Write-Host "To install the current fonts, double-click Install-Windows.bat."
