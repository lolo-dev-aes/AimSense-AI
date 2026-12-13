@echo off
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
    echo [ERROR] Falta .venv. Ejecuta primero setup_amigos.bat.
    pause
    exit /b 1
)
".venv\Scripts\python.exe" main.py
