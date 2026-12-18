@echo off
title Unowhy Tools BIOS Unlocker
powershell -NoProfile -NoLogo -WindowStyle Minimized -Command ""
fltmc >nul 2>&1
if errorlevel 1 (
    echo Elevating...
    powershell.exe -NoProfile -Command "try { Start-Process -FilePath '%~f0' -Verb RunAs -ErrorAction Stop } catch { exit 1 }"
    if errorlevel 1 exit /b 1
    exit /b 0
)
echo Launching Unowhy Tools BIOS Unlocker...
cd /d "%~dp0\BIN"
powershell -ExecutionPolicy Bypass -File ".\flash.ps1"
echo.
pause
exit /b 0
