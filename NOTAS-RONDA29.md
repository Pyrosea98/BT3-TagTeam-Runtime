# Ronda 29: notas para el autor

*English summary at the end.*

Este documento cuenta qué se hizo hoy (16-12-2026), por qué, y cómo comprobarlo o desactivarlo.

- Rama: `feature/mega-roster-b8-b25`.
- Todo va detrás de ajustes de `bt3_settings.txt`, y cada ajuste se puede apagar sin recompilar.
- Nada de esto se aplica en línea ni en las repeticiones.
- Lo nuevo que toca el motor tampoco se aplica en peleas con guion (historia o escenarios).

## 1. De dónde sale esta ronda

Partimos de tres combates tag de prueba jugados con la Ronda 28c:

- Freezer contra 5;
- dos peleas de XXI.

Su `game.log` se analizó con `scripts/cpu_log_check.py`.

**Lo que ya funcionaba (y se mantiene):**
- Cero recargas de ki falsas.
- El MAX POWER perdido bajó del 62 % al 19 %.
- Las entradas al MAX POWER tienen ki para el Ultimate.
- Los combos cortados en el primer golpe bajaron al 13 %.
- Se usan las dos ranuras de Blast 1.

**Lo que fallaba:**

| Problema | Lo que mostró el log | Causa |
|---|---|---|
| Freezer acosado por todo el equipo rival | 41 flanqueos y 22 relevos sobre él. 83 lecturas de defensa perdidas por falta de ki. | Gastaba ki en leer golpes de rivales que, por la armadura de poder, ni siquiera podían hacerle retroceder. A la vez, todos los aliados del otro bando se sumaban al combo. |
| Demasiadas transformaciones | 29 cambios de forma en una pelea. | La CPU bajaba de SSJ a base por aguante (al 25–35 %) y volvía a subir. Era un ciclo. |
| Transformaciones largas | Formas 590/591/595: unos 180–200 frames hasta el cambio de modelo. Bardock: 70–135. | Toda la pelea se congelaba durante cada transformación, también con más de dos luchadores. |
| Blast 2 a rivales tambaleándose | 10 de 29 acertados. | Se lanzaban desde hasta 60 unidades. |
| Combos según lo que hacía el rival | Rival aturdido: 71 % acertados. Rival atacando: 29 %. Rival lanzando ki: 0 de 3. | No había aprendizaje por situación. |
| Informe de fin de pelea | No salía al acabar. | El cerebro de la CPU deja de ejecutarse en el KO (estado de combate 4), antes de los 3 s que esperaba el informe. |

Además, la comunidad del Discord pidió dos cosas:
- esquivas rápidas para quien no puede aguantar golpes, **solo cuando hay diferencia de poder**;
- **mandar a volar** al rival: x2 con armadura y x4 con súper armadura.

## 2. Qué se cambió

### Tanda 1: cerebro de la CPU (`port/include/mod_cpu_tactics_native.inc`)

**I. Informe al KO**
- `Port_CpuTacticsTick` escribe el informe en cuanto el combate pasa al estado 4 o posterior.
- El informe sigue saliendo una sola vez por pelea.
- La línea del informe gana estos contadores: `siege`, `awakens`, `exits`, `tank-skips`, `gap-evades`, `clean`, `learn-skips`, `armour-respect` y `step-downs`.

**T1. Menos bajadas voluntarias de forma**
- Las formas del primer nivel de su familia (SSJ1 y equivalentes) solo bajan voluntariamente:
  - al 15 % de aguante (`cpu_stepdown_ssj1_pct`);
  - al 8 % si hay un rival a menos de 30;
  - y como máximo 2 veces por pelea (`cpu_stepdown_max`).
- SSJ3 y las formas fuertes siguen bajando al 35 %, como se decidió en la Ronda 17.
- El agotamiento (el colapso al llegar a 0) no cambia.

**M. Modo tanque** (`cpu_tank_mode`)
- Un luchador con armadura de nivel 2 o más contra su atacante:
  - no lee el golpe (ni vanish ni Z-Counter);
  - no se cubre;
  - y no gasta ki en eso.
- Contra rayos, solo deja de reaccionar si tiene armadura total (nivel 4).
- Contra agarres, a partir del nivel 3.
- Se usa `Port_PowerArmorTier`, que ya respeta las dos reglas de armadura: los niveles clásicos x2,5/x5/x15/x40 y el porcentaje 80/70 % de `power_gap_rule=1`.

**A. Asedio: qué pasa cuando varios acosan a uno** (`siege_enabled`, `siege_awaken`)
- **Cuándo hay asedio:**
  - 3 o más rivales distintos le atacan en 4 s;
  - o 3 o más rivales están a menos de 25 durante 3 s (con 1 s de margen).
  - No cuentan los atacantes contra los que el acosado ya tiene armadura de nivel 2 o más.
- **Al empezar el asedio**, la CPU intenta escapar:
  - Blast 1 de escape, vanish o Blast 2 (se reutiliza la reacción "acorralado" de la Ronda 28);
  - **un vanish frontal gratis** por asedio;
  - y ganas de pasar a su siguiente forma.
- **A los 4 s de asedio "despierta"**, como máximo una vez cada 30 s:
  - el ki sube al 60 %;
  - gana +1 stock de Blast;
  - y tiene **súper armadura durante 0,5 s**. `Port_PowerArmorTier` devuelve como mínimo el nivel 2 mediante `Port_CpuSiegeArmor`.
- **Mientras dura el asedio:**
  - recupera un 1,5 % de ki por segundo;
  - fija su objetivo 8 s en el rival más débil, para ir quitándose atacantes de encima.
- **Por el bando atacante:**
  - como máximo 3 aliados se juntan sobre un mismo rival (`cpu_group_swarm_cap`);
  - no hay flanqueo ni relevo contra quien les tiene armadura;
  - sobre un rival asediado solo atacan cuerpo a cuerpo 2 a la vez;
  - entre aliados, un solo Blast 2 por objetivo cada 4 s (los Ultimates en MAX POWER no tienen este límite).
- **Jugadores humanos:** solo despiertan con `siege_awaken=2`.

**D. Esquivas, solo con diferencia de poder** (`cpu_power_gap_evasion`)
- **Cuándo se activa:** el rival tiene armadura contra mí y yo no la tengo contra él. Así, en peleas igualadas no cambia nada.
- **Qué hace la CPU contra golpes:**
  - esquiva con paso lateral en el 60 % de los casos, vanish en el 25 % y se cubre en el 15 %;
  - tiene 4 esquivas gratis cada 5 s (`cpu_evasion_free_per5s`); después, vanish con ki o cubrirse;
  - encadena hasta 3 esquivas, con 20 frames entre ellas (`cpu_evasion_chain`).
- **Contra rayos a 40 o menos:** paso lateral en lugar de cubrirse.
- **Recompensa por esquiva limpia** (sin perder vida en los 20 frames siguientes):
  - +3000 de ki;
  - +1 stock cada 3 esquivas limpias, o cada una durante un asedio.
- **Respeto a la armadura** (`cpu_respect_armor`): un luchador más débil no ataca cuerpo a cuerpo a quien no puede hacer retroceder:
  - nunca contra armadura de nivel 2 o más;
  - contra nivel 1, solo por la espalda.

**R. Blast 2 y objetivo**
- R1: el Blast 2 contra un rival tambaleándose solo se lanza a 35 unidades o menos (antes, 60).
- R2: un rival contra el que mis golpes no sirven puntúa menos como objetivo.

**L. Aprender de lo que salió bien** (`cpu_learn_combos`)
- Se anota el éxito de los combos según lo que hacía el rival al empezar. Hay 8 situaciones: aturdido, atacando, lanzando ki, cubriéndose, técnica, quieto, dash y otras.
- Los valores iniciales salen de los logs de la Ronda 28c: aturdido 71 %, atacando 29 %, ki 0 %.
- Si en una situación aciertan menos del 35 % (con 4 intentos o más), la CPU se guarda el combo 4 de cada 5 veces. La quinta lo intenta igualmente, para seguir aprendiendo.

### Tanda 2: motor

**K. Mandar a volar** (`src/battle/btl_char_hit.c`, `src/battle/btl_act_a.c`; ajustes `power_gap_knockback`, `_armor` y `_super`)
- Cuando el atacante tiene armadura contra el defensor, la acción de salir despedido (0xD5/0xD6/0xDF) va más lejos:
  - con armadura (niveles 1–2): x2 de velocidad;
  - con súper armadura (niveles 3–4): x2 de velocidad y el doble de tiempo de vuelo, unas 4 veces la distancia.
- Solo con golpes de cuerpo.
- No se aplica a los agarres, ni en línea, ni en repeticiones, ni en historia o escenarios.

**T2. Transformación rápida** (`src/battle/btl_act_h_b.c`, `BtlAct_TransformA`; ajuste `transform_fast`)
- Si el modelo de la forma ya está en memoria a los 12 frames (es decir, en repeticiones y bajadas), se salta el resto de la introducción.
- El coste se paga una sola vez: el cambio de modelo hace exactamente lo mismo que el bucle original.
- No se aplica en línea ni en repeticiones, porque el tiempo de carga cambia según la máquina.
- **Nuevo log** `bt3: form show: actorN -> chara after F frames`, para medir cuánto dura cada transformación.

**T3. Congelar solo a los cercanos** (`src/battle/btl_char_mgr.c`; ajuste `transform_freeze_scope`)
- Con más de dos luchadores, mientras uno se transforma solo esperan:
  - los rivales a 35 o menos;
  - quien lucha con él;
  - y quien también esté cambiando de forma.
- El resto de la pelea sigue.
- Con `transform_freeze_scope=0` se vuelve a congelar a todos, como antes.

### Tanda 3: rendimiento

**T4** (`port/src/gs/gs_draw.c`, `gs_texpack.c`; ajuste `texpack_upload_per_frame`, **0 = apagado** por defecto)
- Con un valor N, solo se suben a la GPU N texturas HD por frame. Las demás se ven con sus píxeles originales ese frame y se reintentan en el siguiente.
- Motivo: los tirones de las transformaciones (de 12 a 105 ms) venían de enviar el frame, no de descomprimir (1–4 ms).
- Está apagado hasta medirlo en una prueba.

**T5:** queda pendiente de esas mediciones.

## 3. Ajustes nuevos (todos en `bt3_settings.txt`)

| Ajuste | Por defecto | Para qué |
|---|---|---|
| `cpu_stepdown_ssj1_pct` / `cpu_stepdown_max` | 15 / 2 | Bajadas voluntarias de las formas de nivel 1 |
| `cpu_tank_mode` | 1 | No gastar ki contra golpes que no mueven |
| `siege_enabled` / `siege_awaken` | 1 / 1 | Asedio. Despertar: 1 = solo CPU, 2 = también humanos, 0 = no |
| `cpu_group_swarm_cap` / `cpu_respect_armor` | 3 / 1 | Máximo de aliados sobre un rival; no golpear armaduras |
| `cpu_power_gap_evasion` / `cpu_evasion_chain` / `cpu_evasion_free_per5s` | 1 / 3 / 4 | Esquivas con diferencia de poder |
| `cpu_learn_combos` | 1 | Aprendizaje de combos por situación |
| `power_gap_knockback` / `power_gap_knockback_armor` / `power_gap_knockback_super` | 1 / 2 / 4 | Mandar a volar |
| `transform_fast` / `transform_freeze_scope` | 1 / 1 | Transformación rápida y congelado acotado |
| `texpack_upload_per_frame` | 0 | Reparto de subidas de texturas HD |

`cpu_agile_trait`, que aparecía en el plan, **no se ha implementado**: queda reservado.

## 4. Qué se ha comprobado y qué no

**Comprobado:**
- `test_phase3_cpu_brain.py` tiene un bloque nuevo, **PASS 29**, que cubre:
  - el asedio: entra, despierta una sola vez, súper armadura de 0,5 s, salida, e ignora a los atacantes con armadura;
  - el modo tanque;
  - las esquivas: presupuesto y recompensa;
  - el respeto a la armadura;
  - la bajada de SSJ1;
  - el aprendizaje de combos;
  - el límite de Blast 2 entre aliados;
  - el informe al KO;
  - el alcance del congelado.
- Todos los tests de `tag_tournament` pasan, y el build completo termina en `BUILD_OK` (WSL).
- `scripts/cpu_log_check.py` mide lo nuevo:
  - cambios de forma y bajadas;
  - frames de cada transformación;
  - asedios, despertares, vanish gratis y salidas;
  - Blast 2 retenidos;
  - esquivas y combos guardados;
  - tanque y respeto;
  - Blast 2 "reeling", flanqueos y relevos;
  - informes.

**Sin comprobar todavía en el juego:**
- K (mandar a volar), T2 y T3 se han compilado y revisado, pero aún **no se han visto en una partida**.
- El siguiente paso es jugar las mismas 3 peleas.

## 5. Objetivos para la próxima prueba (las mismas 3 peleas)

| Métrica | Ronda 28c | Objetivo |
|---|---|---|
| Cambios de forma, combate 1 | 29 | ≤ 12 |
| Lecturas perdidas por falta de ki (Freezer) | 83 | < 15 |
| Cambios de objetivo (Freezer) | 54 | < 25 |
| Flanqueos y relevos sobre Freezer | 63 | < 15 |
| Blast 2 "reeling" contra Freezer | 8 | ≤ 4 |
| Salidas del asedio (Freezer) | 0 | ≥ 2 |
| Blast 2 acertados | 34 % | ≥ 45 % |
| Combos acertados / empezados | 49 % | ≥ 55 % |
| Informes por pelea | 0 a su hora | 1 por pelea |
| Lo que ya se cumple | ✅ | sin empeorar |

Lo que no cumpla se apaga con su ajuste y se revisa con el log.

## 6. Qué queda fuera, y propuestas para el autor

- **Armadura por porcentaje 80 %/70 %:** ya existe (`power_gap_rule=1`). Solo falta probarla.
- **Técnicas cargadas que rompen la armadura** (Kienzan, Kikoho, Final Flash): es un cambio del daño del motor. Se deja para la Ronda 30, **si el autor está de acuerdo**.
- **Escalas de poder por traje, Kaioken de Piccolo, fusión con Nail o Kamisama, versiones niño:** son datos y modelos de la ISO. Le corresponden al autor.
- **Ideas para la Ronda 30**, sacadas del vídeo de Raging Blast 3 que compartió la comunidad:
  - asistencias de compañero;
  - cambio rápido de luchador;
  - que la CPU busque choques de rayos y desvíos con armadura (los desvíos ya existen: `Port_BigDeflectScan`);
  - más destrucción del escenario.

---

## English summary (Round 29)

Three tag fights were played on Round 28c and analysed (`scripts/cpu_log_check.py`). The problems found:

- **Freezer was swarmed.** Four rivals piled on him with 63 flanks and relays, and he lost 83 defensive reads for lack of ki. He was spending ki reading hits that could not even flinch him.
- **Too many form changes.** There were 29 in one fight, from SSJ1 stamina step-downs at 25–35 % followed by re-transforms.
- **Every transformation froze the whole fight.**
- **"Reeling" Blast 2s missed.** Only 10 of 29 landed; they were fired from up to 60 units.
- **No end-of-fight report.** The brain stops at the KO.

The community asked for two things:

- quick evasions, only when there is a power gap;
- armour knock-away, x2 with armour and x4 with super armour.

All the changes below are behind settings. They are never applied online or in replays, and the engine changes are not applied in story or scenario fights either.

**CPU brain** (`mod_cpu_tactics_native.inc`):
- The report is printed at the KO.
- SSJ1-tier forms step down only at 15 % stamina, or at 8 % with a rival within 30, at most twice per fight. SSJ3 keeps 35 %, and exhaustion is unchanged.
- **Tank mode:** a fighter with tier 2+ armour against its attacker spends no read and no ki on that hit.
- **Siege**, triggered by 3+ attackers in 4 s, or 3+ rivals within 25 for 3 s:
  - the besieged CPU tries to break out, and gets one free frontal vanish;
  - after 4 s it awakens (ki to 60 %, +1 stock, 0.5 s of super armour through `Port_CpuSiegeArmor`), at most once every 30 s;
  - it regains 1.5 % ki per second;
  - it locks onto the weakest attacker for 8 s.
- **Attacking side:**
  - at most 3 allies on one rival;
  - only 2 in melee on a besieged rival;
  - no flank into armour;
  - one ally Blast 2 per target every 4 s.
- **Power-gap evasion:**
  - only when the rival has armour against me and I have none against it;
  - side step 60 % / vanish 25 % / guard 15 %;
  - 4 free evasions per 5 s, chains of 3;
  - a clean evasion gives +3000 ki, and +1 stock every 3 (every 1 under siege);
  - weaker fighters do not melee into armour.
- Reeling Blast 2s only at ≤35 units, and armoured targets score lower.
- **Combo learning** by rival-action bucket: when a bucket lands under 35 % of the time, the combo is held 4 times in 5.

**Engine:**
- Armour knock-away x2 / x4 on blow-away actions.
- Fast transformations when the model is already loaded (repeats and step-downs), with a new `form show` log.
- With 3+ fighters, a transformation holds only the nearby (≤35) or engaged fighters.
- Optional per-frame HD texture upload budget (`texpack_upload_per_frame`, off by default).

**Verification:**
- The new test block PASS 29 passes, along with the whole suite, and the full build ends in `BUILD_OK`.
- Knock-away, fast transformations and the freeze scope have not been seen in-game yet.

---

# Ronda 29b: lo que mostraron las peleas de prueba y los arreglos

## Resultados de la Ronda 29 en partida

Se jugaron 3 peleas: Golden Freezer contra el equipo de Bardock (5), Freezer 100 % contra Vegeta, Raditz y Goku, y Raichi con sus fantasmas contra esos tres.

**Lo que funcionó:**

| Punto | 28c | 29 |
|---|---|---|
| Flanqueos y relevos sobre Freezer | 67 | 0 |
| Lecturas perdidas por falta de ki (Freezer) | 83 | 3 |
| Cambios de forma en la pelea grande | 29 | 12 |
| Informe al acabar | no salía | 3 de 3 |

Además, el asedio y el despertar actuaron en la pelea de Raichi, y la transformación rápida se usó 23 veces.

**Lo que falló:**
- **El equipo débil se volvió pasivo.** Hubo 425 rechazos de ataque cuerpo a cuerpo a Golden Freezer, 78 ráfagas de ki, solo 1 de 16 Blast 2 acertados y combos 2 de 11.
- **Bardock seguía alternando SSJ2 y SSJ.** Bajó 6 veces: la regla de la 29 solo cubría el primer nivel.
- **Demasiados cambios de objetivo.** Golden Freezer cambió 45 veces, 27 de ellas por "el más cercano".
- **Ahorro de poder contra Raichi.** Vegeta y Raditz bajaban de forma porque Raichi cuenta como 86 de poder, aunque tenía fantasmas detrás.
- **Rendimiento:**
  - la pelea 1 tuvo 177 tirones de media 52 ms, igual que en la 28c;
  - en 188 de los 282 frames lentos se crearon 10 o más texturas a la vez;
  - el registro de tirones (máximo 200 por sesión) se agotó en la primera pelea;
  - la pelea de Raichi iba a 21,8–29,5 fps, y el control de rendimiento retiró fantasmas.
- **Fallo encontrado en el desgaste:** `mod_exhaustion_native.inc` solo cubría 12 luchadores. Los luchadores 13 a 16 (peleas de 13–15) no tenían desgaste de formas ni mecánicas especiales.

## Arreglos de la 29b

1. **Bajadas de forma según el desgaste propio de cada forma.**
   - El sistema de desgaste ya da a cada forma su ritmo de aguante por segundo:
     - SSJ1: 450 (dominado: 100);
     - SSJ2: 900 (dominado: 150);
     - SSJ God / UI: 600;
     - Blue / Divinas: 1200;
     - SSJ3: 1500;
     - Kaioken, 100 %, Golden y Ozaru: 2100;
     - Kaioken x20 y similares: 3000;
     - Control Total: 75;
     - formas biológicas (Freezer, Cell, Buu…): 0.
   - Ahora se exporta (`Port_FormDrainPerSec`), y la CPU baja cuando a la forma le quedan **12 s**.
     - En formas de 1200/s o más: 22 s, porque cuesta encontrar un momento libre (así SSJ3 sigue bajando hacia el 33 %, como en la Ronda 17).
     - Rematando: la mitad del tiempo.
     - Con un rival a menos de 30: 4 s menos.
     - Siempre entre el 5 % y el 40 % de la barra.
   - Como máximo 3 bajadas voluntarias por pelea. El colapso por agotamiento no cambia, y Broly LSSJ conserva su 10 %.
   - Ajustes: `cpu_stepdown_by_time` (1), `cpu_stepdown_secs` (12), `cpu_stepdown_max` (3).
2. **Volver a subir solo con aguante.**
   - Tras una bajada, se sube solo con un 60 % de aguante (`cpu_reclimb_stamina`). Antes, a los 30 s se podía subir igualmente.
   - Con una forma que desgasta, nunca se sube más con menos del 35 %.
   - Se mantiene la excepción de peligro real: un 35 % de vida o menos con un 40 % de aguante o más.
3. **Desgaste para los 16 luchadores** (`EXH_N 16`).
4. **Respeto a la armadura más suave.**
   - Contra armadura de nivel 1 se puede atacar cuerpo a cuerpo (los lanzamientos sí le hacen retroceder).
   - Contra nivel 2 o más, solo cuando el rival está ocupado: de espaldas, pegando a otro, tambaleándose o cargando ki.
5. **Sin Blast 2 contra armadura total** (nivel 4) salvo si el rival está ocupado. Los Ultimates en MAX POWER no tienen esta restricción.
6. **Objetivo más estable.**
   - Bloqueo de 6–8 s.
   - "Más cerca" ya no basta para cambiar: hace falta una ventaja de 20 puntos. Rematar, defenderse o una espalda descubierta siguen mandando.
7. **Ahorro de poder.** Se mide contra el rival más fuerte y nunca se usa si el rival tiene fantasmas de Raichi.
8. **Rendimiento.**
   - El reparto de subidas de texturas HD queda **activado**: `texpack_upload_per_frame=6` por frame.
   - Nueva línea al acabar cada pelea, `bt3: fight perf: frames, fps medio, frames de más de 45 ms, peor frame`.
   - El registro de tirones se reinicia en cada pelea.
9. **Logs nuevos:**
   - `bt3: knock-away:` (mandar a volar);
   - `bt3: form freeze:` (cuántos esperan y cuántos siguen luchando durante una transformación).

**Verificación:** PASS 29 ampliado con los casos de la 29b. Todos los tests pasan y el build termina en `BUILD_OK`. Desplegado en el juego, pero pendiente de probarlo en partida.

## Round 29b (English)

The in-game test of Round 29 showed four problems:
- The weak team turned passive: 425 melee refusals against Golden Freezer and 1 of 16 Blast 2s landed.
- Bardock still cycled SSJ2↔SSJ.
- Targets switched too often.
- Fighters stepped down from their forms to save power against Raichi (who reads as 86).

It also found that form exhaustion covered only 12 fighters.

The fixes:
- **Step-downs follow each form's own drain.** The time the form has left decides the step-down: 12 s, or 22 s for forms that drain 1200/s or more, clamped to 5–40 % of the bar.
- **Re-climbing needs 60 % stamina,** with no time escape.
- **Exhaustion covers 16 fighters.**
- **Armour respect is softer.** Tier 1 can be fought freely; against tier 2+ only while the rival is busy. No Blast 2 into all-contact armour.
- **Sticky targets:** a 6–8 s lock, and being closer is no reason to switch.
- **No power save** against the strongest rival or against Raichi's ghosts.
- **Performance:** the HD upload budget is on (6 per frame), and every fight ends with a `fight perf` line.
- **New log lines:** knock-away and form freeze.

---

# Ronda 29c: retrasos al transformarse, desgaste más realista, Satan SSJ, Freezer (U.8) rehecho

## Lo que mostró la pelea de prueba de la 29b
- **Pantalla negra:** el reparto de texturas HD (activado en la 29b) re-decodificaba cada frame las texturas aplazadas, y el juego iba a ~1 fps. Corregido y apagado por defecto (commit `df2b4c0`).
- **Transformaciones con retraso.** Raditz y Goku intentaban transformarse mientras Vegeta se transformaba en pantalla. Como el motor solo deja transformarse a uno a la vez, contaba "no entró 4 veces" y esperaban 10 s. Ahora esperar a que acabe la transformación de otro no cuenta como fallo.
- **Desgaste.** Con la regla de la 29b ("bajar a 12 s del final"), las peleas de 6 dejaban muy poco margen para encontrar un momento libre. Bardock llegó al 0 % en SSJ2 y hubo 3 colapsos. Comparado con la 28c y la 29:
  - no hubo ningún ciclo SSJ2 ↔ SSJ (antes, 5 en la pelea de Golden Freezer);
  - pero las bajadas llegaban tarde.

  Ahora se baja a **25 s** del final (35 s en formas de 1200/s o más), nunca por debajo del 15 % (8 % rematando) y con un tope del 45 %.

## Roster
- **Mr. Satan Super Saiyan (sueño):** Trajes 1 y 2 iguales, a 200B (vida 900.000, 7 barras, ki 100.000). La armadura va por diferencia de poder, así que sube con él. Traje 3 retirado.
- **Freezer (U.8), rehecho con el Freeza de la ISO Multiverse:**

  | Forma | Modelo | Poder | Vida / barras |
  |---|---|---|---|
  | 1a Forma | Freezer 1a forma (91) | 5,3M | 110.000 / 5 |
  | 2a Forma | Freeza 2da Forma (Multiverse) | 10,6M | 120.000 / 5 |
  | 3a Forma | Freezer 3a forma (93) | 21M | 130.000 / 5 |
  | Forma Final | Freeza Forma Final (Multiverse) | 300M | 175.000 / 6 |
  | 5a Forma (Traje 1) | Freeza 5ta Forma (Multiverse) | 900M | 205.000 / 6 |
  | Majin (Traje 2) | Majin Freeza (Multiverse) | 1,2MM | 212.000 / 6 |

  - Las formas 1a, 2a, 3a y Final siguen la escala del Freezer de Namek (530.000 / 1,06M / 2,1M / 30M), ×10.
  - La 5a forma aplica la regla de tres de Cooler (U.8): de Forma Final 1MM a 5a 3MM, es decir ×3.
  - Majin era la "5a forma majin" y ahora es el Traje 2, que en vez de la 5a forma llega a Majin.
  - Desgaste: 2a, 3a y Final son formas biológicas (sin desgaste, como las de Freezer), mientras que la 5a y Majin se desgastan.
- **Freezer normal, Traje 5:** la forma "Mecha Freezer (forma mejorada)" pasa a llamarse **Freezer 5a Forma**.

Los archivos de la 2a forma (ISO Multiverse, slot 153) van en el bloque `14844..14854` del repo privado de assets, no en el de código.

## Round 29c (English)
- **Transform delays:** waiting for another fighter's on-screen transformation is no longer counted as a failed try.
- **Step-downs:** they now keep 25 s / 35 s of the form left, with a 15 % floor.
- **Mr. Satan SSJ:** Trajes 1–2 at 200B; Traje 3 removed.
- **Freezer (U.8)** rebuilt from the Multiverse Freeza:
  - chain: 1a (stock model) → 2a (Multiverse) → 3a (stock) → Final → 5a, all ×10 the Namek Freezer and ×3 for the 5a;
  - Traje 2 ends in Majin instead.
- **Stock Freezer form 295** is renamed "Freezer 5a Forma".

---

# Ronda 29e: cierre por el efecto de un ataque, punteria de los Blast 2 y Ultimates

- **Cierre:** al crear el efecto de un Blast 2 de Freezer, tras bajar de forma, el juego leia datos de modelo que salian de la memoria valida. Ahora cada modelo de efecto se comprueba la primera vez que se usa; si sus datos se salen, el efecto no se crea (`bt3: effect model refused`) y la pelea sigue. Los luchadores no se tocan.
- **MAX POWER:** el ultimo intento "pase lo que pase" iba a los 6 s y fallaba casi siempre (5 de 19 Blast 2, 3 de 14 Ultimates). Ahora es a los 9 s, a 25 unidades como mucho y con el rival sin atacar.
- **Rival tambaleandose:** un rival que sale volando o esta en el suelo ya no cuenta como apertura (7 de 18 acertados): con el empuje de la armadura ya no estaba donde iba el disparo.

**English:** effect models whose mesh data runs off readable memory are refused instead of crashing; MAX POWER last-chance supers wait 9 s, up close, with the rival not attacking; flying or downed rivals are no longer an opening for a Blast 2.

---

# Ronda 29f: Freezer (U.8) al nivel de Cooler (U.8), fantasmas

| Forma | Cooler (U.8) | Freezer (U.8) | Vida / ki / barras |
|---|---|---|---|
| 1a | 40M | 34M | 132.000 / 75.000 / 5 |
| 2a | 80M | 69M | 150.000 / 75.000 / 6 |
| 3a | 150M | 129M | 158.000 / 80.000 / 6 |
| Forma Final | 1MM | 860M | 205.000 / 85.000 / 6 |
| 5a Forma (Traje 1) | 3MM | 2,6MM | 228.000 / 90.000 / 6 |
| Majin 5a Forma (Traje 2) | - | 3,4MM | 236.000 / 95.000 / 6 |

- Proporcion de las versiones normales: Freezer Forma Final 60M y Cooler 70M, asi que Freezer = Cooler x6/7. La Majin sigue a 4/3 de la 5a forma. La armadura y la fuerza van por diferencia de poder.
- Desgaste: las 2a, 3a y Forma Final de Cooler (U.8) ya no se desgastan, igual que las de Freezer (U.8) y las de Cooler normal. Las 5a formas y la Majin si se desgastan.
- Fantasmas de Raichi y XXI: se suman Freezer (U.8) 1a, 2a y 3a (nivel 2). Forma Final y Majin suben al nivel 3, junto a la 5a y a las de Cooler (U.8). XXI los cuenta como fantasmas Multiverse.

**English:** Freezer (U.8) = Cooler (U.8) x6/7 per form, as the stock Freezer / Cooler final forms (60M / 70M); Cooler (U.8) natural forms no longer drain; Freezer (U.8) 1a-3a join the Raichi/XXI ghost pool, Final/Majin move to level 3.

- **Ronda 29g:** las 5a formas de Cooler (U.8), Freezer (U.8) y Freezer (U.8) Majin pasan a ser formas biologicas: no se desgastan, la CPU no baja de ellas por aguante y no colapsan. (English: the U.8 fifth forms are biological: no drain, no step-down, no collapse.)

---

# Ronda 30: más luchadores del Multiverse (U.9, U.12, U.14, U.8) y proporciones de la wiki

Ids nuevos 809-820 (modelos y voces de la ISO Multiverse; assets en el repositorio privado, release `assets-r30`).

| Id | Luchador | Poder | Vida / ki / barras |
|---|---|---|---|
| 809 | Videl (U.9) | 20M (Kaioken pasivo hasta 400M) | 129.000 / 75.000 / 5 |
| 810 | Abuelo Gohan (U.9) | 10M | 114.000 / 65.000 / 5 |
| 811 | Trunks (U.9) | 80M | 155.000 / 70.000 / 6 |
| 812 | Androide 16 (U.12) | 800M | 190.000 / 85.000 / 6 |
| 813 | Trunks (U.12) Ultra Super Saiyajin (Traje 2) | 6MM | 263.000 / 100.000 / 7 |
| 814 | Androide 17 (U.14) | 500M | 182.000 / 85.000 / 6 |
| 815 | Androide 18 (U.14) | 475M | 182.000 / 85.000 / 6 |
| 816-819 | Salza / Recoome / Burter / Jeice (U.8) | 250.000 / 40.000 / 45.000 / 50.000 | 78.000-98.000 / 70.000-75.000 / 4-5 |
| 820 | Cooler (U.8) Majin 5a Forma (Traje 2) | 2,7MM | 229.000 / 90.000 / 6 |

- **Universo 9:** Krillin 100M (Kaioken x20 3MM), Yamcha Androide 5MM (KKx20 100MM), Tien 4,5MM (KKx20 90MM), segun la wiki.
  - Kaioken pasivo de Krillin y Videl: x1,5 (Videl x1,25) con la vida llena, sube con la vida perdida hasta x20. Llega al poder efectivo (armadura, diferencia de poder, IA) y a los multiplicadores de golpe, ki, Blast 2, ultimate y defensa.
  - Tien y su Kaioken x20: ki, Blast 2 y ultimates +30 %.
- **Trunks (U.12):** el Traje 2 es el modelo del Traje 1 con SSJ y Ultra SSJ; el antiguo Traje 2 pasa a Traje 5. Ultra SSJ = SSJ x1,5: golpe +30 %, Blast 2 y ultimates +15 %, recibe -20 %, velocidad -25 %. El SSJ de ese traje tiene +20 % de velocidad. La CPU cambia de estilo: Ultra SSJ al cuerpo a cuerpo, SSJ cuando el rival se aleja o le falta ki.
- **Universo 8 (wiki: Freezer 150M / Cooler 200M, Super Forma x2):** Cooler 5a 3MM -> 2MM. Freezer = Cooler x0,75: 30M / 60M / 113M / 750M / 1,5MM / Majin 2MM. Cooler (U.8) Traje 2 termina en Majin Cooler (biologica, sin desgaste), igual que Freezer.
- Fantasmas de Raichi y XXI: la Fuerza Ginyu (U.8) en el nivel 1 y Majin Cooler en el nivel 3; XXI cuenta 809-820 como Multiverse.
- Multiplicadores de estadisticas por luchador: `Port_StatRowMul` (mod_exhaustion_native.inc) sobre las curvas nativas de btl_char_status.c; solo fuera de linea y con `r26_mechanics`.
- Pendiente de confirmar: Universos 10, 11, 20, 6, 3, 13, 18 y 4 de la lista.

**English:** Round 30 adds Multiverse fighters 809-820 (U.9 Videl / Grandpa Gohan / Trunks, U.12 Android 16 and a Trunks Traje 2 with an Ultra SSJ style switch, U.14 Androids 17 / 18, the U.8 Ginyu Force and Majin Cooler), rescales U.9 and U.8 to the Multiverse wiki, and adds per-fighter stat-curve multipliers (passive Kaioken, Tien's ki, Ultra SSJ strength/speed trade).

- **Ronda 30b, Kaioken pasivo:** gasta ki en proporcion al multiplicador (cada 30 frames, (mult - 1) x 40); con menos de media barra se apaga hasta recuperar 3 barras. Krillin llega como mucho a x10 (su forma Kaioken x20 de 3MM queda por encima); Videl a x20. Tope de dano x4 y de defensa a la mitad. Aspecto: el modo de color 2 del juego (el de la tecnica Kaioken) tine de rojo el cuerpo y mantiene el aura roja; al encenderse y al pasar de x2 / x5 / x10 / x20 hay estallido de aura, sonido de entrar en maxima potencia y temblor de camara. Yamcha Androide no lo lleva. (English: passive Kaioken now costs ki, Krillin capped at x10, damage x4 / guard x2, red Kaioken look with bursts and sound.)

- **Ronda 30c:** el cambio SSJ <-> Ultra SSJ de Trunks (U.12) Traje 2 solo lo decide la regla de estilo; la IA general, la IA nativa y la bajada por aguante no lo hacen por su cuenta (evita bucles de transformaciones). Comprobado en el codigo: la fila 8 multiplica la velocidad de movimiento y la de salida de los ataques. Pendiente: la lista de formas de la seleccion no muestra el Ultra SSJ (no distingue trajes).

- **Ronda 30d:** (1) crash con Krillin / Videl (U.9): el Kaioken pasaba un long long a double y el port no enlaza `__floatdidf` (el stub de link.py cierra el juego con "not implemented yet"); ahora es aritmetica entera. (2) Trunks (U.12) Traje 2 se transformaba en Gogetto SSJ2: el byte de la forma (226) no se resolvia contra la tabla de la ronda 26 desde un luchador del Multiverse; `mt_form_target` consulta `r26_resolve` primero. El Ultra SSJ sale tambien en la lista de formas de la seleccion. (3) IA de ese Trunks segun la wiki (combate contra Vegeta): Ultra SSJ solo para parar o encajar un golpe en el cuerpo a cuerpo, o pegar uno fuerte de cerca; vuelve al SSJ para la espada y la velocidad a los ~8 s, si el rival se aleja o le falta ki. (4) Tien (U.9): su Kaioken x20 en todos los trajes (antes solo desde el Traje 6).

- **Ronda 30e:** todos los trajes de Trunks (U.12) tienen su Ultra SSJ (813). Vuelve a sus 4 trajes de la ISO (se quita el Traje 2 duplicado) y el Ultra SSJ usa los 4 trajes de la ranura 43 de la ISO del Multiverse, emparejados por comparacion de texturas con su SSJ (ranura 40): traje 1->0, 2->3, 3->2, 4->1 (ronda 30h, comprobado en partida). Poder del Ultra SSJ 6MM -> 8MM (x2 del SSJ; la wiki da base 40M, SSJ 2MM y 2o grado 3MM, el 3er grado va por encima; aqui todo a escala x2), vida 281000. IA: en la 30d el reloj del Ultra SSJ empezaba a 0 si llegaba por transformacion normal y lo soltaba al instante (3 intentos en el log); ahora cuenta desde que llega, lo mantiene ~3 s salvo sin ki o rival muy lejos, y entra con 20000 de ki.

- **Ronda 30f:** Estado Kaioken por necesidad (apagado contra rivales no mas fuertes; sube x2..x30 segun el tope de cada uno hasta superar al rival; uno mas bajo el 35 % de vida; ki por segundo 60..1350 y, desde x10, 0,25-0,75 % de vida por segundo sin bajar del 15 %; 4 s de cuerpo resentido al bajar de x10+; 10 s sin estado al salir de una forma Kaioken). Portadores: Krillin y Tien x10, Videl x20, Uub x30, Piccolo What If Kaio-Ken (167, renombrado) x20, Trajes 4-6 nuevos de Piccolo (Fin) y Piccolo (U.16/18) x10 y de Cell (U.17) x5. Etiqueta roja y brillo rojo en la seleccion. Yamcha Androide sin Kaioken: reactor de ki (+400/s), cuerpo cyborg (fila 7 x0,85, fila 8 x1,1), inmune a Moro; su forma 558 pasa a "Potencia Maxima" con desgaste de control unico. Uub base 1MM. Trunks (U.12) Ultra SSJ 15MM y Dai San Dankai (240 ki/s). Crash de la seleccion (ChrView_StepLoad -> BtlObjAnim_PlayModel con objeto NULL al rechazar un modelo) arreglado. Resumen de ayer y hoy en RESUMEN-16-17-DICIEMBRE.md.

- **Ronda 30g:** Trunks (U.12) domina sus dos formas: el cambio SSJ <-> Ultra SSJ no cuesta ki, el Ultra SSJ deja de ser Dai San Dankai (pasa a control total, 15 ki/s, tecnicas baratas) y el SSJ cuenta como SSJ experimentado. Diferencias mas marcadas: SSJ velocidad x1,3 y ki x1,1; Ultra SSJ cuerpo a cuerpo x1,5, Blast 2 / ultimate x1,25, dano recibido x0,7, velocidad x0,7. IA: Ultra SSJ cuando el rival entra al intercambio (ataca de cerca, esta encima o le desgasta de cerca), SSJ cuando el rival se aleja, dispara a distancia o acaba el intercambio; esperas cortas (2 s en SSJ, 3 s en Ultra SSJ); la CPU ya no lo devuelve a base por su cuenta (en los logs de la 30f: "vuelve a base" y una bajada por desgaste 813 -> 510) y sube base -> SSJ primero. Los cambios se registran como "cpu style: ... Trunks (U.12) -> Ultra SSJ / SSJ". Roster: los logs dan 430 luchadores en la seleccion antes y despues de la 30f; ahora el juego registra por que queda fuera un luchador del Multiverse (roster lleno, es una forma o sin modelo).

- **Ronda 30h:** Trunks (U.12) Ultra SSJ: los modelos de los Trajes 3 y 4 intercambiados, como se vio en partida (ranura 43 de la ISO: traje 1->0, 2->3, 3->2, 4->1).

- **Ronda 30i:** Trunks (U.12) Ultra SSJ habla con la voz de Trunks (el banco de la ranura 43 de la ISO era de Freezer). Cambio SSJ <-> Ultra SSJ (logs de la 30g: el cambio solo se ponia en cola y esperaba tras la pelea, cuatro "-> SSJ" seguidos antes de ocurrir, y el Ultra SSJ llegaba con el rival ya encima): ahora arranca al momento si esta libre, con medio segundo de superarmadura; pasa a Ultra SSJ cuando el rival se acerca (a 22 o menos y acercandose o atacando, a 9 o menos, o por debajo del 50 % de vida a 14), vuelve a SSJ a 35 o mas, a 22 tras 1,25 s, o si el rival dispara a 14 o mas; espera minima 0,75 s por forma. Una ventana de estilo de una pelea anterior ya no deja al planificador hacer el cambio al empezar.

- **Ronda 31: transformacion rapida** (Ajustes > Batalla > "Transformacion rapida": Desactivada / Automatica, por defecto / Siempre; `transform_quick`). El acto de transformarse dentro de la pelea: sin corte de camara, sin congelar al rival (sin hit-stop 0x125) ni a los luchadores cercanos, sin empujon ni tiempo extra; la pose de concentracion con el aura, la luz y el sonido de la transformacion mientras carga el modelo (6 fotogramas como minimo), y el grito al aparecer; la accion termina 10 fotogramas despues. Se decide al poner la transformacion en cola (`port/include/mod_quick_transform.inc`, `btl_act_j.c`) y la presenta `BtlAct_QuickPresent` (`btl_act_h_b.c`); nunca en linea ni en repeticiones. Automatica: bajar de forma (a base, a un nivel inferior, ahorro de poder, agotamiento), el Kaioken como forma, los aumentos de musculo (100 %, Full Power, Golden Freezer), SSJ y SSJ2 de los veteranos y las parejas dominadas (Trunks U.12, Android Yamcha U.9), y cualquier forma ya mostrada en la pelea por ese luchador (la primera vez conserva la animacion). Siempre: todas salvo gigantes y Ozarus, fusiones, absorciones, Hildegarn y Gas con las Bolas de Dragon. IA: tras una transformacion rapida decide de nuevo antes (45 ticks) y, con la opcion activa, el ahorro de poder baja un nivel con el rival a 1/3 de su poder (antes 1/5). Log: "quick transform: actorN A->B (motivo)" y "form show: ... (quick transformation)".

- **Ronda 31b:** la opcion "Transformacion rapida" pasa arriba del todo en Ajustes > Reglas de combate (estaba en CPU / Entrenamiento).

- **Ronda 31c: arreglo del bloqueo de la transformacion rapida** (logs: Goku (Fin) vs Vegeta en modo Siempre). La IA reiniciaba la transformacion 35->36 de Vegeta cada 15 fotogramas mientras cargaba el modelo (siete veces); cada reinicio dejaba otra peticion de modelo en la cola de cambios, que nadie confirmaba: la cola esperaba para siempre con el tiempo de la batalla parado (pelea congelada, Goku en pose T con su 6->5 detras). Ahora: nada puede poner en cola otra transformacion mientras corre una rapida (`BtlAct_QueueTransform`), el reintento de la IA no arranca con una transformacion en curso (0xEC..0xF0), una sola peticion de modelo por transformacion rapida, la accion queda retenida desde el primer fotograma, y una peticion de una transformacion rapida cuya accion ya no existe se retira de la cola a los 10 fotogramas (`BtlChange_Update`, log "model request ... retired").

- **Ronda 31d:** revision de 3 peleas en modo Siempre: 13 transformaciones rapidas sin bloqueos (22-24 fotogramas de carga del modelo, ninguna peticion huerfana). Vegeta Majin bajaba por cansancio de SSJ2 (622) directamente a base (620; no tiene SSJ entre medias en sus ranuras) y volvia a SSJ2 al momento con un 13 % de vida. Ahora una bajada por cansancio que salta un nivel hasta una forma que el rival supera en poder no se hace: mantiene la forma (log "cpu stamina: ... holds"). La bajada normal de un nivel (Goku SSJ3 -> SSJ2) sigue igual.

- **Ronda 32: Kaioken por pasos dentro de las formas Kaioken.** Dentro de la forma el luchador sube y baja entre los multiplicadores que puede usar, segun lo necesite (como el Estado Kaioken: un paso por segundo hasta el primero que le pone un 10 % por encima del rival, uno mas por debajo del 35 % de vida, baja un paso cada 4 s). El poder de la forma es su paso nominal; un paso menor es mas debil y desgasta menos la forma, uno mayor (x4 en el Kaioken x3) mas fuerte y mas caro. Goku Kaioken x3 (Goku del inicio): x2 / x3 / x4. Formas Kaioken x20 (Goku Medio, Goku (Fin), Goku (U.18), Mestre Kuririn y Tenshinhan (U.9)): x10 / x20. Kaioken x10 (Krilin, Tenshinhan, Yamcha, Chaoz): x2 / x3 / x4 / x5 / x10. Goku Blue Kaioken: x10 / x20. Afecta al poder efectivo, al dano, al dano recibido, a la velocidad y al desgaste de la forma. Log: KAIOKEN-FORM, KAIOKEN-FORM-STEP, KAIOKEN-FORM-DOWN en bt3_battle_events.log. Seleccion: quitado el duplicado 408 Goku (Medio Peliculas Z) (copia del Beta 2.5 del mismo luchador que la celda 20 del Beta 8, con las mismas formas).

- **Ronda 33: peleas automaticas CPU contra CPU.** Ajustes > Reglas de combate > Peleas automaticas (casilla) y Numero de peleas (0: sin fin). Al iniciar el juego (tras los logos y la carga de la partida) o al entrar en Batalla por equipos, el juego monta solo una pelea al azar por la seleccion moderna real: la mitad 1 contra 1, una cuarta parte dos equipos de 1 a 3 (minimo 3 luchadores), una cuarta parte todos contra todos de 3 o 4. Luchador al azar de la rejilla, traje al azar con modelo, una vez de cada tres una de sus formas de la seleccion; escenario y musica al azar. Sin menu de resultados al final: vuelve a la seleccion y monta la siguiente. Cada resultado va a bt3_autobattle.log (carpeta del juego): numero, fecha, formato, equipos con nombre/id/traje, escenario, ganador y si fue por KO o por tiempo, duracion. Una pelea que no acaba en 15 minutos se para y se apunta como ATASCADA. Al llegar al numero de peleas se desactiva sola. Nunca en linea. En game.log: "bt3: auto battle N: ...". Codigo: port/src/headless.c (Port_AutoBattle*), mod_select_game.inc (ms_auto_draft, ms_auto_pick), menu_e_b.c (escenario al azar), btl_seq.c (sin menu de resultados, parada a los 15 min), ui.cpp.

- **Ronda 33b:** las peleas automaticas pasan solas la pantalla de carga (antes esperaba START): medio segundo despues de terminar la carga (src/sys/loading.c, Load_PrivateBlocking).

- **Ronda 34: cierre en peleas automaticas + analisis.** Cierre (pelea 9, Gas / Baby Goku / Vegetto GT, todos contra todos): el modelo de un luchador cargado a mitad de pelea (cambio de modelo, probablemente el danado) tiene en su tabla una entrada que apunta fuera del archivo; Res_RelocateOffsets leia 0xF39C1200 (BtlObj_BindTables, entrada 1). BObjFile_GetEntry (bobj_a.c) deja fuera la entrada que apunta fuera del archivo y lo dice una vez por archivo en game.log ("bt3: model file N: entry E points past the file"). Peleas automaticas: 8 de cada 10 igualadas (cada luchador elegido entre hasta 25 sorteos el de poder mas cercano al primero, a la primera si esta a menos de 3 veces), marcadas "(igualada)" / "(al azar)" en bt3_autobattle.log; las 9 primeras eran muy desiguales (30-50 s). Informe de la CPU: el cambio de forma ya no cuenta como dano recibido (salian 296 %, 1453 %), el golpe final se cuenta y se apunta la vida que queda ("health left").
- **Ronda 34b:** la proporcion de poder de los sorteos igualados en enteros (la 34 usaba double sobre long long y metia el stub __floatdidf; solo estuvo instalada unos minutos).

- **Ronda 35: Shantsa (652, U.4) con la mecanica de Raichi: el campo de ilusiones.** Sus fantasmas son ilusiones de guerreros caidos: todo el catalogo de Raichi (todas las epocas) mas los luchadores del roster de los universos borrados (9, 10, 2 y 6), que salen antes (+250). Fuerza de cada uno hasta la de los rivales (techo = max(3x Shantsa, forma mas alta alcanzable de los rivales)), 55 % de vida, 4 en pie, una llamada cada 13 s. La CPU de Shantsa pelea como XXI: escondido (guardia / desvanecerse) mientras sus ilusiones pelean, y ataca el mismo para rematar (rival por debajo del 35 %) o cuando no queda ninguna. Log: "lychee ghosts: actorN (..., Shantsa version Ilusiones) casts ...". Informe de la CPU: ya no salen luchadores de peleas anteriores. Peleas revisadas: 2 modelos con entradas fuera del archivo detectados sin cierre (archivos 1124077595 entrada 53 y 1124087176 entrada 97, entradas de labios).

- **Ronda 36: Shantsa a la escala de Raichi.** Se ve (y pega) como 90 unidades; defensa y vida por traje (6 trajes, mismo modelo: gen_r26_tables.py 652: 6, premap a Traje 1): T1 10MM 350k ilusiones nv.3 (3 en pie, 55 %), T2 25MM 400k nv.4 (4, 60 %), T3 50MM 450k nv.4 (4, 65 %), T4 75MM 500k nv.4 (5, 70 %), T5 100MM 550k nv.5 (5, 75 %), T6 100MM 600k nv.6 (6, 80 %). Las ilusiones usan la escala de Raichi (T1 = Raichi 10MM, T2 = 100MM, T3 = 2B, T4 = 20B, T5 = 200B, T6 = 500B; techo 3x; si el rival pasa 20x, la escala del traje siguiente que cubra un tercio de su forma, sin tocar la vida ni la defensa de Shantsa). Etiqueta del traje en la seleccion: "10 MM · ilusiones nv. 3 (villanos Z)". Reparto: catalogo de Raichi + todo el roster (Traje 1), primero universos borrados (+250) y la epoca del rival (+120, RosterEraKey a 100 o menos); nunca angeles (630, 638, 648, 659, 661, 663, 676, 689, 697; Whis, Vados, Merus), Zeno (164) y su guardaespaldas (714), Gran Sacerdote, Bulma, Chi-Chi, Oolong, Puar, gigantes, Raichi, XXI, Shantsa ni nadie que este en la pelea (por familia). Mecanicas: concentracion (golpe del 8 % de su vida en 1 s: se desvanece la ilusion mas debil; golpeado en los ultimos 3 s: no forma ilusiones nuevas), distancia (rivales a mas de 40: ilusiones +1 % de vida/s; rival a menos de 12: -2 %/s). Log: "shantsa: concentration broken".

- **Ronda 37 (logs r36).** Trunks U12: desde base sube con el sistema normal; en SSJ / Ultra SSJ decide solo su estilo (el sistema normal y su reintento pendiente lo dejan en paz): Ultra SSJ minimo 8 s, SSJ 5 s, vuelve a SSJ solo con el rival a 35+ y 3 s sin intercambio (o 20 s sin cuerpo a cuerpo a 22+), maximo 4 cambios por minuto y nunca con un cambio en curso (antes: 20, 9 y 41 cambios por pelea). Gomah: persigue el poder del atacante como Moro (Ojo Dominado 6 % de la diferencia por golpe, 12 % golpe fuerte, hasta 1,2x; otros trajes 3 %, hasta 0,8x), ese poder tambien le protege (hasta 8x / 3x); Ojo Dominado: +1 % de vida maxima por golpe hasta el doble, la misma tecnica (super/ultimate) le hace 15 % menos cada vez que vuelve a entrar (hasta 60 %), guardia de adaptacion hasta 50 %. Logs GOMAH-CHASE y GOMAH-HABIT. Shantsa: abre y mantiene tantas ilusiones como su traje (limitado por sitio y fps); log de cada golpe del 8 % y de concentracion rota sin ilusion libre. Informe: una pelea cortada a mitad sale como "left half way" con la vida vista por ultima vez.

- **Ronda 38: Kaioken.** Vuelve Goku (Medio Peliculas Z) 408 a la seleccion (base -> Kaioken x20 al Limite 397 -> SSJ Falso 330); la casilla 20 de Beta 8 queda fuera para que solo haya uno (la ronda 32 quito la equivocada). Estado Kaioken (niveles bajos): Goku Inicio Traje 1 x2-x3, Goku Medio / Medio Peliculas x2-x10, Goku Fin Traje 6 x2-x10, Goku U.18 x2-x10, What If Krilin/Tien/Chaoz Traje 4 y Yamcha Traje 3 x2-x5. Formas = niveles peligrosos, renombradas "al Limite": Kaioken x3 -> x4; Kaioken x20 (Goku, Goku Fin, Goku U.18, Mestre Kuririn y Tien U.9) x20 / x30 (x30 solo bajo 35 % de vida, quema 0,75 % de vida por segundo sin bajar del 15 %); What If Kaioken x10 -> x10. Salir de cualquier forma Kaioken bloquea el estado 10 s. U9: Tien Kaioken x20 solo Traje 6 (estado en todos), Krilin ya solo Traje 6, Yamcha Potencia Maxima solo Traje 5.

- **Ronda 39.** Crash: EftShotTech_UpdateSubs contaba subefectos sin limite (el bit 0x80 del rival seguia puesto: rival cambiado, tercer luchador) y leia/escribia pasado sus 8 entradas (Goku Medio Peliculas vs Freezer); ahora se para en 8. Goku Medio Traje 5: su Kaioken x20 (232) entra en la familia de Goku Medio (la CPU lo saltaba como ranura de otra familia: "no usable slot") y desgasta en Beta 8. Goku Medio Peliculas: Traje 1 sin SSJ Falso, Traje 2 con el. SSJ Falso (165/330): desgaste fuerte como el Kaioken (furia sin control, rafaga corta que se apaga; pelicula de Slug). Jugadores: el Kaioken ya no es automatico: L2 + Circulo enciende el Estado Kaioken (luego sube por necesidad) y lo apaga; dentro de una forma Kaioken sube un paso (x30 solo bajo 35 %) y desde arriba vuelve al primero; la CPU sigue automatica. Log KAIOKEN-MANUAL. Aspecto: cada subida destella, rafaga de aura, sonido de potenciado y desde x10 el rugido de carga y mas temblor; desde x10 el aura se aviva cada 6 s; con el Kaioken encendido la carga de ki usa el aura grande.

- **Ronda 39b.** Goku (Medio) Traje 5 seguia sin su Kaioken x20 en la seleccion y en combate: Port_Beta8HasFormPolicy no incluia (1, Traje 5), asi que su regla de ranuras no se aplicaba; ademas el Kaioken x20 (232) solo tiene 4 trajes y la seleccion lo descartaba. Ahora la politica incluye ese traje y el 232 tiene un Traje 5 (copia con el modelo del Traje 1: premap y recuento 5).

- **Ronda 40.** Majin Cell (U.17) ya no tiene Cell Gigante (766 en SKIP de gen_r26_tables.py: sin forma, ranuras ni cadena). Trunks (DBS) SSJ2 (549) y SSJ2 Full Power (556) intercambian sus imagenes de HUD, miniatura y seleccion (sx_file_id, kind != 0; modelos igual). Crash 0x16692 (BtlObj_InitFlags, model NULL) en dos peleas con Future Yajirobe: un objeto con archivo o texturas fuera (entrada pasada del final de un archivo de 0x20 bytes) se rechaza en BtlObjMdl_Init para todo tipo, tambien luchadores (BtlObj_Setup). Grafica: tras 2 frames de mas de 80 ms se liberan texturas y el presupuesto baja a 3/4 de donde se ahogo (guardado en gpu_texture_budget_mb). Batallas automaticas: semilla nueva por arranque (reloj, contador auto_battles_runs), ningun luchador repetido en la misma pelea, una pelea que no termino (crash o cierre) se apunta al arrancar (bt3_autobattle_pending.txt), y un empate de menos de 45 s se marca como saltado.

- **Ronda 41.** MAX POWER: con el ki de la ulti, a partir de 1,5 s la lanza ante cualquier ocasion razonable (rival de espaldas, aturdido, cargando, en su tecnica o al 50%); la de embestida se acerca antes. No carga ki parado por un hueco de menos de 15000 y, si el ki no sube (Jaco tope 95000 < 100000), deja de intentarlo esa pelea. Vigilante de tecnicas: un rayo iniciado que no sale en 4 s se cancela, devuelve el ki y la CPU no lo vuelve a usar en esa pelea (TECH-STALL, tech_stall_cancel). Jaco: sus Blast 2 rotas (0x187, 0x1B7) pasan a 0x1D2 y 0x1B3. Gohan (DBS) Definitivo (443): todo el juego de Gohan (U.20) Definitivo (0x1D2, 0x1B3 Kamehameha, 0x27A). Contra quedarse quieto: 2 s sin moverse ni actuar con rival = dash o ataque (cpu idle, cpu_no_idle). Blast 2 al rival de espaldas. Vados: su esquiva baja al 10% pasados ~3 min y al 5% pasados ~5.

- **Ronda 42.** Aprendizaje por personaje en bt3_cpu_learn.txt (Blast 2, ulti y rutas de combo: intentos y aciertos, decaimiento del 10%), sembrado al empezar cada pelea y tras transformarse (cpu_learn_fighters). Combos contra guardia de frente: preferencia por smash cargado / Heavy Finish que rompen guardia. Todos contra todos: no se amontonan sobre el mismo rival salvo para rematarlo. Contraataque automatico mas frecuente contra rivales que hacen dano sobre todo con rafagas cuerpo a cuerpo.

## Rondas 43-46 (18-12-2026, etiqueta r46)
- R43 cierres: BtlObj_Get con id fuera de rango (prop shot sin modelo, 0x13F097), hueso/nodo NULL en modelos recortados (bobj_a.c), vigilante de cuelgues (bt3_hang.dmp tras 15 s sin frames en combate), salida del ring en headless, dano real acreditado a la CPU por fuente.
- R46: kUssj de Trunks U12 a {0,2,1,3} (30h cambiaba Trajes 2/3); Trunks no cambia bajo el golpe y el cupo cuenta solo al cambiar; transformaciones en ventana segura (cpu_safe_transform).
- R44a: MAX POWER solo si paga la ultimate; rescate de combo solo si duele (o vida < 40 %); Blast 2 mas frecuentes y desde la franja 1, 3 s tras fallar; agarre a la guardia que corta el combo; persecucion en 1 s de lejos; regreso al ring (cpu_ring_sense).
- R44b: UCB1 entero para rutas de combo y supers; bigramas del rival y guardia ante embestida prevista (cpu_read_rival, franja 3+).
- R45 Kaioken: L2+Circulo sube (enciende en x2), L2+Abajo+Circulo baja, mantener 1 s apaga (L2+Cruz es Dragon Dash y L2+Triangulo Blast 2: descartados). Vida desde x5, tension 0-1000 que al llenarse baja un paso, maestria 80/100/125 %, KAIOKEN xN y barra en el HUD.
- Pendiente: CPU que sube el Kaioken para castigar; ajustes por modo Historia/Torneo; verificar en juego los trajes del Ultra SSJ.

## Ronda 47 (18-12-2026, etiqueta r47)
- CPU Kaioken de castigo: rival tambaleandose o en el suelo -> un paso mas durante 3 s (ki > 50 %, tension < 600, cada 20 s como mucho); luego baja sola. Ajuste cpu_kaioken_punish (1).
- Modo Historia: cpu_tactics_story pasa a 1 por defecto, nunca durante eventos del guion (BtlScript_IsEventRunning). Torneo y demas modos ya usaban la dificultad elegida.
- Nota: port/tests/native_hud/check_cpu_tactics.py lleva muchas rondas sin compilar (faltan ~20 stubs); el test mantenido es test_phase3_cpu_brain.py.
