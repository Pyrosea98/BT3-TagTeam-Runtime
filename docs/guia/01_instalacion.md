# 01 · Instalación

## Jugadores
1. Instala el juego base con el instalador oficial de BT3 Tag Team (v0.5 alpha esencia o la Nightly 2026-12-11) y aplica la actualización que ofrezca el launcher.
2. Copia el **paquete de assets Mega Roster** (`BT3-Assets-MegaRoster`). No se publica en el repositorio: contiene modelos sacados de las ISO de los mods de la comunidad y se reparte aparte.
3. Desde la carpeta del paquete:
   ```
   python tools/install_assets.py --check            # solo comprueba
   python tools/install_assets.py --parts mod,beta25 # instala (hace copia en data\assets-backup-<fecha>)
   ```
4. Instala el ejecutable de la rama (sección siguiente, o el que distribuya el autor) y arranca con `Play.exe`.

Sin el paquete de assets el juego arranca igual, pero los personajes añadidos usan el modelo stock o el de un donante, y las raíces de Super Expansion no se pueden elegir sin la DLC de la Beta 2.5.

## Compilar desde el código
Requisitos: WSL Ubuntu 22.04 con el entorno de `setup_wsl_env.sh`.
```
wsl -d Ubuntu-22.04 bash /mnt/c/BT3-Native/build_test.sh
```
Debe terminar en `BUILD_OK` con `0 error lines` y todos los tests en `PASS`. El ejecutable queda en `port/build/release-win/Tenkaichi3Decomp.exe`. `deploy_piece.py <etiqueta>` lo copia a la instalación (haciendo copia previa) y valida con `--check-package`.

## Ajustes
Todo lo nuevo se controla desde el menú de opciones (pestaña CPU / Mod) y se guarda en `data/bt3_settings.txt`. Los más usados:

| Ajuste | Por defecto | Qué hace |
|---|---|---|
| `form_exhaustion_enabled` | 1 | Desgaste de formas (estamina de transformación) |
| `goku_vegeta_form_limits` | 1 | Topes de forma por traje (Goku, Vegeta, Gohan, Broly…) |
| `cpu_very_hard_mode` | 0 | 0 menú · 1 rivales al máximo · 2 todas las CPU al máximo |
| `cpu_tactics_preset` | 1 | 0 suave · 1 normal · 2 agresivo |
| `cpu_transform_windows` | 1 | La CPU se transforma en momentos seguros |
| `gomah_adaptation` | 1 | Adaptación al daño de Gomah / Super Gomah |
| `tapion_hildegarn_seal` | 1 | Sello inestable y cuerpo fantasma de Tapion (U.3) |
| `clash_watchdog` | 1 | Destraba choques congelados |
