@echo off
echo ========================================
echo   E-Library Mock API Server
echo ========================================
echo.
echo Installing dependencies...
call npm install
echo.
echo ========================================
echo Starting server on port 3000...
echo ========================================
echo.
node server.js
