@echo off
cd /d "c:\Users\subha\OneDrive\Documents\TTL project 2\complaint-portal\backend"
echo Installing backend dependencies...
call npm install
echo.
cd /d "c:\Users\subha\OneDrive\Documents\TTL project 2\complaint-portal\frontend"
echo Installing frontend dependencies...
call npm install
echo.
echo Installation complete! 
echo.
echo To start the website:
echo 1. Open Command Prompt in backend folder and run: npm start
echo 2. Open Command Prompt in frontend folder and run: npm start
pause
