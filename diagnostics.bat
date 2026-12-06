@echo off
rem Write a diagnostic package (zip) beside this file for an issue report. Nothing is sent anywhere.
setlocal
set "NERONET_LAUNCHER=1"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\Export-Diagnostics.ps1" %*
set "NERONET_EXIT=%ERRORLEVEL%"
echo.
pause
exit /b %NERONET_EXIT%
