"""Round 51: auto battle watchdog ("Peleas automaticas sin fin.bat", next to Play.exe).

While the CPU vs CPU auto battles are on (Settings > Battle rules), it keeps the game running: when the game closes or
crashes it is started again with BT3_AUTOBATTLE_RESUME=1, which leaves out the logos, the credits and the opening movie
(port/src/headless.c), and the game goes straight to the next random fight. A game that stops writing its logs for
HANG_MINUTES is taken as hung: it is closed (only a copy this watchdog started) and started again.

It stops when:
  - its window is closed (the game it started keeps running),
  - the auto battles are switched off, or a series with a number of fights ends (the game switches them off),
  - the game closes MAX_QUICK_EXITS times in a row less than QUICK_EXIT_SECONDS after it started (something is broken).
What happens is written to bt3_autobattle_watchdog.log next to the game.
"""
from pathlib import Path
import datetime
import subprocess
import sys
import time

APP = Path(__file__).resolve().parent
EXE = APP / 'Tenkaichi3Decomp.exe'
HANG_MINUTES = 8
QUICK_EXIT_SECONDS = 90
MAX_QUICK_EXITS = 4
RELAUNCH_PAUSE = 5


def log(text):
    line = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S') + '  ' + text
    print(line, flush=True)
    try:
        with (APP / 'bt3_autobattle_watchdog.log').open('a', encoding='utf-8') as f:
            f.write(line + '\n')
    except OSError:
        pass


def load_launcher():
    sys.path.insert(0, str(APP))
    import app  # the release launcher: same data folder and environment as Play.exe
    return app


def setting(data, name, default=0):
    try:
        for raw in (data / 'bt3_settings.txt').read_text(encoding='utf-8', errors='replace').splitlines():
            key, sep, value = raw.partition('=')
            if sep and key.strip() == name:
                return int(value.strip() or default)
    except (OSError, ValueError):
        pass
    return default


def game_running():
    out = subprocess.run(['tasklist', '/FI', 'IMAGENAME eq ' + EXE.name, '/NH'], capture_output=True, text=True,
                         creationflags=getattr(subprocess, 'CREATE_NO_WINDOW', 0)).stdout
    return EXE.name.lower() in out.lower()


def last_activity(data):
    times = []
    for p in (data / 'game.log', APP / 'bt3_battle_events.log', APP / 'bt3_autobattle.log'):
        try:
            times.append(p.stat().st_mtime)
        except OSError:
            pass
    return max(times) if times else time.time()


def main():
    app = load_launcher()
    data = app.DATA
    log('Vigilante de peleas automaticas en marcha (cierra esta ventana para pararlo).')
    if game_running():
        log('El juego ya esta abierto: espero a que se cierre antes de vigilarlo yo.')
        while game_running():
            time.sleep(5)
    quick = 0
    runs = 0
    while True:
        if not setting(data, 'auto_battles'):
            log('Las peleas automaticas estan apagadas (Ajustes > Reglas de combate): el vigilante se para.')
            return 0
        env = app.game_environment()
        env['BT3_AUTOBATTLE_RESUME'] = '1'
        env['BT3_AB_WATCHDOG'] = '1'  # round 115: the game does not relaunch itself, this watchdog does
        runs += 1
        log(f'Abriendo el juego (vez {runs}), directo a la siguiente pelea.')
        started = time.time()
        with (data / 'game.log').open('ab') as out:
            proc = subprocess.Popen([str(EXE)], cwd=str(APP), env=env, stdout=out, stderr=out)
        hung = False
        while proc.poll() is None:
            time.sleep(10)
            idle = time.time() - max(last_activity(data), started)
            if idle >= HANG_MINUTES * 60:
                log(f'El juego lleva {HANG_MINUTES} minutos sin escribir nada: colgado, lo cierro.')
                proc.kill()
                proc.wait()
                hung = True
        lasted = time.time() - started
        code = proc.returncode
        if not hung:
            log(f'El juego se ha cerrado (codigo {code}) tras {int(lasted // 60)} min {int(lasted % 60)} s.')
        quick = quick + 1 if lasted < QUICK_EXIT_SECONDS else 0
        if quick >= MAX_QUICK_EXITS:
            log(f'Se ha cerrado {quick} veces seguidas nada mas abrir: algo falla, el vigilante se para '
                '(mira bt3_crash.txt y data\\game.log).')
            return 1
        time.sleep(RELAUNCH_PAUSE)


if __name__ == '__main__':
    try:
        raise SystemExit(main())
    except KeyboardInterrupt:
        log('Vigilante parado.')
