@echo off
REM BharatHelpDesk - GitHub Deployment Script
REM This script pushes your project to GitHub

echo.
echo ╔════════════════════════════════════════════════════════════════╗
echo ║       BHARATHELPDESK - GITHUB DEPLOYMENT SCRIPT               ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.

REM Ask for GitHub details
set /p username="Enter your GitHub username: "
set /p reponame="Enter repository name (default: bharathelpdesk): "
if "%reponame%"=="" set reponame=bharathelpdesk

set /p email="Enter your email: "
set /p name="Enter your full name: "

REM Configure git
echo.
echo Configuring git...
git config --global user.name "%name%"
git config --global user.email "%email%"

REM Add all files
echo Adding files to git...
git add .

REM Create commit
echo Creating commit...
git commit -m "Initial commit: BharatHelpDesk - Anonymous Complaint Tracking System"

REM Add remote
echo.
echo Adding remote repository...
set remoteurl=https://github.com/%username%/%reponame%.git
echo Repository URL: %remoteurl%

REM Check if remote already exists
git remote remove origin >nul 2>&1
git remote add origin %remoteurl%

REM Push to GitHub
echo.
echo Pushing to GitHub...
echo NOTE: You may need to enter your GitHub credentials or use a Personal Access Token
echo.
git branch -M main
git push -u origin main

echo.
echo ✓ Successfully pushed to GitHub!
echo.
echo Your repository is now at:
echo https://github.com/%username%/%reponame%
echo.
pause
