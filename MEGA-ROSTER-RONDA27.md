# Mega Roster · Ronda 27 (12–14 dic 2026)

Rama `feature/mega-roster-b8-b25`. Todo compilado en WSL (0 errores, tests en verde) e instalado en BT3TagTeam-v05.
English summary below.

## Español

### Raichi (Dr. Lychee, 277) y sus fantasmas (27b–27e, 27k–27o)
- **Seis versiones por traje**: 100 MM, 10 MM, 2 B, 20 B, 200 B y 500 B, cada una con su vida.
  - Se ve y golpea como 86 unidades, así que el rival no reacciona a su poder real; su defensa sí usa el de su versión.
  - Pelea desde la cúpula de Hatchiyack: no ataca, solo huye, se protege y bloquea.
- **Fantasmas**: llena los huecos libres del equipo (límite de 16 luchadores) con villanos, enemigos y rivales caídos.
  - Los elige según el poder del rival.
  - Prioriza a los fantasmas del propio especial y a los cazadores de Saiyans si hay Saiyans.
- **Director de la pelea**: odio acumulado, oleada inicial e invocación de emergencia.
  - Los caídos se vuelven a formar a los 20 s con un 10 % menos de vida.
  - Los fantasmas protegen a Raichi.
- **Sin gigantes**: ningún fantasma toma formas gigantes.
- **Revancha variada (27n)**: prioriza a los que aún no han salido y elige con una parte aleatoria.
- **Catálogo revisado (27o)**: 267 fantasmas en 6 niveles.
  - Fuera los gigantes (Raditz Gran Mono, Anilaza) y Gast Carcolh.
  - Frost, Ganos y Bergamo recolocados en el nivel que corresponde a su poder.
  - Entran Shorty, Scarface y Hatchiyack (del especial), los guerreros de Dragon Ball y de las películas, los Dragones Malignos, los villanos de Daima, el Trío del Peligro, Botamo y Magetta, entre otros.

### XXI (U.5) con la mecánica de Raichi (27p, 27r)
- **Fuera Tapion**: el segundo traje de XXI en la ISO de Multiverse era un Tapion. Ya no se usa, y todos los trajes cargan el modelo del Traje 1.
- **Trajes**:

| Trajes | Poder | Vida |
|---|---|---|
| 1, 2 y 3 | 800 MM | 550.000 |
| 4, 5 y 6 | 20 B | 800.000 |

  - 1 y 4: XXI normal.
  - 2 y 5: **Mec. Raichi Multiverse**, invoca guerreros del Multiverso, del Dragon Ball original y de Z.
  - 3 y 6: **Mec. Raichi Total**, invoca de todo el catálogo.
- **Elenco**:
  - Janemba sale primero (es su siervo en el cómic); después prefiere a los del Multiverso.
  - Con 800 MM llega hasta el nivel 4 de fantasmas; con 20 B, hasta el nivel 5.
- **IA**: espera paciente detrás de sus guerreros. Remata él cuando un rival baja del 35 % de vida o cuando no le queda ningún guerrero en pie.

### Cambio de Cuerpo de Ginyu (27c–27j)
- El intercambio pertenece al alma de Ginyu: el rival que recibe su cuerpo no puede intercambiar.
- Solo se activa con el agarre. Elige el mejor cuerpo entre todos los rivales, o el más fuerte cuando le queda poca vida.
- Se lleva todo el cuerpo: poder, formas, vida, ataques, ki, súper ataques y estado.
- Tagoma (Ginyu) tiene los Trajes 4–7: 90.000, 150 M, 1 MM y 8 MM.

### Cold = Ginyu (27d, 27m)
- **Traje 1**: todas las formas.
- **Traje 2**: hasta la Forma Final.
- **Traje 3**: hasta la 5ª forma.
- Los límites también se aplican en combate.

### Gomah (27f, 27g)
- Regeneración adaptativa sin límite (la reducción de daño tope es del 40 %) y el Tercer Ojo Maligno.
- Super Gomah también tiene el Ojo.
- **Traje 2 "Ojo Dominado"**: el ojo no se puede arrancar, tiene las ventajas del gigante y se salva de 2 golpes letales por pelea.

### Arreglos
- **Transformaciones**: nunca conservan un traje que la forma de destino no tiene. Esto evita que un Bardock SSJ se convierta en Tapion (27n).
- **Regeneración namekiana potenciada (27q)**:
  - Saonel y Pirina: 0,8 %/s continua y Habilidad 2 del 22 %.
  - Gast Carcolh: 1,0 %/s y 25 %.

### Revisión de logs (27s)
- **Gryll fuera**: Gryll (793, 50 M) y su copia salen del juego, del selector y del catálogo de fantasmas.
- **Poder bien medido al elegir fantasmas**: el traje de cada fantasma se decide antes de puntuarlo, así que el poder que se valora es el que se carga. Antes salía Tagoma "Ginyu 90.000" en una pelea de 100 B.
- **Fantasmas pensados para las formas del rival**: el último tercio del elenco responde a la forma más fuerte que el rival puede alcanzar. Antes, contra Freezer 1ª forma (que llega a 600 B) o Gohan U.20, los fantasmas elegidos para la forma base se quedaban cortos.
- **Fantasmas sin Cambio de Cuerpo**: un fantasma nunca tiene el Cambio de Cuerpo de Ginyu.

### Mejoras tras la revisión (27t)
- **Fantasmas a la altura del rival**: si la forma más fuerte del rival supera 20 veces la versión de Raichi, sus fantasmas salen de la primera versión que cubre un tercio de esa forma. Su propia vida y defensa no cambian. Con XXI, sus trajes de 800 MM invocan como los de 20 B.
- **Log más limpio**: el aviso "cpu transform blocked … no usable slot" ya no aparece para quien no tiene transformaciones, como Raichi o Gast.
- **Regeneración namekiana visible en el log**:
  - La regeneración continua de Saonel, Pirina y Gast se registra como "NAMEK-REGEN passive".
  - Si la IA quiere la Habilidad 2 y no puede usarla, sale "namek regen: … cannot use it".

### XXI Traje 7 (27u)
- **"20 B Mec. Raichi Full Total"**: igual que el Traje 6 (20 B, 800.000 de vida, todo el catálogo), pero sus fantasmas llegan hasta el nivel 6, los dioses de Super, con el mismo tope que el Raichi de 500 B. Lleva el 75 % de vida y hasta 6 a la vez.

### Economía del odio (27v, Raichi y XXI)
Basada en el combate de Raichi contra Vegeta U.13 en Dragon Ball Multiverse: primero lo tantea con fantasmas, luego lo desgasta con la raza Saiyan y guarda a Broly y a los más fuertes para el final.
- **Coste por nivel**: invocar cuesta 6 / 10 / 16 / 24 / 32 / 40 de odio (niveles 1 a 6). Antes costaba siempre 20.
- **Morralla**: el elenco lleva 1 o 2 fantasmas baratos de nivel bajo. Si el rival es Saiyan, prefiere Saiyans.
- **Golpe**: saca al fantasma más fuerte cuando el rival está desgastado (menos del 60 % de vida, o acaba de perder una transformación, o Raichi está por debajo del 40 %) o cuando el odio está casi lleno.
- **Reserva**: si tiene un fantasma fuerte y el rival está entero, lo guarda. Mientras, solo saca morralla y deja odio suficiente para pagarlo.
- **Desgaste**: si nada de lo que tiene puede con el rival, saca fantasmas baratos para hacerle gastar ki y tiempo.
- **Vuelta**: un fantasma de nivel 4 o más que cae tarda 40 s en volver; el resto, 20 s.
- La oleada inicial y la emergencia siguen siendo gratis. El log indica el modo de cada invocación (strike / reserve / attrition).

### Fantasmas en T-pose (27w)
- Un fantasma invocado en la oleada inicial (antes de quedar tumbado en su espera) no recibía animación al revivir y salía en T-pose (Zangya). Ahora entra como un luchador que sale de una fusión: se limpian sus estados, se coloca el cuerpo y arranca su animación. El log de cada invocación indica la acción de la que venía ("from action N").

### Revisión de peleas (27x)
- **Raichi se defiende con el poder de su versión.** Sigue atacando con 86, pero ahora recibe el daño según su versión (10 MM … 500 B). Antes recibía unas 980 veces el daño normal y caía en todas las peleas.
- **Subida de versión de los fantasmas corregida.** Las versiones de Raichi no están en orden de poder (el traje 1 es la de 100 MM y el traje 2 la de 10 MM). Ahora elige la versión más débil que sea más fuerte que la suya y cubra un tercio de la forma máxima del rival.
- **Log más limpio.** El aviso "no usable slot" ya no sale para Raichi, XXI, los fantasmas ni para quien está en su forma más alta.
- **T-pose.** Un fantasma tumbado en el suelo se levanta como siempre; el arreglo nuevo solo se aplica al que no ha llegado a tumbarse.
- **Pendiente.** Raichi aún no prevé las fusiones del rival (por ejemplo, Gotenks SSJ3 U.16/18, 96 MM), y el namekiano 153 como fantasma no tiene ki suficiente para la Habilidad 2.

### Fusiones, carga de los fantasmas y Barbarian (27y)
- **Subidas de poder del rival.** Si un rival se fusiona o se transforma y su poder se multiplica por más de 3, Raichi (y XXI) guarda a su fantasma fuerte durante 30 segundos y le manda morralla para desgastarlo (modo "wear the surge"). Saca al fuerte cuando la fusión o la forma se agota (al deshacerse, el rival queda desgastado) o cuando Raichi baja del 40 %. Las recetas de fusión solo se conocen con los luchadores ya en combate, así que no se pueden prever al elegir a los fantasmas.
- **Ki para regenerarse (corregido en 27z).** Un fantasma namekiano recibe las barras de ki que necesita en el momento en que quiere regenerarse y no le llegan. La primera versión (27y) hacía salir a todos los fantasmas con las barras llenas, y uno recién invocado lanzaba un ataque especial en sus primeros instantes y el juego se cerraba.
- **Barbarian.** Solo le queda el Traje 1 (se quitan los trajes 2 y 3).

### Fantasmas repetidos y rendimiento (27aa)
- **Abo y Kado** se parecen tanto que en pelea parecían dos Raditz. Ya no salen nunca en el mismo elenco.
- **Morralla más variada**: antes salían casi siempre Abo y Kado; ahora entran más fantasmas de nivel 1 y 2.
- **Rendimiento**: cada 10 s se mide la velocidad real del combate. Va a 30 fotogramas por segundo (fps); si baja de 26, se queda un fantasma menos en pie (hasta 2 menos), y se recupera al volver a 29. El log lo indica con "lychee perf".

### Tope de luchadores en el campo (27ab)
- **Diagnóstico** con las mediciones del log: en un 1 contra 1, con 2–3 fantasmas en pie, el combate iba a 28–30 fotogramas por segundo (fps). En un 1 contra 2, con 4 fantasmas en pie (7 luchadores activos), bajaba a 18–22 fps. Los fantasmas que esperan escondidos apenas pesan.
- **Tope de luchadores activos en el campo** (ajuste `lychee_field_max`, 6 por defecto). Cuenta a todos los equipos, incluidos Raichi o XXI. Los fantasmas ocupan las plazas que sobran: 4 en un 1 contra 1 y 3 en un 1 contra 2. La oleada inicial también lo respeta.
- **Retirada.** Si el combate va lento y hay más fantasmas en pie de los que tocan, Raichi retira uno cada 10 s, empezando por la morralla gastada, y recupera la mitad del odio que le costó (en el manga pide retirar a Broly).
- **Arreglo.** Con rivales de poder gigantesco (5e18), la comprobación de "subida de poder" se desbordaba y la vida del rival salía en negativo.

### Escuadrones, carga conjunta y trabajo en equipo (27ac, Raichi y XXI)
Basado en el combate de Raichi contra Vegeta U.13 en Dragon Ball Multiverse: primero saca juntos a Freezer, Cooler y King Cold, luego a la raza Saiyan, y en un momento ordena a todos sus fantasmas cargar a la vez.
- **Escuadrones**: la oleada inicial sale como un escuadrón. El primer fantasma se elige según el rival y los siguientes son de su mismo grupo (demonios del frío, Saiyans, villanos de película, androides, Majin, GT, cazadores, Super o dioses). En el log aparece como "opening wave N, X squad".
- **Golpe en equipo**: cuando saca a su fantasma fuerte (modo "strike"), si hay sitio y odio suficiente, sale con él un compañero de su escuadrón ("X squad beside ghost N").
- **Carga conjunta**: con 3 o más fantasmas en pie y el rival desgastado o recién llegado un fantasma, todos van a por el rival más fuerte durante 6 segundos ("all N ghosts charge actorX"). Pasan al menos 20 segundos entre cargas.
- **Reparto en 1 contra varios**: los fantasmas se reparten entre los rivales para que ninguno quede libre.
- **Prioridades**: proteger a Raichi está por encima de la carga, y la carga por encima del reparto.
- Todo respeta el tope de luchadores en el campo y el coste en odio.

### Crash de la retirada, fantasmas que no vuelven y memoria de las peleas (27ad)
- **Crash (18:41)** en `BtlObjHit_BuildVolumes`: Raichi retiró a un fantasma en plena ayuda a un compañero y el juego intentó calcular sus golpes sin huesos. Ahora solo retira a fantasmas quietos (de pie, andando o en guardia). Tras retirar a uno espera 15 s antes de invocar otro, para no meter y sacar fantasmas sin parar.
- **Los fantasmas derrotados no vuelven** mientras queden otros sin usar, igual que en el manga, donde los que destruye Vegeta no vuelven y Raichi saca otros nuevos. Si ya los ha usado todos, los derrotados se vuelven a formar a los 60 s (90 s los de nivel 4 o más). Uno retirado sin derrotar puede volver a los 10 s.
- **Memoria de las peleas** en `bt3_lychee_memory.txt`, junto al juego:
  - Guarda los fps según cuántos luchadores había en el campo. `lychee_field_max` pasa a 0 por defecto, que significa usar el tope que este PC aguanta por encima de 26,5 fps. Si pones un número, manda ese número.
  - Guarda cuánto aguanta en pie cada fantasma. Los que duran se eligen un poco más y los que caen enseguida, un poco menos.
- **Trajes**: Cooler (U.8) Forma Final y Shisame se quedan con los trajes 1 y 2.

### Congelamiento en las líneas de los disparos (27ae)
- El juego se quedó colgado al 100 % de CPU unos segundos después de la oleada inicial. Al muestrear el proceso colgado, el hilo estaba siempre dentro de `EftShotFx_SpawnBodyLines`, las líneas de velocidad que se dibujan sobre el cuerpo de un luchador.
- El efecto recorre cada segmento del cuerpo, de hueso a hueso, en pasos pequeños. Con un hueso en una posición disparatada (un cuerpo recién invocado, teletransportado o deformado), el número de pasos era gigantesco.
- Ahora hay un máximo de 64 pasos por segmento en los tres efectos de este tipo (líneas del cuerpo, columna del vanish y anillos). Un cuerpo normal necesita muy pocos, así que en las peleas normales no cambia nada.

### Escuadrones con tope de poder y alcance real de Trunks (27af)
- Contra Trunks (DBS) a 110MM, la oleada inicial sacó a Towa (100MM) y, como "compañera de escuadrón", a Xicor (100B). Ahora un compañero de escuadrón nunca es más fuerte que quien lo encabeza, ni en la oleada inicial ni en el golpe en equipo.
- Raichi creía que Trunks podía llegar a 250B y subía sus fantasmas a la versión de 200B (Dyspo y Xicor en el reparto). La familia de formas de Trunks (DBS) incluye 354/358, que él nunca puede usar, y sus trajes 5–7 no tienen SSJ Rage. Ahora esas formas no cuentan al calcular hasta dónde llega el rival.

### Vida de los personajes de la ronda 26 y revancha sin repetir fantasmas (27ag)
- **Vida**: los 163 personajes de la ronda 26 (ids 624–808, incluido XXI) no usaban la vida de su propia tabla, sino la del personaje del que toman el modelo. En el log, XXI peleaba con 120 000 de vida en lugar de 550 000. Ahora reciben su vida, ki y barras de ki, igual que los de Multiverse y Super. Los ajustes por traje (XXI Trajes 4–7 con 800 000, Raichi por versión) siguen encima.
- **Revancha**: en la segunda ronda XXI volvía a sacar los mismos fantasmas (746 y 765). Ahora los fantasmas usados en la ronda anterior esperan detrás de los que no salieron. Cuando ya han peleado todos, el ciclo vuelve a empezar.

### Fantasmas según el tamaño de cada bando (27ah)
- En un Raichi contra 4, solo salía 1 fantasma. El tope "aprendido" solo tenía datos de peleas con 4 luchadores (que iban bien) y se quedó fijo en 4: con Raichi y 4 rivales ya no quedaba sitio. Ahora el tope es 6 salvo que este PC demuestre ir lento con menos, y sube hasta 9 si demuestra ir bien con más. Un tamaño que nunca se ha medido no cuenta en contra.
- **Bandos**: si Raichi (o XXI) está en inferioridad, siempre tiene fantasmas suficientes para igualar los bandos y uno más, hasta 3. Para eso el campo puede pasar como mucho 2 del tope:

| Grupo | Fantasmas en pie |
|---|---|
| 1 contra 1 | hasta 4 (por el tope y la versión) |
| 1 contra 2 | 3 |
| 1 contra 3 | 3 |
| 1 contra 4 | 3 |
| 2 contra 2 | 2 |
| 2 contra 4 | 2 |
| 3 contra 1 | 1 o más |

- La oleada inicial ya iguala los bandos. Si el juego va lento, nunca baja de lo necesario para no quedar en inferioridad (máximo 2 de recorte).
- El log dice el reparto: "field X vs Y (N on the field, cap C): room for R ghosts".

### CPU experta: combos, castigos y defensa con poco ki (27ai)
Basado en la wiki de SuperCombo de BT3 (Offense, Defense, Miscellaneous), en los mods de IA de GitHub (AI Advanced, peticiones de IA de equipo) y en los logs.
- **Hit-confirm**: en Normal o más, después de la ráfaga de golpes, si el rival está encajándolos, la CPU pulsa Ki y mete su técnica de combo (Kiai Cannon / Blaster Wave no se pueden esquivar con vanish, Heavy Finish aturde, Flying Kick atraviesa el auto-counter). Si la ráfaga se bloquea o se esquiva, no la sigue. Probabilidad: Muy Difícil 60 %, Difícil 45 %, Normal 20 %. Log: "hit-confirms into a rushing technique".
- **Castigo experto**: un guard crush, un rival que cae agotado de una forma o un rival cargando ki lejos son el momento de gastar un B2. Antes solo pasaba con el rival casi muerto (13 supers en ~260 planes de rematar). Ahora con 3 barras de ki: Muy Difícil 90 %, Difícil 65 %, Normal 35 %. Desde lejos usa rayos, nunca técnicas cuerpo a cuerpo. Log: "expert punish, super into windowN".
- **Defensa con poco ki**: un guard crush sin ki deja fatigado. Con poco ki la CPU se aparta de lado más que bloquear (Raichi no cambia).
- Ajustes para apagarlo: `cpu_expert_combos`, `cpu_expert_punish`, `cpu_expert_defense` (1 por defecto).

### CPU experta, segunda parte: lo que hacen los pros en vídeo (27aj)
Sacado del análisis de 9 vídeos (KaDazee, Katisaki, final TruKuu vs TGKA, guías de competitivo y de Z-Counter, CPU muy difícil), de la wiki de SuperCombo y de las quejas de jugadores sobre la CPU de Sparking Zero.
- **Rush supers**: todo B2 de tipo rush rompe la guardia. Si uno viene de cerca, la CPU hace vanish (si tiene ki) o se aparta de lado; ya no se queda en guardia comiéndoselo. Log: "slips actorN's rush super".
- **Cortar la carga**: un rival cargando ki a media distancia (no solo lejos) ya es una apertura: la CPU entra a castigar o le lanza el B2. Antes solo lo hacía a más de 35 de distancia, y los jugadores explotan que la CPU "mire mientras cargas".
- **Super armor**: contra un gigante, la CPU abre con un golpe cargado en vez de golpes ligeros que absorbe (Normal 35 %, Difícil y Muy Difícil 60 %).
- Se apaga con los mismos ajustes de la 27ai (`cpu_expert_defense`, `cpu_expert_punish`, `cpu_expert_combos`).

### CPU experta, tercera parte: vanish, Z-Counter y espalda leídos del propio juego (27ak)
Localizado en el código del juego (decomp): las ventanas de defensa de cada luchador (`BtlMove_UpdateDefenseTimers`) y la prueba de golpe por la espalda (`BtlHit_IsFromBehind`).

| Mecánica | Ventana en el juego |
|---|---|
| Vanish (teletransporte) | pulsar guardia: 4 frames con vida alta, 3 con media, 2 por debajo del 30 % |
| Z-Counter | arriba + ataque: 1 frame; machacar el botón bloquea 30 frames |
| Golpe por la espalda | la guardia no sirve |

- **Leer el golpe**: cuando un ataque va a conectar, la CPU decide en ese momento si hace vanish o Z-Counter, como el mod "AI Advanced" (40 % / 65 % en su máximo), pero más humano: Muy Difícil 30 % vanish / 20 % Z-Counter, Difícil 20 / 12, Normal 10 / 6, Fácil nada. Nunca sin ki (el fallo clásico que explotan los jugadores: la CPU contraataca con la barra vacía), nunca contra un golpe por la espalda, menos con poca vida (como la ventana real) y más si es un luchador contraatacador. Una lectura por ataque y 25 ticks entre lecturas. Raichi solo hace vanish. Log: "reads actorN's attack: vanish / z-counter".
- **Espalda en defensa**: si el atacante le viene por detrás, la CPU no se pone en guardia (no sirve): vanish o paso lateral.
- **Espalda en ataque**: si el rival le da la espalda de cerca, se abre una ventana de castigo (los pros la buscan: sin guardia y ~20 % más daño).
- Ajuste nuevo `cpu_expert_counters` (1 por defecto); lo demás con los ajustes de la 27ai.

### CPU experta, cuarta parte: combos de verdad, Sonic Sway, B1 con cabeza, stocks y formas aprendidas (27al + 27am)
Todo localizado en el código del juego (decomp) y en las guías (SuperCombo, vídeos de pros analizados), y ajustado con los logs (2106 transformaciones y 283 colapsos; 240 B1 de emergencia lanzadas a ciegas).

**Combos expertos por rutas** (Normal 35 % de las veces de cerca, Difícil 60 %, Muy Difícil 75 %). Cada paso tras el primero solo sale si el rival está encajando golpes (hit-confirm); si no, lo corta:

| Ruta | Pasos | Desde |
|---|---|---|
| Rush > técnica de combo | golpes, Ki (Kiai Cannon / Heavy Finish / Flying Kick) | Normal |
| Lift Strike > combo aéreo | 3 golpes, arriba + Ki, 5 golpes | Difícil |
| Ground Slash > Dragon Tornado | 3 golpes, abajo + Ki, 3 golpes | Difícil |
| Golpe a tope > Dragon Smash | ataque cargado ~1 s, 4 golpes de persecución | Difícil |
| Técnica > segundo rush (reset) | 4 golpes, Ki, 4 golpes | Difícil |
| Heavy Finish > Blast 2 | 4 golpes, Ki, B2 durante el aturdimiento | Muy Difícil |

- Los gigantes no hacen Lift Strike ni Ground Slash (no los tienen); contra un gigante gana peso el golpe cargado (super armor).
- Nunca la misma ruta dos veces seguidas, y las rutas que se le caen en esa pelea pierden peso. Log: "cpu combo: actorN starts / lands / drops ...".

**Sonic Sway / Auto-Counter**: la postura existe en el juego (acciones 0x67..0x69: mantener guardia y pulsar Ki). Si entra un golpe de rush en sus 10 primeros frames es el Sonic Sway (el atacante pierde 2000 de ki), si no, un auto-counter. Gasta ki cada frame y no sirve contra golpes cargados ni por la espalda: la CPU solo la usa con 3 barras de ki, en Difícil (7 %) y Muy Difícil (12 %). Log: "takes the auto-counter stance".

**B1 según lo que son** (antes: 240 B1 de emergencia a ciegas): el juego marca cada B1 por tipo. Esquivas (Afterimage y similares) antes del intercambio de golpes; curación (Senzu, Sleep, Rebirth) con poca vida y lejos; potenciadores al presionar o rematar. Log: "uses Blast 1 slotN (...)". Ajuste `cpu_expert_b1`.

**Reserva de Blast Stocks**: si su B1 es una esquiva o una curación, la CPU guarda un stock: solo entra en Max Power con 2, salvo que vaya a rematar.

**Formas aprendidas (27am)**: cada transformación y cada colapso (por desgaste o fatiga de ki) se apuntan por forma en `bt3_form_memory.txt`. Entre las formas que ganan al rival, la CPU elige la que menos colapsa. Arranca con lo de tus logs (por ejemplo la forma 350 colapsó 28 de 50 veces). Ajuste `cpu_form_learning`.

### Tirones en golpes fuertes y CPU experta, quinta parte (27an)
Revisado con las dos peleas del log.

**Tirones con golpes fuertes**: no era el ragdoll (estaba apagado y no hace nada apagado). Cuando un golpe fuerte estampa al luchador contra el suelo se crea un cráter, y en ese mismo frame se reconstruían las paredes de colisión del terreno comparando cada borde con todos los demás. Esa parte se compila con coma flotante emulada (para calcular como la PS2), así que costaba de 100 a 300 ms. Ahora usa una rejilla espacial y guarda los límites de cada cráter: el resultado es idéntico (comprobado en 15 casos) y unas 2-2,7 veces más rápido. Además, el log apunta cada frame de más de 45 ms ("bt3: hitch: ...") con lo que hizo el terreno dentro; si una ralentización no deja esa línea, es la cámara lenta propia del juego.

**CPU**:
- Los combos por rutas solo salían en castigos (1 en dos peleas). Ahora también cuando la propia IA del juego empieza a golpear de cerca.
- Dos rutas largas nuevas: golpe cargado > Dragon Smash > técnica (Difícil) y Ground Slash > Dragon Tornado > técnica > B2 (Muy Difícil).
- B2 según el momento: de cerca uno de rush, de lejos un rayo; para rematar el más fuerte; si no, uno que le deje ki para defenderse. Y aprende en la pelea cuál conecta (log "cpu super: ... landed / missed").
- Fin del sube-baja de formas (el log tenía 6>5>6>5 cuatro veces): tras bajar por cansancio espera 15 s, luego 30 s y 60 s, y hasta tener el 60 % de aguante.

### Lentitud: texturas HD; combos que ahora sí entran; relevos (27ao)
Revisado con las dos peleas siguientes y el detector de tirones de la 27an.

**Lentitud**: el detector apuntó 200 frames lentos (45-190 ms) solo en el arranque, los menús y la primera pelea, y **ninguno era de cráteres**. La causa son las texturas HD. La caché de texturas de la tarjeta gráfica tira lo que no se dibuja en 2 s, y cada vez que una textura HD volvía a hacer falta (las chispas de un golpe fuerte, el modelo de una transformación, un retrato) se releía y descomprimía su PNG del disco en ese mismo frame. Además, el auto-HD guardaba como PNG cada textura nueva de los luchadores (unas 350 por sesión) también en mitad del frame. Ahora:
- las texturas HD descomprimidas se quedan en RAM (1 GB, ajuste `texture_hd_cache_mb`; 0 = como antes);
- los PNG del auto-HD se escriben en un hilo aparte.

**Combos**: de 16 rutas empezadas, 16 se cortaban en el paso 1. La comprobación de "le estoy dando" se hacía justo al acabar los golpes, cuando el personaje aún se estaba acercando. Ahora espera hasta 20 frames, también vale que el rival haya perdido vida, y desde la IA del juego solo arranca de muy cerca.

**Relevos** (equipos con reservas): en Difícil y Muy Difícil cambia en naranja (menos del 45 % de vida) a un compañero sano. Y una forma que va a colapsar (menos del 15 % de aguante) cede el sitio a un compañero en vez de perderse. En las peleas de todos a la vez siguen la escolta, la intercepción, el rescate y el objetivo por amenaza de siempre.

### Pelea en grupo, transformaciones atascadas y diagnóstico de la lentitud (27ap)
- **Rodear (flanqueo)**: si un aliado ya tiene al rival de frente, la CPU (Normal 30 %, Difícil 55 %, Muy Difícil 75 %) da la vuelta en lugar de ponerse detrás del aliado. Cuando el rival le enseña la espalda, abre un combo ahí, donde la guardia no sirve. Log "cpu group: ... flanks / reaches ... back".
- **Combos encadenados**: si el rival está aturdido por los golpes de un aliado y al alcance, la CPU se une con su propio combo (Normal 25 %, Difícil 45 %, Muy Difícil 65 %). Log "joins ally ... combo". Ajuste `cpu_group_tactics`.
- **Transformación atascada**: una transformación que nunca llegaba a completarse se reintentaba cada medio segundo sin fin (142>143, 13 veces). Ahora se rinde tras 6 intentos y espera 10 s.
- **Desgaste**: tras bajar de forma por cansancio, el peligro ya no le hace volver a subir con poco aguante (log: 350 bajó al 35 %, subió al momento y colapsó). Necesita al menos el 40 %.
- **Lentitud**: la caché de texturas HD funciona (13 465 aciertos frente a 1 792 lecturas), pero 1 GB se llenó en una pelea. Ahora es 1/8 de la RAM (3 GB en tu equipo). Y los primeros 300 frames lentos se explican en el log ("slow: ... juego X ms + dibujo Y ms; texturas, pipelines"), para ver si lo lento es el juego o los gráficos.

### Cierre tras el súper, retrato de Mecha Freezer, súper técnicas congeladas de los fantasmas (27aq)
- **Cierre del juego**: SDL falló al pedir memoria de vídeo para un frame (`SDL_PushGPUVertexUniformData`, puntero nulo). Antes, el envío de frames tardaba hasta 189 ms. Las texturas HD llenaban la memoria de la gráfica, porque la caché solo se vaciaba al llegar a 8192 texturas. Ahora tiene un presupuesto (`gpu_texture_budget_mb`, 1536 MB): al pasarlo, se tira lo que no se haya dibujado en 2 s. Además, las texturas HD de más de 512 px de lado se cargan desde su nivel de 512 (`texture_hd_max_size`; 0 = sin límite), porque el AutoHD 4x ocupa 16 veces más.
- **Parón de 2,2 s**: estaba en la lógica del juego, no en el dibujo. El informe de frames lentos ahora desglosa la parte de juego: lecturas de disco (cuántas, ms, la más lenta), cerebro de la CPU, entrada de la CPU y fantasmas.
- **Vigilante de congelación**: un luchador retenido por la escena de un súper o una transformación durante 10 s sale en el log, y a los 25 s se le libera.
- **Mecha Freezer (100 %)**: el hueco 727 era antes de Dinodroid. El modelo ya era el de Mecha Freezer, pero el retrato (roster, selección y HUD) seguía siendo el de Dinodroid. Ahora usa los retratos originales de Mecha Freezer.
- **Súper técnicas congeladas (fantasmas de Raichi)**: un proyectil no avanza mientras su dueño está "parado". Un fantasma retirado o fusionado contaba como parado, así que su bola o rayo se quedaba quieto en el aire para siempre. Ahora sus efectos terminan con normalidad.
- **Rodeo en grupo**: de 33 rodeos solo 3 llegaban a la espalda. Ahora la CPU avanza en espiral hacia el rival (antes solo giraba a su alrededor), tiene más tiempo según la distancia y puede atacar a la espalda hasta 16 de distancia.

### Texturas HD en segundo plano y fantasmas nuevos para Raichi y XXI (27ar)
- **Texturas HD**: la primera vez que aparece una textura HD se decodifica en un hilo aparte. Mientras tanto se ve la original unos frames y luego cambia a la HD. En la última partida esa decodificación era lo que más pesaba en los frames lentos del combate (21 ms de media). Se cambia con el ajuste `texture_hd_async` (1; 0 = como antes).
- **Fantasmas quitados**: Rage Shenron y Naturon Shenron. Con 5,4 billones de poder en el nivel 3, el director los elegía en casi todas las peleas de XXI.
- **Fantasmas nuevos**: Kid Raditz, Kid Broly, Macki, Flayk y Penne Macareni (nivel 1); Beta 1, Basil dopado, Ganos y Dr. Rotta (nivel 2; Rotta también es favorito de XXI); Saonel, Pirina y Ribrianne (nivel 3); Kale Descontrolada, la Saiyajin Legendaria de 500B (nivel 5); Quitela y Sidra (nivel 6). Sin gigantes ni héroes.
- **Forma fija**: Kale Descontrolada y Ribrianne no se transforman ni se destransforman, tampoco por cansancio.

### Trunks Super Saiyan traje 4 con el modelo del traje 3 (27as)
- Trunks Super Saiyan (40) traje 4 (4MM) usa el modelo del traje 3, tanto el normal como el dañado. Las animaciones, los ataques y la potencia (4MM) siguen siendo los suyos.

### Ultimates en MAX POWER y sin re-subir tras un colapso (27at)
- **Ultimates**: en MAX POWER, los huecos seguros del rival y el final de un combo confirmado ya usan el Ultimate. Se mantiene la regla de distancia: un Ultimate de embestida solo se lanza de cerca. El log dice "Ultimate landed/missed" y "ultimate into window".
- **Remate**: con 3 barras o más y el rival por debajo del 40 %, a más de 35 de distancia, la CPU carga a MAX POWER aunque no tenga el ki lleno, para rematar con el Ultimate.
- **Tras un colapso por cansancio**: 10 s sin transformarse, haya o no peligro (en el log, dos luchadores colapsaron al 3–6 % de vida y volvieron a subir al instante). Por debajo del 10 % de vida y desgastado (colapso en los últimos 30 s o menos del 60 % de aguante) tampoco se transforma, salvo que le rodeen 3 rivales o más y tenga aguante para ello.

### El MAX POWER se gasta en el Ultimate (27au)
- **Problema**: en el log hubo 19 cargas a MAX POWER y solo 1 Ultimate. El Ultimate solo salía en un hueco del rival o al final de un combo, y eso rara vez coincidía con los segundos que dura el MAX POWER.
- **Ahora**: en MAX POWER, con la CPU libre, lanza el Ultimate en uno de estos momentos:
  - con el rival aturdido y cerca;
  - con el rival a tiro de rayo (12–70 de distancia) y sin atacar;
  - siempre, si lleva 5 s en MAX POWER.

  Lo intenta cada medio segundo con una probabilidad según la dificultad: Normal 30 %, Difícil 45 %, Muy Difícil 70 %. Un Ultimate de embestida solo se lanza de cerca; si no está a tiro, usa un Blast 2.
- **Rodeos**: mientras está en MAX POWER no rodea, para no tapar el Ultimate.
- **Log**: "spends MAX POWER on the ultimate" y "MAX POWER faded unused". Se cambia con el ajuste `cpu_maxpower_ultimates`.

### Freezer Super, Pumbukin y Tottepo, Ultimates que aciertan y la gráfica atascada (27av)
- **Freezer Super (435), Trajes 1 y 2**: vuelve a su poder de tabla, 12.000M. Un cambio de la ronda 27 le había puesto el 530.000 del Freezer de Namek. Su 2.ª forma tiene 24.000M: el mismo salto ×2 que en Namek (530.000 → más de 1 millón).
- **Pumbukin (195) y Tottepo (197)**, ahora como Fasha y Toma:
  - Traje 1: solo la forma base.
  - Traje 2: base y Ozaru.
  - Traje 3: base entrenada (su SSJ entre 50: Pumbukin 2,7M y Tottepo 3,1M) y su SSJ.

  Al salir de Ozaru vuelven al Traje 2, y al salir de SSJ al Traje 3, sin perder el poder del traje. Usan el mismo modelo en los tres trajes.
- **Ultimates en MAX POWER**: en el log solo acertaban 1 de 15, porque se lanzaban contra un rival libre (al 91 % de vida) o a 72–273 de distancia. Ahora solo se lanzan:
  - contra un rival aturdido y cerca;
  - contra un rival a tiro de rayo que esté en medio de su propia técnica.

  Si no hay hueco, la CPU se acerca y empieza un combo enseguida, y lo remata con el Ultimate. Solo si el MAX POWER está a punto de acabarse (9 s) hace un último intento a 40 de distancia o menos.
- **Gráfica atascada**: el juego se cerró dentro del driver de NVIDIA en la selección de personajes. Antes hubo unos 100 frames de 180–350 ms, todos atascados al enviarlos a la tarjeta y sin cargar texturas nuevas. El barrido del límite de memoria solo corría al crear una textura, y esa pantalla no crea ninguna. Ahora, si 3 frames seguidos tardan más de 100 ms en enviarse, se liberan las texturas que no se han dibujado en 2 s (como mucho cada 10 s; ajuste `gpu_choke_sweep`). El log de frames lentos dice cuántos MB de texturas hay en memoria.

## Ronda 28: el gran salto del cerebro de la CPU

- **Perfiles para todo el roster** (~200 nombres): villano arrogante (Freezer, Cell, Cooler, Black, Zamas, Baby...), guerrero orgulloso, berserker, protector (Piccolo, Gohan, Gine), tramposo (Krilin, Ten, Roshi, Towa), estratega y zoner. Los desconocidos mantienen la personalidad derivada.
- **Villanos que juegan y luego van en serio:** al principio el arrogante juega con el rival; a los 75 s, al bajar al 60 % o con el rival al 20 % se pone serio. Un golpe fuerte enfurece a orgullosos, berserkers y villanos.
- **Transformación por daño:** perder un 15 % en 15 s empuja a la siguiente forma, una a una.
- **Objetivo propio con compromiso** (equipos, 2+ rivales): rematable, el que me ataca, aturdido, de espaldas, cubrir aliado herido; se mantiene 4-6 s.
- **Turnos de ataque:** como mucho 2 (Difícil/Normal) o 3 (Muy Difícil) aliados pegando a un mismo objetivo; el resto dispara ráfagas de ki, carga o flanquea. Se acabó el 5 contra 1 a Freezer.
- **Acorralado:** con 2+ rivales encima 6 s perdiendo vida rompe el cerco (Blast 1 de ataque, evasión o teletransporte; vanish; o Blast 2) y entra en furia. Los villanos ya no huyen.
- **Todo el arsenal:** ráfagas de ki, ki cargado, los dos Blast 1 de cualquier tipo (también los raros, clasificados con los datos del juego: ataque, mejora, teletransporte, especial), Blast 2 en aperturas reales (rival cargando, aturdido o ocupado con otro) y Ultimate en MAX POWER. Se registra el moveset de cada luchador.
- **MAX POWER:** Violent Rush de cerca o acercamiento si no hay apertura; último intento a los 6 s; rival por debajo del 15 % cuenta como apertura.
- **Defensa:** suelo de ki (no gasta el Blast 2 si deja sin ki para defender y recarga por debajo de 35000), reacción humana (Normal 350-450 ms, Difícil 230-300, Muy Difícil 150-200) y tope de lecturas seguidas por dificultad.
- **Informe al final de la pelea** por luchador: daño, combos, Blast 2, Ultimate, Blast 1, ráfagas, lecturas, acorralado, formas.
- Pumbukin y Tottepo: traje 1 solo Oozaru, traje 2 solo SSJ también en la selección. El watchdog ignora a los KO. Menos spam en el log.

## Ronda 28b: las dos ranuras de Blast 1 y de Blast 2

- Blast 1: se mira primero la ranura menos usada (alternando si van igual) y cada ranura tiene su propio tiempo de espera; entre dos Blast 1 seguidos pasan al menos ~5 s.
- Blast 2: sin preferencia fija por la segunda ranura; la que se acaba de usar cede el turno a la otra.
- El informe de fin de pelea separa Blast 1 y Blast 2 por ranura.

## Ronda 28c: arreglos medidos en los logs del 16-12

Plan: `PLAN_IA_R28C_ARREGLOS.md`. Analizador nuevo: `scripts/cpu_log_check.py` (línea base de las peleas de Freezer contra 5 y de Raichi).

- **Ki bajo presión:** rodeado ya no finge recargas (Freezer "recargaba" con 2011, 2011 y 2011 de ki); solo recarga si nadie está a menos de 30, y se anota cuando el ki sube de verdad. Las ráfagas salen a partir de 20 unidades y dejan 30.000 de ki para defenderse.
- **MAX POWER:** dentro no se gasta ki en ráfagas; si falta ki para el Ultimate, recarga solo si está libre. El log anota el ki al entrar y al perderse.
- **Entrar:** quien presiona, remata, está furioso, acorralado, es berserker o domina en poder se acerca con un dash desde 10-20 unidades y empieza el combo a 10 o menos.
- **Combos:** empiezan a 10 unidades (antes 15; 15 de 27 se cortaban en el primer golpe). El log apunta la distancia y la acción del rival.
- **Objetivo:** la distancia pesa menos que rematar, defenderse o cubrir; solo se anota un cambio real.
- **Blast 1:** las mejoras también en juego neutral, cada 20 s.
- **Informe:** se escribe al quedar un solo equipo en pie 3 s, y una marca "cpu fight: start" al empezar.
- Tests: 7 casos nuevos en `test_phase3_cpu_brain.py` (19/19 PASS).

## Ronda 29: asedio, modo tanque, esquivas con diferencia de poder, mandar a volar y transformaciones

Explicación completa para el autor: `NOTAS-RONDA29.md`.

- **Asedio:** cuando 3 o más rivales acosan a uno, la CPU acosada escapa (con un vanish frontal gratis). A los 4 s despierta: ki al 60 %, +1 stock y 0,5 s de súper armadura. El bando atacante pone como máximo 3 aliados sobre un rival y lanza un solo Blast 2 cada 4 s.
- **Modo tanque:** con armadura de nivel 2 o más no gasta ki en leer golpes que no le mueven.
- **Esquivas solo con diferencia de poder:** pasos laterales gratis (4 cada 5 s) que dan ki y stocks.
- **Respeto a la armadura:** un luchador más débil no ataca cuerpo a cuerpo a una armadura que no puede hacer retroceder.
- **SSJ1:** baja voluntariamente solo al 15 % de aguante (al 8 % con un rival cerca), y como máximo 2 veces por pelea.
- **Combos:** se aprende por situación del rival.
- **Blast 2 "reeling":** solo a 35 unidades o menos.
- **Informe:** sale en el KO.
- **Motor:**
  - mandar a volar x2 con armadura y x4 con súper armadura;
  - transformación rápida si el modelo ya está cargado;
  - solo se congela a los cercanos;
  - reparto opcional de la subida de texturas HD.
- Tests: PASS 29 en `test_phase3_cpu_brain.py`; build completo `BUILD_OK`.

## English (summary)
- **Raichi (277)**:
  - Six power versions (100MM–500B) that read as 86 units.
  - A ghost director that fills free fighter slots with fallen villains: hate meter, waves, re-forming, never giant forms.
  - Rematches vary.
  - 267-ghost catalog after review.
- **XXI (U.5)**:
  - The ISO's Tapion outfit is dropped and every costume uses the Traje 1 model.
  - Trajes 1–3 at 800MM and 4–6 at 20B: normal, Raichi mech. Multiverse (Multiverse, Dragon Ball and Z thralls), and Raichi mech. Total.
  - Janemba comes first.
  - Patient AI that finishes weakened rivals.
- **Ginyu's Body Change**: belongs to the soul, grab only, the smart target choice takes the whole body. Tagoma (Ginyu) Trajes 4–7.
- **Cold = Ginyu**: form limits per costume, enforced in battle.
- **Gomah / Super Gomah**: adaptive regeneration, the Third Eye, and the Ojo Dominado costume.
- **Fixes**:
  - Transform costumes are clamped to the destination's count, so Bardock no longer becomes Tapion.
  - Enhanced Namekian regeneration for Saonel, Pirina and Gast Carcolh.
- **Log review (27s)**:
  - Gryll and his copy are removed.
  - Each ghost's outfit is rolled before scoring.
  - The last third of the cast answers the rival's strongest reachable form.
  - Ghosts never own Ginyu's Body Change.
- **Improvements (27t)**:
  - The ghosts rise to the version that covers the rival's strongest form (more than 20x the version); Raichi's own stats are unchanged.
  - No "no usable slot" log spam for fighters without forms.
  - The Namekian regeneration is now visible in the logs.
- **XXI Traje 7 "20 B Raichi mech. Full Total" (27u)**: Traje 6 with ghosts up to level 6 (the gods), capped like Raichi 500B.
- **Hate economy (27v)**: summon cost by level (6..40), 1-2 fodder ghosts in the cast, strike / reserve / attrition modes, strong ghosts re-form in 40 s.
- **Ghost T-pose fix (27w)**: a ghost summoned before reaching the lying-down state now enters like a fighter released from a fusion (flags cleared, body warped, action 0xB).
- **Fight review (27x)**: Raichi takes hits as his version (still hits as 86); the ghost version boost now picks by power, not by index; quieter "no usable slot"; lying-down ghosts keep the native get-up.
- **27y**: a rival surge (fusion or form, more than 3x) makes the strong ghosts wait 30 s while fodder wears him down; ghosts come in with full blast stocks; Barbarian keeps only Traje 1.
- **27z**: crash fix: ghosts no longer get full blast stocks on summon (a fresh ghost fired a super and crashed in BtlAct_SuperBeamHandler); a Namekian ghost gets 4 stocks only when it wants its regeneration.
- **27aa**: Abo and Kado (look-alikes) are never cast together; more varied fodder; a perf guard measures fight fps every 10 s and stands up to 2 fewer ghosts below 26 fps.
- **27ab**: field cap `lychee_field_max` (default 6 active fighters, every team, Raichi/XXI included); when slow and over the mark one ghost is called back every 10 s (half its hate kept); overflow-safe surge test at 5e18.
- **27ac**: squads (the opening wave and a strike bring squadmates), the all-out charge (3+ standing and the rival worn: 6 s on the strongest rival, 20 s apart), ghosts spread over several rivals; guarding Raichi first. Within the field cap and the hate economy.
- **27ad**: crash fix (a ghost called back mid-assist: BtlObjHit_BuildVolumes), call-back only at rest and 15 s without summons after it; destroyed ghosts do not return while fresh ones remain (60/90 s after); bt3_lychee_memory.txt learns fps per fighters on the field (lychee_field_max=0 means learned) and how long each ghost stands; Cooler U.8 Final Form and Shisame keep Trajes 1-2.
- **27ae**: freeze fix: EftShotFx_SpawnBodyLines (and the two row effects) stepped bone to bone by `dist / spacing`; a bone far off gave billions of steps. 64 steps at most.
- **27af**: a squadmate is never stronger than its leader (Xicor 100B beside Towa against Trunks 110MM); the rival reach skips forms Trunks (DBS) never takes (354/358 at 250B, Rage on Trajes 5-7).
- **27ag**: the round 26 roster (624..808, XXI included) now gets its own health / ki / blast rows (XXI fought with 120000 of his 550000); in a rematch last round's ghosts wait behind the unused ones.
- **27ah**: the learned field cap no longer sticks at the largest size measured (Raichi vs 4 got one ghost); an outnumbered owner always gets enough ghosts to even the sides plus one (up to 3), the field stretched 2 over the cap at most; the opening wave evens the sides; the slow-game cut keeps the parity.
- **27ai**: expert CPU from the SuperCombo BT3 guides and the logs: a rush string that lands is hit-confirmed into a rushing technique (Normal 20 %, Hard 45 %, Very Hard 60 %); a guard crash, a foe collapsing out of a form or charging ki far away is punished with a Blast 2 (35/65/90 %, beams only from range); with little ki the CPU sidesteps instead of guarding into a guard crush and fatigue. Settings cpu_expert_combos / cpu_expert_punish / cpu_expert_defense.
- **27aj**: from 9 analysed pro / very hard CPU videos: a rush super coming in close is vanished or side-stepped (rush Blast 2s crush any guard); a foe charging ki at mid range is an opening too (not only past 35); against a giant the CPU opens with a charged smash instead of light hits its super armour absorbs.
- **27ak**: located in the decomp the per-fighter defence windows (BtlMove_UpdateDefenseTimers: guard press opens a 4/3/2-frame vanish window by health, UP+RUSH a 1-frame Z-Counter) and BtlHit_IsFromBehind. A CPU defender now reads an incoming attack at impact and may vanish or Z-Counter (Very Hard 30/20 %, Hard 20/12, Normal 10/6; never without ki, never from behind, less on low health, one read per attack); it does not guard a hit from behind; a target showing its back up close opens a punish window. Setting cpu_expert_counters.
- **27al/27am**: expert combo routes run step by step with hit-confirm (rush > rushing technique, Lift Strike > air combo, Ground Slash > Dragon Tornado, full power smash > Dragon Smash, technique > second rush, Heavy Finish > Blast 2), weighted by difficulty / giants / what landed this fight; the Auto-Counter / Sonic Sway stance (actions 0x67..0x69) with ki to spare; Blast 1 by kind (evasion before the exchange, healing at range, power-up for the push) from the skill ids; a blast stock kept for them before MAX POWER; a form memory (bt3_form_memory.txt, seeded from the logs) that prefers, among forms that beat the threat, the one that collapses less.
- **27an**: crater commits no longer stall (exact uniform-grid edge search and cached scar bounds in the soft-float wall builder, identical output, ~2-2.7x faster; `bt3: hitch:` log for frames over 45 ms); combo routes also start from the game AI's own close rushes; two longer routes; Blast 2 chosen by range / finish / ki left and by what landed this fight; no form yo-yo after a stamina step-down.
- **27ao**: the slowdowns were HD textures, not craters (hitch log: 200 slow frames, 0 crater work): decoded replacements stay in a RAM cache (`texture_hd_cache_mb`, 1024) instead of being re-read and decoded whenever the 2 s GPU texture cache let them go, and the auto-HD PNG dumps go to a worker thread; combo hit-confirm waits up to 20 ticks and also accepts damage dealt (16/16 routes were dropped at step 1), native combo start only within 9 units; tag rotation at orange (Hard+) and a hand-over before a form collapse when the fighter has reserve members.
- **27ap**: group play (flank around a target an ally holds, then combo its back; relay into an ally's combo on a reeling target; `cpu_group_tactics`); a pending transformation gives up after 6 starts that did not land; no urgent re-climb into a just-left draining form under 40% stamina; HD cache sized to RAM/8 (max 3 GB); the first 300 slow frames are always broken down in the log.
- **27aq**: crash after a super fixed at its cause (VRAM filled by HD textures: GPU texture budget `gpu_texture_budget_mb` 1536 and HD side cap `texture_hd_max_size` 512); slow-frame report now splits game time (file reads, CPU brain, CPU input, ghosts); scene-freeze watchdog (log 10 s, release 25 s); Mecha Frieza 100% (727) uses the stock portraits instead of the slot's old Dinodroid ones; a parked/fused owner no longer freezes its shots in mid-air (Raichi ghosts); flank spirals in with more time.
- **27ar**: HD replacements decode on a worker thread (the original is drawn until it arrives; `texture_hd_async`); Rage and Naturon Shenron removed from the ghosts; 15 new ghosts (Kid Raditz, Kid Broly, Macki, Flayk, Penne Macareni, Beta 1, Basil doped, Ganos, Dr. Rotta, Saonel, Pirina, Ribrianne, Kale berserk, Quitela, Sidra); Kale berserk and Ribrianne keep their form (no transform, no exhaustion collapse).
- **27as**: Trunks Super Saiyan (40) Traje 4 (4MM) loads Traje 3's model (normal and damaged); animations, attacks and power stay its own.
- **27at**: in MAX POWER, safe windows and confirmed combo ends use the ultimate (rush range check kept; logs "Ultimate landed/missed"); MAX POWER is gone for to finish with 3+ stocks against a target under 40% at range over 35; no transformation for 10 s after an exhaustion collapse, nor under 10% health while worn, unless swarmed by 3+ with stamina.
- **27au**: MAX POWER is spent: in MAX POWER and free, the CPU fires the ultimate into a reeling target up close, at a non-attacking target in beam range, or after 5 s regardless (rush ultimates kept to 18 units; chance per half second 30/45/70% by difficulty; `cpu_maxpower_ultimates`); no flanking in MAX POWER; logs "spends MAX POWER" / "faded unused".
- **27av**: Freezer Super 435 back to his table power (12.000M, x2 to the 2nd form as on Namek); Pumbukin / Tottepo get three costumes like Fasha / Toma (base; base + Ozaru; trained base at SSJ/50 + SSJ, coming back to their own costume); MAX POWER ultimates only into a reeling target or one committed to a technique at beam range, else a combo started at once ends with it (1 of 15 landed before); a graphics card choking (3 frames over 100 ms in the hand-over) frees textures not drawn for 2 s, since the budget sweep only ran when a texture was made (crash in nvoglv64 on the select screen); slow-frame lines show the texture MB held.
- Round 28: whole-roster personality profiles, toying villains and rage, form on damage, committed target choice, attack tokens, cornered mode, full arsenal (ki volleys, every Blast 1 kind, Blast 2 openings, Ultimate), MAX POWER Violent Rush, ki floor and human reaction times, end-of-fight report; Pumbukin/Tottepo select filter; watchdog skips KO'd fighters.
- Round 28b: both Blast 1 slots (least-used first, per-slot cooldowns) and both Blast 2 (no fixed preference, variety) used in turn; per-slot report.
- Round 28c: log-measured fixes: no fake recharges under pressure, ki floor for volleys, MAX POWER keeps ki, step-in and combo start at 10, target score/log, neutral power-ups, end-of-fight report; log analyzer scripts/cpu_log_check.py.
- Round 29: siege (3+ attackers: break-out, free vanish, awaken with ki/stock/0.5 s super armour; swarm cap 3, one ally Blast 2 per target per 4 s), tank mode, power-gap-only evasion with rewards, armour respect, SSJ1 step-down at 15%, combo learning, report at KO; engine: x2/x4 armour knock-away, fast transformation when the model is loaded, freeze only nearby fighters, optional HD upload budget. Details: NOTAS-RONDA29.md.
- Round 29b: step-downs by each form's own drain time (12 s / 22 s fast forms), re-climb only with 60% stamina, exhaustion for 16 fighters, softer armour respect, no Blast 2 into full armour, sticky targets, no power save vs Raichi's ghosts, HD upload budget on, per-fight perf line, knock-away / form-freeze logs.
