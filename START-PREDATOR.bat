@echo off
setlocal EnableExtensions EnableDelayedExpansion
title PREDATOR AI ULTIMATE

cd /d "%~dp0"

echo.
echo  ==========================================
echo       PREDATOR AI ULTIMATE - LAUNCHER
echo  ==========================================
echo.

REM Check Node.js
where node >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Node.js is not installed or not in PATH.
    echo.
    echo Install Node.js 20+ from:
    echo https://nodejs.org/
    echo.
    pause
    exit /b 1
)

for /f "tokens=*" %%v in ('node --version') do set NODEVER=%%v
echo [OK] Node.js !NODEVER!

REM Check npm
where npm >nul 2>nul
if errorlevel 1 (
    echo [ERROR] npm was not found.
    echo Reinstall Node.js 20+ and make sure npm is included.
    echo.
    pause
    exit /b 1
)

REM Create .env if missing
if not exist ".env" (
    echo.
    echo [SETUP] Creating .env from .env.example...
    if exist ".env.example" (
        copy /y ".env.example" ".env" >nul
    ) else (
        (
            echo OPENAI_API_KEY=
            echo OPENAI_MODEL=gpt-5.6-luna
            echo PORT=3000
            echo SESSION_DAYS=7
            echo MAX_UPLOAD_MB=12
        ) > ".env"
    )
    echo.
    echo [ACTION REQUIRED] Open .env and put your NEW OpenAI API key after:
    echo OPENAI_API_KEY=
    echo.
    echo Do NOT paste a secret key into this launcher.
    start "" notepad ".env"
    echo Save .env, then return here and press any key.
    pause >nul
)

REM Check whether node_modules is already installed
if not exist "node_modules" (
    echo.
    echo [SETUP] Installing dependencies...
    call npm install
    if errorlevel 1 (
        echo.
        echo [ERROR] npm install failed.
        echo Check your internet connection and Node.js installation.
        echo.
        pause
        exit /b 1
    )
)

echo.
echo [START] Launching PREDATOR AI...
start "" cmd /c "timeout /t 2 /nobreak >nul & start "" http://localhost:3000"

echo.
echo [INFO] Server is starting at http://localhost:3000
echo [INFO] Keep this window open while using PREDATOR AI.
echo.
call npm start

echo.
echo PREDATOR AI has stopped.
pause
