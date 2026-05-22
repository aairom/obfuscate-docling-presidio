#!/bin/bash

# Non-interactive installation script for PII Obfuscation Application

set -e

echo "🔒 PII Obfuscation Application - Installation"
echo "=============================================="
echo ""

# Check Python version
echo "📋 Checking Python version..."
if ! command -v python3 &> /dev/null; then
    echo "❌ Error: Python 3 is not installed"
    exit 1
fi

PYTHON_VERSION=$(python3 --version | cut -d' ' -f2)
echo "✅ Found Python $PYTHON_VERSION"
echo ""

# Remove existing venv if present
if [ -d "venv" ]; then
    echo "🗑️  Removing existing virtual environment..."
    rm -rf venv
fi

# Create virtual environment
echo "🔧 Creating virtual environment..."
python3 -m venv venv
echo "✅ Virtual environment created"
echo ""

# Activate virtual environment
echo "🔌 Activating virtual environment..."
source venv/bin/activate
echo "✅ Virtual environment activated"
echo ""

# Upgrade pip
echo "⬆️  Upgrading pip..."
pip install --upgrade pip --quiet
echo "✅ pip upgraded"
echo ""

# Install dependencies
echo "📦 Installing dependencies..."
echo "This may take several minutes..."
pip install -r requirements.txt
echo "✅ Dependencies installed"
echo ""

# Download Spacy model
echo "🧠 Downloading Spacy language model..."
python -m spacy download en_core_web_lg
echo "✅ Spacy model downloaded"
echo ""

# Create output directory
echo "📁 Creating output directory..."
mkdir -p output
touch output/.gitkeep
echo "✅ Output directory ready"
echo ""

# Test installation
echo "🧪 Testing installation..."
python -c "import docling; import presidio_analyzer; import presidio_anonymizer; import gradio; print('✅ All core packages imported successfully')"
echo ""

echo "✨ Installation complete!"
echo ""
echo "To start the application:"
echo "  1. Activate the virtual environment: source venv/bin/activate"
echo "  2. Run the application: python app.py"
echo "  3. Open your browser to: http://localhost:7860"
echo ""

# Made with Bob
