@echo off
echo ========================================
echo   E-Library Manager - Chrome Mode
echo ========================================
echo.
echo Cleaning up processes...
taskkill /F /IM dart.exe >nul 2>&1
taskkill /F /IM chrome.exe >nul 2>&1
timeout /t 2 /nobreak >nul

echo Starting Flutter with Chrome...
echo.
echo NOTE: If Chrome fails to launch, the app will
echo still be available at the URL shown below.
echo Just copy and paste it into Chrome manually.
echo.
echo ========================================

start "" flutter run -d chrome

echo.
echo If Chrome doesn't open automatically:
echo 1. Wait for the URL to appear above
echo 2. Copy the URL (looks like http://localhost:XXXXX)
echo 3. Open Chrome manually
echo 4. Paste the URL
echo.
echo Press any key to exit this window...
pause >nul
