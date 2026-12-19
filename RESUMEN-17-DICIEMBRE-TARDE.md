# Mega Roster Tag Team: resumen del 17 de diciembre de 2026 (tarde)

Rama `feature/mega-roster-b8-b25`, rondas 30g a 38. Sigue a `RESUMEN-16-17-DICIEMBRE.md`, que llega hasta la 30f.
Este documento resume para el autor y para quien lo lea qué se cambió, por qué y cómo comprobarlo. El detalle
técnico de cada ronda está en `NOTAS-RONDA29.md`.

Todo es solo fuera de línea: en el juego en línea y en las repeticiones las mecánicas nuevas no actúan
(`Port_NetActive` / `BattleReplay_IsActive`). Los recursos sacados de las ISO no van en este repositorio (están en
uno privado).

## Trunks (U.12): SSJ y Ultra SSJ (30g, 30h, 30i, 37)

- **30g a 30i:** domina las dos formas (cambio sin coste de ki, desgaste ligero) y las alterna como en el cómic:
  Ultra SSJ para el intercambio cuerpo a cuerpo, SSJ para la espada y la velocidad. El cambio empieza en el momento,
  con medio segundo de superarmadura. Los modelos Ultra SSJ de los trajes 3 y 4 estaban cruzados; usa la voz de
  Trunks.
- **37:** los logs mostraban 20, 9 y 41 cambios de forma por pelea. Dos sistemas tiraban de él: el estilo lo bajaba
  a SSJ y el sistema normal de transformación lo volvía a subir (el Ultra SSJ tiene más poder). Ahora, desde base
  sube con el sistema normal; en SSJ o Ultra SSJ decide solo su estilo. Ultra SSJ dura al menos 8 s y SSJ 5 s, vuelve
  a SSJ solo con el rival lejos y sin intercambio, como mucho 4 cambios por minuto, y nunca con un cambio en curso.
  En la primera pelea medida tras el cambio: 7 cambios.

## Transformación rápida (31, 31b, 31c, 31d)

- Ajuste nuevo en Reglas de combate (apagada / automática / siempre): el luchador cambia de forma sin corte de cámara
  ni congelar la pelea, con aura y grito. En automático se usa para bajadas, Kaioken, potenciaciones, SSJ/SSJ2 de
  veteranos y repeticiones.
- **31c:** arreglo de una congelación (pose en T): no se reencola ni se reinicia la CPU mientras corre un cambio
  rápido, una sola petición de modelo por cambio, y las peticiones huérfanas se retiran.
- **31d:** el cuidado del aguante de la CPU ya no se salta niveles hasta una forma más débil que el rival.

## Kaioken (32 y 38)

- **32:** dentro de las formas Kaioken el luchador sube y baja de multiplicador según lo necesite, como el Estado
  Kaioken. Cada paso escala poder, daño y desgaste de la forma.
- **38:** el Estado Kaioken (pasivo) cubre los niveles bajos y las formas los peligrosos, que se renombran
  "al Límite":
  - Estado: Goku Inicio traje 1 x2-x3, Goku Medio y Goku Medio Películas x2-x10, Goku Fin traje 6 x2-x10,
    Goku (U.18) x2-x10, Krilin / Tien / Chaoz What If (traje 4) y Yamcha What If (traje 3) x2-x5.
  - Formas: Kaioken x3 pasa a "Kaioken al Límite" (x4). Las Kaioken x20 (Goku Medio, Goku Fin, Goku U.18, Krilin y
    Tien U.9) van a x20 / x30; x30 solo por debajo del 35 % de vida y quema un 0,75 % de vida por segundo (nunca por
    debajo del 15 %). Las Kaioken x10 What If quedan en x10. Salir de cualquier forma Kaioken bloquea el estado 10 s.
  - Universo 9: Tien Kaioken x20 solo en el traje 6 (el estado sigue en todos), Krilin igual, Yamcha Potencia
    Máxima solo en el traje 5.
- **Goku (Medio Películas Z):** la ronda 32 quitó por error la casilla 408, la que tiene Kaioken x20 y SSJ Falso; la
  38 la devuelve y deja fuera la casilla 20 de Beta 8 para que no haya dos.

## Combates automáticos CPU contra CPU (33, 33b, 34, 34b)

- Ajustes `auto_battles` y `auto_battles_count` (0 = sin fin) en Reglas de combate. Usan la selección real de Combate
  por equipos: 1 contra 1 (50 %), equipos de 1 a 3 (25 %) o todos contra todos de 3 a 4 (25 %), con luchadores,
  trajes, formas, escenario y música al azar. Sin menú de resultados, la pantalla de carga se pasa sola, y una pelea
  atascada se corta a los 15 minutos. Cada resultado se apunta en `bt3_autobattle.log`.
- **34:** el 80 % de los sorteos son igualados (poder parecido). Un crash en un combate automático venía de una
  entrada de modelo que apuntaba fuera de su archivo (`Res_RelocateOffsets` desde `BtlObj_BindTables`); ahora esas
  entradas se descartan y se avisa una vez por archivo (`BObjFile_GetEntry`). En las peleas siguientes saltó varias
  veces sin cerrar el juego.
- **34b:** la proporción de poder del sorteo usaba `double` sobre `long long`, lo que enlaza `__floatdidf`, que el
  port no tiene (el stub cierra el juego). Ahora es aritmética entera.
- **Informe de pelea:** el daño recibido ya no cuenta los cambios de forma, cuenta el golpe final y dice la vida
  que queda (34). No mezcla luchadores de peleas anteriores (35). Una pelea cortada a mitad sale como
  "left half way" con la última vida vista (37).

## Shantsa (U.4): ilusiones al estilo de Raichi (35, 36, 37)

- **35:** Shantsa usa el sistema de fantasmas de Raichi: crea ilusiones sólidas de guerreros, primero los de los
  universos borrados (9, 10, 2 y 6). La CPU pelea escondida detrás de ellas, como XXI.
- **36:** a la escala de Raichi. Se ve (y pega) como 90 unidades; su defensa y su vida dependen del traje, nunca por
  encima de 100MM:

  | Traje | Defensa | Vida | Ilusiones hasta | A la vez | Vida de la ilusión |
  |---|---|---|---|---|---|
  | 1 | 10MM | 350.000 | nivel 3 | 3 | 55 % |
  | 2 | 25MM | 400.000 | nivel 4 | 4 | 60 % |
  | 3 | 50MM | 450.000 | nivel 4 | 4 | 65 % |
  | 4 | 75MM | 500.000 | nivel 4 | 5 | 70 % |
  | 5 | 100MM | 550.000 | nivel 5 | 5 | 75 % |
  | 6 | 100MM | 600.000 | nivel 6 | 6 | 80 % |

  El nivel se ve en la etiqueta del traje en la selección. Las ilusiones pueden ser de casi todo el roster (primero
  los universos borrados y la época del rival), nunca ángeles, Zeno y su guardaespaldas, el Gran Sacerdote,
  no combatientes, gigantes, Raichi, XXI ni nadie que ya esté en la pelea. Mecánicas propias: concentración (un
  golpe del 8 % de su vida en un segundo desvanece una ilusión; mientras le golpean no crea nuevas) y distancia (con
  los rivales lejos las ilusiones se recuperan; con un rival encima se desgastan).
- **37:** abre y mantiene tantas ilusiones como permita su traje (limitado por el sitio y los fps) y el log apunta
  cada golpe del 8 %.

## Gomah (37)

En los logs, Super Gomah (Ojo Dominado) llegaba a +3.300 % de poder adaptándose, pero Goku subía de forma hasta
550 billones y lo dejaba atrás. Ahora su adaptación persigue el poder del atacante como la absorción de Moro:

- **Ojo Dominado:** cada golpe recibido acorta un 6 % la diferencia (12 % si es fuerte), hasta 1,2 veces el rival;
  ese poder también lo protege. Gana un 1 % de vida máxima por golpe (hasta el doble), la misma técnica le hace un
  15 % menos cada vez que vuelve a entrar (hasta un 60 %) y su guardia de adaptación llega al 50 %.
- **Resto de trajes:** lo mismo más suave (3 % por golpe, hasta el 80 % del rival, sin subida de vida).
- Logs: `GOMAH-CHASE` y `GOMAH-HABIT` en `bt3_battle_events.log`.

## Cómo comprobarlo

Compilación y tests: `build_test.sh` en WSL termina con `BUILD_OK`, sin stubs `__*` nuevos. Cada ronda se instaló
con `PASS --check-package`. En partida: `KAIOKEN-STEP` / `KAIOKEN-FORM-STEP` (Kaioken), `GOMAH-CHASE` /
`GOMAH-HABIT` (Gomah) en `bt3_battle_events.log`; `cpu style: ... Trunks`, `shantsa:` y `cpu report` en
`data/game.log`; los combates automáticos en `bt3_autobattle.log`.

Sin probar todavía en partida: los cambios de Gomah y Shantsa de la ronda 37 y toda la ronda 38.

---

## English summary (December 17, 2026, afternoon)

Branch `feature/mega-roster-b8-b25`, rounds 30g to 38 (follows `RESUMEN-16-17-DICIEMBRE.md`); details in
`NOTAS-RONDA29.md`. Offline only (online and replays keep the stock game). ISO-derived assets are not here.

- **Trunks (U.12):** masters SSJ and Ultra SSJ and switches like the comic. Round 37 stops the form flicker (20-41
  changes a fight): the ordinary transform system climbs only from base, his style alone decides in SSJ / Ultra SSJ,
  with minimum holds (8 s / 5 s) and at most 4 switches a minute.
- **Quick transformation (31):** in-fight form change with no camera cut or freeze (off / automatic / always), plus
  a T-pose freeze fix (31c).
- **Kaioken:** stepped multipliers inside Kaioken forms (32). Round 38: the passive Kaioken State holds the low steps
  (several Gokus and the What If fighters), the forms hold the dangerous ones and are renamed "al Límite" (x4; x20 /
  x30, x30 only under 35% health and burning health). Goku (Medio Peliculas Z) 408 is back on the grid; U.9 Tien's
  Kaioken x20 form is Traje 6 only, Yamcha's Max Power Traje 5 only.
- **CPU vs CPU auto battles (33-34b):** random 1v1 / teams / free-for-all through the real Team Battle select, 80%
  power-matched draws, a results log and a stuck guard. Crash fix: model entries pointing past their file are
  dropped (`BObjFile_GetEntry`). A `double` on `long long` (missing `__floatdidf`) replaced by integer math. The
  fight report is fixed and also covers fights left half way.
- **Shantsa (U.4):** Raichi's ghost mechanic as an illusionist: reads as 90, six versions up to 100MM real defence,
  illusions of almost the whole roster with narrative exceptions, concentration and distance rules, level shown on
  the select screen.
- **Gomah:** his adaptation now chases the attacker's power like Moro's absorption; the Mastered Eye outfit also
  gains health per hit and gets used to repeated techniques.

Not yet tested in a fight: Gomah and Shantsa's round 37 changes and all of round 38.
