@echo off
echo %time% start >> "%TEMP%\start-desktop.log"
set KOMOREBI_CONFIG_HOME=%USERPROFILE%\.config\komorebi

rem Everything except komorebi/whkd launches async here, as real exes (no scoop shims, no file-association lookups).
rem komorebi/whkd (and Teams, last) are handled by start-komorebi.ahk, which waits for both displays.
start "" "%APPDATA%\AltSnap\AltSnap.exe"
start "" "C:\Program Files\AutoHotkey\v2\AutoHotkey64.exe" "%~dp0start-komorebi.ahk"
start "" "C:\Program Files\YASB\yasb.exe"
start "" "%LOCALAPPDATA%\FlowLauncher\Flow.Launcher.exe"
start "" "C:\Program Files\AutoHotkey\v2\AutoHotkey64.exe" "%USERPROFILE%\Documents\AutoHotkey\win-term.ahk"
echo %time% launched >> "%TEMP%\start-desktop.log"
