@echo off
echo ========================================
echo   E-Library Manager - Starting Server
echo ========================================
echo.
echo Cleaning up old processes...
taskkill /F /IM dart.exe >nul 2>&1
timeout /t 2 /nobreak >nul

echo Starting Flutter web server on port 8080...
echo.
echo ========================================
echo   Server will be available at:
echo   http://localhost:8080
echo ========================================
echo.
echo Press Ctrl+C to stop the server
echo.

flutter run -d web-server --web-port=8080
