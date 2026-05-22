#!/bin/bash

# Simple script to run the PII Obfuscation Application
# This automatically activates the virtual environment and runs the app

echo "🔒 Starting PII Obfuscation Application..."
echo ""

# Check if venv exists
if [ ! -d "venv" ]; then
    echo "❌ Virtual environment not found!"
    echo "Please run: bash scripts/install.sh"
    exit 1
fi

# Activate virtual environment and run app
source venv/bin/activate
streamlit run app.py

# Made with Bob
