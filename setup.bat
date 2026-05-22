@echo off
REM PII Obfuscation Application Setup Script
REM For Windows systems

echo ============================================
echo 🔒 PII Obfuscation Application Setup
echo ============================================
echo.

REM Check Python version
echo 📋 Checking Python version...
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Error: Python is not installed
    echo Please install Python 3.9 or higher from python.org
    pause
    exit /b 1
)

for /f "tokens=2" %%i in ('python --version') do set PYTHON_VERSION=%%i
echo ✅ Found Python %PYTHON_VERSION%
echo.

REM Create virtual environment
echo 🔧 Creating virtual environment...
if exist venv (
    echo ⚠️  Virtual environment already exists
    set /p RECREATE="Do you want to recreate it? (y/n): "
    if /i "%RECREATE%"=="y" (
        rmdir /s /q venv
        python -m venv venv
        echo ✅ Virtual environment recreated
    )
) else (
    python -m venv venv
    echo ✅ Virtual environment created
)
echo.

REM Activate virtual environment
echo 🔌 Activating virtual environment...
call venv\Scripts\activate.bat
echo ✅ Virtual environment activated
echo.

REM Upgrade pip
echo ⬆️  Upgrading pip...
python -m pip install --upgrade pip
echo ✅ pip upgraded
echo.

REM Install dependencies
echo 📦 Installing dependencies...
echo This may take several minutes...
pip install -r requirements.txt
echo ✅ Dependencies installed
echo.

REM Download Spacy model
echo 🧠 Downloading Spacy language model...
python -m spacy download en_core_web_lg
echo ✅ Spacy model downloaded
echo.

REM Create output directory
echo 📁 Creating output directory...
if not exist output mkdir output
type nul > output\.gitkeep
echo ✅ Output directory created
echo.

REM Create .env file if it doesn't exist
if not exist .env (
    echo ⚙️  Creating .env configuration file...
    (
        echo # Server Configuration
        echo SERVER_PORT=7860
        echo SERVER_HOST=0.0.0.0
        echo.
        echo # Processing Options
        echo IMAGE_RESOLUTION_SCALE=2.0
        echo MAX_FILE_SIZE_MB=50
        echo.
        echo # Presidio Configuration
        echo DEFAULT_LANGUAGE=en
        echo DEFAULT_ANONYMIZATION_METHOD=replace
    ) > .env
    echo ✅ .env file created
) else (
    echo ⚠️  .env file already exists, skipping...
)
echo.

REM Test installation
echo 🧪 Testing installation...
python -c "import docling; import presidio_analyzer; import presidio_anonymizer; import gradio; print('✅ All core packages imported successfully')"
echo.

echo ✨ Setup complete!
echo.
echo To start the application:
echo   1. Activate the virtual environment: venv\Scripts\activate.bat
echo   2. Run the application: python app.py
echo   3. Open your browser to: http://localhost:7860
echo.
echo Happy obfuscating! 🔒
echo.
pause

@REM Made with Bob
