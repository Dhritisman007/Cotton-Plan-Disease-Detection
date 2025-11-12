#!/bin/bash

# Cotton Disease Detection Web App Launcher
# Double-click this file to start the app

APP_DIR="/Users/dhritismansarma/Desktop/cotton-disease-webapp"

echo "🌱 Cotton Disease Detection Web App"
echo "=================================="
echo "📁 App Directory: $APP_DIR"
echo ""

# Change to app directory
cd "$APP_DIR" || {
    echo "❌ Error: Could not find app directory"
    echo "📁 Expected: $APP_DIR"
    read -p "Press Enter to exit..."
    exit 1
}

# Check if Python 3 is available
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 not found. Please install Python 3."
    read -p "Press Enter to exit..."
    exit 1
fi

# Check if app.py exists
if [ ! -f "app.py" ]; then
    echo "❌ app.py not found in current directory"
    read -p "Press Enter to exit..."
    exit 1
fi

echo "✅ Starting the web app..."
echo "🌐 URL: http://localhost:8080"
echo "⚠️  Press Ctrl+C to stop the server"
echo "=================================="
echo ""

# Start the app
python3 app.py

echo ""
echo "🛑 App stopped."
read -p "Press Enter to close..."
