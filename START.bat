@echo off
REM Complaint Portal Quick Start Script
REM This script starts the website in two command prompts

echo.
echo ========================================
echo Complaint Portal - Quick Start
echo ========================================
echo.
echo Starting Backend Server (Port 5000)...
echo.

REM Start backend in new window
start "Backend Server" cmd /k "cd /d c:\Users\subha\OneDrive\Documents\TTL project 2\complaint-portal\backend && npm start"

timeout /t 3 /nobreak

echo Starting Frontend Server (Port 3000)...
echo.

REM Start frontend in new window
start "Frontend App" cmd /k "cd /d c:\Users\subha\OneDrive\Documents\TTL project 2\complaint-portal\frontend && npm start"

echo.
echo ========================================
echo Servers starting...
echo Backend: http://localhost:5000
echo Frontend: http://localhost:3000
echo ========================================
echo.
echo The website will open automatically in your browser.
echo Press Ctrl+C in either window to stop that server.
echo.
pause
