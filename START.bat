@echo off
cd /d "%~dp0"
node -v >nul 2>&1
if errorlevel 1 (
 echo Install Node.js 22.13+ from https://nodejs.org/ first.
 pause
 exit /b 1
)
 echo Open http://127.0.0.1:3000 in your browser.
 call npm start
 pause
