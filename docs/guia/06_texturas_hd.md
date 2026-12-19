# Texturas HD y gráficos

El juego lee packs de texturas en el formato de PCSX2 (`<hash>-<hash>-<bits>.png` o `.dds`). Los packs hechos para
PCSX2 y para la versión americana del disco (**SLUS-21678**) funcionan sin convertir nada.

## Pack recomendado: "Tenkaichi 3 HD" de Angel06

- **Autores:** texturas originales de **Sal9im** (https://ko-fi.com/sal9im) y optimización de **Angel06oficial**
  (https://ko-fi.com/angel06oficial).
- **Página:** https://angel06a.github.io/BT4-HD/ → pestaña "Texture Pack" → **Tenkaichi 3 HD v1.00** (2,2 GB) o
  **Tenkaichi 3 Lite v1.00** (más ligero).
- El pack **no se incluye** en este repositorio ni en sus releases: es obra de sus autores. Cada uno lo descarga
  de su página.

### Instalación

1. Descarga el zip desde la página de arriba.
2. Con Python:

   ```
   python scripts/install_texture_pack.py dbz_bt3_HD_v1.00.zip "%LOCALAPPDATA%\Programs\BT3TagTeam-v05"
   ```

   Sin Python: abre el zip y copia la carpeta `SLUS-21678\replacements` dentro de la carpeta `textures`, junto al
   ejecutable del juego (subcarpetas incluidas: el juego mira todas).
3. Arranca el juego: F1 → Vídeo → "Paquete de texturas (N texturas)" debe estar marcado.

### Qué cubre

Los escenarios, los menús, los efectos y los personajes del disco original (18.680 texturas). Las texturas que el
Mega Roster cambió (personajes Beta 8, Multiverse, Super Expansión…) tienen otro hash y conservan su versión
original. Para cubrirlas, mira "Ampliar el pack" más abajo.

## Ajustes gráficos recomendados (F1 → Vídeo)

| Ajuste | Valor | Por qué |
|---|---|---|
| Resolución interna | 3x o 4x | Más nitidez que cualquier reescalado (de 1x a 8x). Con una gráfica moderna no baja el rendimiento. |
| Relación de aspecto | 16:9 | Pantalla completa sin bandas. |
| Filtrado 2D | Suave | Menús y HUD sin dientes de sierra a resoluciones altas. |

**DLSS y FSR no se aplican:** necesitan vectores de movimiento que un juego de PS2 no tiene. La resolución interna
alta es un sobremuestreo real y da mejor resultado.

**Rendimiento:** las texturas del pack se cargan la primera vez que aparecen. Puede haber un tirón breve la
primera vez que sale un escenario o un personaje; después van desde la caché.

## HD automático para los personajes que el pack no tiene

Los personajes añadidos (Beta 8, Multiverse, Super Expansión y cualquiera que se añada en el futuro) se pasan a HD
solos, con un reescalador por IA.

### Instalación (una vez)

```
python scripts/install_upscaler.py "%LOCALAPPDATA%\Programs\BT3TagTeam-v05"
```

El script descarga **Real-ESRGAN ncnn-vulkan**, de xinntao (licencia BSD-3, unos 45 MB), desde su GitHub oficial, y
deja en `upscaler\` solo lo necesario: el programa y el modelo de anime. Funciona con cualquier gráfica Vulkan
(NVIDIA, AMD, Intel).

### Cómo funciona

1. Al jugar, cada textura de luchador sin versión HD se guarda una vez en `textures_dump\pending`. Solo se guardan
   las de luchador, no las de menús ni efectos, y una textura ya guardada no se vuelve a escribir.
2. Al cerrar el juego, el reescalador arranca en segundo plano, sin ventana y con prioridad baja. Pasa esas texturas a
   4x y las deja en `textures\AutoHD`, con el mismo nombre y el mismo alfa. Tarda unos segundos por textura.
3. Al arrancar otra vez, esas texturas se cargan como parte del pack. Las ya reescaladas se borran de
   `textures_dump\work`.

Se activa y se desactiva en F1 → Vídeo → "HD automático para los luchadores que no están en el pack". Viene activado
y no hace nada si falta la carpeta `upscaler`.

**Rendimiento:** durante la pelea solo se escribe un PNG pequeño la primera vez que aparece cada textura. El
reescalado se hace con el juego ya cerrado, así que no compite por la gráfica.

**Calidad:** el modelo `realesrgan-x4plus-anime` está hecho para dibujos y cel-shading. El resultado es nítido y
limpio, aunque no tan detallado como un retoque a mano. Para retocar una textura a mano, sustituye su PNG en
`textures\AutoHD` conservando el nombre.

### Todo el roster de una vez, sin jugar

`scripts/roster_hd/make_roster_hd.sh` saca a HD todas las texturas del juego que el pack no tiene: los personajes
del Mega Roster, escenarios y efectos de los mods y cualquier personaje que se añada después. Se ejecuta en WSL o
Linux:

```
bash scripts/roster_hd/make_roster_hd.sh "/mnt/c/Users/<usuario>/AppData/Local/Programs/BT3TagTeam-v05"
```

1. `texscan` lee los archivos de textura de `data/gamedata`. Pasa cada textura por la emulación del GS del propio
   port, igual que hace el juego, y calcula el nombre PCSX2 que buscará el cargador. Los nombres calculados coinciden
   exactamente con los del pack de Angel06 en las texturas originales.
2. Se descartan las texturas que el pack ya tiene. El juego da a la paleta de cada luchador un alfa propio en cada
   fotograma, así que también se prueban los 256 valores posibles de ese alfa. Las demás se guardan en
   `textures_dump/roster` con un nombre normalizado: alfa de la paleta a 0 y TCC a 1. El cargador busca ese nombre
   cuando no encuentra el exacto, así que la misma textura sirve sea cual sea el alfa del luchador.
3. Real-ESRGAN las reescala a 4x en `textures/RosterHD`.

Con el pack de Angel06 instalado salen unas 20.000 texturas. Con una RTX 3060 se reescalan en unos 30 o 40
minutos. Al añadir un personaje nuevo basta con volver a ejecutarlo: lo que ya está hecho se rehace igual y lo
nuevo se añade.

### Actualizador automático en la carpeta del juego

`scripts/install_upscaler.py` también copia el actualizador:
- `upscaler\actualizar_hd.ps1`
- `upscaler\texscan.exe`, que sale de `bash scripts/roster_hd/build.sh` con mingw
- `Actualizar texturas HD.bat`, junto al juego

Al cerrar, el juego lanza el actualizador sin ventana y con prioridad baja. Solo trabaja si hay algo que hacer:

1. Reescala a 4x, en `textures\AutoHD`, las texturas de luchador guardadas al jugar.
2. Revisa qué archivos de `data\gamedata` son nuevos o han cambiado desde la última vez, comparando el tamaño y la
   fecha que guarda en `textures_dump\roster_stamp.txt`. Sus texturas sin HD se reescalan en `textures\RosterHD`.

Un personaje añadido desde aquí o desde Antigravity sale en HD en el arranque siguiente, sin jugarlo antes. Si no
hay nada nuevo, la revisión tarda unos 20 segundos.

- **Registro:** `textures_dump\hd_update.log`.
- **A mano:** el `.bat` hace lo mismo y muestra el progreso.
- **Instalación hecha a mano:** si ya existe `textures\RosterHD`, conviene ejecutar una vez
  `powershell -ExecutionPolicy Bypass -File upscaler\actualizar_hd.ps1 -Init`. Así marca como hechos los archivos
  actuales y no los revisa todos en el primer cierre.

### Volcado manual (todas las texturas)

F1 → Vídeo → "Volcar las texturas que le faltan al pack" guarda todas las texturas sin reemplazo (menús, efectos y
escenarios incluidos) en `textures_dump\pending`. Si el HD automático está activo, también se reescalan al cerrar.
Desactívalo al terminar.
