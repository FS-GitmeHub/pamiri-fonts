@echo off
rem Pomeri Fonts - double-click to install all fonts for the current user (no administrator rights needed).
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0install-windows.ps1"
echo.
pause
