@echo off
rem Opened from inside the zip, Windows unpacks this one file to a temporary folder and nothing else.
if not exist "%~dp0install.ps1" goto :unpacked
if not exist "%~dp0common.ps1" goto :unpacked
if not exist "%~dp0manifest.json" goto :unpacked
if not exist "%~dp0files\d3d11.dll" goto :unpacked
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" %*
set "RC=%ERRORLEVEL%"
pause
exit /b %RC%

:unpacked
echo The other files of DSR Lighting Engine are not beside this one.
echo Extract the whole zip to a folder first, then double-click install.bat in that folder.
pause
exit /b 1
