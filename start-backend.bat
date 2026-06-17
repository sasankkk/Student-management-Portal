@echo off
REM Student Management System - Backend Startup Script

echo.
echo ================================================
echo   Student Management System - Backend
echo ================================================
echo.

cd "%~dp0backend"

echo Starting backend server...
echo Backend will run on: http://localhost:5000
echo.
echo Press Ctrl+C to stop the server
echo.

npm run dev

pause
