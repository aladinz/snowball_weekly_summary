@echo off
cd /d "%~dp0"

:: Check if port 5500 is already in use
netstat -ano | findstr /R /C:":5500 .*LISTENING" >nul 2>&1
if %errorlevel% neq 0 (
    where python >nul 2>&1
    if errorlevel 1 (
        echo Python was not found on PATH. Install Python or add it to PATH.
        pause
        exit /b 1
    )
    echo Starting server on http://localhost:5500 ...
    start "Snowball server" /min cmd /k "python -m http.server 5500 --bind 127.0.0.1"
    timeout /t 2 /nobreak >nul
    netstat -ano | findstr /R /C:":5500 .*LISTENING" >nul 2>&1
    if errorlevel 1 (
        echo Server failed to start. Check the Snowball server window for details.
        pause
        exit /b 1
    )
) else (
    echo Server already running on port 5500.
)

:: Open in default browser
start "" "http://127.0.0.1:5500"
