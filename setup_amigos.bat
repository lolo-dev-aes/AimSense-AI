@echo off
cd /d "%~dp0"
echo === AimSense - Instalador rapido (app solo para mancos) ===
echo Creando entorno virtual e instalando dependencias...
python -m venv .venv
if errorlevel 1 (
    echo [ERROR] No tienes Python 3.10+ instalado o no quedo en el PATH.
    echo Descargalo en https://www.python.org/downloads/ y marca "Add python.exe to PATH".
    pause
    exit /b 1
)
".venv\Scripts\python.exe" -m pip install --upgrade pip
".venv\Scripts\python.exe" -m pip install -r requirements.txt
echo.
echo Listo. Abre run_aimsense.bat para empezar.
pause
