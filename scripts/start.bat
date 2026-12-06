@echo off
setlocal
title Namude Kadda - Node Backend

set "PROJECT_ROOT=%~dp0.."
for %%I in ("%PROJECT_ROOT%") do set "PROJECT_ROOT=%%~fI"

if not exist "%PROJECT_ROOT%\backend\server.js" (
    echo [ERROR] Node backend file not found.
    pause
    exit /b 1
)

if not exist "%PROJECT_ROOT%\backend\routes\productRoutes.js" (
    echo [WARNING] Express route modules are missing from backend\routes\.
    echo The Node.js backend is incomplete in this repository snapshot.
    echo Use scripts\start-python.bat to run the documented Flask backend.
    pause
    exit /b 1
)

cd /d "%PROJECT_ROOT%\backend"
echo Starting Namude Kadda Express backend...
npm start
pause
