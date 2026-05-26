@echo off
title ASTU Campus - Daily Start
color 0B
cd /d "%~dp0"

echo.
echo  ==========================================
echo    ASTU Campus - Daily run (2 steps)
echo  ==========================================
echo.
echo  STEP A - You do this in XAMPP Control Panel:
echo        Start APACHE  (green)
echo        Start MYSQL   (green)
echo.
echo  Press any key when Apache + MySQL are running...
pause >nul

echo.
echo  STEP B - Starting app in Chrome...
echo.

call "%~dp0RUN_APP.bat"
