@echo off
rem Called by start.bat, stop.bat and upgrade.bat: sets NERONET_NODE to a usable Node.js (node.exe
rem of this package, else the one on PATH) after checking that the package was extracted completely
rem and that Node.js is version 24 or later for x64. Otherwise prints the reason and returns 1
rem (Node 18/20 would stop with an English error before NeroNet could explain anything, QA-30).
if not exist "%~dp0..\app\index.mjs" goto incomplete
set "NERONET_NODE=%~dp0..\node.exe"
if exist "%NERONET_NODE%" goto version
set "NERONET_NODE="
for %%N in (node.exe) do set "NERONET_NODE=%%~$PATH:N"
if not defined NERONET_NODE goto nonode
:version
set "NERONET_NODE_MAJOR="
set "NERONET_NODE_ARCH="
for /f "tokens=1,2" %%A in ('call "%NERONET_NODE%" -p "process.versions.node.split(String.fromCharCode(46))[0]+String.fromCharCode(32)+process.arch" 2^>nul') do (
  set "NERONET_NODE_MAJOR=%%A"
  set "NERONET_NODE_ARCH=%%B"
)
if not defined NERONET_NODE_MAJOR goto broken
if %NERONET_NODE_MAJOR% LSS 24 goto old
if /i not "%NERONET_NODE_ARCH%"=="x64" goto arch
exit /b 0
:incomplete
"%SystemRoot%\System32\chcp.com" 65001 >nul
echo.
echo 这个文件夹里没有完整的 NeroNet 程序文件（缺少 app\index.mjs）。
echo 请先把下载的压缩包完整解压到一个文件夹，再运行解压出来的 start.bat；不要在压缩包里直接双击运行。
exit /b 1
:nonode
"%SystemRoot%\System32\chcp.com" 65001 >nul
echo.
echo 找不到 Node.js。请使用带 Node.js 的完整版（文件名含 with-node），或安装 Node.js 24（x64）。
exit /b 1
:broken
"%SystemRoot%\System32\chcp.com" 65001 >nul
echo.
echo 无法运行找到的 Node.js：%NERONET_NODE%
echo 请重新安装 Node.js 24（x64），或改用带 Node.js 的完整版（文件名含 with-node）。
exit /b 1
:old
"%SystemRoot%\System32\chcp.com" 65001 >nul
echo.
echo 找到的 Node.js 是 %NERONET_NODE_MAJOR% 版（%NERONET_NODE%）。NeroNet 需要 Node.js 24 或更新版本（x64）。
echo 请安装 Node.js 24，或改用带 Node.js 的完整版（文件名含 with-node）。
exit /b 1
:arch
"%SystemRoot%\System32\chcp.com" 65001 >nul
echo.
echo 找到的 Node.js 是 %NERONET_NODE_ARCH% 版本（%NERONET_NODE%）。NeroNet 需要 x64 版本的 Node.js 24。
exit /b 1
