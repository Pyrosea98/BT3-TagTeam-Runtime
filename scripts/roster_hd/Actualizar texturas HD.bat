@echo off
rem Pasa a HD (4x) las texturas nuevas: personajes o archivos del juego anadidos o cambiados,
rem y las texturas guardadas al jugar. El juego lo hace solo al cerrarse; esto es para lanzarlo a mano.
echo Actualizando texturas HD... (puede tardar; el registro queda en textures_dump\hd_update.log)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0upscaler\actualizar_hd.ps1"
echo Hecho.
pause
