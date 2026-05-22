#!/bin/bash

# PII Obfuscation Application Setup Script
# For Unix/Linux/macOS systems

set -e

echo "🔒 PII Obfuscation Application Setup"
echo "===================================="
echo ""

# Check Python version
echo "📋 Checking Python version..."
if ! command -v python3 &> /dev/null; then
    echo "❌ Error: Python 3 is not installed"
    echo "Please install Python 3.9 or higher"
    exit 1
fi

PYTHON_VERSION=$(python3 --version | cut -d' ' -f2)
echo "✅ Found Python $PYTHON_VERSION"
echo ""

# Create virtual environment
echo "🔧 Creating virtual environment..."
if [ -d "venv" ]; then
    echo "⚠️  Virtual environment already exists"
    read -p "Do you want to recreate it? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        rm -rf venv
        python3 -m venv venv
        echo "✅ Virtual environment recreated"
    fi
else
    python3 -m venv venv
    echo "✅ Virtual environment created"
fi
echo ""

# Activate virtual environment
echo "🔌 Activating virtual environment..."
source venv/bin/activate
echo "✅ Virtual environment activated"
echo ""

# Upgrade pip
echo "⬆️  Upgrading pip..."
pip install --upgrade pip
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
echo "✅ Output directory created"
echo ""

# Create .env file if it doesn't exist
if [ ! -f ".env" ]; then
    echo "⚙️  Creating .env configuration file..."
    cat > .env << EOF
# Server Configuration
SERVER_PORT=7860
SERVER_HOST=0.0.0.0

# Processing Options
IMAGE_RESOLUTION_SCALE=2.0
MAX_FILE_SIZE_MB=50

# Presidio Configuration
DEFAULT_LANGUAGE=en
DEFAULT_ANONYMIZATION_METHOD=replace
EOF
    echo "✅ .env file created"
else
    echo "⚠️  .env file already exists, skipping..."
fi
echo ""

# Test installation
echo "🧪 Testing installation..."
python -c "
import docling
import presidio_analyzer
import presidio_anonymizer
import gradio
print('✅ All core packages imported successfully')
"
echo ""

echo "✨ Setup complete!"
echo ""
echo "To start the application:"
echo "  1. Activate the virtual environment: source venv/bin/activate"
echo "  2. Run the application: python app.py"
echo "  3. Open your browser to: http://localhost:7860"
echo ""
echo "Happy obfuscating! 🔒"

# Made with Bob
