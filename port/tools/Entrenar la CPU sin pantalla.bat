@echo off
title Entrenar la CPU sin pantalla - cierra esta ventana para parar
cd /d "%~dp0"
python "%~dp0entrenar.py" %*
pause
