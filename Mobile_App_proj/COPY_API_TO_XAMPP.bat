@echo off
if "%1"=="silent" goto :copy
echo Copying PHP API to XAMPP htdocs...
:copy
set "TARGET=C:\xampp\htdocs\astu_campus_api"
if not exist "C:\xampp\htdocs" (
    echo ERROR: XAMPP not found at C:\xampp
    if not "%1"=="silent" pause
    exit /b 1
)
if exist "%TARGET%" rmdir /s /q "%TARGET%"
xcopy /E /I /Y "%~dp0xampp_api" "%TARGET%" >nul
if not "%1"=="silent" (
    echo Done! API is at: %TARGET%
    echo Test: http://127.0.0.1/astu_campus_api/ping.php
    pause
)
exit /b 0
