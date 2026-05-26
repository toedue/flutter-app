@echo off
title ASTU Campus App
color 0A
cd /d "%~dp0"

echo.
echo  ============================================
echo    ASTU Smart Campus
echo  ============================================
echo.

REM Find Flutter
where flutter >nul 2>&1
if %ERRORLEVEL% neq 0 (
    if exist "C:\flutter\flutter_windows_3.44.0-stable\flutter\bin\flutter.bat" (
        set "PATH=C:\flutter\flutter_windows_3.44.0-stable\flutter\bin;%PATH%"
    ) else (
        color 0C
        echo  ERROR: Flutter not installed. See SETUP_FOR_FRIENDS.md
        pause
        exit /b 1
    )
)

echo  [1] Copying latest API to XAMPP...
call "%~dp0COPY_API_TO_XAMPP.bat" silent

echo  [2] Checking XAMPP API...
curl -s http://127.0.0.1/astu_campus_api/ping.php >nul 2>&1
if %ERRORLEVEL% neq 0 (
    echo.
    echo  WARNING: API not responding!
    echo  - Start Apache + MySQL in XAMPP (both green)
    echo  - Open http://127.0.0.1/astu_campus_api/ping.php in browser
    echo.
) else (
    echo  OK - MySQL API is running
)

echo.
echo  [3] Getting packages...
call flutter pub get
if errorlevel 1 ( pause & exit /b 1 )

echo.
echo  [4] Starting app in Chrome...
echo      WAIT 1-3 minutes - Chrome will open automatically.
echo      Do NOT close this window.
echo      Login: student@astu.edu.et  password: astu123
echo.

call flutter run -d chrome

echo.
pause
