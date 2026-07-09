@echo off
cd /d "%~dp0"

if not exist "electron-runtime\electron.exe" (
    echo [Error] Electron not found!
    pause
    exit /b
)

start "" "%~dp0electron-runtime\electron.exe" "%~dp0."
exit
