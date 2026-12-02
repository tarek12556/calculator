@echo off
REM Double-click this file on Windows to build AgeCalculator.exe
python --version >nul 2>&1
if errorlevel 1 (
    echo Python is not installed. Download it from https://www.python.org/downloads/
    echo and tick "Add python.exe to PATH" during setup, then run this file again.
    pause
    exit /b 1
)
python -m pip install -r requirements.txt
python -m PyInstaller --noconsole --onefile --name AgeCalculator main.py
if errorlevel 1 (
    echo Build failed.
    pause
    exit /b 1
)
echo.
echo Done! Your program is here: dist\AgeCalculator.exe
pause
