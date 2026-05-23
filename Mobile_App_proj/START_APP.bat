@echo off
REM Opens a terminal that stays visible - use this if RUN_APP closes too fast
cd /d "%~dp0"
cmd /k RUN_APP.bat
