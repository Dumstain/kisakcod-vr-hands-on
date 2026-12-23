@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0installer\HandsOn.ps1" -Remove %*
echo.
pause
