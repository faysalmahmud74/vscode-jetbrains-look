@echo off
setlocal
set "PS1=%~dp0setup-vscode-jetbrains.ps1"
if not exist "%PS1%" (
  echo.
  echo ERROR: setup-vscode-jetbrains.ps1 was not found next to this file.
  echo If you opened this from inside a .zip, EXTRACT the zip first, then run again.
  echo.
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS1%" -Action Uninstall
if errorlevel 1 (
  echo.
  echo Uninstall did not complete. Read the message above.
) else (
  echo.
  echo Finished.
)
echo.
pause
