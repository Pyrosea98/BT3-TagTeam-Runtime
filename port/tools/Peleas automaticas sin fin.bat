@echo off
title Peleas automaticas sin fin - cierra esta ventana para parar
cd /d "%~dp0"
python "%~dp0autobattle_watchdog.py"
pause
