@echo off
cd /d "%~dp0"
echo [1/2] npm install ...
call npm install
echo [2/2] Starting server... (close this window = stop server)
start "" http://localhost:3000/api/v1/repair-requests
call npm run dev
pause
