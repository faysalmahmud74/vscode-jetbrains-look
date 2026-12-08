@echo off
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0setup-vscode-jetbrains.ps1" -Action Uninstall
echo.
pause
