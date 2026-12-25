#!/bin/bash

echo "♔ Chess Move Explainer Assistant - Setup Script ♔"
echo "=================================================="

# Install the pinned dependencies into a project venv (.venv), never into the system Python.
# The pins need Python 3.10+ (python-dotenv 1.2.4). With uv, uv provides that Python itself.
echo ""
echo "📦 Installing Python dependencies into .venv ..."
if command -v uv &> /dev/null; then
    uv venv --python 3.12 .venv && uv pip install --python .venv/bin/python -r requirements.txt
elif command -v python3 &> /dev/null && python3 -c 'import sys; sys.exit(sys.version_info < (3, 10))'; then
    echo "✅ Python found: $(python3 --version)"
    python3 -m venv .venv && .venv/bin/python -m pip install -r requirements.txt
else
    echo "❌ Python 3.10+ (or uv) is needed. Install uv (brew install uv) or a newer Python first."
    exit 1
fi

if [ $? -eq 0 ]; then
    echo "✅ Dependencies installed successfully"
else
    echo "❌ Failed to install dependencies"
    exit 1
fi

# Check if Stockfish is installed
echo ""
echo "🔍 Checking for Stockfish..."
if command -v stockfish &> /dev/null; then
    STOCKFISH_PATH=$(which stockfish)
    echo "✅ Stockfish found at: $STOCKFISH_PATH"
    
    # Update .env file with correct Stockfish path
    sed -i.bak "s|STOCKFISH_PATH=.*|STOCKFISH_PATH=$STOCKFISH_PATH|" .env
    echo "✅ Updated .env with Stockfish path"
else
    echo "⚠️  Stockfish not found in PATH"
    echo "   Please install Stockfish:"
    echo "   - macOS: brew install stockfish"
    echo "   - Linux: sudo apt-get install stockfish"
    echo "   - Windows: Download from https://stockfishchess.org/download/"
    echo ""
    echo "   Then update STOCKFISH_PATH in .env file"
fi

echo ""
echo "🔧 Configuration:"
echo "1. Edit .env file and set your OpenAI API key:"
echo "   OPENAI_API_KEY=your_actual_api_key_here"
echo ""
echo "2. Test your setup:"
echo "   .venv/bin/python test_setup.py"
echo ""
echo "3. Run the application:"
echo "   .venv/bin/python main.py"
echo ""
echo "4. Or use CLI version:"
echo "   .venv/bin/python cli.py \"<fen>\" \"<move>\""
echo ""
echo "🎉 Setup complete! Check the README.md for detailed instructions." 