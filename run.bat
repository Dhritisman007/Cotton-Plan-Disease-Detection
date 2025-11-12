@echo off
echo 🌱 Cotton Disease Detection Web App Setup
echo ==========================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Python is not installed. Please install Python first.
    echo    Download from: https://www.python.org/downloads/
    pause
    exit /b 1
)

echo ✅ Python found
echo.

REM Install dependencies
echo 📦 Installing dependencies...
pip install -r requirements.txt

if %errorlevel% neq 0 (
    echo ❌ Failed to install dependencies. Please check your internet connection.
    pause
    exit /b 1
)

echo ✅ Dependencies installed successfully!
echo.
echo 🚀 Starting the web app...
echo ==========================================
echo 🌐 Web App URL: http://localhost:8080
echo ==========================================
echo ⚠️  IMPORTANT: Use HTTP (not HTTPS)
echo 🔒 This is a local demo app - no SSL certificate needed
echo ==========================================
echo.
echo Press Ctrl+C to stop the server
echo.

REM Start the Flask app
python app.py
pause
