@echo off
title ASTU - Quick Check
color 0E
cd /d "%~dp0"

echo.
echo === ASTU Campus - Setup Check ===
echo.

echo [1] Flutter:
where flutter >nul 2>&1
if %ERRORLEVEL%==0 (
    flutter --version 2>nul | findstr /i "Flutter"
    echo    OK
) else (
    echo    NOT FOUND
)

echo.
echo [2] XAMPP API (ping.php):
powershell -NoProfile -Command "try { $r = Invoke-WebRequest -Uri 'http://127.0.0.1/astu_campus_api/ping.php' -UseBasicParsing -TimeoutSec 5; Write-Host '   ' $r.Content; Write-Host '   OK' } catch { Write-Host '   FAILED -' $_.Exception.Message }"

echo.
echo [3] API files on disk:
if exist "C:\xampp\htdocs\astu_campus_api\ping.php" (
    echo    OK - C:\xampp\htdocs\astu_campus_api
) else (
    echo    MISSING - double-click COPY_API_TO_XAMPP.bat
)

echo.
echo [4] MySQL database:
powershell -NoProfile -Command "try { $r = Invoke-WebRequest -Uri 'http://127.0.0.1/astu_campus_api/login.php' -Method POST -Body '{\"email\":\"student@astu.edu.et\",\"password\":\"astu123\"}' -ContentType 'application/json' -UseBasicParsing -TimeoutSec 5; if ($r.Content -match 'success') { Write-Host '   Login test OK' } else { Write-Host '   Login failed:' $r.Content } } catch { Write-Host '   FAILED -' $_.Exception.Message }"

echo.
echo ----------------------------------------
echo If [2] and [4] say OK: run START_APP.bat
echo Keep Apache + MySQL running in XAMPP.
echo ----------------------------------------
echo.
pause
