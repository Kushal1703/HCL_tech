@echo off
REM Quick Start Script for Windows
REM Insurance Late Payment Management System

echo ========================================
echo Insurance Payment System - Quick Start
echo ========================================
echo.

REM Check Python
echo Checking Python version...
python --version
echo.

REM Navigate to project root
cd /d "%~dp0"

REM Setup Backend
echo Setting up Backend...
cd backend

if not exist "venv" (
    echo Creating virtual environment...
    python -m venv venv
)

echo Activating virtual environment...
call venv\Scripts\activate.bat

echo Installing dependencies...
pip install -q --upgrade pip
pip install -q -r requirements.txt

echo Backend setup complete!
echo.

REM Run Tests
echo Running tests...
cd ..
python tests\test_api.py
echo.

REM Start Backend
echo Starting Backend API...
cd backend
start /B python app.py
timeout /t 3 /nobreak > nul

echo Backend running at: http://localhost:5000
echo.

REM Start Frontend
echo Starting Frontend...
cd ..\frontend

echo ========================================
echo       Application is Running!
echo ========================================
echo Backend:  http://localhost:5000
echo Frontend: http://localhost:8000
echo ========================================
echo Press Ctrl+C to stop servers
echo.

python -m http.server 8000

pause
