@echo off
if not exist "%~dp0uninstall.ps1" goto :unpacked
if not exist "%~dp0common.ps1" goto :unpacked
rem The installer leaves a copy of this file in the game's DSRLE_backup folder, and the uninstall removes that folder
rem with the copy in it. So the folder must not be the current one, and nothing may be read from this file once
rem PowerShell has started: (goto) ends the batch file there, and the rest of that line still runs.
cd /d "%~dp0.."
(goto) 2>nul & powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0uninstall.ps1" %* & call set "DSRLE_RC=%%ERRORLEVEL%%" & pause & call cmd /c exit %%DSRLE_RC%%

:unpacked
echo The other files of DSR Lighting Engine are not beside this one.
echo Extract the whole zip to a folder first, then double-click uninstall.bat in that folder,
echo or use the uninstall.bat in the game's DSRLE_backup folder.
pause
exit /b 1
