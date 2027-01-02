# Mega Roster Tag Team: resumen del 16 y 17 de diciembre de 2026

Rama `feature/mega-roster-b8-b25`, rondas 27av a 30f. Este documento resume para el autor y para quien lo lea
qué se cambió, por qué y cómo comprobarlo. El detalle técnico de cada ronda está en `NOTAS-RONDA29.md`.

Todo es solo fuera de línea: en el juego en línea y en las repeticiones las mecánicas nuevas no actúan
(`Port_NetActive` / `BattleReplay_IsActive`), y casi todas se apagan con el ajuste `r26_mechanics`.
Los recursos sacados de las ISO no van en este repositorio (están en uno privado).

## 16 de diciembre

- **27av:** poder de Freezer (Super), trajes de Pumbukin y Tottepo, la CPU guarda el MAX POWER para meter la
  ultimate cuando hay hueco, y un repaso de cuellos de botella de la GPU.
- **28, 28b, 28c (cerebro de la CPU):** perfiles por personaje del roster, elección de objetivos, modo acorralado,
  usa todo su arsenal y alterna los dos Blast 1 y los dos Blast 2. La 28c corrige lo medido en los logs: ki bajo
  presión, ki del MAX POWER, entrada al cuerpo a cuerpo, alcance de los combos e informe por pelea.
- **29 y 29b:** asedio, modo tanque, esquiva por diferencia de poder, empujón de la armadura y transformaciones más
  rápidas. La 29b hace que cada forma baje de nivel según su propio desgaste, extiende el agotamiento a los 16
  luchadores e informa del rendimiento por pelea. Arreglo de la 29b: la subida de texturas HD volvía a decodificar
  cada fotograma (pantalla negra a 1 fps); ahora está apagada por defecto.

## 17 de diciembre

- **29c a 29e:** nada de retroceder una transformación mientras otro se transforma, Mr. Satán SSJ 200B, Freezer (U.8)
  rehecho (Traje 1 hasta la 5a forma, Traje 2 hasta la Majin 5a forma) y un crash arreglado: los modelos de efecto
  cuya malla se sale de la memoria legible se rechazan.
- **29f y 29g:** Freezer (U.8) a la par de Cooler (U.8) por forma; las 5as formas de Freezer y Cooler (U.8) son
  biológicas (sin desgaste ni bajadas); se suman a los fantasmas de Raichi y XXI.
- **30:** nuevos luchadores del Multiverse (ids 809-820): Videl, Abuelo Gohan y Trunks (U.9), Androide 16 (U.12),
  Androides 17 y 18 (U.14), Salza, Recoome, Burter y Jeice (U.8), Cooler (U.8) Majin 5a forma, y el Ultra Super
  Saiyajin de Trunks (U.12). El U.9 y el U.8 siguen la escala de la wiki del Multiverse.
- **30b y 30c:** Kaioken pasivo de Krillin y Videl (U.9) con su aspecto rojo nativo (modo de color 2), estallidos de
  aura y sonido; Trunks (U.12) alterna SSJ y Ultra SSJ por estilo.
- **30d:** dos fallos graves. (1) Crash con Krillin o Videl: el Kaioken convertía un `long long` a `double` y el port
  no enlaza `__floatdidf` (el stub de `link.py` cierra el juego con "not implemented yet"); ahora es aritmética
  entera. (2) Trunks (U.12) se transformaba en Gogetto SSJ2: el byte de forma 226 no se resolvía contra la tabla de
  la ronda 26 desde un luchador del Multiverse (`mt_form_target` ahora consulta `r26_resolve` primero).
- **30e:** el Ultra SSJ en los 4 trajes de Trunks (U.12), cada uno con su modelo de la ISO del Multiverse (ranura 43,
  emparejada con su SSJ comparando texturas), y la IA ya no suelta el Ultra SSJ nada más llegar.
- **30f (hoy):**
  - **Estado Kaioken "por necesidad":** se queda apagado contra rivales no más fuertes y sube x2, x3, x4, x5, x10,
    x20, x30 (según el tope de cada uno) hasta superar al rival; uno más por debajo del 35 % de vida. Cuesta ki por
    segundo y, desde x10, algo de vida (nunca por debajo del 15 %). Al bajar de x10 o más, 4 s de cuerpo resentido;
    al salir de una forma Kaioken, 10 s sin el estado.
  - **Quién lo tiene:** Krillin y Tien (U.9) hasta x10, Videl (U.9) hasta x20, Uub (U.18) hasta x30,
    "Piccolo What If Kaio-Ken" (antes el duplicado "Piccoro (Medio) Saga Namek") hasta x20, y tres trajes nuevos
    "Estado Kaioken" (copias de sus trajes 1-3) en Piccolo (Fin) y Piccolo (U.16/18) hasta x10 y Cell (U.17) hasta x5.
    Las formas Kaioken x20 de Krillin y Tien, y la Trascendental de Uub, quedan por encima y con desgaste fuerte.
  - **Selección:** la etiqueta del traje dice "Estado Kaioken hasta xN" en rojo y el luchador tiene un brillo rojo
    que late (el modelo de la selección se dibuja con el código del menú, sin el tinte del combate).
  - **Yamcha Androide (U.9):** sin Kaioken (en el cómic es el Androide 17 de Gero, mantenido por Bulma). Recupera ki
    solo (reactor), cuerpo de cyborg (recibe un 15 % menos, un 10 % más rápido), inmune a Moro. Su forma pasa a
    llamarse "Potencia Máxima", sin desgaste de Kaioken.
  - **Uub (U.18):** base 100M -> 1MM (wiki), para que con el Kaioken al máximo gane a Majin Buu como en el cómic.
  - **Trunks (U.12) Ultra SSJ:** 15MM, a la par de Vegeta SSJ2 (U.18), y cuenta como Dai San Dankai (desgasta).
  - **Crash de la selección:** si el modelo de la vista previa no se puede crear, se descarta en vez de leerlo vacío
    (`ChrView_StepLoad`, crash en `BtlObjAnim_PlayModel`).

## Cómo comprobarlo

Compilación y tests: `build_test.sh` en WSL termina con `BUILD_OK`. Cada ronda se instaló con `PASS --check-package`.
En partida, `bt3_battle_events.log` registra `KAIOKEN-STEP`, `KAIOKEN-DOWN`, `KAIOKEN-OFF` y `KAIOKEN-SPENT`.

---

## English summary (December 16-17, 2026)

Branch `feature/mega-roster-b8-b25`, rounds 27av to 30f; details in `NOTAS-RONDA29.md`. Offline only (online and
replays keep the stock game); most mechanics follow the `r26_mechanics` setting. ISO-derived assets are not here.

- **Dec 16:** CPU brain (roster profiles, targets, cornered mode, full arsenal, both Blast 1 / Blast 2 slots,
  log-measured fixes), siege / tank mode / power-gap evasion / armour knock-away, step-downs by each form's drain,
  exhaustion for 16 fighters, and the HD texture upload fix (black screen at 1 fps).
- **Dec 17:** Freezer (U.8) rebuilt and on par with Cooler (U.8); biological 5th forms; new Multiverse fighters
  809-820; passive Kaioken with the native red look; two crash fixes (missing `__floatdidf` helper, a refused model
  in the select preview); Trunks (U.12) no longer turns into Gogetto SSJ2 (form byte 226 now resolves through the
  round 26 table) and has the Ultra SSJ (15MM, Dai San Dankai drain) on every outfit with its own ISO model.
- **Kaioken by need (30f):** off against weaker rivals, climbs x2..x30 (per-fighter cap) to beat the rival, costs ki
  and, from x10, some health; holders: Krillin, Tien, Videl (U.9), Uub (U.18), Piccolo What If Kaio-Ken, and new
  "Kaioken State" outfits for Piccolo (End), Piccolo (U.16/18) and Cell (U.17). Shown in red on the select screen.
  Android Yamcha (U.9) gets android traits instead (ki reactor, cyborg body); Uub (U.18) base raised to 1MM.
