@echo off
REM Student Management System - Frontend Startup Script

echo.
echo ================================================
echo   Student Management System - Frontend
echo ================================================
echo.

cd "%~dp0frontend"

echo Starting frontend React app...
echo Frontend will run on: http://localhost:3000
echo.
echo This window will open your browser automatically.
echo Press Ctrl+C to stop the server
echo.

npm start

pause
