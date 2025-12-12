#!/bin/bash

# Quick Start Script for Insurance Late Payment System
# This script sets up and runs the entire application

set -e  # Exit on error

echo "╔══════════════════════════════════════════════════════════╗"
echo "║   Insurance Late Payment Management System - Quick Start ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# Check Python version
echo "🔍 Checking Python version..."
python3 --version

# Navigate to project root
cd "$(dirname "$0")"

# Setup Backend
echo ""
echo "📦 Setting up Backend..."
cd backend

if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv venv
fi

echo "Activating virtual environment..."
source venv/bin/activate

echo "Installing dependencies..."
pip install -q --upgrade pip
pip install -q -r requirements.txt

echo "✅ Backend setup complete!"

# Test the installation
echo ""
echo "🧪 Running tests..."
cd ..
python3 tests/test_api.py

# Start Backend
echo ""
echo "🚀 Starting Backend API..."
cd backend
python3 app.py &
BACKEND_PID=$!

echo "Backend running with PID: $BACKEND_PID"
echo "API available at: http://localhost:5000"

# Wait for backend to start
echo ""
echo "⏳ Waiting for API to be ready..."
sleep 3

# Test API health
if curl -s http://localhost:5000/ > /dev/null; then
    echo "✅ API is healthy!"
else
    echo "❌ API health check failed"
    kill $BACKEND_PID
    exit 1
fi

# Start Frontend
echo ""
echo "🌐 Starting Frontend..."
cd ../frontend

echo "Frontend will be available at: http://localhost:8000"
echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║              🎉 Application is Running! 🎉              ║"
echo "╠══════════════════════════════════════════════════════════╣"
echo "║  Backend:  http://localhost:5000                         ║"
echo "║  Frontend: http://localhost:8000                         ║"
echo "╠══════════════════════════════════════════════════════════╣"
echo "║  Press Ctrl+C to stop both servers                       ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# Start simple HTTP server for frontend
python3 -m http.server 8000

# Cleanup on exit
trap "echo ''; echo '🛑 Shutting down...'; kill $BACKEND_PID 2>/dev/null; echo '✅ Servers stopped'; exit 0" INT TERM
