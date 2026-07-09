@echo off
cd /d "%~dp0"
title Minmin Diary Setup

echo.
echo   ========================================
echo     Minmin Check-in Diary - Setup
echo   ========================================
echo.

:: Check Node.js
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo   [ERROR] Node.js is required!
    echo   Download: https://nodejs.org
    echo.
    pause
    exit /b 1
)

echo   [1/3] Installing dependencies...
call npm install --ignore-scripts 2>nul
if %errorlevel% neq 0 (
    echo   [WARN] npm install had issues, continuing...
)

echo.
echo   [2/3] Downloading Electron (about 170MB, one-time only)...
echo   This may take 2-5 minutes depending on your network.
echo.

if not exist "electron-runtime" mkdir electron-runtime

:: Download Electron from China mirror
set ELECTRON_MIRROR=https://npmmirror.com/mirrors/electron/
set ELECTRON_VERSION=28.3.3

:: Use npm to install electron, then copy dist out
call npm install electron@%ELECTRON_VERSION% --no-save 2>nul

if exist "node_modules\electron\dist\electron.exe" (
    echo   Copying files...
    xcopy /E /Y "node_modules\electron\dist\*" "electron-runtime\" >nul
    rmdir /S /Q "node_modules\electron" 2>nul
    echo   [OK] Electron installed!
) else (
    echo.
    echo   [ERROR] Electron download failed.
    echo   Please check your network and try again.
    echo   You can still use browser mode: double-click index.html
    pause
    exit /b 1
)

echo.
echo   [3/3] Setup complete!
echo.
echo   ========================================
echo     You can now double-click start.bat
echo     or start.vbs to launch the app!
echo   ========================================
echo.
pause
