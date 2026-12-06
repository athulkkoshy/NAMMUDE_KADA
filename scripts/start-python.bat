@echo off
setlocal
title Namude Kadda - Flask Backend

rem Resolve the repository root relative to this script.
set "PROJECT_ROOT=%~dp0.."
for %%I in ("%PROJECT_ROOT%") do set "PROJECT_ROOT=%%~fI"

if not exist "%PROJECT_ROOT%\backend\app.py" (
    echo [ERROR] Backend file not found: backend\app.py
    pause
    exit /b 1
)

cd /d "%PROJECT_ROOT%\backend"
echo Starting Namude Kadda Flask backend...
echo Frontend: http://localhost:5000/frontend/
echo API:      http://localhost:5000/api/
echo.
python app.py
pause
