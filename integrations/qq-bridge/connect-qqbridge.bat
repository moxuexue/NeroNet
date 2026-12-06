@echo off
rem Connect NeroNet to an adapted qq-bridge. Double-click to be asked for the folders; parameters as in README.md also work.
setlocal
set "NERONET_LAUNCHER=1"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%~dp0Connect-QQBridge.ps1" %*
set "NERONET_EXIT=%ERRORLEVEL%"
echo.
pause
exit /b %NERONET_EXIT%
