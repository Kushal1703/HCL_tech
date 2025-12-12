#!/bin/bash
# Activate the virtual environment
# Usage: source activate.sh

source backend/venv/bin/activate
echo "✅ Virtual environment activated!"
echo "📦 Python: $(which python)"
echo "📦 Pip: $(which pip)"
echo ""
echo "To deactivate, run: deactivate"
