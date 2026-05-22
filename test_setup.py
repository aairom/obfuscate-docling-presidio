#!/usr/bin/env python3
"""
Test script to verify the application setup and dependencies.
Run this after installation to ensure everything is working correctly.
"""

import sys
from pathlib import Path

def test_imports():
    """Test that all required packages can be imported."""
    print("🧪 Testing package imports...")
    
    tests = [
        ("docling", "Docling document processing"),
        ("docling_core", "Docling core types"),
        ("presidio_analyzer", "Presidio Analyzer"),
        ("presidio_anonymizer", "Presidio Anonymizer"),
        ("gradio", "Gradio UI framework"),
        ("transformers", "Hugging Face Transformers"),
        ("spacy", "Spacy NLP"),
    ]
    
    failed = []
    for package, description in tests:
        try:
            __import__(package)
            print(f"  ✅ {description} ({package})")
        except ImportError as e:
            print(f"  ❌ {description} ({package}) - {str(e)}")
            failed.append(package)
    
    return len(failed) == 0, failed


def test_spacy_model():
    """Test that the required Spacy model is installed."""
    print("\n🧠 Testing Spacy language model...")
    
    try:
        import spacy
        nlp = spacy.load("en_core_web_lg")
        print("  ✅ Spacy model 'en_core_web_lg' loaded successfully")
        return True
    except OSError:
        print("  ❌ Spacy model 'en_core_web_lg' not found")
        print("     Run: python -m spacy download en_core_web_lg")
        return False
    except Exception as e:
        print(f"  ❌ Error loading Spacy model: {str(e)}")
        return False


def test_presidio():
    """Test Presidio analyzer and anonymizer."""
    print("\n🔍 Testing Presidio functionality...")
    
    try:
        from presidio_analyzer import AnalyzerEngine
        from presidio_anonymizer import AnonymizerEngine
        from presidio_anonymizer.entities import OperatorConfig
        
        # Test analyzer
        analyzer = AnalyzerEngine()
        test_text = "My name is John Doe and my email is john@example.com"
        results = analyzer.analyze(text=test_text, language="en")
        
        if results:
            print(f"  ✅ Presidio Analyzer detected {len(results)} entities")
        else:
            print("  ⚠️  Presidio Analyzer found no entities (this may be normal)")
        
        # Test anonymizer
        anonymizer = AnonymizerEngine()
        anonymized = anonymizer.anonymize(
            text=test_text,
            analyzer_results=results,
            operators={"DEFAULT": OperatorConfig("replace")}
        )
        print(f"  ✅ Presidio Anonymizer working")
        print(f"     Original: {test_text}")
        print(f"     Anonymized: {anonymized.text}")
        
        return True
    except Exception as e:
        print(f"  ❌ Presidio test failed: {str(e)}")
        return False


def test_docling():
    """Test Docling document converter."""
    print("\n📄 Testing Docling functionality...")
    
    try:
        from docling.document_converter import DocumentConverter
        from docling.datamodel.base_models import InputFormat
        
        # Just test that we can create a converter
        converter = DocumentConverter()
        print("  ✅ Docling DocumentConverter initialized")
        return True
    except Exception as e:
        print(f"  ❌ Docling test failed: {str(e)}")
        return False


def test_file_structure():
    """Test that required directories and files exist."""
    print("\n📁 Testing file structure...")
    
    required_paths = [
        ("input", "dir", "Input directory"),
        ("output", "dir", "Output directory"),
        ("Docs", "dir", "Documentation directory"),
        ("scripts", "dir", "Scripts directory"),
        ("app.py", "file", "Main application"),
        ("requirements.txt", "file", "Requirements file"),
        ("README.md", "file", "README file"),
        (".gitignore", "file", "Git ignore file"),
    ]
    
    all_exist = True
    for path, path_type, description in required_paths:
        path_obj = Path(path)
        if path_type == "dir":
            exists = path_obj.is_dir()
        else:
            exists = path_obj.is_file()
        
        if exists:
            print(f"  ✅ {description} ({path})")
        else:
            print(f"  ❌ {description} ({path}) - NOT FOUND")
            all_exist = False
    
    return all_exist


def test_input_files():
    """Check for test input files."""
    print("\n📥 Checking for test input files...")
    
    input_dir = Path("input")
    if not input_dir.exists():
        print("  ❌ Input directory not found")
        return False
    
    pdf_files = list(input_dir.glob("*.pdf"))
    if pdf_files:
        print(f"  ✅ Found {len(pdf_files)} PDF file(s) in input directory:")
        for pdf in pdf_files:
            print(f"     - {pdf.name}")
        return True
    else:
        print("  ⚠️  No PDF files found in input directory")
        print("     Add test PDFs to the input/ folder")
        return False


def main():
    """Run all tests."""
    print("=" * 60)
    print("🔒 PII Obfuscation Application - Setup Test")
    print("=" * 60)
    print()
    
    results = []
    
    # Run tests
    results.append(("Package Imports", test_imports()))
    results.append(("Spacy Model", test_spacy_model()))
    results.append(("Presidio", test_presidio()))
    results.append(("Docling", test_docling()))
    results.append(("File Structure", test_file_structure()))
    results.append(("Input Files", test_input_files()))
    
    # Summary
    print("\n" + "=" * 60)
    print("📊 Test Summary")
    print("=" * 60)
    
    passed = 0
    failed = 0
    
    for test_name, (success, *details) in results:
        if success:
            print(f"✅ {test_name}: PASSED")
            passed += 1
        else:
            print(f"❌ {test_name}: FAILED")
            failed += 1
            if details:
                print(f"   Failed packages: {', '.join(details[0])}")
    
    print()
    print(f"Total: {passed} passed, {failed} failed")
    print()
    
    if failed == 0:
        print("🎉 All tests passed! Your setup is ready.")
        print("   Run 'python app.py' to start the application.")
        return 0
    else:
        print("⚠️  Some tests failed. Please review the errors above.")
        print("   Run the setup script again or install missing dependencies.")
        return 1


if __name__ == "__main__":
    sys.exit(main())

# Made with Bob
