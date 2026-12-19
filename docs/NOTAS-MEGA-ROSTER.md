# Notas del Mega Roster (BT3-Native, tag-team)

Qué cambia en cada ronda, para jugadores y para quien revise el PR. Una línea o sección por ronda, la más nueva al final.

# Ronda 49: Kaioken por escalones, CPU que sabe usarlo, trajes What If y regeneración

## Kaioken
- **Controles:** L2 + Cuadrado sube un escalón (la primera pulsación lo enciende en x2). L2 + Abajo + Cuadrado baja uno. Mantener L2 + Cuadrado 1 s lo apaga. L2 + Círculo vuelve a ser solo el Blast 1. Ajuste `kaioken_l2_square` (apagado = control antiguo).
- **Escalones:** x2, x3, x4, x5, x10, x20 … x100. El «Máximo Kaioken» de Goku (U.18) y el «Kaioken Trascendental» de Uub llegan a x150 (vida < 50 %) y x200 (vida < 25 %); el Trascendental de Krilin y Tien (U.9) va de x50 a x100. El daño sigue con tope x4.
- **Límites por personaje:**
  - x100: Uub (U.18), Goku (U.18) y Cell (U.17) traje 5 (nuevo, copia del traje 4).
  - x50: Krilin y Tien (U.9) en todos sus trajes; solo el traje 6 tiene además el Kaioken Trascendental (x50–x100). Se quitan sus trajes 7 y 8.
  - x30: Videl (U.9).
  - x20: Piccolo (U.16/18) y Piccolo (Fin) en sus trajes con Kaioken, y Trunks (U.9) (nuevo, técnica aprendida).
  - x10: Cell (U.17) traje 4 y Piccolo What If Kaioken. Se quitan los antiguos trajes 5 y 6 de Cell.
  - Goku Medio traje 5: estado x20 y forma «Kaioken x50» (x30–x50).
  - Goku Medio Películas: trajes 1 y 2 (el 2 con el SSJ Falso) con estado x10 y el Kaioken x20 de la película. **Trajes 3 y 4 nuevos**, copias del traje 1: el 3 con estado x20 y forma «Kaioken x50» (x30–x50), y el 4 con estado x50 y «Máximo Kaioken» (x60–x100).
  - x20 también: Goku GT traje 4 (base, SSJ y SSJ4 Full Power), Gohan del Futuro traje 6 (base y Definitivo), Vegeta After en SSJ.
  - x10 también: Pan (U.18).
  - x5: los What If (Krilin, Tenshinhan, Chaoz traje 4 y Yamcha traje 3), con su «Kaioken al Límite» x10/x20.
- **Desgaste:**
  - Ki: 450/s por cada x10.
  - Vida: de 0,25 %/s a 3 %/s; nunca baja del 15 %.
  - Barra de tensión relativa al tope de cada luchador: hasta el 40 % del tope se recupera, del 40 al 70 % sube despacio (~40 s) y por encima del 70 % sube rápido (10–15 s en el tope). Si se llena, el cuerpo cede un escalón, la barra queda en 500 y hay 3 s de respiro. Antes solo se llenaba desde x3, así que tras una ruptura no había forma de pasar de x30.
  - Cada pulsación de L2 + Cuadrado sube un solo escalón sobre el actual: las pulsaciones hechas con el escalón bloqueado ya no se acumulan.
  - Al bajar: «cuerpo resentido» de 4 a 8 s. Desde x100, bloqueo de 15 s (20 s tras una forma x200).
- **CPU:** tiene en cuenta ki, vida, tensión, distancia y el poder del rival. Solo pasa de x50 si va perdiendo, y solo usa x100 con poca vida o contra alguien mucho más fuerte. Remata cuando el rival tiene poca vida y aprende su límite cuando se rompe por tensión.
- **HUD y efectos:** «KAIOKEN xN / xTOP», «Cuerpo resentido» y «Kaioken bloqueado Ns». El aura, los sonidos y el temblor crecen con el escalón. Hay onda expansiva en cada subida (ajuste `kaioken_wave`) y destello desde x40.
- **Blue Kaioken (363):** la forma vale 1.100B y el Kaioken la multiplica de x2 a x20.

## Roster
- **Trajes What If visibles en la selección:**

  | Personaje | Traje | Poder |
  |---|---|---|
  | Krilin | 4 | 7,5M |
  | Tenshinhan | 4 | 13M |
  | Chaoz | 4 | 2,5M |
  | Yamcha | 3 | 6,5M |

- **Tenshinhan (U.9):** su base pasa a 150M (antes 4,5MM). Llega a 4,5MM con Kaioken x30. Su Kaioken Trascendental (solo traje 6) vale 7,5MM en x50 y llega a 15MM; el de Krilin, 5MM → 10MM. Ya no puede transformarse en los trajes 1–5: una regla antigua (ronda 30d) le daba la transformación en todos sus trajes.
- **Gotenks Fusión Fallida:** 600.000 de poder y 70.000 de vida.
- **Trajes nuevos:**
  - Gohan del Futuro traje 6.
  - Vegeta After (Vegeta Fin traje 5): base → SSJ con Kaioken x20 → SSJ2 → **SSJ2 «Príncipe de la Destrucción»** → SSJ3. El Príncipe (id 736) lleva el modelo y las técnicas de Vegeta (Super) SSJ2 y vale 10.500M (SSJ2 de Goku Fin + 5 %). Con el poder de Babidi hace un 15 % más de daño, recibe un 15 % menos y gasta estamina como un SSJ3; no tiene Kaioken. El SSJ3 de este traje baja primero al Príncipe.
- **Etiqueta «Fusión: Gogeta»** en el traje 5 de Goku (U.18) y Vegeta (U.18).
- **Renombrados:** 455 «Máximo Kaioken», y 557/559/464 «Kaioken Trascendental». En el HUD, el nombre de la forma Kaioken de Goku Medio y de Goku Medio Películas cambia según el traje («Kaioken x20», «Kaioken x50», «Máximo Kaioken»).

## Regeneración
- La Habilidad 2 de namekianos y Cell nunca se usaba porque costaba 3–4 barras: en los logs, la CPU la intentó unas 80 veces sin tener barras. Ahora cuesta 2 (3 para Cell U.17). La CPU la usa por debajo del 55 % de vida.
- Nueva regeneración pasiva: Piccolos y namekianos recuperan un 0,15 %/s y Cell un 0,3 %/s. Se pausa 3 s tras recibir un golpe (ajuste `namek_cell_passive_regen`).

## Limitaciones conocidas
- El nombre interno de las formas 232/397 es uno solo para todos los trajes. El nombre por traje se ve en el HUD de combate y en la etiqueta de la selección.
- El Príncipe usa los parámetros de forma de Vegeta Fin SSJ2. Su modelo, sus animaciones y sus técnicas vienen de Vegeta (Super) SSJ2.

## Verificación
- La compilación pasa (BUILD_OK) sin stubs nuevos.
- Tests en verde: phase2 (desgaste de formas), phase3 (cerebro de la CPU), round6 y roster/CPU.
- Volcado de ranuras: 0 subidas perdidas. Los únicos cambios son las filas de Vegeta After (traje 5) y del Príncipe (736).
- El generador R26 (`gen_r26_tables.py` + CSV) produce exactamente las tablas actuales más la fila 736 y sus enlaces.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

## Ronda 49c: Krilin, Tenshinhan, Yamcha y Chaoz (What If) como luchadores propios

- Cuatro luchadores nuevos (ids 821–824), con casilla junto a su versión normal, sacados tal cual de la ISO What If: todos sus trajes (Krilin 6, Tenshinhan 4, Yamcha 3, Chaoz 3), versiones dañadas, animaciones, técnicas y retratos. Voces de sus versiones normales.
- Su transformación es el Kaioken al Límite (581–584) con el traje a juego de cada uno: x10, y x20 con vida < 35 %. Estado Kaioken x2–x5 en todos sus trajes.
- Poder y stats como tenían antes: 7,5M / 110.000 de vida (Krilin), 13M / 120.000 (Tenshinhan), 6,5M / 105.000 (Yamcha), 2,5M / 100.000 (Chaoz); ki y barras de los originales.
- Los Krilin, Tenshinhan, Yamcha y Chaoz normales vuelven a sus trajes de siempre, sin Kaioken.
- Técnico: ids R26 ampliados hasta 824; las formas SX bajan a su luchador con enlaces R26 (`r26_token`), y el generador tiene un caso nuevo `SX_FORMS` para luchadores R26 cuya forma es un id SX.


- **Ronda 49d:** el Príncipe de la Destrucción aparece en la lista de formas de Vegeta (Fin), entre SSJ2 y SSJ3 (solo traje 5). Yamcha (U.9) traje 6: su Potencia Máxima usa el modelo del Kaioken al Límite del Yamcha What If traje 2.

- **Ronda 49e:** Yamcha (U.9) tiene la Potencia Máxima en los trajes 5–8 (antes solo en el 5); en los trajes 6 y 7 usa el modelo del Kaioken What If de sus trajes 2 y 3. Yamcha (What If) pasa a 7M (Kaioken al Límite 70M). La CPU guarda una reserva de ki con el Kaioken: sale del estado con menos de 1/6 de ki y no lo vuelve a encender hasta tener 3/10, salvo cuando está desesperada.

- **Ronda 49f:** el Príncipe de la Destrucción usa el modelo correcto del Vegeta (Super) SSJ2 (id 424); antes apuntaba por error al 347, otro luchador de la Beta 2.5.

- **Ronda 49g:** el Príncipe de la Destrucción usa el modelo, las animaciones, los ataques y el retrato del Vegeta (U.18) SSJ2, más parecido al Vegeta (Fin) que el Vegeta (Super) SSJ2.

- **Ronda 50:** con la escala de poder 2, la vida de cada luchador escala el daño que recibe en vez del que hace, y las barras de vida del roster siguen la curva poder→vida (±15 %). Freezer 4.ª Forma y 50 % son formas biológicas. Un colapso bloquea también las formas superiores de la familia y la CPU respeta el bloqueo de 10 s en cada colapso.

- **Ronda 51:** vigilante de peleas automáticas («Peleas automaticas sin fin.bat»): si el juego se cierra, falla o se cuelga durante las peleas automáticas, lo vuelve a abrir directo a la siguiente pelea, sin logos ni intro.

## Rondas 52-55 (18-dic)
- r52 e348edd: protecciones de crash (brillo de carga sin datos, cadenas de modelo rotas), una ulti a la vez, esquiva de angeles max 1 cada 2 s, quietos rompen antes, vida de curva max +-40%.
- r53 42aa4e3: combos no empiezan en un intercambio, rutas por la espalda, sin rayos a quemarropa, regeneradores reservan barras (2 por pelea, 62%/72% con Kaioken, -30% tension).
- r54-55 b5dee49: MAX POWER no se desperdicia; personajes sin historial parten del record de combos del roster.
- r56 ecdc3e6: peleas automaticas evitan los ultimos 60 luchadores; choques de rayos en 1 vs 1 (y registro de por que no); cpu_score.py (nota por pelea, base 0.46) y audit_model_files.py (51 archivos truncados en origen).

## Rondas 57-62 (19-dic)
- r57 644d1c3: FPS en peleas grandes (13 luchadores): el barrido del cache de texturas espera 10 s si apenas libera (limite 359 MB frente a ~890 MB en uso); en MAX POWER la CPU no hace Dragon Dash si se queda sin ki para la ulti.
- r58 c921fd0: una forma Kaioken agotada se bloquea 20 s (kaioken_form_cooldown_s), no 60 s: vuelve a encenderse en la pelea.
- r59 c8cbe9f: crash con un archivo de efecto de 32 bytes (cadena de modelo con saltos absurdos); Tagoma / Cold = Ginyu: tecnica de contacto primero, agarre solo de cerca y nunca contra un ataque; Slug y Metal Cooler regeneran con la Habilidad 2.
- r60 d3a2dfd: Trunks U.12 vuelve al cambio fluido SSJ / Ultra SSJ (4 por minuto, 5 s / 8 s); solo la salida del Ultra SSJ es mas estricta.
- r61 09be1a4: Android Yamcha (U.9) Potencia Maxima como estado x2..x20 (5MM -> 100MM, sin coste de vida ni tension, HUD "POTENCIA"); los Goku nunca reciben el Traje 4 de SSJ Falso (Bardock SSJ); nombres de las formas Kaioken por traje (tambien en la lista de tecnicas).
- r62 17d5f63: Goku (Medio Peliculas Z) Trajes 1, 3 y 4 sin SSJ Falso tambien en la tabla de formas (la CPU llegaba).
- r63 71bc510: proteccion contra el cuelgue de 15 s en colision de escenario (StgCol_SplitStep/StgCol_MoveFighter tope 256 pasos + NaN/radio<=0, ColMesh_WalkNode profundidad<=64 y rango de nodo); CPU: rutas pesadas contra super armor, ultimate en MAX POWER desde 0.5 s ante apertura clara, y dash rapido si esta quieto con d>200.

## Rondas 64-69 (19-dic)
- r64: estabilidad. Un modelo dañado (tabla de entradas rota o sin archivo) ya no tumba el juego: el luchador sigue sin dibujarse, queda apuntado en bt3_model_broken.txt y no vuelve a salir en el sorteo ni como forma de la CPU (dos crashes de hoy). Las llamas del aura tienen tope (un hueso con posición basura colgaba el juego 15 s). La carga anota cada luchador ("load step"). La esquiva pasiva r26 (Kus y compañía) como mucho una cada 4 s y 20 por pelea. Los fantasmas de XXI/Lychee, 6 como mucho (lychee_ghost_max).
- r65: MAX POWER y técnicas. Se mide cuánto ki drena MAX POWER; si está a punto de bajar del coste de la Ultimate, la lanza ya (nunca contra guardia ni fuera de alcance). Quien tiene el ki justo para su Ultimate guarda las barras salvo con el rival cerca y abierto. Ultimate temprana contra rival libre solo si es un rayo a 12-40 de distancia (Kus lanzó 10 y falló 8). Cell U.17 y cualquier traje cuya Habilidad 2 sea una evasión ya no intentan regenerarse ni reservan barras. Una técnica que se atasca en 2 peleas distintas queda apuntada en bt3_tech_broken.txt y la CPU no la vuelve a usar (Oceanus Shenron 0x106).
- r66: vida y duración. Techo de vida de 2,5 veces la mediana del roster (unas 510 000) fuera de línea: los luchadores del Torneo del Poder ya no llevan 1 150 000 (peleas de 12 minutos). Un dios sigue teniendo de 2 a 10 veces la vida de un luchador medio. Desde los 5 minutos de pelea, +1 % de daño cada 10 s (máximo +60 %). Ajustes: hp_ceiling, hp_ceiling_median, fight_despair.
- r67: combos y ritmo. Si el primer golpe de una ruta choca con el ataque del rival (14 de 18 inicios contra su rush se cortaban), la ruta se cancela sin contar como fallo y la CPU se defiende. Postura por evento (inspirada en el cambio de estrategia de Sparking! Zero): tras acertar presiona más, tras fallar cubre con ráfagas y tras recibir defiende, durante 1-1,7 s. Con el rival de frente y ki para vanish, las rutas que acaban en Blast 2 tras un final vanisheable (1 de 18 y 1 de 12) se usan un tercio, y ganan peso las seguras. En Muy Difícil las ráfagas son cortas (2-3 bolas) y contra guardia o sway 1-2 seguidas del Step-In. Ajuste: cpu_event_stance.
- r68: defensa. Tiempo de reacción en Muy Difícil de 6-8 ticks (antes 5-6), como la IA Phillip de Melee, que juega como una persona con 13-21 fotogramas de retraso: menos reflejos imposibles, más lectura. La CPU ya no hace vanish a un ataque si el atacante tiene más de 10 000 de ki que ella, porque perdería la cadena; prefiere guardia o Z-counter. Ajuste: cpu_vanish_by_ki.
- r69: modelo del rival. En Muy Difícil, cada CPU apunta qué suele hacer su rival después de cada tipo de acción (bigramas de 16 clases, se borra en cada pelea): si suele atacar a continuación no le entra con una ruta y le deja venir; si suele cubrirse, prefiere un smash que rompa la guardia. Ajuste: cpu_rival_model. El aprendizaje por personaje entre peleas (rutas, Blast 2 y Ultimate con olvido y UCB1) ya existía desde la r42/r44. Nuevo scripts/analyze_ai_score.py: puntuación con la fórmula de la r52 y con la nueva por arquetipo, rutas por minuto y los avisos de las rondas 64-69. Línea base de hoy: 0,387 / 0,403.
- r70: neutral en 3D y mezclas contra guardia. Si el rival lanza una técnica o una ráfaga cargada a media distancia (15-60), la CPU sube o baja (R1/R2, acciones 0x14/0x15 confirmadas en el motor) durante 10-14 ticks para salirse de la línea y después entra con Dragon Dash; en Normal un 40 %, en Difícil un 55 % y en Muy Difícil un 70 % de las veces. Contra una guardia mantenida medio segundo o más (Difícil o más), mezcla: agarre de cerca, Ground Slash bajo o el smash cargado. El remate seguro ya era la ruta rush > Triángulo (la Rushing Technique del personaje). Nuevo scripts/audit_models.py: revisa sin abrir el juego todos los .bin con la misma prueba que usa el juego (hoy: 238 805 archivos, 173 con entradas que se salen; es heurístico). Ajustes: cpu_3d_approach, cpu_guard_mix.
- r71: vida y formas en escala de poder. Se refresca el modo de escala al cargar cada luchador para que ninguna pelea entre con barras de vida sin escalar (pasaba tras cancelar y volver a entrar en la selección). El suelo mínimo de vida en escala 2 baja de 60 000 a 40 000, alineado con la curva del roster para que los personajes de bajo poder no queden inflados en combates en grupo. En cualquier transformación de nivel 1 que gaste estamina (como Kaioken o Super Saiyajin) cuando la forma base es más débil que el rival, la CPU aplica una regla mixta: aguanta la forma y solo baja a descansar si tiene menos del 20 % de aguante, está lejos del rival y conserva al menos un 35 % de vida. Confirmado en el motor que la acción 0xB5 es el agarre real usado contra guardias mantenidas.
- r72: King Cold estrena Traje 4 ("Hasta Forma Final"), idéntico en modelo, retrato, poder y stats al Traje 1 pero permitiendo llegar hasta su Forma Final (y bloqueando la Forma Gigante). En IA y combates: cuando MAX POWER lleva 3 s sin ki suficiente para la Ultimate, lo aprovecha lanzando un Blast 2 o entrando en dash; los personajes sin Habilidad 2 (acción 254) dejan de intentar regenerarse ni reservar barras; se limitan las ráfagas seguidas de ki para forzar más pelea cuerpo a cuerpo (2 en Difícil/Muy Difícil, 3 para zoners); pierden peso las rutas de combo más flojas frente a un rival de cara con ki; baja la espera a media distancia en Difícil/Muy Difícil; y los choques de rayos pueden responderse hasta distancia 150 si ambos tienen ki alto.
- r73: IA competitiva con margen humano. Si el primer golpe de una ruta choca contra guardia frontal, en Difícil/Muy Difícil la CPU adapta al instante mezclando agarre, Ground Slash bajo o esquiva lateral para rodear al rival. En combates en equipo (2v2/3v3), si un aliado mantiene al rival aturdido y la CPU tiene ki suficiente a media distancia, confirma el daño con un Blast 2 (respetando los límites de equipo). Se añade un ligero retraso humano de +1 a +2 ticks cuando está acorralada o con poca vida, manteniendo intacto el suelo de reacción de 6-8 ticks en Muy Difícil.
