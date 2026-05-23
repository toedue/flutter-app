@echo off
title ASTU Campus App
color 0A
cd /d "%~dp0"

echo.
echo  ============================================
echo    ASTU Smart Campus - Starting in Chrome
echo  ============================================
echo.

REM 1) Use Flutter if already on PATH (best for teammates)
where flutter >nul 2>&1
if %ERRORLEVEL%==0 goto :found

REM 2) Try common install folders on any PC
set "FLUTTER_ROOT="
if exist "C:\flutter\flutter\bin\flutter.bat" set "FLUTTER_ROOT=C:\flutter\flutter"
if exist "C:\flutter\flutter_windows_3.44.0-stable\flutter\bin\flutter.bat" set "FLUTTER_ROOT=C:\flutter\flutter_windows_3.44.0-stable\flutter"
if exist "%LOCALAPPDATA%\flutter\bin\flutter.bat" set "FLUTTER_ROOT=%LOCALAPPDATA%\flutter"

if defined FLUTTER_ROOT (
    set "PATH=%FLUTTER_ROOT%\bin;%PATH%"
    goto :found
)

color 0C
echo  ERROR: Flutter is not installed on this PC.
echo.
echo  Your friend must install Flutter first:
echo  https://docs.flutter.dev/get-started/install/windows
echo.
echo  Then add Flutter to PATH, or extract to C:\flutter\flutter
echo  See SETUP_FOR_FRIENDS.md in this folder.
echo.
pause
exit /b 1

:found
echo  Using Flutter:
flutter --version
echo.

echo  [1/2] Getting packages...
call flutter pub get >> "%~dp0run_log.txt" 2>&1
if errorlevel 1 (
    color 0C
    echo  ERROR during flutter pub get. Opening run_log.txt ...
    notepad "%~dp0run_log.txt"
    pause
    exit /b 1
)

echo  [2/2] Opening app in Chrome - wait 1-3 minutes...
echo        Do NOT close this window while the app runs.
echo        Press Q here to quit when done.
echo.

call flutter run -d chrome >> "%~dp0run_log.txt" 2>&1
set ERR=%ERRORLEVEL%

if %ERR% neq 0 (
    color 0C
    echo.
    echo  Something went wrong. Opening run_log.txt ...
    notepad "%~dp0run_log.txt"
)

echo.
echo  Done. Press any key to close.
pause >nul
exit /b %ERR%
