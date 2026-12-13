# AimSense Lab

Herramienta local y gratuita para calibrar sensibilidad con **Optimización Bayesiana (Gaussian Process)** y entrenar puntería 3D en **Fortnite**, **Valorant**, **CS2**, **Apex Legends**, **Overwatch 2** y **Rainbow Six Siege**.

## Qué trae

- **Calibración Progresiva (5 etapas) y Rápida:** ajusta tu `cm/360` por etapas (tracking, semi-auto, bloom, recoil y combate completo) con reporte descargable en `.TXT`.
- **Fortnite nativo:** carga directa de los 4 valores reales (`Eje X`, `Eje Y`, `Objetivo` y `Mira`) + `DPI`.
- **Entrenamiento 3D + Warmup Diario (3m):** 8 escenarios, 3 dificultades, 6 armas con recarga (`R`) y límite anti-spam, además de reglas separadas de recoil y bloom.
- **Conversor universal:** conversión física exacta por `cm/360` y `eDPI`.
- **Analíticas multi-día:** comparativa de sesiones, balance overshoot/undershoot, audio táctico opcional y exportación a `.CSV`.
- **Pantalla y mira:** crosshair configurable, modo ventana / pantalla completa (`F11`) y soporte para `1280×720`, `1366×768`, `1600×900`, `1920×1080` y `2560×1440`.

## Descarga rápida (`.exe`)

1. Entra a **Releases** (a la derecha en GitHub) y descarga **`AimSense-AI.exe`**.
2. Ejecútalo directo (si sale Windows SmartScreen: **Más información → Ejecutar de todas formas**).
3. Tu perfil e historial se guardan en `%LOCALAPPDATA%\AimSenseLab\profile.json`.

## Desde código fuente

Requiere **Python 3.10+**:

1. Ejecuta `setup_amigos.bat` para instalar el entorno `.venv`.
2. Inicia con `run_aimsense.bat` o desde PowerShell:

```powershell
.\.venv\Scripts\python.exe main.py
```

Tests:

```powershell
.\.venv\Scripts\pytest.exe
```
