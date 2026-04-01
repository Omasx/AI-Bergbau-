#!/bin/bash

# Termux Environment Setup Script
# Idempotent: can be run multiple times safely.

set -e

echo "Updating and upgrading packages..."
pkg update && pkg upgrade -y

echo "Installing Python, git, and essential build tools..."
pkg install python git cmake -y

# Create project directory
PROJECT_DIR="nexus-core"
if [ ! -d "$PROJECT_DIR" ]; then
    echo "Creating project directory: $PROJECT_DIR"
    mkdir -p "$PROJECT_DIR"
fi

cd "$PROJECT_DIR"

# Set up Python virtual environment
VENV_DIR="venv"
if [ ! -d "$VENV_DIR" ]; then
    echo "Setting up Python virtual environment..."
    python -m venv "$VENV_DIR"
fi

# Activate virtual environment
source "$VENV_DIR/bin/activate"

echo "Installing Python packages..."
# sqlite3 is part of the Python standard library, no need to pip install it.
pip install --upgrade pip
pip install fastapi "uvicorn[standard]" playwright apscheduler requests python-dotenv

echo "Installing Playwright Chromium browser..."
playwright install chromium

echo "-----------------------------------------------"
echo "Setup complete!"
echo "Project directory: $(pwd)"
echo "Python version: $(python --version)"
echo "Playwright version: $(playwright --version)"
echo "To activate the virtual environment, run: source $PROJECT_DIR/$VENV_DIR/bin/activate"
echo "-----------------------------------------------"
