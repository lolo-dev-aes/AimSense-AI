# AimSense

Entrenador de puntería y buscador de sensibilidad. App solo para mancos: gratis y sin suscripciones.

## Descarga rápida

1. Ve a **Releases** (a la derecha en GitHub) y baja **`AimSense-AI.exe`**.
2. Ábrelo directo (si Windows te frena con SmartScreen, pulsa **Más información → Ejecutar de todas formas**).
3. Tu perfil, mira e historial se guardan en `%LOCALAPPDATA%\AimSenseLab\profile.json`.

<!-- ESPACIO PARA CAPTURAS / GIF
Reemplaza este bloque cuando subas capturas o un GIF:
![AimSense en acción](docs/captura.png)
-->

## Qué hace

- **Calibración en 5 etapas (o rápida):** ajusta tus `cm/360` desde seguimiento sin disparar hasta tiros con retroceso y dispersión. Si juegas Fortnite, cargas tus 4 sensibilidades reales (`X`, `Y`, `Objetivo` y `Mira`) + `DPI`.
- **Galería 3D + Warmup de 3 minutos:** 8 ejercicios, 3 dificultades, 6 armas con recarga (`R`) y freno anti-spam para que no hagas trampa manteniendo el clic.
- **Pasa tu sensi de un juego a otro:** calcula los mismos `cm/360` de cadera entre Fortnite, Valorant, CS2, Apex Legends, Overwatch 2 y Rainbow Six Siege.
- **Historial y reportes:** guarda tus rondas, exporta calibraciones a `.TXT` y sesiones a `.CSV` para abrir en Excel.
- **Personalización:** editor de mira, sonidos opcionales y resoluciones de `1280×720` a `2560×1440` o pantalla completa (`F11`).

¿Quieres ver las fórmulas y qué mide exactamente por detrás? Léete [docs/detalles-tecnicos.md](docs/detalles-tecnicos.md).

## Si prefieres correrlo desde Python

Necesitas **Python 3.10+**:

1. Ejecuta `setup_amigos.bat` para crear `.venv` e instalar dependencias.
2. Abre `run_aimsense.bat` o lanza desde PowerShell:

```powershell
.\.venv\Scripts\python.exe main.py
```

Para pasar los tests:

```powershell
.\.venv\Scripts\pytest.exe
```
