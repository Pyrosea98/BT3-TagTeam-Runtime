# Notas del Mega Roster (BT3-Native, tag-team)

Qué cambia en cada ronda, para jugadores y para quien revise el PR. Una línea o sección por ronda, la más nueva al final.

# Ronda 49: Kaioken por escalones, CPU que sabe usarlo, trajes What If y regeneración

## Kaioken
- **Controles:** L2 + Cuadrado sube un escalón (la primera pulsación lo enciende en x2). L2 + Abajo + Cuadrado baja uno. Mantener L2 + Cuadrado 1 s lo apaga. L2 + Círculo vuelve a ser solo el Blast 1. Ajuste `kaioken_l2_square` (apagado = control antiguo).
- **Escalones:** x2, x3, x4, x5, x10, x20 … x100. El «Máximo Kaioken» de Goku (U.18) llega a x150 (vida < 50 %) y x200 (vida < 25 %); el de Uub cambió en la ronda 145; el Trascendental de Krilin y Tien (U.9) va de x50 a x100. El daño sigue con tope x4.
- **Límites por personaje:**
  - x100: Goku (U.18) y Cell (U.17) traje 5 (nuevo, copia del traje 4).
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
- **Renombrados:** 455 «Máximo Kaioken», y 557/559 «Kaioken Trascendental» (el 464 es «Máximo Kaioken» desde la ronda 145). En el HUD, el nombre de la forma Kaioken de Goku Medio y de Goku Medio Películas cambia según el traje («Kaioken x20», «Kaioken x50», «Máximo Kaioken»).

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
- r74: corregido el Traje 6 de Freezer (1.ª a Forma Final). Antes solo la 1.ª Forma admitía los 6 trajes en la selección, así que elegir 2.ª, 3.ª o Forma Final en Traje 6 caía al Traje 1 y permitía transformarse en 100 % de Poder; ahora las formas 1.ª a Final conservan el Traje 6 y respetan su límite en Forma Final (sin 100 % ni Mecha), manteniendo también el traje al pasar por sus formas intermedias.
- r75: Kaioken x11..x20 paso a paso y correcciones de IA. El estado Kaioken añade los escalones intermedios x11..x19 (con desgaste y tensión suavizados) para todos los personajes que llegan al menos a x20. Krilin, Tenshinhan, Yamcha y Chaoz (What If) suben su estado Kaioken de x5 a x20 y sus formas Kaioken al Límite (y Goku Blue Kaioken) recorren x10..x20 paso a paso (con x20 bajo el 35 % de vida). En la CPU: corregida la rama de MAX POWER de la r72 para que sí gaste un Blast 2 o entre en dash tras 3 s sin ki suficiente para la Ultimate; el aviso de inactividad ahora registra el tiempo real en vez de siempre "2 s"; y la regeneración también omite Habilidad 2 cuando su acción es 254 (ausente).
- r76: ajuste de topes y escalones del Kaioken para evitar solapamientos. Krilin, Tenshinhan, Yamcha y Chaoz (What If) vuelven a tener estado Kaioken hasta x5 (sus formas Kaioken al Límite recorren x10..x20, con x20 bajo el 35 % de vida). Goku (Medio) Trajes 1-4 y Goku (Fin) Traje 6 recorren x11..x20 (y x30 bajo el 35 % de vida); Goku (Películas Z) Trajes 1-2 recorren x11..x20. Goku (U.18) baja su estado Kaioken a x50 (con x11..x19) y su Máximo Kaioken pasa a x50..x100 sin superar x100; Uub (U.18) queda sin cambios.
- r77: eliminados los escalones intermedios x11..x19 del Kaioken (el estado vuelve a x2..x5, x10, x20..x100 y las formas a sus saltos limpios: What If x10/x20, Goku Medio T1-4 y Goku Fin T6 x20/x30, Goku Películas Z T1-2 x20, Goku Blue Kaioken x2..x5/x10/x20). Se mantienen intactos los topes de la r76 (What If estado hasta x5, Goku U.18 estado hasta x50 y Máximo Kaioken x50..x100 sin pasar de x100).

## Rondas 78-82 (20-dic)
- r78: correcciones y afinado de IA tras revisar las regresiones de r72-r73. Al llegar al tope de ráfagas de ki, la CPU ya no hace Dragon Dash ciego contra ataques o técnicas (si está cerca entra en combo, si no espera una apertura); se restauran los tiempos sanos de inactividad (20 ticks en Muy Difícil, 30 en Difícil, 12 solo a distancia >200) para no cortar el juego neutral; Difícil/Muy Difícil ya no sufren retraso extra de reacción al estar acorraladas; el vanish defensivo se permite con poca vida (<35 %) o ki alto (>=50 000) para evitar comer combos enteros; el modelo de hábitos del rival (bigramas) lee desde un 45 % de confianza; las rutas con Blast 2 ya no se penalizan si el rival tiene menos de 2 barras de ki; y el Ground Slash tras paso 1 bloqueado valida distancia y actualiza el control de golpe.
- r79: estabilidad contra cuelgues y crashes de efectos. Las chispas del aura ahora validan valores no numéricos, rango y paso y tienen un tope de 32 por ráfaga (elimina el cuelgue de 15 s cuando un hueso tiene posición corrupta). La carga de efectos comprueba los límites de cada grupo y categoría antes de leerlo (elimina el cierre al cargar ciertos paquetes de efectos recortados). Además, cuando un modelo entra en pose base por falta de animación se deja un aviso acotado en el registro para localizar y arreglar personajes en T-pose.
- r80: lectura de hábitos, combos más certeros y menos caos en equipo. Antes de empezar una ruta de combo, la CPU comprueba en punto fijo que el rival no esté esquivando ni alejándose fuera de alcance en los próximos 3 fotogramas (para bajar los fallos en el primer golpe). El modelo de hábitos del rival pasa de una matriz 16×16 dispersa a 8×8 con tabla explícita y respaldo global, con umbral del 40 % desde 3 muestras para que sí reaccione en duelos reales. En combates en equipo el tope de aliados atacando a la vez a un mismo rival baja de 3 a 2 (`cpu_group_swarm_cap`), en Muy Difícil los no-zoners bajan las ráfagas de ki del 30 % al 20 % para buscar más cuerpo a cuerpo, y el informe registra diagnósticos de alcance descartado, guardias vistas e intentos de agarre.
- r80b: cierre del crash de efectos, detección real de guardia y auditoría real de supers. En la carga de efectos se cambia el límite erróneo (192) por el tamaño real de la tabla de grupos (19) y se acotan las partes y recursos (corrige el crash en peleas con paquetes de efectos corruptos). Se unifica la detección de guardia (`0x38`, `0xF0`, `0xF2`, `0xF4`) para la lectura de hábitos y los agarres contra guardia, y el predictor de hábitos ahora también actúa hasta distancia 40 (no solo a menos de 10). La evaluación de Blast 2 y Ultimates exige daño real atribuido a la técnica (eliminando falsos aciertos por ráfagas o aliados) y registra cada impacto en `bt3_super_audit.log`. Además, en distancia media (12..35) la CPU prioriza entrar en cuerpo a cuerpo en vez de tirar ráfagas de ki, y el alcance de inicio de combos sube a 14 para que el filtro de cierre actúe en esa transición.
- r80c: más volumen cuerpo a cuerpo, atribución correcta de daño melee y diagnósticos de guardia/hábitos/T-pose. Se corrige el reparto de daño para que los golpes cuerpo a cuerpo y agarres (`0xB5/0xB7/0xBB`) no se cuenten como daño de supers mientras dura la ventana de espera de una técnica. La CPU sube la probabilidad de iniciar rutas de combo en corta distancia (`d <= 14`) y encadena presión tras conectar en lugar de retroceder. El modelo de hábitos del rival registra solo cambios de estado (evitando saturarse con el mismo estado repetido), el informe añade los contadores `habit-rec`, `habit-hit` y `guard-any` (y si no se ve guardia vuelca las 3 acciones rivales más frecuentes a `d <= 15`), y el aviso `T-POSE-FALLBACK` se deduplica en una tabla de 32 entradas para que un modelo roto no oculte a otros personajes más adelante.
- r81: rutas más sólidas, pesos por arquetipo en Q8 y mejor uso de MAX POWER. La CPU prioriza `rush > rushing technique` y `full power smash > dragon smash`, reduce el peso de los lanzadores flojos y hace que la Blast 2 al final de una ruta solo se lance si el rival está aturdido, derribado o de espaldas en rango (cerrando el combo limpio cuando no). Se añaden bandas de peso enteras en Q8 por arquetipo (Rusher, Hybrid, Zoner y Giant) junto a UCB1 y anti-repetición para conservar estilos distintos. Por último, la entrada a MAX POWER exige estar a distancia <= 40 o con el rival aturdido/derribado para evitar activarlo demasiado lejos y perderlo.
- r81b: crash tras modelo faltante resuelto y afinado de MAX POWER, combos y agarres. En la preparación de disparos (`EftShot_BuildParam`) se añaden guardas de puntero nulo para que un personaje cuyo modelo fue rechazado (como Trunks U.9 traje 2) no cierre el juego al iniciar la pelea. La entrada a MAX POWER prohíbe activarlo de pie y cerca frente a un rival libre, exigiéndole estar aturdido/derribado a <= 40 o cargando/derribado/esquivando entre 40 y 75 con margen real de ki para la Ultimate. A distancia 9..13 la CPU solo inicia la ruta rápida (`rush > rushing technique`), reservando las lentas para contacto real (`<= 9`), y el agarre contra guardia salta desde 7 ticks (0,23 s) a `<= 11`.
- r82: cierre del crash de texturas en rush shots, Blast 2 más selectiva, empuje en MAX POWER, rutas seguras frente a rivales con ki y choques de rayos equilibrados. `MdlTex_RebaseChain` comprueba memoria legible, alineación, offsets válidos y limita iteraciones (256 nodos de malla / 65536 VIF) dejando aviso `MDL-TEX-SKIP`. En neutro, la CPU evita rayos dentro de la barrera de Step-In (`<= 8`) y exige apertura real para Blast 2; dentro de MAX POWER con `<= 60` ticks sobre el coste de la Ultimate, fuerza apertura con agarre o Dragon Dash. En Difícil/Muy Difícil, si el rival tiene `>= 2` barras de ki, prioriza `rush > rushing technique` y reduce `rush > heavy finish > B2`. Los choques de rayos se aceptan con al menos el 90 % del ki del rival, `> 30 %` de vida y distancia 25..150 (55 % guerreros orgullosos o villanos arrogantes, 30 % el resto).
- r83: el aviso T-POSE-FALLBACK ahora dice qué personaje y qué traje tienen la animación rota (se apunta de quién es cada modelo al empezar la pelea y en cada carga o transformación), en lugar de un trozo de puntero; la tabla para no repetir avisos pasa de 32 a 64 entradas y va por personaje, traje y animación. El tope de vanish de la r82 (ai_r82_vanish_cap, 2/4/6) se deja sin conectar a propósito: el juego no lleva un contador de cadena (cada vanish cuesta 20000 de ki), y la CPU ya limita sus vanish seguidos a 1/2/3 por dificultad desde la r28; conectarlo duplicaría las cadenas.
- r83b: el aviso MDL-TEX-SKIP de la r82 escribía en un stderr falso (una declaración a mano enlazaba con una función vacía generada por la compilación), así que el día que saltara la guarda el propio aviso habría tumbado el juego; ahora usa el stdio de verdad. El analizador leía mal el nuevo formato del aviso de inactividad («0.4 s»), así que desde la r78 el tiempo quieto puntuaba siempre 1,00; ya lee los decimales (r81b corregida: 0,441 / 0,457 en vez de 0,445 / 0,461).
- r83c: corregidos los cuelgues de carga de 15+ s introducidos en la r82. `MdlTex_RebaseChain` llamaba a `Port_MemReadable` en cada palabra del stream VIF de cada malla (cientos de miles de consultas al sistema por pelea); ahora solo lo comprueba una vez por nodo de malla y una vez por stream `vif`, manteniendo los topes de iteraciones y la validación de offsets y alineación.

## Ronda 84 (21-dic) — estabilidad, origen del daño, B2 de MAX POWER y freno de variantes de HD
- **Crash de SDL3.dll (escritura en 0x38 tras un frame de 2144 ms):** `vk_frame_end` usaba el búfer de comandos aunque `SDL_AcquireGPUCommandBuffer` devolviera NULL. Ahora se salta el frame (`GPU-NO-CMDBUF`, máximo 8 avisos) y el juego sigue. También se protegen la lectura de objetivos y la copia entre objetivos.
- **Lectura de texturas por regiones (r83c+):** `Port_MemReadableEnd` devuelve el final de la memoria legible. Cada palabra del stream VIF se compara con ese límite sin llamadas al sistema, y vuelve la protección completa sin el cuelgue.
- **Origen real del daño:** `Port_DmgSrcSet`/`Port_DmgSrcGet` (guardar y restaurar). Los golpes de `btl_char_hit.c` cuentan como cuerpo a cuerpo y los de ki de `btl_char_coll_b.c` como ki. Las técnicas se reconocen por sus flags (`0x3E00000`). `Port_CpuCreditDamage` usa ese origen antes de la clasificación antigua.
- **B2 de reserva en MAX POWER:** solo a distancia 45 o menos (`ai_r84_b2_reach_ok`); más lejos se acerca con Dragon Dash.
- **HD:** si una imagen ya tiene HD en otra paleta, no se vuelcan más variantes (`hd_dump_variants=1` lo restaura).
- **Tests:** `T84_DMG_SRC`, `T84_MP_B2_REACH` (87 comprobaciones).

## Ronda 84b — Gohan del Futuro, traje 6
- **Causa:** el Potencial Desbloqueado (561) tenía 5 trajes. `Port_Beta8TransformCostume` reducía el traje 6 (índice 5) a 0, y esa forma no admite el traje 0, así que la cadena se quedaba en el SSJ3.
- **Arreglo:** el 561 pasa a tener 6 trajes. El modelo es el mismo, porque `sx_file_id` usa el archivo 0 a partir del índice 4.
- **Base:** `cv_find` ahora incluye el 159, de modo que la base del traje 6 tiene los 85M y las 150 000 de vida del traje 5.
- **Kaioken hasta x20 en la base y en el 561 del traje 6:** ya existía (`mod_exhaustion_native.inc`).
- **Test nuevo:** `port/tests/r84/test_costumes.c`.

## Ronda 85 — analizador v3
- **Informe:** nueva línea `damage taken by source` con `r85 melee net` (daño de cuerpo a cuerpo hecho menos recibido, por luchador).
- **`analyze_ai_score.py`:** muestra el balance neto medio, las B2 de MAX POWER lanzadas de lejos (`>45`) y los contadores de estabilidad (`GPU-NO-CMDBUF`, `MDL-TEX-SKIP`, `T-POSE-FALLBACK`, `EFT-SHOT-SKIP`, frames de 500 ms o más).
- **Pendiente:** la tasa de castigos tras un fallo necesita un log nuevo de fallos de ruta.

## Ronda 86 — cuerpo a cuerpo: persecución y variedad
- **Persecución tras una ruta conectada:** si el rival sale despedido (distancia de 16 a 70) y sigue aturdido, entre 6 y 45 ticks después la CPU hace un Dragon Dash y luego un rush (`r86 chases the route`, una vez por ruta). Se desactiva con `cpu_route_chase=0`.
- **Variedad:** el sesgo hacia «rush > rushing technique» cuando el rival tiene 2 barras de ki baja de ×1,8 a ×1,35, y suma peso a «rush > technique > second rush». En la r83c esa ruta fue 74 de 89.
- **Test:** `T86_CHASE` (88 comprobaciones; 18 líneas de tests con la de trajes).

## Ronda 87 — variedad de fusiones
- **Selector:** antes elegía siempre «la más débil que iguale la amenaza», así que casi siempre salía Gogeta. Ahora todas las fusiones que igualan la amenaza son candidatas y se sortean por peso. Una fusión ya elegida en la sesión pesa menos (`ai_r87_fuse_weight`: 100, 50, 33, 25… mínimo 10). Los poderes se comparan en `long long` y los pesos no dependen de su magnitud (el desbordamiento que señalé en la propuesta de Neon). Se desactiva con `cpu_fuse_variety=0`.
- **HD por transferencia de paleta:** NO implementado todavía. Usar el HD de otra paleta pondría colores equivocados; hace falta el recoloreado (tinte o mezcla de los 2 colores más cercanos), que es trabajo fuera de línea con el pack. Por ahora solo se frena el volcado de variantes (r84).
- **Test:** `T87_FUSE_WEIGHT`.

## Ronda 88 — trajes nuevos de Gohan (Joven) y Trunks (29M)
- **`port/include/mod_costume_r88.h`:** reglas en un solo sitio (`r88_stat_costume`, `r88_costume_count`, `r88_form_allowed`).
- **Gohan (Joven, Saga de Cell, 14/15/16), traje 5 (índice 4):** igual que el traje 4 en modelo, poder y vida. Su última forma es el SSJ: el 16 se quita de las casillas, de `Port_Beta8FormAllowed` y del texto de formas.
- **Trunks (Saga de Cell, 29M, 41/42/43), traje 6 (índice 5):** igual que el traje 1. Su última forma es el Dai Ni Dankai: el 43 se quita.
- **Número de trajes:** 5 y 6 en toda la cadena, para que el traje se conserve al transformarse.
- **Casillas seleccionables:** las nuevas se pueden elegir.
- **Modelo:** `b8_model_costume_premap`. **Poder y vida:** `costume_power_override`, `chara_power_value`, `chara_power_format` y `Port_CostumeHealthMax`.
- **Test:** `test_costumes.c` (10 comprobaciones).

## Ronda 89 — aprendizaje v2
- **Recompensa con el daño real:** una ruta que conecta y quita el 8 % o más de la vida del rival, medido desde el inicio de la ruta, cuenta doble en `cbOk`/`cbTry` (`ai_r89_route_bonus`).
- **Castigo tras fallo:** si a una ruta fallida le sigue una pérdida del 3 % o más de la vida propia en 60 ticks, cuenta como un segundo fallo (`ai_r89_punished`).
- **Efecto:** los pesos UCB1 de cada luchador favorecen lo que de verdad le funciona.
- **Log:** `cpu learn: ... r89`.
- **Tests:** `T89_ROUTE_BONUS`, `T89_PUNISHED` (91 comprobaciones).

## Ronda 90 — trajes copiados, Awamo, ki, Broly, Kaioken por jugador, técnicas rotas
- **Trajes copiados sin formas (Gohan T5, Trunks T6):** la búsqueda de parámetros (`plat_beta8.c`) no encontraba fila para (14,4) ni (41,5), así que no había formas. Ahora lee la fila del traje que copian (`r88_stat_costume`).
- **Cell 105/106:** traje 5 = solo la 1.ª forma; traje 6 = 1.ª ⇄ 2.ª forma (sin Perfecto). Ambos son copias del traje 1.
- **Awamo (625):** es un Ángel: 7.5T, vida 124 000, tier 7, persona de Ángel en la CPU (junto con Sour, Cognac, Korn, Mojito y Martinu).
- **Ki:** 11 mecánicas recortaban el ki a 50 000 (por eso Gohan se quedaba en 49 997 con su Ultimate a 100 000). Ahora el tope es el máximo de cada luchador (`exh_ki_cap`).
- **Broly:** la furia y el poder siguen creciendo sin techo, pero ya no puede ser casi inmune: siempre recibe al menos el 30 % (LSSJ) o el 40 % del golpe. El informe muestra la línea `broly fury peak`.
- **Kaioken, corrupción de Zamas, Hit y Dyspo:** con un jugador (también en una fusión con dos mandos) nunca se activan solos; con la CPU sí. En las peleas automáticas todos son CPU. Los logs `KAIOKEN-STEP` llevan `by=human|cpu`.
- **MAX POWER:** recuerda por personaje hasta dónde llegó el ki. Si no alcanza para la Ultimate, no lo gasta (`ai_r90_mp_ok`).
- **TECH-DUD:** si una B2 o Ultimate de rayo o de ráfaga no crea proyectil ni hace daño en 90 frames (con el lanzador intacto), se devuelve el ki. Con 2 fallos limpios la CPU la deja esa pelea; con 3 seguidos va a `bt3_tech_fix.txt`.
- **Sustitución:** las ranuras de `bt3_tech_fix.txt` y las que el vigilante marca 2 peleas seguidas (incluye las semillas Vikal 634 0x28E y Toppo 373 0x298) se cambian al cargar por una técnica del mismo tipo que funcione. Conservan su ki y su daño.
- **Tests:** `T90_*`.

## Ronda 91 — persecución y reacercamiento
- **Persecución:** saltó 1 vez en 144 rutas conectadas, porque la ventana de 6–45 ticks se cerraba antes de que el rival saliera volando. Ahora cuenta desde que el luchador queda libre: 4–60 ticks, distancia 12–80, máximo 180 ticks (`ai_r91_chase_ok`).
- **Reacercamiento:** si el paso 1 de una ruta falla porque el rival se alejó (de 12 a 60), Dragon Dash para volver a acercarse.

## Ronda 92 — nivel de poder en los choques
- **Choques de rayos y de rush (1 contra 1 y con ayudas):** cada vez que el poder dobla al del rival, las pulsaciones cuentan un 25 % más. El factor va de ×0,5 a ×1,75 y se calcula con aritmética entera Q8. Ajuste `clash_power_weight` en el menú (0 = apagado).

## Ronda 93/94 — Hit y Dyspo
- **Hit (Manga), trajes 1–4:**
  - **Salto Temporal:** 1,0 s. Hit va a ×2 (animación y velocidad de dash) y el rival no se entera: no puede bloquear, hacer vanish ni Z-Counter contra él. Sus golpes hacen +15 % y se saltan el 25 % de la defensa.
  - **Retraso del Tiempo:** 1,5 s. El rival va al 50 % de velocidad, o al 75 % si tiene más del doble de poder.
- **Hit (Anime), traje 5 nuevo, copia del traje 1:** Salto Temporal con Progreso Puro.
  - Cada salto que conecta suma 1 pila. Con 3 pilas pasa al escalón 1 y con 6 al escalón 2.
  - Daño extra: +10 % en el escalón 1 y +30 % en el 2.
  - Duración: 1,0 / 1,5 / 2,5 s. El rival no se entera durante 0,6 / 0,8 / 1,2 s.
  - Enfriamiento: 12 s el Manga; 10 / 9 / 9 s el Anime.
- **Rival con más del doble de poder:** la mitad del tiempo y sin la parte en que no se entera.
- **Cómo se activa:**
  - Jugador: L2 + □ (Salto Temporal) o L2 + □ + abajo (Retraso del Tiempo).
  - Cualquier vanish de Hit también lo activa.
  - CPU: cuando el rival empieza un ataque o un dash a 45 o menos, y a veces al atacar de cerca. Se registra el motivo cuando no lo usa.
- **Formas raras:** el traje 3 de Hit ya no tiene las formas de Goku (59, 58, 54, 110).
- **Dyspo, traje 3 nuevo, «Velocidad de la Luz Máxima» (copia del traje 1):** escalones alternables como el Kaioken.
  - Jugador: L2 + □ sube, con abajo baja, mantenido 1 s apaga.
  - CPU: lo activa según necesite.
  - Escalón 1 / 2: velocidad ×1,4 / ×1,8; poder +5 % / +10 %; daño recibido +10 % / +20 %; ki 300 / 600 por segundo.
  - Dura como máximo 15 s y tiene 20 s de enfriamiento.
- **Aspecto:** aura morada para Hit y Dyspo (`hit_dyspo_purple_aura`). Al activar o subir de escalón: estallido, sonido, sacudida y onda. Mientras dura: pulsos.
- **Etiquetas:** «Hit (Manga)», «Hit (Anime)», «Dyspo (Velocidad de la Luz Máxima)», más los trajes de Cell, en la selección y en el nombre.
- **Logs:** `HIT-TIME`, `HIT-PURE-PROGRESS` y `DYSPO-LIGHT`.

## Ronda 95 — HD de las otras paletas
- **Qué cambia:** antes, una textura que ya tenía HD en una paleta no se volvía a volcar en las demás, así que un traje de otro color seguía en SD.
- **Durante la partida:** su SD se guarda en `textures_dump/recolor/`.
- **Al cerrar el juego** (máximo 4 s y 300 archivos): se recolorea el HD de la otra paleta con la diferencia de color de cada grupo de píxeles. Se conservan el sombreado y los bordes, y el resultado va a `textures/AutoHD_recolor/` (`hd_recolor.h`, ajuste `hd_recolor`).
- **Al abrirlo:** se carga con el resto del pack.

## Ronda 96 — modo turbo de las peleas automáticas
- **Ajuste `auto_battles_turbo`:** 0 = normal; de 2 a 64 veces. Está en el menú, en «Peleas automáticas → Modo turbo».
- **Cómo funciona:** durante una pelea automática se dibuja 1 fotograma de cada N y no se espera al refresco. El resto corre como los fotogramas que el *rollback* online vuelve a ejecutar (`gPortResim`): la misma lógica, sin imagen y sin sonido. Por eso el resultado debería ser el mismo que a velocidad normal.
- **Dónde actúa:** solo en las peleas. Los menús y las cargas entre peleas van a velocidad normal.
- **Pendiente:**
  - medir la velocidad real en el PC del usuario;
  - varias instancias a la vez, lo que necesita una carpeta de datos por instancia, porque logs y archivos de aprendizaje irían a parar al mismo sitio;
  - un test de determinismo normal contra turbo.

## Ronda 97 — la CPU se entrena sola (por arquetipo)
- **Qué ajusta:** 6 multiplicadores Q8 por arquetipo (rush, equilibrado, zoner, gigante): probabilidad de empezar ruta, espera para agarrar una guardia, ventana de persecución, reacercamiento, ráfaga de ki cargada y Dragon Dash de aproximación.
- **Método, (1+1)-ES:**
  - en las peleas automáticas, la mitad de los luchadores de cada arquetipo usa el candidato y la otra mitad el campeón;
  - nota continua por pelea: `500 + (daño hecho − recibido)/2 ± 50` según si sigue en pie;
  - el candidato gana si su media supera a la del campeón en más de 2 errores estándar; se descarta si es peor por 1 error estándar o tras 120 peleas sin veredicto;
  - regla de 1/5 para el tamaño de los pasos, con un mínimo de un paso porque con tanto ruido los pasos más pequeños no se distinguen.
- **Persistencia:** el campeón se guarda en `bt3_cpu_tune.txt` y se usa en todas las peleas (`cpu_tuned_params`), también contra el jugador. Se entrena solo con `cpu_autotune` y peleas automáticas. Log: `cpu tune:`.
- **Simulación con ruido (test `T97_ES_CLIMBS_UNDER_NOISE`):** llega al óptimo en 8 de 8 semillas con unas 8 000–9 000 peleas por arquetipo.

## Ronda 98 — la CPU aprende tus costumbres (estilo amiibo)
- **Qué observa:** solo lo que se ve en pantalla, nunca el mando:
  - qué haces tras bloquear (contraatacas, agarras, sigues cubriéndote 1,5 s, te apartas, técnica);
  - cuánto usas el vanish frente a los golpes que recibes;
  - a qué distancia lanzas tus Blast 2.
- **Cómo lo guarda:** histogramas con decaimiento (vida media de unos 22 eventos), por asiento, en `bt3_player_profile.txt`.
- **Respuestas de la CPU:**
  - si te quedas en la guardia, te agarra antes;
  - si contraatacas justo tras bloquear, deja de presionar y se cubre;
  - si haces mucho vanish y tienes 2 barras, no termina con una Blast 2 que puedas esquivar.
- **Ajuste:** `cpu_learn_player`. Log: `cpu learn: ... reads the player`.

## Ronda 99 — turbo completo y peleas paradas
- **Turbo en toda la batalla:** ahora acelera también la vista del escenario, la presentación, el final y la escena del ganador (estados 0–5 de la secuencia). Solo actúa mientras existe una batalla (`Port_BtlSeqLive`), nunca en menús ni cargas.
- **`auto_battles_skip_scenes`** (activado por defecto; solo con el turbo puesto): las peleas automáticas usan la secuencia de los modos 5–7, que ya trae el juego: sin presentación, sin charla y sin escena del ganador.
- **`auto_battles_stall_sec`** (120 por defecto; 0 = nunca): si nadie hace daño durante esos segundos de combate, o nadie se mueve durante la cuarta parte (congelados), la pelea se da por abandonada y se sortean luchadores nuevos. Cuenta en tiempo de juego, así que en turbo funciona igual. Log: `auto battle: ... next fight`.

## Ronda 100 — que el entrenamiento no aprenda de la suerte del sorteo
- **El problema:** en los logs de r99, el arquetipo equilibrado aceptó su primer candidato tras 24 peleas con una media de 623 frente a 265. Una diferencia así es mucho mayor de lo que pueden dar 6 multiplicadores de ±12 %: casi seguro que la explica el sorteo, porque al candidato le tocaron luchadores más fuertes.
- **Nota ajustada por poder:** a la nota se le resta lo que explica la diferencia de poder (`ai_r100_power_adj`): cada vez que el poder efectivo propio duplica la media de los rivales vale +150, con un máximo de ±300.
- **Más peleas por veredicto:** el mínimo sube a 40 peleas por bando y el límite a 160.
- **Log:** las peleas cortadas por estar paradas se apuntan como «PARADA», no como «ATASCADA (15 min)».

## Ronda 101 — tres tácticas nuevas, con prueba A/B y apagado automático
Las funciones puras siguen el diseño propuesto por Neon (60 ticks/s, Q8, solo enteros). Están en `ai_pure_r64.h` y tienen 17 tests nuevos.
- **A, castigo de un super fallado:** si la Blast 2 o Ultimate del rival termina sin haber dañado a este luchador, la ventana de castigo dura 40 ticks en vez de 24. La CPU decide con un retardo humano según la dificultad (de 36 a 10 ticks) y una probabilidad de hasta el 85 %: si está cerca, rush; a media distancia, Dragon Dash con rush; desde lejos, su propia Blast 2. Nunca entra contra una guardia.
- **B, lectura de la Blast 2 de rush:** si el rival tiene una Blast 2 de rush y ki para usarla, y espera a su distancia (22 unidades, o la que diga el perfil del jugador de la r98) durante 12 o más ticks, más un margen al azar de 0 a 10, la CPU se aparta de la línea con un paso lateral. Nunca hace vanish antes de que el super salga (eso ya lo cubre la r27aj), la probabilidad máxima es el 80 % y hay un enfriamiento de 60 a 90 ticks. Solo actúa de Normal hacia arriba.
- **C, segundo tramo del combo:** en la persecución de la r86, si el rival sigue lanzado lejos (entre 8 y 52 ticks), la CPU lo remata con una Blast 2 de rayo cuando tiene 28 % de vida o menos; si no, elige al 50 % entre la Blast 2 y el Dragon Homing de siempre. Hay como máximo un tramo extra.
- **Contadores:** cada intento se juzga 90 ticks después. B acierta si a la CPU no le han dado; A y C aciertan si hicieron al menos un 2 % de daño y más del que recibieron. El informe de cada pelea lo apunta en el log como `cpu r101: ... landed/tried`, y los totales se acumulan en `bt3_cpu_r101.txt`.
- **Prueba A/B por arquetipo:** en las peleas automáticas, la mitad de los luchadores de cada arquetipo lleva las tácticas encendidas y la otra mitad apagadas, con la misma nota ajustada por poder de la r100. Si las apagadas rinden más de 2 errores estándar mejor, con 60 o más peleas por bando, se apagan para ese arquetipo fuera de las peleas automáticas. Si la diferencia desaparece, vuelven a encenderse. Log: `cpu r101: archetype N tactics SWITCHED OFF` o `back on`.
- **Ajuste:** `cpu_r101_tactics` (activado por defecto).
- **Pendiente:**
  - llevar los 9 parámetros de las tácticas al auto-ajuste de la r97, cuando el A/B confirme que suman;
  - el A/B emparejado (la misma pareja de luchadores con las tácticas encendidas y apagadas), que necesita poder repetir sorteos;
  - el apagado por personaje.

## Ronda 102 — rush apuntado, espalda en 1 contra 1, apagado por personaje
- **E, Blast 2 de rush propia:** la CPU la lanza contando dónde estará el rival al arrancar el super (12 ticks), no dónde está ahora. Usa la velocidad de acercamiento y el alcance de 18 unidades, sin pasar nunca del doble de ese alcance. Un rival aturdido o en el suelo no se mueve; contra uno que está haciendo paso lateral o vanish, no la lanza. La regla antigua de «solo a 18 o menos» queda para cuando las tácticas están apagadas.
- **D, espalda en 1 contra 1:** si el rival lleva un rato cubriéndose de frente a 14 unidades o menos (30, 24 o 18 ticks según la dificultad), la CPU lo rodea con la espiral del flanqueo de grupo, con un 30, 40 o 50 % de probabilidad. Si consigue verle la espalda, lanza la ruta forzada. Cuando hay más de dos luchadores, este trabajo lo sigue haciendo `ct_group`.
- **Apagado por personaje:** hay un recuento por luchador y táctica en `bt3_cpu_r101_chars.txt`. Con 20 intentos o más, si la táctica acierta menos del 15 % y cuesta más del doble de lo que da, se apaga para ese luchador. En las peleas automáticas se sigue probando 1 de cada 4 veces, para ver si la cosa cambia.

## Ronda 103 — parámetros de las tácticas en el auto-ajuste y prueba emparejada
- **Auto-ajuste:** pasa a 10 multiplicadores por arquetipo. Los 4 nuevos son la probabilidad de castigar, el alcance del Dragon Dash de castigo, la probabilidad de leer el rush y la probabilidad de rematar con Blast 2. El archivo pasa a `BT3_TUNE v2`; uno v1 se sigue leyendo y los nuevos valores empiezan en 256.
- **Prueba emparejada (`cpu_paired_ab`, activada por defecto):**
  - cada sorteo de las peleas automáticas se pelea dos veces seguidas con los mismos luchadores, trajes y equipos;
  - en la segunda, cada luchador lleva las tácticas al revés que en la primera, y en el log aparece como «(repetida: tacticas al reves)»;
  - cada luchador da una diferencia de nota, la de con tácticas menos la de sin ellas;
  - a partir de 30 pares por arquetipo, el apagado lo decide la media de esas diferencias con 2 errores estándar (`ai_r103_paired`); antes, la prueba sin emparejar de la r101;
  - el escenario y la música sí cambian entre las dos peleas.

## Ronda 104 — cuelgue del polvo del suelo
- **Síntoma:** dos cuelgues de 15 s (21-12, a las 15:33 y a las 16:28), con la misma pila: `BtlFx_UpdateGroundFx` → `Port_GroundChargeTouch` → `EftGndDust_SpawnBurst` → `EftGndDust_SpawnBodyDust`, donde el hilo se quedaba parado.
- **Causa:** el polvo que sale del cuerpo pone una nube cada cuarto de la altura del luchador a lo largo de 6 tramos entre nodos del modelo (`len / h + 1` nubes por tramo). En un modelo con un nodo muy lejos o que no es un número (Androides 14 y 15, 748), salían millones de nubes en un solo fotograma. La función de `eft_aa.c` se ejecuta traducida del ensamblador (su C está en `#if 0`), así que la guarda va en el llamador.
- **Guarda:** `EftGndDust_SpawnBurst` comprueba antes los 6 tramos. Si alguno mide más de 64 veces el paso, o no es un número, no pone el polvo del cuerpo en esa ráfaga y lo apunta en el log (`ground dust: ... not body-sized`).

## Ronda 105 — crash al subir texturas a la GPU
- **Síntoma:** crash del 21-12 a las 17:04, con un acceso inválido en `SDL3.dll` (leyendo `0xFFFFFFFFFFFFFFFF`) desde `upload_pending_group`, durante `vk_frame_end` (`GsGpu_FrameEnd`).
- **Causa:** `tex_destroy` liberaba una textura cuyos píxeles aún esperaban en la cola de subida (`sPending`); en el siguiente fin de fotograma se escribía en la textura ya liberada. Con el turbo, los fotogramas sin dibujo hacen que la cola viva más, así que una textura podía crearse y liberarse antes de subirse.
- **Arreglo:** al liberar una textura se quitan de la cola sus subidas pendientes y se liberan sus píxeles. Además, `tex_upload` rechaza una textura que no se llegó a crear.

## Ronda 106 — el aprendizaje se perdía al cerrar el juego
- **Fallo:** los archivos de aprendizaje de r97, r98, r101 y r102 (`bt3_cpu_tune.txt`, `bt3_player_profile.txt`, `bt3_cpu_r101.txt`, `bt3_cpu_r101_chars.txt`) llevan una línea `# ...` bajo la cabecera, y cada cargador se paraba en ella. Al arrancar, todo empezaba desde cero: solo se aprendía mientras el juego seguía abierto. El test de entonces no escribía esa línea, por eso no lo detectó.
- **Arreglo:** `ai_skip_hash_lines` se salta los espacios y las líneas que empiezan por `#`, y la usan los cuatro cargadores. El test `T106_COMMENT_LINES_SKIPPED` lee un archivo escrito como lo escribe el juego. Comprobado también con copias de los archivos reales: se leen los 4 arquetipos de cada uno.
- **Lo ya perdido no se recupera.** Por ejemplo, la generación 1 del arquetipo equilibrado de la tarde del 21-12 ya no está.

## Ronda 107 — crash al perder un choque de poderes
- **Síntoma:** crash del 21-12 a las 17:18 (r105), leyendo la dirección 6 en `BtlObjAnim_ZeroRootAxes`, llamada desde `BtlAnim_EnableHandle` dentro de `BtlAct_ClashLostHandler`.
- **Causa:** un luchador del roster ampliado sin animación en esa capa no tiene `handle`. `BtlAnim_ApplyTableFlags` ya lo comprobaba, pero `BtlAnim_EnableHandle` no.
- **Arreglo:** en el port, `BtlAnim_EnableHandle` no hace nada si no hay `handle`.

## Ronda 108 — crash al cargar los efectos de una técnica
- **Síntoma:** crash del 21-12 a las 18:16 en `EftEmit_LoadSet` (desde `EftBlastMgr_Init` / `EftShot_CreateSlotTask`), leyendo muy fuera de la memoria.
- **Causa:** el paquete de efectos de un luchador tenía en su tabla un desplazamiento disparatado; `BtlScene_GetPackEntry` solo rechazaba los negativos.
- **Arreglo:** una entrada a 32 MB o más se deja fuera (esa técnica se queda sin efecto visual) y se apunta en el log como `pack entry N points ... away`.

## Round 109
- Crash en BObjChainA_Build (desde EftRushShot_CreateModels): BObjFile_GetEntry deja fuera una entrada a 32 MB o mas aunque el archivo no tenga tamano conocido.
- Hit y Dyspo con persona: el Kaioken leia el combo L2+Cuadrado de todos los luchadores y lo consumia; ahora el resultado del frame se guarda (sKkComboNow) y Hit/Dyspo lo reutilizan.

## Round 110: escalera de dificultad con los valores medidos de la IA de Sparking! ZERO
- `port/include/ai_r110.h` (cabecera pura de Neon; curvas del informe de solo lectura hecho con UE4SS). Ajuste `cpu_ladder`: 0 apagada, 1..5 fija, 6 automatica (por defecto; empieza en 1 = CPU de siempre, sube tras 2 victorias seguidas del jugador y baja tras 2 derrotas; `bt3_cpu_ladder.txt`). `cpu_ladder_auto_battles` (1).
- Integrado en `mod_cpu_tactics_native.inc` (`ct_r110_*`): retraso por familia (guardia, ki, esquiva, contra, agarre, combo, rush), probabilidad de defensa x nivel con tope 85 % (95 % en el 5) que nunca baja una ya mayor, aprendizaje dentro de la pelea (guardia de lo repetido hasta x4, menos lo que falla, mas interrupciones si fallan), castigo de carga de ki con Dragon Dash y cancelacion, plan cada 10 s como postura, etiquetas de Blast 2, +10 de castigo bajo el 50 % de vida desde el 3, escape de combo mas rapido.
- Choques: `Port_R110ClashPct` en `btl_char_flag_clash.c` (Power/Speed Impact en forcejeo cuerpo a cuerpo, Blast Impact en rayos).
- Menu: «Escalera de dificultad de la CPU». Test `port/tests/r110/test_ai_r110.c` (33/33; corregido el acumulador de Speed Impact de Neon, daba 11 pulsaciones en vez de 12).

## Round 111: escalera calibrada (Neon, adaptado)
- `port/include/ai_r111.h`. Defensa: sin lectura, exactamente la de la r110 (la CPU se defiende como antes); la lectura de repeticiones y las interrupciones fallidas (al 75 %) suman encima en log-odds hasta 90 % (escalones 2-4) o 97 % (5). Nunca baja la defensa.
- Aperturas: una sola lectura por combo (hash de los 2 primeros golpes; agarre, ki, tecnicas, dash y rush super aparte). La guardia usa la ultima apertura del rival.
- Aciertos propios: ventana de 40 ticks que separa dano propio del de aliados (`Port_R111LastHitBy`, registrado en `Port_SpecialCombatOnHit`; si el golpe no pasa por ahi, como los rayos, cuenta como propio, igual que antes).
- Plan de 10 s mezclado en `ct_stance_pct` (75 % postura de evento + 25 % plan), ya no la pisa.
- Suelo de reflejos: escalon 4 = 4/5 ticks, 5 = 3/4 (salvo reflejos instantaneos elegidos en el menu). Escalon maximo por dificultad: banda+1.
- 7 lineas de auditoria por pelea (`cpu ladder_fight`, `def_audit`, `react_audit`, `learn_audit`, `punish_audit`, `hitwin_audit`, `stance_audit`). Test `port/tests/r111/test_ai_r111.c` 23/23.

## Round 112: escalon por bando y de peleas automaticas en el menu
- `cpu_ladder_side1` / `cpu_ladder_side2` (0 = la general; 1..5 fijo). Bando 1 = equipo del primer luchador. Manda sobre la escalera general y la de peleas automaticas; nunca pasa del maximo de su dificultad.
- Menu: «Escalón de la CPU en las peleas automáticas» (`cpu_ladder_auto_battles`, 1..5), «Escalón del bando 1/2».

## Round 113: Hit y Dyspo por niveles y visibles, trajes de Hit, barra de desgaste, auditoria en archivo
- Hit: 4 trajes (1-2 Manga; 3 = Anime con Progreso Puro y aspecto del traje 1; 4 = Anime con aspecto del traje 2). Los antiguos 3 y 4 fuera.
- Salto Temporal por niveles (L2+Cuadrado sube, L2+Abajo+Cuadrado baja, mantener 1 s apaga): reloj x1,3/x1,6/x2; ventana ciega de 0,5/0,6/0,8 s cada 3/2,5/2 s; tension que se llena en 6/5/4 s (Progreso Puro -15% por tier; rival con mas del doble de poder: sin ventanas y doble tension). Manga hasta nivel 2, Anime hasta 3. Enfriamiento 10 s al llenarse, proporcional si se apaga antes. El +15% de dano, saltarse la guardia y los stacks de Progreso Puro solo en las ventanas ciegas. La CPU sube un nivel cada 1,5 s mientras la tension sea menor del 45%.
- Retraso del Tiempo (Manga): 3 s.
- Dyspo: tercer paso (x2,1, +15% poder, +30% dano recibido, 1000 de ki/s); hasta 30 s, el ki es el limite real. La CPU usa el 3 con menos del 25% de vida y 6 barras de ki.
- Se ven: el aura (morada) se mantiene encendida mientras dura (`Port_SpeedAuraOn` en `BtlFx_UpdateAura`, como el Kaioken); HUD sobre la cabeza: SALTO TEMPORAL n/N (+Progreso Puro), barra de tiempo restante, «El rival no le ve» en la ventana ciega, TIEMPO RALENTIZADO sobre el rival, VELOCIDAD DE LA LUZ n/3 con «KI BAJO», «Tiempo/Velocidad lista en Ns».
- Barra de desgaste de forma (ambar a rojo) sobre la cabeza en toda forma que se desgasta; «FORMA AL LIMITE» al 25% y parpadeo al 10% (`hud_form_wear_bar`). Fatiga: bajar de una forma que se desgasta deja la siguiente subida a x0,75 (suelo 37,5%), se recupera en ~30 s (`form_wear_fatigue`).
- Blue: Goku Super y Vegeta Super traje 3 (Resurreccion de F) no dominado (desgaste 5, como SSJ3); el resto de Blue sigue desgastandose a 4 (entre God 2 y el no dominado).
- Auditoria de la CPU: `bt3_cpu_audit.tsv` (una linea por luchador CPU y pelea, escalon 2+) y `bt3_cpu_audit_summary.txt` (por escalon: peleas, % victorias del jugador, defensa, lecturas, castigos y veredicto). Test r113 27/27.

## Round 114: Ultimate de Goku Super Blue, registro de tecnicas de la familia Goku Super, barra de desgaste mejorada
- Solo la familia Goku Super (418-421, God 332, Blue 344, Blue Kaioken 363/364): sus tecnicas se escriben al cargar (SUPER-DATA / SUPER-KI / SUPER-TYPE en bt3_battle_events.log).
- Blue (344): su Ultimate 0x2C6 empezaba y no disparaba nunca (BEAM-INIT y el vigilante a los 157 frames, 2 de 2). Usa el Ultimate de Goku Super base (0x2E8, que disparo y acerto en el mismo log) o, si no se ha cargado, el de U.20; conserva su coste de ki y su dano (`goku_super_blue_ult_fix`).
- Un coste de ki imposible (mas de 7 barras o negativo) en esa familia se corrige (SUPER-KI-FIX). SSJ3 (421) no lanzo ningun disparo en 2 peleas; el log nuevo dira que tiene.
- Barra de desgaste: interruptores en el menu (Barra de desgaste de la forma, Fatiga al volver a transformarse; desactivados si el desgaste esta apagado). Barra enmarcada y redondeada, degradado ambar/naranja/rojo, marcas de cuartos, estela blanca de lo que acabas de perder, brillo rojo pulsante al 10%, mas tenue cuando la forma esta fresca. Las barras de Hit/Dyspo usan el mismo estilo.

## Round 115: reinicio automatico de las peleas automaticas, colores por forma en la barra de desgaste
- Peleas automaticas: con `auto_battles_relaunch` (activado; Reglas de combate > Peleas automaticas), tras un cierre por fallo o 90 s congelado el juego se vuelve a abrir solo y entra directo a la siguiente pelea (BT3_AUTOBATTLE_RESUME, sin logos ni video), sin ventana de error del sistema. Cada fallo se guarda en bt3_crash_history.txt. Si falla 4 veces seguidas en menos de 90 s desde que abre, se para. Si el juego lo abrio el vigilante .bat (BT3_AB_WATCHDOG), el juego no se relanza solo: lo hace el vigilante.
- Barra de desgaste: color y efecto propios por familia de forma (`hud_form_wear_colors`): SSJ dorado, SSJ2/SSJ3 con chispas, God carmesi con brasas, Blue cian con brillo, Ultra Instinto plateado, Ultra Ego/Black morado, Kaioken rojo con calor, Blue Kaioken azul a rojo, Golden metalico, Ozaru marron, 100%/musculosas magenta con pulso, Cell verde. Al 25% tira a naranja y al 10% a rojo con un toque del color de la forma.
- Limite de coste de ki imposible de la r114 subido a 100000 (una barra llena): God (332) tenia el Ultimate a 80000 y se le bajaba.

## Round 116: Hit y Dyspo mas coherentes
- Hit (Salto Temporal por niveles): su reloj x1,1 / x1,15 / x1,2 (antes x1,3 / x1,6 / x2). Hit es control del tiempo, no velocidad: las ventanas en las que el rival no le ve son mas largas (0,73 / 0,9 / 1 s, cada 2,8 / 2,5 / 2,5 s; nunca mas del 40% del tiempo).
- Hit gasta ki mientras el salto esta activo: 150 / 300 / 500 por segundo segun el nivel. Sin ki baja un nivel (desde el nivel 1, se apaga). La CPU solo sube de nivel con al menos 2 barras de ki.
- Dyspo, paso 3 de la velocidad de la luz: x2 (antes x2,1).

## Round 117: la dificultad decide el escalon, la CPU recuerda a sus rivales, castiga mas, arreglos de la noche
- Datos de la noche del 22-12 (492 peleas automaticas, escalon 5, 1448 luchadores): defensa 85 %, lecturas 5,4 por pelea y 0 al maximo, castigo 33 % con 1 intento por pelea, reflejos 3 ticks. Crash en `EftRushShot_Draw` (puntero nulo) y dos cuelgues en `Mathf_WrapAngle` (millones de vueltas con un angulo enorme).
- Arreglos: `EftRushShot_Draw` no dibuja sin modelo, mascara o parte; `Mathf_WrapAngle` calcula el resto exacto (fmod) cuando el angulo pasa de 4096 vueltas.
- Escalera (`cpu_ladder`): 7 = segun la dificultad (nuevo valor por defecto; Muy facil 1 ... Muy dificil 5). La Automatica (6) se mueve entre la dificultad y un escalon mas: sube con 2 victorias seguidas del jugador y baja con 3 de la CPU. Las rachas guardadas llegan hasta 9.
- Lectura (`cpu_read_r117`): el olvido empieza a los 3 s y quita 1 Q8 cada 2 ticks (antes 4 por tick desde los 2 s). La curva de Neon va por aperturas: x2 a las 4 y el tope del escalon a las 9.
- Libro de rivales (`cpu_learn_rivals`, `bt3_cpu_reads.txt`): por personaje rival, o 1024+asiento si es una persona, con las aperturas de cada pelea (las anteriores x0,9). Al empezar, la CPU siembra parte segun el escalon (escalon 5: como mucho 3 aperturas por tipo) y nunca llega al tope sin confirmarlo en la pelea.
- Castigo (`cpu_punish_r117`):
  - ventana nueva cuando el combo del rival acaba contra nuestra guardia (20 ticks);
  - suelo de probabilidad por escalon (2: 20 %, 3: 35 %, 4: 50 %, 5: 65 %);
  - el castigo que falla 3 veces seguidas contra ese rival se usa menos (Neon).
- Lo que funciono: en Dificil o mas, la CPU se fia mas de su historial por personaje (hasta 10 intentos en vez de 6) para las tecnicas y rutas de combo que acertaron o fallaron.
- Auditoria:
  - `bt3_cpu_audit_r117.tsv`: una fila por CPU, con el bando ganador y el escalon del rival;
  - `bt3_cpu_matrix.txt`: escalon contra escalon;
  - `bt3_cpu_informe.txt`: informe en espanol que se reescribe tras cada pelea (escalones, escalon contra escalon con veredicto, libros y fallos).
- Cabecera `ai_r117.h` y test de Neon (31/31). Corregido un valor esperado del test: 51, no 50. Una variable de bucle se declara arriba por la compilacion ptr32.

## Rondas 118-120

### Ronda 118: lectura y castigo de la CPU
- Lectura por tipo de apertura y por familia (`cpu_read_r118`, `ai_r118.h`): la lectura efectiva es el tipo mas la mitad de la familia. El olvido es mas lento y depende del escalon (gracia de 90 a 600 ticks).
- Castigo (`cpu_punish_r118`): la ventana de combo bloqueado se abre con una cadena de al menos 3 golpes en la guardia. Hay cuatro ventanas nuevas: fin de rafaga de ki (9), esquiva sin nada detras (10), aterrizaje (12) y tecnica empezada de cerca (13). El intento minimo va de 15 a 80 % segun el escalon.
- Matriz 1 contra 1 en `bt3_cpu_matrix_1v1.txt` (con empates) y auditoria en `bt3_cpu_audit_r118.tsv`. Tests: `port/tests/r118` (33/33 y 32/32).

### Ronda 119: trajes, auras y barras
- Gohan (AF) pasa a tener Traje 6 y 7: copian el Traje 5 (ruta 17 -> 18 -> 19 -> 564 -> 613, poder y vida); solo el SSJ4 (613) lleva otro modelo (variantes 94 y 95, `mods/pak3us3/11376..11381`).
- Opcion `auras_bright` (0 normales, 1 suaves, 2 completas; apagada por defecto). Cambia `pzs3us1/00002.bin` por `mods/aura-bright/00002_{soft,full}.bin` al cargar (`plat_fcache.c`). No entra en la huella de juego en red. La version suave toma la media geometrica de los colores. Se genera con `tools_agente/make_aura_bright.py`.
- Barras de mecanicas (`hud_mech_bars`, `Port_MechHud`): absorciones (0-450), adaptacion, furia, Ego y las de la ronda 120, con el marco de la barra de desgaste y el color de cada forma. Las que no tienen tope cuentan vueltas de 100 (un punto por vuelta).
- La barra de tension del Kaioken se rehace con el mismo marco: rojo (azul y rojo sobre una forma Blue), calor, blanco incandescente desde el 85 % y una marca por escalon (x2, x10, x20, x50, x100, x200) hasta el tope del luchador.
- Repaso de colores del desgaste: siete familias nuevas (14 a 20: SSJ4, Legendario, Rose, Definitivo, Orange, Bestia, Jiren). Black Freezer y Toppo Hakaishin pasan a morado, el Ozaru dorado a dorado y Trunks Rage y Ultra SSJ a sus colores.

### Ronda 120: invitados 825-827
- Tres ids nuevos anadidos a mano tras el generador r26 (`R26_LAST_ID 827`): 825, su forma 826 (sin vuelta atras) y 827. Si se regenera con `gen_r26_tables.py`, hay que volver a meterlos.
- Archivos `12000 + (id - 557) * 12`, con los datos de combate del personaje sobre el que se hicieron sus movimientos (73 y 61). Retratos en `beta8/custom-small-portraits` y `beta8/mod-select/chips`. Se instalan con `tools_agente/deploy_r119_assets.py`.
- Mecanicas en `mod_r120_saitama_shaggy.inc`, con los numeros de `mech_r118.h` (ajuste `saitama_shaggy_mechanics`, apagado en red y en repeticiones):
  - el 825/826 se adapta al rival y resiste la tecnica repetida; la forma 826 solo se abre con vida <= 60 % o al alcanzar al rival;
  - el 827 sube por fases (1, 3, 10, 50 y 100 %), con mas poder y esquiva en cada una. Sin Kaioken.
- Trajes: cuatro niveles de poder por personaje (`mod_costume_variants.h`).

### Ronda 121
- `auras_bright` pasa a la pestana Efectos y `hud_mech_bars` a HUD de combate.
- Musica aleatoria (`music_random`, pestana Audio): cada combate suena una cancion al azar entre las 24 del juego y las anadidas, sin repetir la anterior. Usa su propio generador, asi que no toca el `rand()` del juego. No se aplica en red, en repeticiones ni en la historia.
- La version suave de las auras conserva el tono original de cada color y solo sube el brillo a medio camino (antes mezclaba tonos). Vista previa con `tools_agente/aura_swatches.py`.
- Galeria: si un luchador no tiene retrato empaquetado, usa `beta8/custom-large-portraits/NNN.rgba` y, si no lo hay, su chip de seleccion.
- Test de la puerta del modo de forma 826 (solo se abre cuando la condicion se cumple, sin vuelta atras).

### Ronda 122
- Congelamiento al elegir escenario tras escoger a 825: su retrato grande empaquetado (+10 de su bloque) no existia y la carga lo pedia en cada fotograma. Ahora `Port_Beta8PortraitFileId` usa el suyo si esta en disco; para 826 usa el de 825, y si no hay ninguno, el del luchador cuyos movimientos usa (73 / 61). Asi un retrato ausente ya no congela el juego.
- Crash al empezar un combate con 825: la puerta del modo de forma 826 recorria las 16 ranuras de luchador mientras se preparaba el combate y leia ranuras vacias. Ahora solo recorre los luchadores que existen (`BtlChar_GetCount()`). Ademas, al preparar el combate la lista de transformaciones ya no pasa por esa puerta: si no, la forma 826 desaparecia para todo el combate. La puerta solo se comprueba al transformarse.

### Ronda 123: 825-827 medidos contra el rival
- Combate de prueba (825 con 110B contra 418 con 5,5T, `power_scale_preset=2`): 825 hizo un 0,4 % y recibio un 98,7 %. Habia dos fallos:
  - la adaptacion se detenia en x3 de su propio poder, asi que nunca podia alcanzar a un rival 50 veces mas fuerte;
  - el poder adaptado no llegaba al dano. Solo cambiaba `Port_ActorEffectivePower`, que lee la CPU. Moro, los copiadores, Ego y Broly si aplican `ps_off_ratio`/`ps_def_ratio`; 825-827 no lo hacian.
- `mech_r123.h` (tests: `port/tests/r118/test_mech_r123.c`):
  - 825 lucha como minimo al 70 % del rival (826 al 100 %) y se adapta hasta el 110 % (826 hasta el 150 %);
  - se adapta por tipo de golpe (cuerpo a cuerpo, rafagas de ki y tecnicas especiales; estas cuentan por tecnica distinta). Cada golpe del mismo tipo le hace algo menos de dano, nunca menos del 15 %;
  - puede desviar rafagas de ki: hasta un 40 % de probabilidad (60 % en 826). En 826 tambien desvia el 20 % de las tecnicas que no son definitivas, cuando ya ha visto tres.
  - 827: cada fase pone un minimo respecto al rival (0, 50, 80, 110 y 200 %).
- Barra del HUD: ahora muestra el porcentaje de adaptacion y el porcentaje del rival.
- Registros: `SAITAMA-HIT`, `SAITAMA-SWAT`, `SAITAMA-SERIOUS` (con `vs_rival`) y `SHAGGY-PHASE` (con `vs_rival`).
- **123b (presion, «cada vez que el rival le alcanza, se adelanta»):**
  - La CPU rival mide a 825-827 por el poder con el que luchan (`Port_R123PressurePower` en `ct_battle_power` y en el escaneo de amenazas). Antes los media por su poder base y nunca se sentia amenazada, por eso no se transformaba.
  - Si el mismo rival sube un 20 % o mas (transformacion o aumento de poder), 825 recibe un impulso de adaptacion (+150 por mil, registro `SAITAMA-ESCALATE`) y 827 sube de fase (`SHAGGY-ESCALATE`).
  - Los proyectiles que llegan sin atacante (`by=-1`) se atribuyen al rival que tiene delante quien recibe el golpe.

### Ronda 124: la rueda de adaptacion (diseno de Neon, adaptado)
- `port/include/mech_r124_wheel.h` (cabecera pura; tests: `port/tests/r118/test_mech_r124.c`, 48/48: los 42 de Neon y 6 del port). Integracion en `mod_r124_wheel.inc` (combate) y `port/src/gs/mod_battle_hud_wheel.inc` (HUD). Opcion `mech_wheel` (pestana HUD de combate, activada); apagada en red y en repeticiones. Con la opcion apagada todo funciona como antes.
- Al completar la adaptacion la rueda gira 1/8, la barra vuelve a empezar y el luchador se cura un 10, 8, 6 y 5 % de su vida maxima (29 % en total) en las vueltas 1 a 4; desde la 5 no cura. Entre dos giros pasan al menos 2,5 s (si se llena antes, espera llena y gira al acabar la espera). Nunca cura a quien esta a 0.
- 825/826: su adaptacion es el relleno de la rueda. Crece en linea (cada vuelta hace la siguiente un 25 % mas lenta) y no de forma asintotica, porque si no la rueda nunca llegaba a girar. Su poder respecto al rival sigue una escalera que nunca baja al girar (cambio de Neon): normal 70-90-105-118-130-140-150 %, 826 100-120-135-150-165-180-190 %. 826 conserva las vueltas. La forma 826 se abre con vida <= 60 % o cuando la escalera le pone al 100 % del rival.
- Gomah: sus acumulaciones llenan la rueda (50 la primera vuelta, 100 la segunda...). Su destello y su sonido cada 50 dejan paso a los de la rueda.
- Hildegarn (barra nueva, tipo 7): los golpes pequenos que recibe sin atacar la llenan (hasta 45 % de resistencia). Cada vuelta le deja un 6 % permanente (tope 24 %, total 55 %, cambio de Neon: con un 15 % plano llegaba al 90 %). Un golpe del 20 % de su vida o mas agrieta la rueda: pierde el relleno, conserva las vueltas, y ese golpe le hace un 15 % mas.
- 827: un dial de porcentaje que gira como un cuentakilometros en cada fase (sin curacion). Moro, Broly y Ego: un pulso en cada cuarto de barra (sin cambios de reglas).
- HUD: rueda de 8 radios a la izquierda de la barra. Los radios se encienden uno a uno; al girar hay anticipacion, rebote, onda, destello, chispas y la curacion subiendo («+10%»). Las vueltas se muestran en numeros romanos y la V tiene aura fija. La rueda agrietada muestra grietas, tiembla y se apaga. Todo depende del contador de eventos (`o[6]`, `o[7]` de `Port_MechHud`, `FpActor.mechWheelPack/mechWheelFill`), asi que un fotograma saltado no pierde ni repite un giro.
- Sonidos y efectos (los ya usados por el juego):
  - giro: `0x52` y destello de aura `0x15`;
  - vuelta V: `0x52` + `0x35` y efectos `0x38` + `0x15`;
  - grieta: `0x52` y efecto `0x38`;
  - dial y pulsos: `0x35`.
  Como mucho, un sonido de rueda cada 0,5 s por luchador.
- Registros: `WHEEL-TURN`, `WHEEL-HEAL` y `WHEEL-BREAK` en `bt3_battle_events.log`.

### Ronda 125: la rueda a su ritmo, ir por delante se nota, la vida sigue al poder
- Primera prueba de la r124 (825 contra 418): la rueda giro 5 veces, a los 22, 36, 49, 62 y 84 s, y a los 62 s ya habia gastado toda la curacion. 825 llego a estar al 175 % del rival y aun asi perdio el cuerpo a cuerpo por un 74 % (recibio un 104 % de su vida solo en golpes cuerpo a cuerpo).
- Ritmo: al menos 8 s entre giros (antes 2,5 s). Cada paso de 825 cuenta un 65 % y cada vuelta hace la siguiente un 30 % mas lenta, asi que las vueltas caen hacia los 34, 62, 95 y 135 s. Tests ajustados (48/48).
- `mech_ahead_scale` (activado): por encima del poder del rival que tienen delante, 825-827 golpean tantas veces mas fuerte y reciben tantas veces menos (x1 a x3). Por debajo no cambia nada.
- `mech_hp_follow` (activado), «la vida sigue al poder», como en una transformacion. Nunca baja la vida maxima y conserva el porcentaje.
  - Si el rival se transforma y gana vida, 825-827 suben su vida maxima hasta la del rival multiplicada por lo cerca que estan de su poder (como mucho, la del rival).
  - Moro, Broly y Ego ganan vida maxima con su bonificacion de poder (hasta x2 y el techo del roster).
  - Gomah ya lo hacia desde la ronda 37.
  - Registro `HP-FOLLOW`.
- CPU:
  - la presion por dominio de poder mide a 825-827 por su poder en combate y aprieta en cuanto supera al rival en un 20 %;
  - estilos de lucha propios: 825/826 tranquilo e incansable (contraataca y nunca retrocede) y 827 tramposo.

### Ronda 126: castigos que llegan a tiempo, aprendizaje fiable, desgaste y estabilidad (diseno de Neon, adaptado)
- Partida: unas 490 peleas automaticas. La CPU castigaba 1,2 veces por pelea y acertaba el 40 %; el ajustador no habia aceptado ninguna variante; dos cuelgues y cuatro cierres.
- **Castigos** (`cpu_punish_r126`, activado; escalones 2 a 5; apagado en red y repeticiones). `ai_r126.h` (puro) y `mod_r126_punish.inc`:
  - la CPU elige el golpe que llega dentro de lo que queda de apertura despues de su reaccion (distancia, ki, guardia, suelo, aire, tipo de luchador), lo revisa al ejecutarlo y lo juzga a su tiempo: acierto propio, de un companero, bloqueado, esquivado, fuera de alcance, tarde o interrumpido. Antes siempre lanzaba el ataque generico y miraba el resultado a los 30 ticks fijos;
  - aprende por tipo de luchador, apertura y accion (`bt3_cpu_r126.txt`), con resumen en `bt3_cpu_informe.txt`;
  - medido en los registros: una tecnica tarda 46 ticks (mediana de 105) en dispararse, no 10. Se usa 42 como arranque, asi que solo se elige en aperturas largas o, como antes, contra quien carga ki, tiene la guardia rota o ha perdido la forma;
  - un boton mantenido por otra cosa (guardia, carga de ki) cede ante la apertura. Antes el castigo se descartaba sin aviso.
- **Aprendizaje**: en las peleas automaticas los castigos nuevos se comparan con los antiguos en parejas (mismo sorteo, bandos cambiados) con una prueba secuencial. Se apagan solos si empeoran. Se prueba una cosa cada vez: mientras tanto esperan el ajustador y las tacticas de la ronda 101 (ya medidas: sin diferencia; se dan por cerradas desde 200 parejas). El ajustador mueve como mucho 3 numeros por variante y tambien decide en parejas.
- **Desgaste**:
  - colores propios para las formas que seguian en ambar: SSJ4, SSJ3 de fusion, Buu con absorbidos, control total, potencial liberado, Gas, poder de Babidi y 5.a forma;
  - ahora se desgastan Trunks SSJ, Trunks GT y Goten GT SSJ (222 s), Gohan GT SSJ (1000 s), Trunks Dai Ni Dankai (83 s) y Trunks Dai San Dankai (33 s);
  - `form_wear_hits` (activado): todo golpe gasta barra segun la vida que quita (500, 700 o 900 puntos de 100.000 por cada 1 %, segun lo inestable de la forma). Antes solo contaban los del 6 % o mas. Las tecnicas ya tenian su coste;
  - apagar el desgaste ya no apaga la vigilancia de tecnicas atascadas ni el drenaje de Moro.
- **Estabilidad**:
  - cuelgue en las lineas de velocidad con una posicion rota (`EftSpdLine_SpawnBodyTrails`). El recorrido normal no cambia, tampoco los numeros aleatorios que consume;
  - cierres: reaccion inexistente (`BtlAct_QueueReaction`), colocacion de escena fuera de la tabla (`BtlSuper_GetStagePlacement`) y grupo sin datos (`EftDisc_SpawnParts`);
  - `Hud_ClearTexMarks`: si algo pisa la cabecera de una hoja, se salta y se anota. La causa sigue sin conocerse;
  - si el juego se vuelve a abrir solo en las peleas automaticas, sus mensajes siguen en `data/game.log` (con rotacion a 64 MB).
- **126b, reflejos en orden:** el escalon 3 (Normal) defendia a los 2 ticks, mas rapido que el 4 (4) y el 5 (3), y el 2 a los 5. Ahora, en defensa / resto (30 ticks = 1 s): 8 / 11 en el 2, 6 / 7 en el 3, 4 / 5 en el 4 y 3 / 4 en el 5. El 1 no cambia (20 a 34).
- Tests: `port/tests/r126/test_ai_r126.c` (41/41) y `test_punish_sim.py` (los castigos dentro del cerebro real, con sanitizadores).

### Ronda 127: 825 / 826 aprenden al rival desde cero, 827 sin saltos, el Kaioken de Goku (U.18)
- **Por que:** en los registros, 825 empezaba al 70 % del rival desde el primer segundo y su poder era un porcentaje recalculado en cada fotograma: si el rival se transformaba, subia con el al instante; una tecnica de muchos impactos llenaba media barra en 0,7 s.
- **825 / 826** (`mech_r127.h`, opcion `mech_sai_progressive`, por defecto si):
  - empieza sin adaptar nada, solo con su poder. El primer golpe dado o recibido despierta la rueda y le lleva al 15 % del rival como minimo;
  - cada giro lleva a un escalon: 35, 55, 80, 100, 120 y 150 % (826: 190 %). En la simulacion, primer giro a los 22 s e iguala al rival hacia los 80 s;
  - forma nueva del rival con un 20 % mas de poder: la barra vuelve a 0 y duerme hasta el siguiente golpe. Conserva su poder, los giros y las resistencias. No reinician ni una forma ya vista ni un aumento dentro de la misma forma (la referencia lo sigue a un 3 % por segundo);
  - los golpes suman como mucho un 10 % de barra por segundo, y una tecnica ensena una vez;
  - 826 se abre con la vida al 60 % o menos, o tras dos giros e igualado; el poder sube en unos 6 s, sin salto;
  - estilo de la CPU: 825 tranquilo y a la contra; 826 agresivo.
- **Peleas multiples:** un solo nivel de poder y una barra por rival. Cambiar de objetivo no mueve su poder; el techo se mide contra el rival vivo mas fuerte. El dano por ir por delante (825-827) se mide contra quien da o recibe ese golpe, no contra quien se mira.
- **827:** su poder va a su sitio poco a poco (rapido al cambiar de fase, lento si es el rival quien cambia).
- **Goku (U.18), CPU:** el Kaioken contaba como x100 aunque entra a x50 (el poder del SSJ), asi que no veia motivo para seguir. Ahora cuenta el escalon real; con menos del 60 % de aguante pasa a SSJ si puede; guarda un blast para transformarse si el rival esta a su nivel; en base espera como mucho unos segundos a tener un momento tranquilo.
- **Goku (U.18), todos:** agotar el Kaioken bloquea solo el Kaioken, no los Super Saiyajin. Su vida, poder y ataques no cambian. Los demas Kaioken siguen igual.
- Registro: `SAITAMA-WAKE`, `SAITAMA-STEP`, `SAITAMA-RESET` en `bt3_battle_events.log`; `cpu form check` en `data/game.log`.
- Tests: `port/tests/r127/` (`test_mech_r127.c` con simulacion de duelos, `test_saitama_inc.c` y `test_goku_u18.py` sobre el codigo real del juego).

### Ronda 128: un ataque cuenta una vez, el ojo de Gomah, MAX POWER y peleas igualadas (22-12-2026)

Reglas y primer codigo de Neon (`mech_r128.h`, `ai_r128.h`), adaptados al port: el combate corre a 30 ticks por segundo.

- **Gomah:** solo se adapta mientras lleva el ojo demoniaco (Super Gomah 287 y gigante 289). La forma base (260) no acumula, no gira la rueda, no se protege ni se regenera: antes llego a 609 acumulaciones (+913 % de poder).
  - Con el ojo, el poder se acerca a un maximo: +180 % (287), +200 % (289), +250 % (287 traje 2). La proteccion, a 40 % o 50 %.
  - La primera vuelta de la rueda no llega antes de 10 s de combate.
  - Si le arrancan el ojo, la adaptacion se para y lo que tenia se apaga en segundos. Si vuelve a base por su cuenta, las vueltas dadas se conservan: no hay curaciones nuevas por cambiar de forma.
  - La CPU con Gomah base se pone el ojo al perder un 10 % de vida o a los 7 s, y le guarda la reserva de Blast.
- **Un ataque cuenta una vez**, tenga los golpes que tenga, y hay un limite por segundo compartido entre rivales: Gomah, Bergamo, Vegeta Ultra Ego y Black. Broly conserva su ritmo y solo tiene el limite por segundo. Opcion `mech_one_attack`.
- **CPU, MAX POWER:** guarda el ki para el Ultimate. Un Blast 2 solo si remata, si esta a punto de caer o si el Ultimate ya no puede salir o llegar (se perdian 18 de 77). El registro cuenta el Ultimate venga de donde venga. Opcion `cpu_mp_guard`.
- **CPU, castigos:** «tarde» se separa en no llego a empezar (no ensena nada), al aire y tarde de verdad. El plazo de las tecnicas baja a 45 ticks.
- **Peleas automaticas:** las igualadas se sortean por vida, poder, mejor forma y mecanica, y en equipos por el numero de luchadores. Antes solo se miraba el poder y el mismo bando gano 16 de 17 repeticiones. Opcion `auto_battles_even`.
- Todo se apaga en red y en repeticiones. Pruebas en `port/tests/r128/`.
- Pendiente: topes de Bergamo y Black traje 6, tiempos de castigo y correccion por historial, cuando haya peleas nuevas que medir.

### Ronda 129: la CPU aprende pelea a pelea, la ira de Gohan y un solo marco de barras (23-12-2026)

Reglas y primer codigo de Neon, revision de Gemini (`ai_learn_r129.h`, `ai_r129.h`, `mech_r129.h`, `hud_r129.h`), adaptados al port.

- **Aprendizaje en tres capas** (`mod_r129_learn.inc`, opcion `cpu_learn_r129`). De cerca, la CPU elige entre ocho opciones: tanteo, combo corto, combo largo, golpe cargado, agarre, rafaga de ki, tecnica o esquivar. A media distancia, entre dash, ki y tecnica.
  - Dentro de la pelea: lo que ese rival suele responder en cada situacion. Se nota en 4 o 5 respuestas.
  - Entre peleas: lo que da cada opcion segun el tipo de luchador, el estado del rival y la distancia, mas la diferencia propia de cada personaje. Cada eleccion se puntua a los 2,5 s con la vida quitada menos la perdida.
  - Contra personas: que hace cada mando al abrir, al defenderse, al salir de un golpe y con poca vida. No se mezcla con las peleas de CPU contra CPU.
  - Cuanto mas alta la dificultad, mas usa lo aprendido. En Muy facil, nada.
- **Campeon contra aspirante:** en las peleas automaticas repetidas, un bando usa lo que se esta aprendiendo y el otro la version campeona. Si la prueba secuencial dice que es mejor, pasa a ser la campeona; si es peor, se vuelve atras. La primera campeona es la CPU de la ronda 128. Corre a la vez que la prueba de castigos de la ronda 126.
- **Archivos:** `bt3_cpu_learn_r129.txt` y `bt3_cpu_champion_r129.txt`. El resumen sale en `bt3_cpu_informe.txt`.
- **Historial de combos por personaje:** cada pelea recortaba un 10 % a todos los personajes con mas de 20 intentos, hubieran peleado o no. Ahora solo a los que pelean y a partir de 200. Al empezar se usan hasta 24 intentos (antes 10).
- **Combos:** entra enseguida si el rival esta tocado y cerca. Ya no lanza la ruta a ciegas contra un rival que ataca: puede esquivar o cubrirse.
- **MAX POWER:** la IA original, el agarre y el choque de rayos tambien respetan el freno del Blast 2. Si faltan 10 unidades de ki o menos para el Ultimate, se dan por buenas.
- **Uno contra varios:** la ventaja del que va solo en el sorteo sube y se corrige con lo que van ganando. Va antes a por el rival con menos vida y, con dos rivales encima, usa combos mas cortos y esquiva mas.
- **Aparcados:** el ajustador (7 variantes, ninguna aceptada; `cpu_tuner`) y las tacticas de la ronda 101 (`cpu_r101_use`).
- **Ira de Gohan** (`mod_r129_gohan.inc`, opcion `mech_gohan_rage`). Sustituye al aumento fijo de la Habilidad 2.
  - La barra sube con los golpes que recibe y da (un ataque cuenta una vez), con cada companero caido (mas si es Piccolo, Goku, Krilin, Videl, Goten, Chi-Chi o Pan) y con la Habilidad 2 (+35 %; desde el 65 %, estalla). Con menos del 40 % de vida sube el doble. Baja despacio si no hay accion.
  - Al llenarse, estalla. Como mucho tres veces por pelea, con 10 s de descanso.

  | Gohan | Mientras carga | Estallido | Dano recibido | Duracion |
  |---|---|---|---|---|
  | Nino | hasta +6 % | +36 % | -5 % | 10 s |
  | Joven, SSJ | hasta +5 % | +33 % | -5 % | 12 s |
  | Joven SSJ2 | hasta +5 % | +34 % (tecnicas +8) | -8 % | 12 s |
  | Futuro | hasta +5 % | +34 % | -8 % | 13 s |
  | Adulto, GT | hasta +4 % | +24 % | -5 % | 13 s |
  | U.20, FnF, Super | hasta +4 % | +26 % | -5 % | 13 s |
  | Gran Saiyaman | hasta +3 % | +20 % | -5 % | 12 s |
  | SSJ4 | hasta +4 % | +22 % | -5 % | 12 s |
  | Definitivo | hasta +6 % | +24 % | -8 % | 16 s |
  | Bestia | hasta +6 % | +32 % (tecnicas +8) | -10 % | 15 s |

  - Entran cinco Gohan que no tenian mecanica: 284, 246, 250, 613 y 723.
- **Barras:** la mecanica (o el Kaioken) y el aguante de la forma van en un solo marco: arriba la barra gruesa, debajo una linea fina y un unico texto con lo mas urgente. Opcion `hud_one_frame`. Goku Black tiene barra de Zenkai.
- **Cierre en Combate libre:** un luchador con los datos danados ya no cierra el juego al leer sus parametros.
- Todo se apaga en red y en repeticiones. Pruebas en `port/tests/r129/`: reglas puras (32), cerebro real de la CPU (10) y Gohan (6).
- Pendiente de medir: que la CPU gane mas con esto. Las pruebas demuestran que aprende y que guarda bien lo aprendido; si pelea mejor lo dira la prueba de campeon contra aspirante.

### Ronda 134: el Traje 4 de Goku (GT) (24-12-2026)

- **Goku (GT) Traje 4, por fin elegible** (`mod_costume_r88.h`). Se anuncio en la ronda 49, pero la tabla del juego solo da tres trajes a Goku (GT): tenia las reglas del Kaioken y no se podia escoger. Ademas habria llevado el cuerpo del Traje 1.
- Es el Traje 3 en todas las formas (aspecto, tecnicas y fusiones), con **Estado Kaioken hasta x20** en la base, el SSJ y el SSJ4 Full Power. El Full Power es una forma aparte, a la que se llega desde el SSJ4. No tiene el Ozaru Dorado: del SSJ3 pasa al SSJ4.
- Es un Goku GT que ya domina el SSJ4: cinco veces el poder del Traje 3 en todas las formas, porque lo que ha crecido es su base. **Base 6.250M, SSJ 312.500M, SSJ3 2.5B, SSJ4 25B, SSJ4 Full Power 50B.** Con el Kaioken x20 llega a 1.000B: por encima del Blue (550B) y por debajo del Blue Perfecto (5.500B).

### Ronda 133: las tacticas de Ultimate AI en la CPU, L3 en la camara de espectador y tres cierres (23-12-2026)

- **Tacticas del mod «Ultimate AI» de Sparking! ZERO, con los movimientos de BT3** (`mod_r133_tactics.inc`, `ai_r133_*.h`; interruptor general `cpu_r133`). Las ideas son del autor de ese mod; no hay codigo ni archivos suyos. Reglas programadas por Neon; probabilidades, alcances y tres fintas de Gemini. Cinco bloques, cada uno con su interruptor en `bt3_settings.txt` (1 encendido, 0 apagado):
  - `cpu_r133_punish`: responder a una tecnica lejana, cortar rafagas y las aperturas a las que los castigos de la ronda 126 no llegan.
  - `cpu_r133_defense`: evitar los golpes cargados en vez de cubrirlos, rodear un rayo largo, elegir guardia o desaparicion segun el Ki y no vaciarlo en cadenas de desapariciones.
  - `cpu_r133_feints`: catorce fintas de dos o tres pasos, con 4-5 s de descanso, que se cortan en cuanto el rival responde.
  - `cpu_r133_finish`: rematar, un plan variado cuando el rival esta en el suelo, MAX POWER, tecnicas de Blast 1 en su momento y ningun especial contra una pared.
  - `cpu_r133_tag`: cuando dar el relevo (nunca a un companero en peor estado) y reservas guardadas para fusionarse, 15 s como mucho.
- **Cada tactica se decide una vez por cosa vista**, tras el retraso humano, o cada 0,7 s en neutral.
- **Aprende cuando usarlas** (`cpu_r133_learn`). Cada resultado se compara con las veces en que la tactica salio elegida y su probabilidad dijo que no: asi se sabe si ayuda de verdad. Mueve la probabilidad hasta 10 puntos por situacion y personaje. Se guarda en `bt3_cpu_tactics_r133.txt` y el entrenador sin pantalla junta lo de todas las copias.
- **Examen por bloques** (`cpu_r133_exam`): peleas emparejadas con y sin cada bloque; `tests/r133/judge.c` da el resultado.
- El examen de los cinco bloques (3160 parejas de peleas sin ventana, mas de 520 por bloque, misma pelea con y sin el bloque; diferencia en tantos por mil de vida):
  - Castigos -15 +-8: empeora. Relevos -8 +-8 y no da variedad. Los dos quedan apagados (`cpu_r133_punish`, `cpu_r133_tag` a 1 los encienden).
  - Defensa +4 +-8, fintas 0 +-8, remates -6 +-9: sin diferencia clara en fuerza; siguen encendidos por la variedad (defensa y remates).
  - Todos a la vez -5 +-8 en fuerza, y las acciones se repiten un 5 % menos. Los tres que quedan no se han medido juntos.
- Cierres que salieron en el examen, arreglados: un traje que el luchador no tiene (copias del Dr. Lychee) leia las animaciones como cuerpo al romperse la ropa; el Traje 6 roto de Trunks (U.16/18) Super Saiyajin no trae la pieza raiz y la sombra la leia; una cadena de efectos hacia un rival fuera del mundo paraba el juego 15 s.
- **L3 en las peleas de CPU contra CPU.** Se empieza con la camara de espectador. Cada L3 pasa a la vista de un luchador en pie y, tras el ultimo, vuelve a la de espectador. Antes el cambio se hacia pero la camara nueva lo tapaba.
- **Cierre al cargar a Raditz Gran Mono (353).** Su banco de voz viene cortado en el propio mod (280 KB de 473). Ahora se detecta y se usa la voz de reserva.
- **Cierre al hablar algunos personajes de mods.** 829 archivos de modelo conservan el indice de los movimientos de boca, pero no todos sus datos. Las lineas danadas se descartan al cargar el modelo.
- **Cierre al dibujar.** Visto una vez en unas 1000 peleas: la direccion de una lista de texturas aparece con un bit cambiado. Se comprueba y se rehace antes de usarla, y queda escrito en el registro. **La causa sigue sin conocerse.**
- **«Forma al limite» en personajes que no pueden caer** (`wear_r133.h`). Zen Buu llego al final de la barra 553 veces sin perder nunca la forma: toda forma de nivel 3 o mas se desgastaba, aunque no hubiera otra inferior a la que volver. Ahora una forma sin salida hacia abajo no se desgasta ni gasta Ki por ello. Tampoco Buu con Gotenks o Gohan absorbido, las quintas formas de Freezer y de Cold con Ginyu ni King Cold gigante, igual que sus formas hermanas. Vegeta (Daima) SSJ2 se quedaba atascado en el limite por encima del 40 % de vida: ahora baja a SSJ o a base.
- **Tres cierres mas, vistos en el examen sin pantalla (unas 1000 peleas).** Un luchador cuyo modelo se rechaza al cargar (se leia para elegir el color del aura), una pieza de un efecto de tierra que no se pudo crear, y una escena con camara cuyo personaje cambia de forma a mitad: su animacion ya no esta en memoria, asi que la escena termina ahi y queda en el registro.
- **Peleas paradas: la causa** (`ai_change_strand.h`, `btl_char_ctl_b.c`). Mientras se carga un modelo (transformacion o ropa rota) el tiempo del combate se detiene hasta que su luchador confirma el cambio. Una esquiva podia sacarlo de esa escena y nadie confirmaba. Ahora esas esquivas no se disparan en medio de una escena, y un cambio abandonado se termina solo (1,5 s fuera de la escena, 12 s dentro). En uno contra uno, el atacante ya no espera a un rival que salio de la combinacion.
  - La caida de forma se ejecutaba en cada fotograma y volvia a empezar antes de pedir el modelo (7229 veces en una tanda). Ahora va de una en una, y tras tres sin cambio espera un minuto.
  - Dos luchadores que cambian de forma a la vez se esperaban el uno al otro: la escena de uno congelaba al otro, y se soltaba a los 12 s. Ahora, a los 2 s (menos en Historia).
  - Medido sin ventana con los personajes que mas se paraban: antes 14 avisos de 10 s en 37 peleas; ahora 0 en 84. Desde la 133f actua tambien en red y en repeticiones, y en Historia con mas margen (10 s; 30 s dentro de una escena) y nunca mientras la escena del capitulo manda sobre ese luchador. En red y en Historia no se ha podido probar jugando.
- **Luchadores separados en esquinas opuestas** (`place_r133.h`). Algunas tecnicas de mods no traen sitio para todos los mapas en su tabla de escenas, y el juego leia datos ajenos: los dos luchadores se quedaban sin posicion valida y la pelea no avanzaba. Ahora se respeta el final de la tabla y se comprueba tambien el angulo. Ademas, si una posicion deja de ser un numero, el luchador vuelve a su ultimo sitio bueno.
- **Animaciones que faltan** (`plat_motion_donor.c`, `motion_donors.h`, `make_motion_donors.py`). Algunos personajes tienen movimientos vacios en su archivo y quedaban con los brazos en cruz. Ahora los toman de otro personaje que tiene la misma tecnica, ajustados a su altura, sin copiar ni cambiar ningun archivo: la tabla solo guarda numeros de archivo.
  - En los 3320 pares de modelo y animacion hay 118 tecnicas con golpes sin animar: 106 toman los de otro personaje con esa misma tecnica y el resto los de una tecnica del mismo tipo.
  - Tambien los lanzamientos en picado y el gesto del Blast 1, que casi ningun archivo trae.
  - Son animaciones prestadas, no las originales de cada personaje: el golpe puede no coincidir del todo con su efecto. Si nada sirve, queda la postura normal. El registro lo apunta (`motion missing ... borrowed from file`).
  - Un cuerpo sin ninguna animacion cargada todavia usa su postura de pie en lugar de los brazos en cruz.
  - `BT3_GS=1` con `BT3_SHOT=<n>` y `BT3_SHOT_BORROW=<fotogramas>` guarda imagenes de esos momentos sin abrir ventana.

### Ronda 132: entrenar sin pantalla, combos que siguen y una camara para mirar (23-12-2026)

- **Entrenar la CPU sin pantalla** (`port/tools/entrenar.py`, «Entrenar la CPU sin pantalla.bat»). Abre varias copias del juego sin ventana ni sonido, junta lo que aprende cada una y publica el resultado en el juego, solo con el juego cerrado. Con 3 copias, unas 600 peleas por hora (en pantalla, unas 100). Necesita Python. Se para cerrando la ventana y sigue otro dia donde lo dejo.
- **Una prueba que no se mueve** (`ai_r132.h`, `mod_r129_learn.inc`). Antes, el aspirante seguia aprendiendo mientras se le examinaba. Ahora se mide una copia congelada y tiene que ganar al campeon, repetirlo con 80 parejas nuevas y no perder con claridad contra ningun rival de la liga: seis estilos (agresiva, a distancia, contragolpe...) y hasta ocho campeones anteriores. Simulado: sin mejora real se corona por error menos de un 1 %.
- **Repeticion de pareja en el mismo escenario.** La vuelta con los bandos cambiados sorteaba otro escenario y metia ruido.
- **Seguir el combo** (`follow_r132.h`, `mod_follow.inc`; opcion `combo_follow`, encendida). Tras soltar un agarre o ganar un choque hay medio segundo: Dash persigue y golpea, Blast aparece junto al rival y golpea. Cuesta Ki (12000 y 20000; mas la segunda vez), hace un 80 % de dano (55 % la segunda) y son dos por combo como mucho. El que vuela puede recuperarse con Guardia por 10000 de Ki. La CPU lo usa segun la dificultad. Fuera: red, repeticiones, historia, modos Grand y gigantes.
- **Camara de espectador** (`cam_r132.h`, `mod_spectator.inc`; opcion `spectator_camera`, encendida). En las peleas de CPU contra CPU encuadra a los dos rivales y cambia al duelo mas interesante. En tecnicas y choques vuelve la camara del juego. Se puede fijar a un luchador.
- **Dos cierres arreglados** (`EftShot_Start`, `BtlTaskList_AddFirst`). Al transformarse en plena pelea, una tecnica podia cambiar de tipo y quedarse con el grupo de efectos del anterior; al lanzarla, el juego se cerraba. Ahora esa vez no sale y se devuelve el Ki. Aparecio entrenando: 2 cierres en unas 150 peleas.
- **Comprobado:** 212 registros sin pantalla frente a 450 en pantalla dan la misma duracion (125 y 129 s), los mismos golpes (15 y 17) y las mismas ocasiones (12 y 13).
- **Sin comprobar en pantalla:** la camara, los avisos y el aspecto de los combos; se han medido con peleas reales sin ventana. La CPU aun no ha coronado a ningun campeon: que juegue mejor por lo aprendido sigue sin demostrarse.
- **Cierre arreglado:** Pumbukin Ozaru (592) y Tottepo Ozaru (594) leian como retrato un archivo de 80 KB en un hueco de 4 KB y danaban la memoria. El entrenador deja activado el comprobador de memoria y vuelve a abrir la copia que se cierre.
- **Creditos.** Neon: maquina de los combos, director de la camara y tabla de estilos. Gemini: critica del plan, liga de rivales y ritmo de los planos. Ideas de estudio: oice, IndexAI y la camara de NauTaro (DBZ BT4 Tag Team Decomp).

### Ronda 131: ragdolls activos, persecucion en equipo y una CPU que va a reanimar (23-12-2026)

Tres ideas y un arreglo del fork de tehmufti, «Budokai Tenkaichi 3 Tag Team Mod (PC Recomp)» Beta .8 (GNU AGPL 3, la misma licencia que este repositorio), adaptados a nuestros luchadores, objetivos y ayudas.

- **Ragdolls activos** (`port/src/gs/active_ragdolls.c`, `port/physics`; opcion `active_ragdolls`, **apagada** de serie; F1 > Video > Efectos). Quien sale despedido o lanzado rebota y rueda con fisica real (MuJoCo 3.3.7). Sin aguante, o con un 30 % de vida o menos, se tambalea y puede caer, asi que afecta a la pelea. Hasta 10 luchadores. Fuera: gigantes, historia, red, repeticiones y peleas automaticas. La simulacion va en la carpeta `physics` junto al juego; si falta, quedan las reacciones de siempre. Con ella encendida no actua la opcion antigua de reacciones fisicas.
- **Persecucion en equipo** (`port/src/mod_team_chase.inc`; opcion `team_chase`, encendida). Con mas de dos luchadores, un golpe que manda volando a un enemigo abre una cadena: el companero lo persigue y lo golpea, luego el primero, por turnos, y al final uno lo levanta y el otro lo clava en el suelo. El jugador pulsa Cruz en su turno y Triangulo para el remate. Quien la abre paga un 10 % de Ki y despues hay 6 s de descanso (todo ajustable). Los golpes y el dano son los del propio juego. No participan gigantes, ni hay persecuciones en red, repeticiones, historia o parejas de medida del aprendizaje.
- **La CPU va a reanimar** (opcion `cpu_revive_seek`, encendida). Antes solo reanimaba si ya estaba al lado del caido. Ahora decide si va segun la dificultad, su vida, la distancia y si alguien la ataca; se mueve con sus propios controles, rodea o sobrevuela obstaculos y lo deja si la golpean. No va si hay un enemigo junto al caido.
- **La CPU recuerda quien le hace dano** (`ai_r131.h`, opcion `cpu_grudge`). Al elegir rival solo contaba a quien la golpeaba de cerca; quien disparaba desde lejos quedaba tranquilo. Se olvida en 8 s.
- **Dos agarres a la vez.** El juego unia al ultimo que agarra con el ultimo agarrado, aunque fueran de parejas distintas. Ahora cada uno va con su rival.
- **Sin comprobar en pantalla:** el aspecto de los ragdolls y de la persecucion, y como se notan en combates largos. La biblioteca de fisica se ha probado por separado con un esqueleto de prueba (2 y 10 luchadores, 1500 pasos, datos corruptos): 0,4 y 2 ms por paso.
- **No incluido del mismo fork:** los ataques en pareja con guion (Goku y Piccolo, fusion de Goten y Trunks...) y el Royal Rumble de 30 luchadores. Dependen de su medidor de equipo, de sus menus y de su carga de personajes.

### Ronda 130: fallar cuesta, entrenar aparte y peleas que ya no se quedan a medias (23-12-2026)

Sale de los registros de 225 peleas automaticas con la ronda 129. El aprendizaje guardaba y puntuaba bien, pero el primer aspirante perdio su prueba (-58 por mil en 42 parejas) y el segundo iba empatado (-7 +- 25 en 69).

- **Aprendizaje** (`ai_r130.h`, `mod_r129_learn.inc`).
  - Un ataque que no toca a nadie ahora resta (antes valia 0). Tras tres fallos seguidos con la misma opcion contra el mismo rival, baja a la mitad, a la cuarta parte y a la octava; con cinco golpes fallados entran agarre, ki y tecnica.
  - Las parejas van de tres en tres: dos se miden y una es de entrenamiento, con los dos bandos aprendiendo y tres de cada diez elecciones dedicadas a la opcion menos probada. Las parejas medidas ya no exploran.
  - La prueba pide 80 parejas como minimo y la misma seguridad para perder que para ganar. Simulado con el ruido de las peleas reales: una mejora de 60 por mil se corona en unas 110 parejas; sin mejora, se corona por error un 5 %.
  - Perder una prueba ya no borra todo: queda una cuarta parte, o lo que sepa el campeon. El registro de la ronda 129 se conserva a medio peso y su prueba empieza de nuevo.
  - En las peleas normales manda la CPU anterior hasta que lo aprendido gane una prueba.
- **Rutas que fallan** (toda la CPU). Cinco combos seguidos al aire contra el mismo rival y prueba, por turnos, tecnica, rafaga de ki o paso lateral (en un registro, 35 de 36 combos iguales no tocaron a nadie).
- **Uno contra varios.** Solo cuentan los sorteos igualados, la ventaja del sorteo se ajusta mas deprisa y el que va solo busca al rival separado del resto.
- **Salida del ring con mas de dos luchadores** (opcion `ring_out_only_him`). El juego solo miraba a los dos primeros y terminaba la pelea entera, en todos contra todos sin ganador (8 «empates» de 225). Ahora queda fuera el que se sale y los demas siguen.
- **Peleas paradas.** Una tecnica que dispara y no termina se suelta a los 15 s. En las automaticas, si nadie se mueve, los luchadores se sueltan a los 10 y a los 20 s, y el registro apunta que hacia cada uno.
- **Cierre.** Los efectos que se dibujaban sin comprobar si su paquete tenia datos (causa del cierre en `EftRingShot_Draw`) ahora se saltan.
- **Gohan.** La primera ira se llena el doble de rapido; las siguientes, igual que antes.
- **Sin comprobar en pantalla:** la salida del ring con varios, el aspecto de la ira y que las peleas congeladas se recuperen. Que la CPU gane mas sigue sin demostrarse hasta que un aspirante venza.

### Ronda 135: Dragon Ball New Hope y los what-if (24-12-2026)
- **16 personajes de New Hope** (fan-manga de Burichan, @dbnewhope): Goten por edades, Krillin y Krillin androide, Gohan y Goku del Futuro, Vegeta y Trunks del Otro Mundo, Cell, Janemba, Bojack y Dabura Majin, Kirano y otros.
- **37 personajes what-if**, basados en ideas de Brokoly, Hyourinjutsu, Hyoutsu y otros canales: Goku Black, Vegeta Kaioken, Saibai, Baby, Baby Vegetto Black, Gokhan, Goku y Vegeta por sagas de Super, Bardock, Raditz, Yamcha, Gohan, Goten, Gotenks, Freezer, Cell, Majin Buu, Piccolo, Turles, Vegetto, Gogeta, Goku GT SSJ Blue 4 y más.
- En total, 316 formas y 713 combinaciones de forma y traje (ids 828-1143). Todas tienen retrato, miniatura y traje dañado propios.
- **Mecánicas:** cada forma toma de un luchador del plantel su desgaste, Kaioken, furia, regeneración, golpes y forma de pelear de la CPU. Los golpes y técnicas son del plantel, con nombre propio.
- **Mecánicas del plantel en los nuevos:** Estado Kaioken unido a sus formas Kaioken, orgullo Ultra Ego en los Ultra Ego, absorción de Moro en Bojack y Metal Cooler con Moro, ira de Gohan en Gohan, Gohan del Futuro, Gokhan, Truhan, Gohanks y Pan, furia en Raditz y Piccolo iracundos, y absorción de golpes en Saibai. Goku Black (What-If) tiene dos trajes con la misma ropa y el mismo poder: el Traje 1 lleva el Zenkai de los Black comunes y el Traje 2 el Zenkai Potenciado, sin tope, del Traje 6 de Goku Black.
- **Fusiones de los what-if, solo con sus trajes** (como Goku Black con Zamasu; las del plantel no cambian). T = Traje:
  - Goku (Sagas Super) T5 + Vegeta (Sagas Super) T4 o T5: Vegetto T3. Con Vegeta Kaioken T6: Vegetto T4. Con el Supremo Kaiosama: Goku y Shin.
  - Goku (Sagas Super) T6 + Vegeta (Sagas Super) T6 o T7: Gogeta T3 (danza).
  - Goku (DEATH BATTLE!) + Vegeta Kaioken T8: Vegetto T5 o Gogeta T4.
  - Vegeta Kaioken T1 + Goku (Medio): Vegetto T1. Vegeta Kaioken T3 + Goku (Fin): Vegetto T2 o Gogeta T1.
  - Gohan (What-If) T2 o T3 + Goku (Fin): Gokhan T1 o T2.
  - Goten (What-If) + Trunks (What-If), cada uno con el mismo traje (T1 a T7): Gotenks (What-If) con ese traje.
  - Gohan del Futuro T4 + Trunks del Futuro T3: Gohanks. Gohan del Futuro T6 + Trunks del Futuro T5: Truhan.
  - Goku Black (What-If) + Baby (What-If) T3 o T4: Baby Vegetto Black T1 o T2.
- **Apartado Fusiones en la selección:** START sobre un personaje abre la lista de sus fusiones: con quién, con qué traje de cada uno, si es danza o Potara y quién sale. Arriba y abajo recorren la lista, L1 y R1 buscan otro personaje con fusiones y START la cierra. Incluye también las del plantel.
- **Fusiones equivocadas del plantel quitadas:** salían por leer mal los datos. Entre ellas: Vegeta (Super) + Super Garlic Jr. (Vegetto), Gohan + Trunks del Futuro (Majin Buu), Goku Super Saiyajin Dios + Abuelo Gohan (Tapion), Gohan GT + Uub, y Goku Daima + Gohan Definitivo.
- **Cierre arreglado:** los modelos de algunas técnicas se leían con un tamaño falso y podían estropear la memoria de otros modelos.
- **Orden:** los what-if y New Hope van seguidos en la selección, entre las fusiones What-If y el Multiverso. Hasta 16 formas por personaje (antes 10).
- **Color del aura arreglado, también en personajes de antes:** los Blue y Ultra Instinto traídos de Beta 2.5 usan otra numeración de colores. Sin «Auras brillantes» salían con llama dorada; con ella salían bien, pero los Super Saiyajin clásicos salían azules. Ahora coinciden en los dos casos.
- Los modelos no van en el repositorio.

### Ronda 136: repaso de los what-if y New Hope
- **Trunks (What-If), nuevo:** el del presente, pareja de Goten traje a traje: niño, Fin de Z, adulto, Super Hero y el entrenado por Whis (idea de Dragon Ball Kakumei), con SSJ, SSJ2, SSJ3, Definitivo, Dios y Blue. Goten y Gotenks (What-If) tienen las mismas formas; Gotenks lleva siempre su chaleco de Metamor.
- **Goku (Sagas Super):** T3 y T4 con su traje de saga; T7 y T8 con Ultra Instinto Dominado entre Señal y Definitivo. **Vegeta (Sagas Super):** cada saga con su traje, también en Blue Perfecto.
- **Vegeta Black:** SSJ, SSJ2, SSJ3 y Dios, con la ropa de Black. **Gohan del Futuro (New Hope) T3:** SSJ antes del SSJ2.
- **Trajes de resucitado, sin aureola (New Hope):** Vegeta, Piccolo, Krillin, Tenshinhan, Yamcha y Chaoz.
- **Modelos rehechos:** Bardock y Yamcha con Ultra Instinto, Raditz, Nappa y Turles SSJ3, Raditz Iracundo, Baby Vegetto Black, Goku y Shin, Bojack con Moro, Freezer supervillano, Gohan del Futuro Bestia, Trunks Dios Definitivo, Goten SSJ3, Tenshinhan T6 y los cuerpos de Goten y los dos Krillin de New Hope.
- **Formas en la selección:** con más de 9 formas la lista pasa a 4 o 5 columnas; antes la última fila quedaba tapada por los equipos (Ultra Instintos de Goku DEATH BATTLE).
- **SSJ3 de Goten, Trunks, Turles y Vegeta Black:** cabeza SSJ3 completa; antes no había cráneo tras el flequillo y se veía de perfil. Goku y Shin tiene un cuello propio y cerrado.
- **Super Baby 1 en pose de T en la selección:** su modelo original trae dañado el movimiento de reposo; ahora se muestra una copia con el de Baby.

### Ronda 137: Beerus, Kaioken x20 y modelos rehechos
- **Beerus:** siete trajes con el mismo modelo: 5T, 60B, 70B, 200B, 400B, 1.000B y 5.000B. El de 200B ya existía, pero el selector solo contaba tres trajes y no se podía elegir.
- **Lista de formas completa:** admitía 8 y las demás se perdían; ahora 16. Afectaba a 14 familias, entre ellas Goku DEATH BATTLE (Ultra Instinto, Dominado y Kaioken x100).
- **Kaioken x20:** Goku (Sagas Super) en base, Goku (Super) en Blue y Goku Black (What-If) en base, SSJ4 y Rosé, este sin necesitar poca vida.
- **Goku (Sagas Super) T3:** sin SSJ2.
- **Vegeta (Sagas Super) T8, Dios Evolution:** la cabeza del Blue Evolution en rojo sobre la armadura azul de sus otras formas; el roto es ese mismo traje destrozado.
- **Raditz (What-If):** SSJ3, Iracundo, Señal del Ego (modelo propio) y Ultra Ego rehechos.
- **Baby (What-If):** Dios y Ultra Ego con pelo propio en lugar de un cambio de color.
- **Goten (New Hope):** cuerpo de adulto fuerte en los Trajes 2 a 7 menos el 4, sanos y rotos.
- **Miniaturas nuevas:** Vegeta Kaioken y Bardock (What-If).
- **Pelo con sombra casi negra:** corregido en Raditz SSJ3 y Ultra Ego, Goku Black Dios, Goku Sagas Dios, Vegeta Black Rosé, Gogeta Evolution, Gohanks Bestia, Goku y Shin, y Bojack con Moro.

### Ronda 138: Goten y Trunks hasta el Dios, Kaioken por escalones y Baby
- **Goten, Trunks y Gotenks (What-If), Traje 6 nuevo:** la ropa del anterior, con SSJ, SSJ2, SSJ3, Definitivo y Dios como tope. Base y Dios: Goten 150M y 80B, Trunks 160M y 82B, Gotenks 1.500M y 1.200B. El Traje 6 de antes, con Blue, es ahora el 7. Cada pareja se fusiona en el Gotenks de su mismo traje.
- **Goku DEATH BATTLE:** Estado Kaioken x20 en todas sus formas; Blue Kaioken nuevo (x20 a x50); Dominado Kaioken (x30 a x50) y Dominado Kaioken al límite (x60 a x100). Los escalones por encima del primero gastan vida.
- **Vegeta Black:** Estado Kaioken x20 en todas sus formas; sus transformaciones Kaioken suben de x10 a x20 con cualquier vida.
- **Baby (What-If):** el Dios y el Ultra Ego llevan otra vez el pelo de Super Baby 2; el Ultra Ego, más alto y con los colores del de Vegeta.
- **Kaioken con poderes de miles de B:** desde 4.500B, cualquier escalón contaba como el máximo (9T); ahora multiplica lo que dice. La misma cuenta se corrige en Ultra Ego, Zenkai, Moro y Broly.
- **Sombra del pelo:** 13 modelos de la ronda 137 lo tenían siempre a oscuras; ahora pasa de luz a sombra como el resto.
- **Formas añadidas después:** su número va al final de la lista y nadie cambia de número; se conservan el aprendizaje de la CPU, las miniaturas y los equipos guardados.

### Rondas 178 a 208: historia de Budokai Tenkaichi 2, torre, ataques combinados, aspecto anime y luz ambiental

Guía para quien lo integre: `docs/port/rounds_178_184.md`.

- **201, 4.502 ataques combinados y repaso:** de 30 ataques con colocación propia se pasa a 4.502 (1713 parejas, 1923 tríos y 866 grupos). Cualquier pareja del roster tiene ya el suyo, por turnos. Los escritos a mano van siempre delante (`docs/PAREJAS.md`); después, los que salen de juntar parejas que ya se conocen (`docs/PAREJAS-AMPLIADAS.md`). Gana el que usa a más gente del equipo. El cambio de cuerpo de la CPU espera a que el rival esté descolocado y ya no se le olvida a medias; y una CPU solo lo ve venir una de cada tres veces (antes lo esquivaba casi siempre), también cuando lo lanza el jugador. En la historia de BT2, una escena solo se salta manteniendo START. En los duelos famosos el remate cinematográfico empieza con los dos luchadores en pantalla si están cerca; tras un golpe cuerpo a cuerpo el ganador ya no sale invisible ni con los brazos en cruz. El dibujo de los personajes con sombreado moderno se agrupa y pide mucho menos al procesador.
- **202, formas que no retroceden y cambio de cuerpo:** Goku (Fin) con el traje que acaba en Super Saiyan ya no llega a SSJ2 ni SSJ3 pasando por el Kaioken x20. La CPU no vuelve a su estado base por su cuenta para probar otra rama (`cpu_base_detour 1` lo devuelve). Cell, Freezer y Buu, y sus versiones, nunca caen a una fase anterior de su cuerpo: si la caída lo haría, bajan a la forma más cercana que no lo deshaga; el desgaste y el resto de caídas no cambian (comprobado en 2.855 formas y trajes). El cambio de cuerpo ya no lo frena la armadura de poder: se le puede hacer a cualquiera que no esté fusionado, y se sigue pudiendo esquivar. Su escena se ve entera: la cámara se perdía al cambiar el cuerpo y dejaba dos segundos de imagen lejana y oscura. Tagoma y Cold usan ahora la cámara de Ginyu, a la medida de cada cuerpo; el Cold gigante se queda con la del combate. Cuando un Ginyu de la CPU acierta un agarre al rival cuyo cuerpo quiere, sigue con el cambio de cuerpo en vez de perseguirlo; los que tienen el agarre rápido (Tagoma) lo buscan, los demás solo contra una guardia (`bc_grab`, en tanto por ciento). El menú de sagas admite portada para Super (`saga-super.rgba`, local).
- **203, Maestro Roshi, Traje 2:** ya puede pasar a su Máximo Poder. Su ficha viene de otro disco y llevaba a una copia antigua de esa forma, quitada por repetida; ahora los cuatro trajes llevan a la misma.
- **204, brillo en la selección:** con el aspecto moderno, el personaje en 3D del selector salía quemado (ropa amarilla, pelo negro en gris, sin sombras). El selector se dibuja «como una pelea» y se le colaba la luz de combate; ahora en los menús conserva el sombreado del juego. En la pelea no cambia nada.
- **205, pelo de los Ultra Instintos y Merus:** con el aspecto moderno, en pelea, la Señal y el Definitivo salían con el mismo gris claro. Ahora la Señal es gris oscuro y el Definitivo negro con filo plateado, como en el juego original; el Dominado sigue plateado. Merus (Mortal) pasa de Invitados a Dragon Ball Super, junto a Moro.
- **206, la historia de BT2 en español:** el disco americano solo trae inglés; los 2.204 diálogos y los 207 títulos de los capítulos están traducidos. Sale en español de serie y se cambia en Ajustes del mod, junto a las voces de la historia (`bt2_text`). El texto no va en este repositorio: aquí está la herramienta que lo pone (`port/tools/bt2/translate.py`); sin él, la historia sigue en inglés.
- **207, el definitivo que no salía, R3 para llamar y voces en japonés:** en MAX POWER solo las técnicas gastan ki, como en el juego original. El mod quitaba un poco con cada golpe fuerte y con la persecución en equipo, y como casi todos los definitivos piden la barra entera, ya no salían (se veía sobre todo en los débiles, como Roshi). En los ataques de un jugador, el compañero de la CPU ya no se une solo: se le llama con R3 mientras se lanza el definitivo o un Blast 2, o tras mandar al rival por los aires; entre la CPU sigue siendo automático (`assist_player_call`). Las voces de la historia de BT2, en japonés de serie (`bt2_voice`).
- **208, los modos dentro de «Jugar» y una CPU que se resguarda:** la Historia de BT2, la Torre, las Oleadas y el Royal Rumble están en el submenú Jugar. Antes de empezar cada modo se elige quién juega (tú o la CPU), cuántos pisos, oleadas o participantes (hasta 50, con 4, 6, 8 o 10 a la vez), la vida entre pisos y la saga de los rivales. Al completar luchadores se puede pedir un poder parecido (L2 y R2 en la revisión) y Cuadrado vuelve a sortear. Si juega la CPU, avanza sola y su récord va aparte; L3 cambia la vista (director, primer equipo, plano amplio, un luchador) y L1 y R1 pasan de luchador. El Royal Rumble acaba con su clasificación. La CPU con la forma bloqueada y en clara desventaja se aleja, carga ki, se cubre y vuelve cuando la recupera. Máquina Pilaf y General Blue ya pueden lanzar su definitivo: costaba más ki del que cabe en la barra.
- **209, Gogeta (U.18), cámara y arranque:** el Traje 4 de Gogeta es la fusión de Goku y Vegeta del Universo 18, con su nombre, su etiqueta y una forma nueva, Control Total (x1667, como ellos). En la Torre, las Oleadas y el Royal Rumble, cuando juega la CPU, L1 y R1 recorren a todos los luchadores. En el Rumble, el que entra ya no hereda el cansancio ni una transformación a medias del que cayó: por eso algunos no se transformaban. Combate por equipos, Todos contra todos y Observar guardan cada uno sus números. Con un paquete de texturas grande (186.000 archivos), la lectura inicial baja de 12 segundos a 1; START se salta todas las pantallas de créditos y X, una. Paletas corregidas en Gohan del Futuro Definitivo y otros trajes.
- **210, los ataques de Gogeta (U.18) Control Total:** tenía los datos de su estado base con las animaciones del Super Saiyajin 3. Ahora lleva un conjunto propio y completo, el de Super Gogeta: Teletransportación, Poder Definitivo, Big Bang Kamehameha, Embestida Definitiva e Impacto Destructor. El daño es el mismo de antes.
- **211, transformarse y fusionarse a tiempo:** veinte formas (Super Saiyajin 3, Control Total de Goku por R3 y otras) solo se podían tomar en escenarios con luna, un requisito que es de los Ozaru: ya no. La CPU mira también la quinta forma, la de R3; contra un rival diez veces más fuerte no espera más de un segundo ni descarta la forma más alta por falta de ki, y se fusiona antes. Gogeta (U.18) Control Total pasa a 1.200.000 de vida: tenía menos que su Super Saiyajin 3.
- **212, ataques que no salían y cuello de Goten:** 149 combinaciones de personaje y traje (de 10.266 ataques de rayo o ráfaga mirados) llevaban un ataque con las animaciones de otro, sin la marca que lo dispara: hacían el gesto, gastaban el ki y no salía nada (Trunks U18 Super Saiyajin, Trajes 6 y 7). Ahora la animación y los efectos se toman de quien sí tiene esa técnica; si no hay nadie, la marca se pone sola (`tech_fire_mark`, 1). Las listas de ataques rotos aprendidas empiezan de cero (`bt3_tech_fix212.txt`, `bt3_tech_broken212.txt`). Goten U18 transformado ya no tiene el cuello abierto visto de lado, sano ni dañado.
- **213, correcciones del autor:** de las nightly del 1 de enero (correcciones 1 a 3, de Pyrosea98): los dos especiales de Broly de Super, Traje 2, salen aunque el desgaste se haya comido uno o dos puntos de la barra llena, y el Ultra Ego de Vegeta (Super) conserva su Traje 7 al elegirlo desde la selección. No se ha tomado su cambio de bajada de forma por fatiga: el desgaste de esta versión se queda como estaba.
- **214, Bills por porcentajes:** el Bills clásico (60) pelea con una parte de su poder que sigue al rival más fuerte: 80 % de él, lo iguala al bajar del
  65 % de vida y lo pasa un 20 % al bajar del 35 %; contra los de más de 500B aprieta más, hasta el triple con los Ultra Instinto. Traje 1 de 0,001 % (50B) a 100 % (5T); los ocho trajes bajan hasta donde haga falta (mínimo 500 unidades) y ante los
  de menos de 50B se contienen más (40, 50 y 60 % del rival), para que la pelea sea pareja. Se llama «Bills (Poder Contenido)» (ronda 215).
  Ronda 216: **estados de ánimo**. Contento («¡ESTO SE PONE INTERESANTE!»): una buena racha de golpes o una forma más
  fuerte del rival; diez segundos subiendo la mitad más rápido, sin pasar de su meta. Aburrido («QUÉ ABURRIMIENTO...»):
  quince segundos sin un golpe; pierde media placa como mucho, y el primer golpe lo espabila. El ojo y el collar tienen
  una animación propia en cada uno de los ocho niveles; el de 0,001-0,01 % pasa a llamarse «Desganado». Todos notan solo el poder que usa en ese momento. Trajes 2 (1B) y 8 (1T) en los dos Bills; el de Super (429) es fijo.
  Barra propia: collar de cinco placas y ojo de gato. Ajuste `beerus_percent`.
- **214, eco del Dios:** Goku y Vegeta (Sagas Super), Traje 1: tras 15 s (Goku) o 10 s (Vegeta) en Super Saiyajin Dios, o al agotarse esa forma, el cuerpo
  se queda con su poder: base 110MM, SSJ 5,5B, SSJ2 11B y SSJ3 de Goku 44B. Ajuste `god_echo`. Ideas de las dos mecánicas: el usuario y Neon.
- **217, Bills en la parrilla:** el Bills clásico era un premio de Deseos y no salía hasta ganarlo. Ahora «Bills (Poder Contenido)»
  está abierto desde el principio, justo antes del de Super, y su deseo sale como ya cumplido.
- **218, Bills contra varios:** «Bills (Poder Contenido)» mide el poder de todos sus rivales juntos (con compañeros, solo su parte) y un poco
  del que aún guardan (25 % como mucho). Contra dos o más aguanta más y pega un 25 % más fuerte. Dos estados nuevos: **«Se acabó el juego»**, si lo
  abruman (12, 15 o 18 segundos según los rivales; se repite tras 30), con una onda que aparta sin dañar y un hueco final en que pierde el interés; y
  **«Destructor»**, a la tercera o por debajo del 30 % de vida, hasta el final. Recupera un 5 % y un 12 % de vida, nunca más del 20 % por pelea ni
  más de lo perdido en esa paliza. Ojo, collar y aura propios. Ajuste `beerus_serious`.
- **220, corrección 4 de Pyrosea98:** la lista de ataques de General Blue muestra «¡Chispa de motor cohete!» y las flechas arriba y abajo salen con los iconos del mando. Sus definitivos ya estaban desde la 208.
- **219, Bills desgastado:** contra tres o más, «Se acabó el juego» salta también al bajar del 60 % de vida aunque lo desgasten poco a poco (una vez por pelea). El
  informe de la CPU ya no cuenta como golpes los cambios de su barra de vida, y el aviso de «personaje retenido» espera a que acabe una fusión.
- **200, remate cinematográfico:** si una técnica derriba al último rival, el ganador se queda solo en pantalla en la pose del golpe y la cámara se le acerca a la cara; después sigue la escena de victoria de siempre. Vale para el jugador y para la CPU, en combates locales. Cuatro encuadres, uno propio para los duelos famosos (`dramatic_finish`). Idea y encuadre de Pyrosea98; sus cinco duelos con guion propio no están.
- **199, parrilla por sagas:** al entrar se elige saga (16, más New Hope) y solo salen sus personajes (`saga_menu`). L3 y L2 convierten a un rival en muñeco de práctica. Super Buu (Multiverse) pasa al final de los de su saga. Los mandos se asignan por su nombre, también en los torneos. De Pyrosea98.
- **198, vista del combate:** auras y temblor según el poder (`power_aura_fx`), cámara que no atraviesa paredes (`camera_clear_walls`) y cráteres que se pueden quitar (`match_craters`). De Pyrosea98.
- **197, esquivar con el cuerpo:** los que tienen Ultra Instinto y los ángeles esquivan con poses propias, sin perder el sitio (`ui_dodge_poses`). Solo cambia el dibujo, no cuántos golpes esquivan. Poses de Pyrosea98.
- **196, parar el tiempo:** Hit lo detiene un segundo (L3, 30.000 de ki) y Guldo mientras aguante su ki (L3 mantenido); la CPU también lo usa (`time_stop`). Base de Pyrosea98, ampliada a diez luchadores.
- **196, cambio de cuerpo:** es el definitivo de Tagoma (Ginyu) (Trajes 3 a 7) y de Cold poseído por Ginyu, como en el Capitán Ginyu, y da todo lo del cuerpo nuevo. Si va perdiendo, la CPU junta ki, llega a MAX y lo lanza cuando el rival está a tiro. Dos cambios por combate como mucho.
- **195, rendimiento:** menos trabajo al leer ajustes, texturas, archivos y terreno, y varios fallos de memoria corregidos. De Pyrosea98.
- **194, Torre, Oleadas e historia de BT2:** al ganar se pasa al piso siguiente (salía el menú de volver a luchar), se ve en qué modo y piso estás y, en la historia, cada luchador tiene solo las formas de su capítulo.
- **178, arreglos:** varios cierres al quedarse sin huecos de carga o de efectos, sonidos que se cortaban y texturas más nítidas de lejos (`look_aniso`).
- **179, sombreado anime:** los luchadores con luz y sombra de dibujo animado sobre el modo moderno (`look_anime`, de 0 a 100).
- **180, torre y oleadas:** rivales de un poder parecido al tuyo que suben piso a piso, sin repetir los últimos doce. Manteniendo L1 se suelta o se fija al rival (`manual_lock`).
- **181, escenarios por fases:** el Torneo del Poder se rompe con los definitivos: entero, mitad e islas. Los mapas son de mazafesia y se descargan aparte.
- **182, ataques combinados:** 1692 parejas (lista completa en `docs/PAREJAS.md`) con nombre y efecto propios (Goku y Gohan, C-17 y C-18, Trunks y Goten…); casi todo el roster tiene compañero. Un compañero libre y con ki se suma al definitivo. La CPU también lo hace, y valora más su definitivo si tiene al compañero listo.
- **183, Royal Rumble:** cuatro en el escenario; cuando cae uno, entra el siguiente hasta agotar la lista (`rumble_entrants`).
- **184, historia de Budokai Tenkaichi 2:** 24 sagas y 200 capítulos con sus escenas y voces (el disco trae otros 7 vacíos, que no se ofrecen), desde F1 > Partida. Hace falta el disco propio de BT2 (USA); no se reparte ningún dato suyo.
  - **Niveles de poder:** vida y poder del mod, como en la Historia del Dragón, pero la distancia entre los dos líderes se queda en una quinta parte y no hay blindaje por diferencia. El fuerte sigue siendo más fuerte y ningún capítulo es imposible.
- **185, Blast 2 combinado y luz más limpia:** las parejas también se unen al Blast 2: cada uno paga su ki, sin extra de daño y con 12 s de espera (`combined_blasts`). La CPU lo hace más cuanto mejor juega; tú, con R3. En el sombreado, la piel en sombra es dorada, los rosas siguen rosas y la luz del borde toma el color del luchador en vez de quemarlo en blanco.
- **185, más parejas:** tres efectos nuevos (el rival pierde una reserva, los dos absorben un 10 % de vida, 25 % más de daño si uno está casi sin vida) y, al final de la tabla, grupos amplios (saiyans, guerreros de la Tierra, villanos, dioses, universos…) y uno para cada cruce entre grupos: las 781.875 combinaciones de dos nombres tienen ataque.
- **185, animaciones de Zangya y Oceanus Shenron:** peleaban con los brazos en cruz porque `mods/pak3us3/05376.bin` era un modelo puesto en el hueco de sus animaciones. **Hay que quitar ese archivo de `mods`**: el del disco es el correcto.
- **186, luz del escenario:** los luchadores toman la luz del sitio (`look_stage_light`, de 0 a 100; necesita el sombreado anime): verde en Namek, cálida al atardecer, roja en el infierno, azul y más oscura de noche. El color fuerte va en la sombra y el borde; la piel sigue siendo piel. Los colores están medidos en la imagen de cada mapa.
- **186, blancos y negros limpios:** «Colores vivos» teñía de azul lo que no tiene color: el blanco de los ojos salía lila y el pelo negro, azul marino. Ahora se quedan neutros.
- **186, una sola luz para toda la escena:** en presentaciones, primeros planos y técnicas, el juego iluminaba a cada luchador desde la cámara. Ahora la luz viene de donde la pone el escenario, igual que en la pelea y en las sombras del suelo (`look_one_light`, de 0 a 100).
- **187, trajes de la historia de BT2:** cada uno lleva el que le da el disco. Gohan Definitivo pelea contra Buu de naranja y azul (salía de morado), Goku lleva la Tortuga contra Raditz y la ropa rota en Namek, y Gohan el traje de Gran Saiyaman sin casco contra Dabura. Trunks sin chaqueta y Krilin y C-18 de la saga de Buu no existen en el disco de BT3: se convierte su modelo del disco de BT2.
- **188, menú principal:** «Historia de BT2», «Torre», «Oleadas sin fin» y «Royal Rumble» son entradas propias, con sus récords. La historia tiene su pantalla de sagas y capítulos (los superados, y con qué nivel) y se vuelve a ella al acabar. Ya no hay que elegir el modo en F1; ahí quedan los participantes del Royal Rumble y las voces de la historia.
- **191, combinado sin pose y desgaste:** en el definitivo combinado, el compañero se pone a tu lado y ataca mientras cargas, sin quedarse posando; si ayudan dos, atacan los dos. Cell Super Perfecto aguanta 500 s, y los de New Hope y What-If 667 s, como un SSJ2 dominado (antes 67). Los SSJ2 no dominados aguantan 167 s (antes 111). Arreglado un cierre por un modelo de efectos con las texturas mal.
- **193, ataques de parejas, tríos y grupos:** 30 ataques combinados con colocación propia y por turnos (12 parejas, 10 tríos y 8 grupos, con las Fuerzas Ginyu de 3 a 5). El panel dice cuál sale y con cuántos. Si golpean a un ayudante se pierde su parte; si golpean al que lanza antes de disparar, se corta y se devuelve media reserva. El daño por ayudante no cambia. La CPU también los usa. Lista completa en `docs/PAREJAS.md`; se quitan en ajustes con «Ataques especiales de parejas, tríos y grupos».
- **193, remate en cadena:** si un compañero lanza al rival por los aires, hay un segundo para seguir con tu Blast 2. Una vez por lanzamiento. Se quita en ajustes.
- **193, sin quedarse congelado:** mientras otros hacen un definitivo, una transformación o una fusión, los que no participan siguen peleando.
- **192, telequinesis de Freezer:** Freezer Forma Final (Super) y Freezer (Kakumei) vuelven a levantar y lanzar las rocas en su segunda técnica. El juego les cargaba los efectos del Freezer clásico, que ahí lleva sus discos. Se ha revisado toda la plantilla: a nadie más le pasa.
- **190, el compañero ataca de verdad:** en el definitivo combinado, el compañero lanza siempre su propio ataque, en todas las parejas. Si una escena o un golpe se lo corta, lo repite en cuanto puede.
- **189, nivel de la historia de BT2:** Normal, Difícil y Muy difícil son ahora esos niveles de la CPU para los rivales de la historia, y mandan sobre el «Modo Muy Difícil» de F1. En los demás modos no cambia nada.
- **189, definitivos con formas que gastan ki:** en MAX POWER la forma ya no gasta ki. Antes, un definitivo que cuesta la barra entera (el Puño del Dragón de Goku SSJ3) no salía nunca, porque siempre faltaban los puntos que la forma acababa de gastar. El desgaste de la forma no cambia.
- **189, cierre en la vista previa del escenario:** cuando un bloque no cabe en la memoria del juego se toma de la del port, en todos los modos y no solo en la historia de BT2.

### Ronda 177: el dibujo en otro núcleo y el definitivo del Goku (DEATH BATTLE!) Blue

- **Dibujo en otro núcleo:** en las peleas, la imagen se prepara y se envía a la gráfica en un segundo hilo mientras el juego calcula el siguiente momento. Se quita en F1 > Vídeo, «Dibujar la pelea en otro núcleo» (`render_thread`). No se usa en los menús, en línea ni con la ventana de ajustes abierta.
- **Smooth motion cede cuando no da tiempo:** si el fotograma entero no cabe en su hueco, quita las imágenes intermedias en vez de frenar la pelea, y las devuelve tras 3 segundos con margen (`smooth_motion_yield`). Antes solo miraba lo que cuesta una imagen.
- **Memoria de texturas según la tarjeta:** entre 1 y 2 GB según su memoria (`gpu_texture_budget`, 0 = automático). Si la gráfica se atasca, se rebaja y se recupera poco a poco. Antes un solo atasco la dejaba baja para siempre.
- **Definitivo de los Goku Blue:** tardaba 5,5 segundos en salir y ahora carga como el de cualquier otro. Vale para Goku (Super), Sagas Super, Kakumei, DEATH BATTLE! (también su Blue Kaioken) y Goku y Shin. Además vuelve a ser su propio Kamehameha: el sustituto de la ronda 114 a veces hacía el gesto sin que saliera el rayo. Daño y coste, iguales.
- Para las pruebas: `BT3_GPU_OFFSCREEN=1` dibuja con la gráfica sin abrir ninguna ventana.

### Ronda 176
- **Invitado nuevo, el de la capa** (el último de la parrilla): ocho trajes de 20M a 150MM, cada uno con su forma, dos de ellos con una segunda que llega sola. Modelos propios, sanos y rotos, con retrato y miniatura.
- **Eclipse, su sistema:** pegando junta soles. Con medio sol abre su forma; con el sol lleno, su definitivo pega un 25 % más.
  - **Sombra:** transformado crece sola y más al recibir golpes. Pega hasta un 20 % más y encaja hasta un 28 % más. La Calma (segundo Blast 1) quita un 35 %.
  - **Sombra llena:** los Trajes 2 y 4 pasan a su otro lado 30 y 40 s, y vuelven agotados 12 s. Los Trajes 1 y 3 pierden la forma.
  - **Trajes con regla propia:** el 5 vive en la sombra; el 6 la domina; el 7 carga una técnica que atraviesa la guardia; el 8 recupera el 40 % de un golpe fuerte si no le tocan en 4 s.
  - **Volver a levantarse:** los Trajes 4, 5 y 8, una vez por pelea, con un 20 % de vida.
- **Barra propia:** un sol con sus rayos y una luna que lo va tapando hasta el eclipse.
- **CPU:** se calma a distancia, deja venir al otro lado cuando va perdiendo y guarda el definitivo para el sol lleno.

### Ronda 175
- **Aspecto moderno sin parpadeo:** con «Smooth motion» encendido, el borde de luz de los luchadores se perdía a trozos en las imágenes intermedias y el brillo parpadeaba. Ahora se coloca igual que el modelo en todas.

### Ronda 174
- **Kefla (Kakumei), Traje 1:** ahora también sale de Caulifla (Kakumei) con el Traje 1 o 3 y Kale (Kakumei) con el Traje 1 o 4, con los Potara. La pareja de los dos Trajes 4 sigue igual.

### Ronda 173
- **CPU en equipo** (de Normal en adelante, 3 luchadores o más):
  - **Entre dos rivales:** si la tienen cogida por los dos lados, sube o baja para salir y vuelve a elegir rival. Con poca vida, salir va antes que rescatar a un compañero.
  - **Papeles:** con poco ki y un compañero ocupando a los rivales, carga ella; solo una a la vez y nunca con un rival suelto cerca. Con ki, apoya a media distancia con ráfagas mientras el compañero pelea.
  - **Enlazar:** se une más al combo del compañero (40 / 68 / 85 % en Normal / Difícil / Muy difícil).
  - **Freno:** si el rival lleva 3 s encajando golpes seguidos (2 s si es una persona), no se une y le deja salir.
  - **En inferioridad:** va a por el rival con menos vida, no carga ki con ningún rival cerca y corta el combo si le llega otro.
- Ajuste `cpu_team_r173` (1).

### Ronda 172
- **Cargar ki descansa las formas un 40 % más rápido,** para ti y para la CPU, si no estás en una forma que se desgasta. El aviso cambia a «Descanso con ki» y la barra brilla.
- **La CPU te presiona cuando bajas a descansar** una forma más fuerte (40 / 75 / 95 % de las veces en Normal / Difícil / Muy difícil), salvo que tenga poca vida, que aún la dobles en poder o que esté en inferioridad.
- **La CPU no gasta la cura de la primera transformación con la vida casi llena:** espera hasta 5 s contra rivales de poder parecido.
- Ajuste `cpu_forms_r172` (1).

### Ronda 171
- **La CPU releva cuando se le acaba la forma** (combates por equipos con suplentes): con la barra al 30 % o menos, si ya bajó una vez o tiene la vida al 45 % o menos, y con un compañero en condiciones, le da paso en vez de bajar de forma (35 / 75 / 95 % de las veces en Normal / Difícil / Muy difícil). Los combates de la selección moderna no llevan suplentes: ahí no cambia nada.
- **En pareja:** si un compañero tiene ocupado al rival, aprovecha para bajar de forma antes (45 %) y no gasta una transformación contra un rival de su nivel. En inferioridad aguanta más la forma (22 %).
- Ajuste `cpu_team_r171` (1).

### Ronda 170
- **Las formas recuerdan su desgaste, para ti y para la CPU.** Al dejar una forma, su barra se queda como estaba y descansa mientras no se usa: 2,5 % por segundo en base, 1,8 % en una forma que no se desgasta, 1 % en otra que sí y 1,2 % en el banquillo. Los golpes paran el descanso. Hasta ahora volvía siempre llena, por un fallo desde la ronda 113.
- **Para volver a subir hace falta un 65 % de barra** (ajustable). Bajar se puede siempre.
- **El bloqueo de una forma que se rompe es de cada luchador**, no de todos los que tengan ese personaje. Al acabar, la forma vuelve con un 65 % como mínimo.
- **Aviso en pantalla:** «Forma descansando 48 %», «Forma bloqueada 23 s» y «¡Forma descansada!».
- **CPU, de Normal en adelante:** contra un rival de su nivel sube un paso cuando va perdiendo y espera antes del siguiente (20 / 15 / 12 s y un 12 % más de vida perdida). No gasta formas contra un rival casi vencido y se toma un respiro antes de responder a su transformación.
- En línea y en las repeticiones todo sigue como antes.
- Ajustes: `form_wear_fatigue` (1), `form_wear_min` (65), `hud_form_rest` (1), `cpu_forms_r170` (1).

### Ronda 169

- **CPU que juega como los expertos:** de más de cien peleas reales de la clasificatoria en línea, leídas instante a instante,
  salen sus combos (ráfaga, impulso corto o remate que deja seguir, y otra ráfaga), cómo se mueven, cuándo disparan y cuándo
  lanzan una técnica. La CPU los hace con los botones, como una persona, y con la tabla de remates de cada personaje, así que
  sirve para todos los del mod. Empieza en Normal y crece en Difícil y Muy difícil.
- **Defensa:** ante un golpe que llega volando aparece detrás o lo esquiva; guarda la habilidad para salir de un combo; no se
  lanza contra una ráfaga ajena: la bloquea y castiga.
- **En equipo:** no lanza técnicas con otro rival suelto cerca, salvo para rematar o si está a punto de caer; deja su pelea para
  socorrer a un compañero al que están pegando, con un descanso después; y se reparte los rivales en vez de amontonarse.
- **Medido** contra la CPU anterior, sin pantalla (± al 95 %): 1 contra 1 en Difícil gana el 64 % ±14 y hace el
  55,3 % ±5,0 del daño (47 peleas);  en Muy difícil, cerca del 52 % y el 51 % (114 peleas), sin diferencia demostrada; 2 contra 2 en Muy difícil, 57 % ±14 y 52,4 % ±3,9 (47).
  Las reglas de equipo por sí solas: 50 % ±12 y 52,7 % ±4,1 (62), sin diferencia demostrada.
- **Sin aclarar:** un cierre en una pelea de prueba (Quitela, Rumsshi y Vermoud, tras una técnica definitiva), no reproducido después.
- **Entrenar sin pantalla:** el entrenador afina ahora los 24 números de este estilo, con un juego para 1 contra 1 y otro para
  peleas con varios. Solo se queda lo que gana un examen en peleas nuevas (`expertos.py`, junto a `entrenar.py`).
- **Buscador de personajes** en la selección (L3 + cuadrado): por nombre, forma o traje, con sinónimos como «c18» o «ssj4».
- **Equipos guardados** (L3 + triángulo), de cualquier tamaño.
- **Lista de ataques** al mantener la carga, con botones y coste, en cada parte de la pantalla dividida.
- **Barras modernas y cámara moderna**, opcionales. **Aspecto moderno**, apagado de serie: no se ha podido comprobar en pantalla.
- **Modo PC modesto** (F1 > Vídeo): 1x, 30 imágenes por segundo y sin desenfoques; al quitarlo vuelven los ajustes de antes.
  Nunca se activa solo: con tirones sale un aviso, una vez.
- **Créditos:** las ideas del buscador, los equipos, la lista de ataques, el aspecto, las barras, la cámara y el modo modesto
  vienen de Tenkaichi3-PAL-Online, de PRODIGYBT3, y del port BT4decomp (AGPL-3.0).
- **Ajustes:** `cpu_expert_neutral` (1), `cpu_x_*` (sus números), `cpu_x_team` (1; por partes `cpu_x_veto`, `cpu_x_rescue`,
  `cpu_x_split`), `mod_hud_style` (6: barras modernas), `hud_moves` (1),
  `cam_modern` (0), `look_modern` (0), `modest` (0), `modest_auto` (0).

### Ronda 168

- **CPU contra técnicas de energía:** mientras el rival posa, el juego congela a su objetivo, y la CPU olvidaba ahí lo que
  había decidido. Ahora la decisión dura hasta que queda libre, espera si está ocupada y mantiene la guardia hasta que
  pasa el ataque, no hasta que acaba la pose. Solo da el paso lateral si le queda tiempo; si no, se cubre.
- **Lo que no cambia:** las mismas dudas, despistes y retrasos por nivel, y los que prefieren recibir el ataque. El juego no
  lee los botones de quien está congelado: lo que llega en el primer instante libre no se puede cubrir, tampoco una persona.
- **Medido** (208 peleas de prueba, un equipo con el arreglo y otro sin él): evita el 31 % de las técnicas que le llegan, antes el 18 %. La vida
  perdida y las victorias no cambian de forma demostrable.
- **Ajustes:** `cpu_energy_def` (1), `cpu_energy_log` (1 técnicas, 2 también bolas de ki, 0 nada), `cpu_r168_side` (pruebas).

### Ronda 167

- **Kale (Kakumei), Trajes 1 y 5:** iris turquesa en «Legendaria controlada», sana y dañada; antes el ojo quedaba en blanco.
- **Krillin androide (New Hope):** Kaioken x100 desde Máxima potencia (id 1255, al final para no mover a nadie), con
  «Kamehameha del último humano», «Asalto sin retorno» y «Genkidama del último Kaioken».
- **Gotenks (Kakumei):** Super Saiyajin Blue en todos los trajes.
- **CPU, qué forma toma** (`ai_r167_forms.h`): si ya es más fuerte no gasta barra; hasta 1,5 veces sube un escalón y
  otro solo si va perdiendo; de 1,5 a 5 la más barata que lo iguala; de 5 en adelante, directa a la que haga frente.
- **CPU, cuándo la deja:** solo podía bajar estando quieta, y así dejaba agotarse más de la mitad de las que perdía. Ahora
  baja en cuanto está libre, también a una forma más débil que el rival si conserva un quinto de su poder. No vuelve a
  subir sin unos 20 s útiles por delante (menos en las formas que ni descansadas llegan a tanto, y 10 para rematar).
- **CPU, forma a punto de caer:** lanza su mejor técnica; mientras la tiene bloqueada da el relevo o juega a la defensiva.
- **Golpe corto más común (0xC0) y 0xBD:** no se reconocían como golpe recibido. Lo aprendido hasta ahora pasa, una sola
  vez, a pesar la mitad.
- **Castigos:** el agarre, solo contra guardia o carga de ki, y ya no cuenta como bloqueado por estar el rival en guardia;
  no se golpea a quien ya está esquivando.
- **Registro:** `cpu form up`, `cpu form lost` (con el motivo), `cpu form rests` y `cpu last gasp`.
- **Medida:** 88 parejas de la misma pelea con los lados cambiados: gana las dos en 13, las pierde en 7 y reparte 68. No
  basta para afirmar que juegue mejor. Duraciones, bloqueo de 60 s y tope de 3 bajadas siguen igual.
- **Ajustes:** `cpu_forms_r167`, `cpu_form_leap`, `cpu_last_gasp`, `cpu_punish_r167` (1) y `cpu_r167_side` (0; 3 para medir).

### Ronda 166

- **Krillin (New Hope), Trajes 3 y 4:** vuelven a sus ojos originales, también en Kaioken x20. Los Trajes 1 y 2 y el
  androide conservan los del manga. El Traje 4 compartía modelo con el 1 y ahora tiene el suyo (30880 y 30881).
- **Trajes 1 y 4 dañados:** recuperan las heridas de la cara, que se habían perdido en la ronda 165.

### Ronda 165

- **Formas que a veces salían con el cuerpo de otro.** `mdl_valid` recorría también los huesos sin malla y buscaba su
  final en la memoria de detrás; según lo que hubiera allí, rechazaba el modelo entero y se quedaba el anterior
  (`gfxm_e_b.c`). Ahora se saltan los huesos vacíos.
- **Vegeta, Traje 4; Trunks y Gohan, Traje 5 (Kakumei):** cuerpos nuevos, con músculo y cuello propios, sanos y dañados.
- **Krillin (New Hope), normal y androide:** ojos rasgados y ceja pegada, como en el manga de Burichan (@dbnewhope). El
  androide lleva además el ribete negro del escote y el calzado negro con cordón amarillo. El resto de Krillin no cambia.
- **Goten (New Hope):** cara, cuello y proporción de la cabeza en sus trajes 1, 2 y 3.
- **Goku y Shin,** en sus dos formas, y **Vegeta Black,** en las seis: cuello, talla y encaje de la cabeza.
- **Pepino:** cara, cuello, ropa y melena ya no se separan ni parpadean al moverse.
- **Desgaste de las formas nuevas,** forma a forma y traje a traje (`mod_r165_wear.h`, generado por `train/wear165.py`):
  - Blue dominado, 11 min: Goku (Sagas Super) Trajes 7 y 8, Vegeta (Sagas Super) 6 y 7, Goku (DEATH BATTLE!), Bardock 7,
    Turles 5 y 6 y Gohan 5 (What-If). El Traje 6 de Goku sube a 1:40.
  - Goku y Vegeta (Kakumei): Blue 16:40; Blue Evolution 11 min y Furia de Vegeta 8:20.
  - Goten, Trunks y Gotenks con Blue, 2:47. Las Bestias de Gohan (Kakumei), Majin Buu, Gohan del Futuro y Gohanks, 1:51.
  - Golden de Freezer (Kakumei) 8:20 y el destructor 1:51; Golden entrenados 5:33; Saibai Dorado 67 s.
  - Ultra Ego, Señal e Instintos que no se gastaban ahora se gastan (1:51 o 2:47), y los Kaioken sobre ellos, 33 o 42 s.
- **Repaso general** de What-If, New Hope y Kakumei en la parrilla real: melena de Pan Bestia partida, cinta de Bardock
  Ultra Instinto que asomaba entre el pelo y cuello del Saibai dorado con armadura.

### Ronda 164

- **Un ala negra.** Una sola pieza de un modelo (todo lo que cuelga de un hueso) no puede pasar de 256 KB: al
  cargar, `MdlTex_RebaseChain` solo coloca las texturas de ese primer trozo y lo demás sale negro. La cabeza del invitado con rueda pesaba 348 KB y su
  segunda ala caía fuera. Ahora pesa 240 KB en sus ocho trajes, sanos y rotos, con el mismo dibujo.
- **Su rueda.** Cuelga del hueso 0x33, que el juego dibuja translúcido porque es el cristal de los rastreadores. Una
  pieza de 64 KB o más en ese hueso se dibuja ahora sólida (`gfxm_d_c.c`); rastreadores y gafas siguen igual.
- **Brillos equivocados.** El juego da una segunda pasada que suma un brillo a hombreras, espadas, pendientes o la
  corona de Freezer. La cabecera del modelo dice qué textura es ese brillo, y las piezas montadas apuntaban siempre a
  la textura 0: se sumaba piel o tela encima (el Freezer Supervillano salía con unos ojos en la frente). Cada pieza recupera el brillo y la máscara de su modelo de origen.
  Son 128 modelos, sanos y rotos: Freezer, Cell, Broly, Bardock, Nappa, Turles, Trunks, Kale, Kefla, Beerus...
- **El Freezer dorado de 5a forma, con los colores al revés.** Esa misma función resta el número de textura más bajo
  que use la malla; ahí nadie usaba la 0 y cada parte tomaba la de al lado. Era el único de los 1.724.
- El generador falla si una pieza vuelve a pasar del tope, y repone brillos y numeración en cada pasada.

### Ronda 163: cuerpos, cuellos y posturas como los originales
- **La causa de los cuerpos deformes:** el juego coloca cada hueso según su distancia al anterior, y en los trajes hechos con un cuerpo prestado y reescalado esa distancia se había quedado con la medida antigua. De ahí los personajes encorvados, sin cuello, cabezones o con la cinta en la cara. Corregido en todos los trajes propios de What-If, Kakumei, New Hope e invitados, sanos y dañados, y a partir de ahora se corrige solo al generar cada modelo.
- **Zona de golpes:** en unos 190 trajes las cajas donde se reciben los golpes no caían sobre el cuerpo (en Nappa, a varios metros). Ahora siguen la malla, como en los originales.
- **Encuadre:** la caja de tamaño de cada pieza se recalcula; los trajes de Whis salían pequeños y altos en la selección.
- **Kale (Kakumei), Traje 5 nuevo:** la ropa del Traje 1 con el SSJ controlado, la Legendaria controlada y la Legendaria 2.
- **Trunks del Futuro (What-If), Traje 8:** la Señal y el Instinto perfeccionado llevan el pelo de Super Saiyajin en gris oscuro y plateado.
- **Vegeta (Sagas Super) Dios Evolution:** cuerpo más musculoso y melena carmesí con brillo de brasa.
- **Krillin androide (New Hope):** adulto y alto, con su dogi naranja y cinturón, muñequeras y botas de color negro. **Krillin (New Hope), Traje 2:** torso con músculo.
- **Goten (New Hope), armadura y ropa rota:** la cara es la de Goten joven.
- **Gohan (Kakumei), Trajes 3 y 5:** cuerpo de Gohan más ancho, con los músculos marcados también en lo negro del uniforme.
- **Dromel (Kakumei):** la corona ya no tapa la cara, y el rostro es propio.
- **Vegeta (Kakumei):** el pelo de la Furia y del Ultra Instinto salía del color de la piel en los trajes sin camiseta.
- **Doola (Kakumei), traje roto:** ya no le salen parches dorados en el pelo.
- **Herramienta de prueba:** `BT3_SELECT_LIST=<archivo>` muestra una lista de trajes en la selección, guarda fotos de cada uno y sale.

### Rondas 153 a 161: modelos revisados uno a uno, Gotenks SSJ2 y barras nuevas

**Modelos (What-If, New Hope y Dragon Ball Kakumei)**
- Revisados todos los trajes y formas, sanos y rotos, con zoom en cara y cuello y comparados con los originales del juego.
- Cuerpos y caras rehechos: Goku, Vegeta, Gohan, Broly, Goten, Trunks, Cabba, Caulifla, Kale, Kefla, Salaga, Doola, Dromel y Pepino (Kakumei); Goten y Krillin (New Hope); Bardock, Raditz, Nappa, Turles, Tenshinhan, Saibai, Freezer, Gohan del Futuro, Goku Black y Broly (What-If y Super).
- Gohan (Kakumei) ya no usa el cuerpo de Jiren y lleva las gafas de Super Hero.
- Metal Cooler con Moro: vuelve a ser Metal Cooler, con los cuernos, las orejas y la mirada de Moro.
- Piel de cara, cuello, pecho y brazos en el mismo tono y con la misma sombra. Cabezas a su altura y cuellos sin huecos.
- Goten (U.16/18): su pelo de Super Saiyajin completo, y el Traje 7 con su propia ropa en SSJ y SSJ2.

**Personajes y formas**
- Gotenks adulto tiene Super Saiyajin 2 entre el SSJ y el SSJ3 (forma 759), con poder, vida y ataques propios.
- Vuelven Broly del Universo 20 y otros seis: la parrilla estaba llena (512 casillas; ahora 768).
- Parrilla: el bloque de Multiverse va al final, con todos sus luchadores juntos.

**Mecánicas**
- El invitado de la rueda tiene tres trajes más (50B, 150B y 400B) y diseño nuevo. Se adapta poco a poco, sin un tope fijo, y la rueda gira con él.
- 825 rompe los cinco sellos de su limitador en lugar de adaptarse. Al romper uno, su siguiente golpe fuerte sale con más fuerza. Los porcentajes frente al rival no cambian.
- Curarse al transformarse, para todos: 10 % de la vida la primera vez que se toma cada forma más fuerte, 30 % por combate como máximo y 8 s entre dos. Volver a una forma ya usada no cura. Ajuste `r159_form_heal`, en el menú.

**Barras**
- Desgaste, tensión, furia, absorciones, adaptación y limitador tienen marco propio, color por personaje y efectos al llenarse.

### Ronda 152: vida propia en cada forma
- **Goku (DEATH BATTLE!):** cada forma tiene su propia vida. Antes del SSJ4 al Blue Kaioken todas llevaban 101 barras, y de la Señal al Dominado al límite, 118. Ahora: base 43, SSJ 87, SSJ2 91, SSJ3 96, SSJ4 101, Dios 104, Blue 107, Blue Perfecto 111, Blue Kaioken 114, Señal 118, Dominado 121, Dominado Kaioken 124 y al límite 127.
- **Todos los personajes desde la ronda 135 (What-If, New Hope, Kakumei, Sagas):** en cada Traje, una forma más fuerte lleva siempre más barras que la anterior. 41 de 79 repetían la vida entre formas de poder parecido. Suben más de 200 fichas, casi todas de 1 a 7 barras; ninguna baja, y las formas con el mismo poder conservan la misma vida.

### Ronda 151: regeneración del invitado con rueda
- **Al adaptarse:** recupera del 35 % (primer giro) al 55 % (quinto en adelante) de toda la vida que ha perdido, un tercio al momento y el resto en tres segundos aunque le sigan pegando. Antes curaba solo del 4 al 2 % de su vida.
- **Entre golpes:** desde su primera adaptación, tras cuatro segundos sin recibir daño se regenera solo, del 0,6 al 1,3 % por segundo según los giros.
- **Cómo ganarle:** golpear seguido corta esa segunda curación; un final fuerte antes de que gire la rueda, la primera.
- **Opción:** `r149_regen` (100 de serie; 0 deja la cura anterior, 200 el doble).

### Ronda 150: caras, cuellos y trajes
- **Cara y cuerpo:** las cabezas y cuerpos de los trajes nuevos usan la misma sombra y el mismo tono de piel, sanos y rotos. Antes la cara salía de otro color que el cuello en Goku, Vegeta, Gohan, Broly y muchos más.
- **Uniforme de Sadala:** azul rey, peto blanco, tirantes amarillos, faja lila y guantes y botas marrones, como en la serie. Lo llevan Vegeta (Kakumei) Trajes 1 y 2, Broly (Kakumei) Traje 3, el Rey Sadala Traje 2 y Cabba en su azul.
- **Tintes:** la ropa azul u oscura ya no se vuelve casi negra en la sombra.
- **Broly (Kakumei), Traje 3:** su altura es la de sus otros trajes, y las formas Super Saiyan y Legendaria dominadas tienen el iris a la vista. El cuello del traje roto, sin anillo.
- **Alturas:** corregidas en Vegeta y Gohan (Traje 4) y en Goten y Trunks (Trajes 3 a 5) de Kakumei.
- **Invitado con rueda:** el modelo marca la rueda como visible para que se dibuje sobre su cabeza en combate; el modelo roto conserva el dorado y los anillos.
- **Kale Legendaria:** el traje roto conserva las mechas verdes.
- **Retratos y miniaturas:** rehechos en 439 trajes.

### Ronda 149: un invitado que se adapta
- **Invitado nuevo**, junto a 825-827, con 5 trajes que cambian su poder base (100M, 1.000M, 10.000M, 100.000M y 1B). No se transforma: se adapta.
- **La rueda:** cada golpe que recibe la llena; al completarse, gira, le cura un poco y aprende un nivel más del tipo de golpe que más ha recibido (golpes, ki, energía, cortes o definitivos): evita el 15, 30 y 45 % (definitivos, 40 % como mucho). Con los valores del primer diseño (35, 65 y 85 %) ganaba 9 de cada 10 peleas; siguen disponibles con `r149_step=0`.
- **Su poder** es una parte del rival más fuerte que le ha golpeado: del 30 % al 115 % en ocho giros, con un tope de 80 veces su base que cada giro posterior dobla.
- **Barra propia:** la rueda dorada con el mismo giro, el avance hasta la siguiente adaptación y un medallón por tipo de golpe con su nivel (I, II, III); avisa de lo que acaba de aprender.
- **La rueda de su cabeza gira de verdad** según aprende (45 grados por adaptación).
- **Consejo:** alterna tipos de ataque y guarda el definitivo para rematar.

### Ronda 148: Dragon Ball Kakumei (4)
- **Personajes nuevos:** Amaron (con y sin capa) y Pepino (uniforme y herido), con modelos hechos desde cero.
- **Amaron:** Destructor usa la energía de la destrucción; Furia desatada pega mucho más, pero también recibe más.
- **Pepino:** «Impulso Kebia» (x5, x10 y x20) en su cuerpo. La Kebia evolucionada aprende de los rivales más fuertes, hasta doblar su poder, durante 75 segundos de núcleo.
- **Arreglo de luz** en las piezas de modelo propias: ya no salen oscuras.

### Ronda 147: Dragon Ball Kakumei (3)
- **Personajes nuevos:** Piccolo, Krillin, Yamcha, Tenshinhan, Salaga, Doola y Dromel, con técnicas de nombre propio, versión dañada, retrato y miniatura.
- **Piccolo:** con capa y pesas es más lento y aguanta más; «Sin pesas» gana velocidad, y «Definitivo» potencia sus técnicas. Se regenera siempre.
- **Salaga, Forma demoníaca:** piel más oscura, orejas y cuernos más grandes; pega más fuerte y aguanta más.
- **Doola, Sacrificio:** pega más, pero también recibe más y se le va la vida poco a poco (hasta quedarse en un 10 %).
- **Dromel (U.14):** de armadura, resistente; como Destructor usa la energía de la destrucción.
- **Salaga, Doola y Dromel:** caras propias, hechas mirando el manga. Las texturas de Dromel ocupaban demasiado y en peleas de varios luchadores salía con los colores cambiados; reducidas.
- **Krillin, Yamcha y Tenshinhan:** «Poder máximo» refuerza lo mejor de cada uno (Kienzan, Colmillo del Lobo y Kikoho).
- **Auras:** morada para el Ultra Ego de Beerus, el Freezer destructor, Salaga demoníaco y Dromel destructor; verde para Kefla de SSJ a SSJ3.
- **Voces:** las formas transformadas de Vegeta, Gohan, Broly, Gotenks, Cabba, Kale, Freezer, Piccolo y Salaga usan su propio banco de voz, y no el de la forma base.

### Ronda 146: Dragon Ball Kakumei (2)
- **Personajes nuevos:** Rey Sadala, Cabba, Caulifla, Kale, Kefla, Freezer y Beerus.
- **Caulifla y Kefla** llegan a Super Saiyajin 3. Kefla sale solo de Caulifla y Kale de Kakumei con el Traje 4, con los Potara.
- **Kale:** el SSJ controlado y el Legendario controlado gastan la mitad.
- **Freezer, Golden destructor:** su energía de la destrucción (Hakai) quita un 12 % de fuerza a los golpes débiles del rival.
- **Beerus:** Ultra Ego (crece al recibir golpes), Supernova y Ego e Instinto (crece y además esquiva uno de cada cinco golpes).
- **Arreglo del desgaste:** una forma marcada con desgaste cuyo original no gastaba ya no sale gratis.

### Ronda 145: los luchadores de Dragon Ball Kakumei y el Kaioken Trascendido de Uub
- **Personajes nuevos (Kakumei):** Goku, Vegeta, Gohan, Broly, Goten, Trunks y Gotenks, cada uno con sus Trajes, formas, técnicas con nombre propio, versión dañada, retrato y miniatura.
- **Broly (Sagas Super):** aparte del Broly (Super), que no cambia. Seis Trajes.
- **Furia de Broly:** cada golpe que da o recibe le sube la furia, y con ella el poder y la probabilidad de evitar golpes (hasta un 25 %; el Legendario sin dominar, hasta un 45 %). El poder no tiene tope. Se ve en una barra.
- **Vegeta (Kakumei), Traje 5:** alterna Ultra Ego y Ultra Instinto en plena pelea; lo que uno gana, el otro lo pierde.
- **Gotenks (Kakumei):** solo lo forman Goten y Trunks de Kakumei, con el mismo Traje.
- **Uub (U.18), Kaioken Trascendido:** forma nueva en sus cuatro Trajes, con el cuerpo hinchado y la camiseta reventada del manga. x120 de entrada, x150 por debajo del 75 % de vida y x200 por debajo del 40 %. Golpea más fuerte y más rápido, aguanta menos y se quema por dentro; al agotarse cae a base.
- **Escalones de Uub:** la base llega a x50, el Máximo Kaioken (la forma que tenía) va de x50 a x100 y el Trascendido, por encima.
- **Pasiva de Uub:** su cuerpo se regenera poco a poco, por ser la reencarnación de Majin Buu; no mientras usa el Trascendido.
- **Texturas corregidas:** varios modelos montados desde la ronda 135 usaban la capa de brillo del original en lugar de su color (petos grises, cinturones y botas sin dibujo). Vueltos a montar todos, sanos y dañados, con sus retratos: entre otros Bardock, Raditz, Nappa, Turles, Broly, Trunks, Freezer, Cell, Bojack, Dabura y Janemba.
- **Otros retoques de modelos:** Gohan (Kakumei) del Pride Trooper y del Priorato, con proporciones normales; sus gafas, solo con la chaqueta y sin transformar. Turles (What-If), con rastreador solo en estado base y con armadura saiyan. La melena del SSJ3 ya no se abre por detrás.
- **Créditos:** Dragon Ball Kakumei es de Darkows, Poisson Labo y Reenko; Dragon Ball Multiverse, de Salagir y Asura. Los modelos están hechos a partir de los del juego.

### Ronda 144: 35 trajes para los What-If
Todos con traje dañado, retrato y miniatura propios; cada uno llega hasta las formas que le corresponden.
- **Turles, Trajes 2 a 6:** segundo uniforme del plantel, capa y bufanda, armadura granate, armadura azul moderna y ropa de Dios de la Destrucción.
- **Nappa, Trajes 2 a 6:** segundo uniforme del plantel, armadura rota, armadura moderna, élite con capa y uniforme de Whis.
- **Gohan del Futuro, Trajes 2 a 7:** ropa de Piccolo, cazadora de Trunks, capa y bufanda, dogi roto, ropa de Kaio-shin y dogi negro y rosa.
- **Bardock, Trajes 2 a 8:** sin rastreador, armadura rota, armadura del ejército de Freezer, armadura moderna, dogi de Goku, uniforme de Whis y dogi de Whis.
- **Raditz, Trajes 2 a 8:** sin rastreador, armadura con hombreras, dogi sin camiseta, armadura moderna, dogi de Goku, uniforme de Whis y ropa de Dios de la Destrucción.
- **Goku Black, Trajes 6 a 8:** enmascarado, con la ropa de Zamasu y con el dogi roto; los tres con el Zenkai normal.
- **Saibai, Trajes 6 y 7:** armadura con capa y uniforme de Whis.
- **Capas y faldones con movimiento propio:** siguen al cuerpo durante la pelea.
- **Bardock ya existente:** el SSJ3 tenía media melena separada de la cabeza y los dos Ultra Instinto arrastraban restos de un cuello negro. Corregidos.
- **Cell Jr. (Universo 17):** 10MM, con la vida de su nivel.

### Ronda 143: la CPU acaba lo que empieza, y retratos con su color
- **Inicio de pelea:** la CPU ya no lanza una técnica en el primer fotograma, bajo las transformaciones de los rivales. Nunca llegaba a salir y el luchador se quedaba parado unos 5 segundos.
- **MAX POWER:** cuando el definitivo cuesta la barra entera, la CPU ya no lo dispara a ciegas nada más entrar, no gasta el ki en acercarse si desde ahí llega, y si le falta un poco lo recarga en vez de conformarse con un Blast 2.
- **Técnicas que se perdían:** una carga de ki aún pulsada anulaba la técnica recién pedida. Ahora se suelta antes.
- **Aprendizaje:** cuenta cada técnica cuando empieza de verdad, venga del cerebro o de la IA del juego. Antes contaba como fallos las que no llegaban a salir y no veía otras.
- **Castigos:** si el rival acaba de esquivar uno, la CPU solo intenta los que le llegan con más margen.
- **Menos esperas:** a mucha distancia reacciona en la mitad de tiempo.
- **Ultra Instinto:** la esquiva automática no funcionaba en ningún personaje What-If o de la ronda 135 en adelante (Goku Sagas, Goku DEATH BATTLE, Bardock, Yamcha, Trunks del Futuro, Saibai). Ahora esquivan uno de cada cinco golpes, como el Goku con Ultra Instinto del plantel.
- **IA medida:** cada pelea repetida con los bandos cambiados, 190 parejas: la nueva gana las dos en 23, pierde las dos en 14 y empata en 153. No es peor; la mejora es pequeña y no queda demostrada.
- **Animaciones:** diez movimientos de personajes añadidos no cabían en la memoria del juego y salían quietos (uno de Gohan SSJ4). Ahora se ajustan solos.
- **Tirón al acabar la pelea:** los informes y el guardado de lo aprendido se reparten en varios fotogramas.
- **Registros:** los archivos de registro ya no crecen sin límite; al pasar de su tope se guarda una copia y se empieza de nuevo.
- **Retratos de los personajes nuevos:** salían en espejo y sin la sombra que pone el juego, que es la que da color al pelo Dios y Blue. Rehechos todos.

### Ronda 142: Vegeta GT con Super Saiyajin 3 y Goku Black sin poder divino
- **Vegeta (GT), Trajes 4, 5 y 6 nuevos:** la ropa y las técnicas del Traje 2, con un SSJ3 propio (modelo sano y roto, retrato y miniatura) entre el SSJ2 y el SSJ4, un SSJ4 Full Power por encima (10B; pelaje más encendido y pelo caoba) y sin Ozaru Dorado. El 4 no se fusiona. El 5 se fusiona con los Trajes 1 a 3 de Goku (GT). El 6 tiene el poder del Traje 4 de Goku (GT), de 6.250M en base a 25B en SSJ4 y 50B en Full Power, y solo se fusiona con él. Los Trajes 1 a 3 no cambian.
- **Fusión en SSJ3:** Goku (GT) y Vegeta (GT) se fusionan también en SSJ3: Gogeta SSJ3 con la danza y Vegetto GT SSJ3 con los Potara.
- **Goku (GT), Traje 4:** los Potara en base y SSJ ya funcionan; el combate los rechazaba aunque la página de fusiones los mostraba.
- **Goku Black (What-If), Trajes 3, 4 y 5 nuevos:** de base a SSJ4 y SSJ4 Kaioken sin el poder divino. El 3 lleva el Zenkai normal y el 4 el Potenciado, los dos desde 500M. El 5 es el del manga, desde 400M, sin SSJ4 ni Kaioken. La fusión con Baby queda en los Trajes 1 y 2.
- **Etiquetas:** cada Traje de Goku Black (What-If) y los tres nuevos de Vegeta (GT) dicen en la selección en qué se diferencian.
- **Poderes corregidos:** Jet 4M, Syd 3M, Syd (Forma Masculina) 3.5M, Chrono 1.000 y Mary Sue 80MM, con la vida de su nivel.
- **Vida, ki y barras del plantel:** desde la ronda 135, los personajes del 330 en adelante (salvo los What-If y New Hope) peleaban con las barras de Goku (Fin). Cada uno vuelve a tener las suyas.

### Ronda 141: un entrenador que aprovecha todo lo que ha visto
- **Aspirantes:** salen de todas las decisiones guardadas, y todas pesan igual. Medida con la mitad del diario que no había visto, la tabla nueva da unos dos tercios más por decisión que la anterior.
- **Lo aprendido:** de cerca, menos golpe cargado y menos agarre; más técnicas, sobre todo a media distancia. Las preferencias por personaje ya no entran: eran casi todo azar.
- **En las reglas:** una técnica a media distancia tiene cuatro veces más peso (rinde unos 35 por mil más que lanzarse), de cerca hay algo más de ki y técnicas, y sin ki la CPU se cubre menos de la mitad de veces ante una ráfaga de golpes.
- **Campeón de generación 1:** contra la CPU de la ronda 128, +24 por mil (±14) en 235 parejas. Es una prueba corta, no el examen completo.
- **Examen:** busca mejoras de 12 por mil en vez de 30, con hasta 3.000 parejas y 400 de confirmación. Un estilo suelto solo descarta a un aspirante si el fallo no puede ser suerte.

### Ronda 140: peleas de 13 a 16 luchadores
- **Cierres con muchos luchadores:** las tablas de varios efectos (estela en el agua, burbujas, discos de energia, efectos del cuerpo y del personaje, polvo al deslizarse y correr) tenian sitio para 12 y una pelea llega a 16, por ejemplo con el Dr. Lychee y sus copias. Del 13.o en adelante se escribia encima de otro efecto. Ahora caben todos los objetos que puede haber, y una prueba avisa si alguna tabla se queda corta.
- **Cambio de cuerpo:** el luchador recibe el cuerpo entero (modelo, animaciones, efectos y voz). Antes solo llegaban el modelo y la lista de técnicas, que salían con los efectos del cuerpo anterior y podían cerrar el juego.
- **Entrenador sin pantalla:** un clic dentro de su ventana ya no lo congela.

### Ronda 139: el Beerus de Super y Pan Bestia
- **Beerus (Super):** siete trajes. Los dos que tenía no cambian; los nuevos llevan el modelo del Traje 1 con 60B, 200B, 400B, 1.000B y 5.000B. En el roster hay dos Beerus y la ronda 137 solo se los había puesto al clásico, que los conserva.
- **Pan Bestia (What-If):** el pelo, a la altura de su cabeza; frente y orejas a la vista, cejas plateadas y ojos rojos con pupila. Traje dañado, retrato y miniatura también.
- **Definitivos lentos:** el vigilante de técnicas ya no da por fallida una que todavía se está lanzando (Gotenks Blue recuperaba el ki de un definitivo que sí acertaba).
- **Técnica cortada al empezar la pelea:** el tiempo que un luchador pasa parado por la transformación de otro ya no cuenta como técnica atascada.
