# Termux Setup Script

This script sets up a Python development environment in Termux, including essential build tools and Python packages like FastAPI and Playwright.

## How to use:

1.  Make the script executable:
    ```bash
    chmod +x setup.sh
    ```
2.  Run the script:
    ```bash
    ./setup.sh
    ```
3.  Activate the virtual environment:
    ```bash
    source nexus-core/venv/bin/activate
    ```

## Features:
- Updates and upgrades Termux packages.
- Installs Python, Git, and CMake.
- Creates a project directory `nexus-core/`.
- Sets up a Python virtual environment.
- Installs Python packages: `fastapi`, `uvicorn[standard]`, `playwright`, `apscheduler`, `requests`, `python-dotenv`.
- Installs Playwright's Chromium browser.
- Idempotent: safe to run multiple times.
