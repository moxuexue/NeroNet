@echo off
rem Upgrade this NeroNet folder in place: drop the new package (zip) on this file, or run
rem upgrade.bat <package>. The data folder is kept (app\index.mjs upgrade, see docs\DEPLOY.md).
setlocal
if not exist "%~dp0scripts\find-node.cmd" (
  "%SystemRoot%\System32\chcp.com" 65001 >nul
  echo 这个文件夹里没有完整的 NeroNet 文件。请先把压缩包完整解压到一个文件夹，再运行解压出来的 upgrade.bat。
  pause
  exit /b 1
)
call "%~dp0scripts\find-node.cmd"
if errorlevel 1 (
  echo.
  pause
  exit /b 1
)
rem The upgrade replaces this file while it runs: everything from here on is one block, read
rem before the upgrade starts (cmd reads a batch file again by position after each command).
(
  "%NERONET_NODE%" "%~dp0app\index.mjs" upgrade %*
  if errorlevel 1 (echo. & pause & exit /b 1)
  echo.
  pause
  exit /b 0
)
