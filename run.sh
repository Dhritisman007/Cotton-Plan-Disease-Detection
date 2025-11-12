#!/bin/bash

echo "🌱 Cotton Disease Detection Web App Setup"
echo "=========================================="
echo ""

# Check if Python 3 is installed
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed. Please install Python 3 first."
    echo "   Download from: https://www.python.org/downloads/"
    exit 1
fi

echo "✅ Python 3 found: $(python3 --version)"
echo ""

# Install dependencies
echo "📦 Installing dependencies..."
pip3 install -r requirements.txt

if [ $? -eq 0 ]; then
    echo "✅ Dependencies installed successfully!"
else
    echo "❌ Failed to install dependencies. Please check your internet connection."
    exit 1
fi

echo ""
echo "🚀 Starting the web app..."
echo "=========================================="
echo "🌐 Web App URL: http://localhost:8080"
echo "=========================================="
echo "⚠️  IMPORTANT: Use HTTP (not HTTPS)"
echo "🔒 This is a local demo app - no SSL certificate needed"
echo "=========================================="
echo ""
echo "Press Ctrl+C to stop the server"
echo ""

# Start the Flask app
python3 app.py
