#!/bin/bash
cd "$(dirname "$0")"
echo "🌱 Starting Cotton Disease Detection Web App..."
echo "🌐 Opening: http://localhost:8080"
echo "⚠️  Press Ctrl+C to stop the server"
echo "=================================="
python3 app.py
