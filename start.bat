@echo off
rem Start NeroNet: app\index.mjs start with the Node.js in this folder, or the one on PATH.
rem Options as before, e.g. -BotPid 1234 (see docs\DEPLOY.md).
setlocal
if not exist "%~dp0scripts\find-node.cmd" (
  "%SystemRoot%\System32\chcp.com" 65001 >nul
  echo 这个文件夹里没有完整的 NeroNet 文件。请先把压缩包完整解压到一个文件夹，再运行解压出来的 start.bat。
  pause
  exit /b 1
)
call "%~dp0scripts\find-node.cmd"
if errorlevel 1 (
  echo.
  pause
  exit /b 1
)
"%NERONET_NODE%" "%~dp0app\index.mjs" start %*
set "NERONET_EXIT=%ERRORLEVEL%"
echo.
pause
exit /b %NERONET_EXIT%
