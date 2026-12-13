# Detalles técnicos de AimSense

AimSense corre al 100% en tu PC con Python, Pygame-CE y NumPy. No se conecta a internet ni usa modelos en la nube.

## 1. Cómo calcula la sensibilidad (`cm/360` y `eDPI`)

La distancia física que mueves el mouse en el mousepad para dar una vuelta de 360° se calcula así:

```text
cm/360 = (360 / (sensibilidad * yaw)) / DPI * 2.54
```

Valores de `yaw` (grados por cuenta de mouse a sensibilidad `1.0`) usados por cada juego en modo cadera:

| Juego | Yaw | FOV horizontal base (16:9) |
|---|---:|---:|
| Valorant | `0.07` | `103°` |
| CS2 / CS:GO | `0.022` | `106.26°` |
| Fortnite (%) | `0.005555` | `80°` |
| Apex Legends | `0.022` | `106°` |
| Overwatch 2 | `0.0066` | `103°` |
| Rainbow Six Siege | `0.00572957795` | `90°` |

Notas y límites reales de la conversión:
- **Solo iguala giro de cadera (`cm/360`):** no convierte miras ADS/Scope entre juegos ni ajusta por distancia visual en pantalla.
- En Rainbow Six Siege asume el multiplicador por defecto (`0.02`).
- **`eDPI` (`sensibilidad × DPI`):** solo sirve para comparar dentro del mismo juego. Dos juegos con el mismo `cm/360` tienen `eDPI` distintos.

## 2. Cómo busca tu sensibilidad óptima

El calibrador ([`aimsense/optimizer.py`](../aimsense/optimizer.py)) no usa magia ni redes neuronales; usa matemática clásica en tres pasos:

1. **Primeras 3 rondas:** mide tu sensibilidad base y prueba dos extremos (una más lenta y otra más rápida) según si te pasaste (`overshoot`) o te quedaste corto (`undershoot`).
2. **Modelo estadístico (Gaussian Process 1D):** ajusta una curva suave sobre `log(cm/360) -> puntuación` con kernel RBF e incertidumbre. Con la función **Expected Improvement** elige qué sensibilidad conviene probar en la siguiente ronda.
3. **Última ronda y resultado:** verifica el pico predicho, combina ese pico con tu mejor ronda medida (72% modelo + 28% mejor marca, con un ajuste fino de hasta ±3% según tu tendencia a pasarte o quedarte corto) y estima un porcentaje de confianza según cuánto bajó la incertidumbre.

En Fortnite ajusta aparte:
- **`Eje Y`:** solo sugiere bajarlo o subirlo si detecta exceso vertical consistente respecto al error horizontal.
- **`Objetivo (ADS)` y `Mira (Scope)`:** ajusta sus porcentajes según cuánto te pasas o te quedas corto en ejercicios de seguimiento y mira lejana.

## 3. Qué mide la telemetría de cada ronda

En [`aimsense/telemetry.py`](../aimsense/telemetry.py), cada ronda lee el movimiento relativo del mouse (`pygame.mouse.get_rel()`) frame a frame:

- **Overshoot / Undershoot:** si el trazo cruza de largo el centro del blanco antes de frenar, cuenta overshoot; si disparas antes de llegar o frenas corto tras el flick inicial, cuenta undershoot.
- **Eficiencia de trazo:** relación entre la distancia angular en línea recta hasta el objetivo y el recorrido real del cursor (`100%` sería línea recta perfecta).
- **Jitter:** cantidad de cambios bruscos de dirección cuando ya estás encima del blanco.
- **TTK y reacción:** tiempo desde que aparece el objetivo hasta el primer movimiento claro (reacción) y hasta eliminarlo (TTK).
- **Score (`0–100`):** pondera precisión, TTK, eficiencia/estabilidad y ritmo; resta puntos si intentas spamear clics durante el cooldown del arma o la recarga.

## 4. Archivos guardados

- **Perfil, mira e historial:** `%LOCALAPPDATA%\AimSenseLab\profile.json` (máximo 200 sesiones y 50 calibraciones recientes). Si vienes de una versión vieja que guardaba en `./data/profile.json`, lo migra la primera vez que abre.
- **Reportes `.TXT` e historial `.CSV`:** se guardan en tu carpeta `Descargas` (o en `reportes/` dentro de la carpeta de datos si no existe `Descargas`).
