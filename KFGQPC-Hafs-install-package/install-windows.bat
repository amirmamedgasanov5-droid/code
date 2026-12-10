@echo off
chcp 65001 >nul
set "SRC=%~dp0font\KFGQPC-UthmanicScriptHafs-Regular.otf"
set "DST=%LOCALAPPDATA%\Microsoft\Windows\Fonts"
if not exist "%DST%" mkdir "%DST%"
copy /Y "%SRC%" "%DST%\" >nul
reg add "HKCU\Software\Microsoft\Windows NT\CurrentVersion\Fonts" /v "KFGQPC Uthmanic Script HAFS (OpenType)" /t REG_SZ /d "%DST%\KFGQPC-UthmanicScriptHafs-Regular.otf" /f >nul
echo Шрифт установлен. Перезапустите программы.
pause
