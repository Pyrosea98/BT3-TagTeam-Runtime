# 04 · Cambios frente al original

Esta página resume lo que añade, mejora y corrige la rama **Mega Roster** (`feature/mega-roster-b8-b25`) respecto al proyecto original de **Pyrosea98**, *BT3 Tag Team Runtime* (port del decomp de Budokai Tenkaichi 3).

- **Base:** tag `v0.5.alpha.esencia` (`6c76b5b`).
- **Upstream integrado:** `v0.5.alpha.esencia.nightly-20261211` (`d168a0c`), mezclado en `6e4e602` y terminado de conectar en `3dc6157` y `fc93510`.
- **Volumen:** unos 309 commits propios. El diff acumulado contra la Nightly toca 139 archivos (114 modificados, 25 nuevos).
- **Fuentes:** `git log v0.5.alpha.esencia..HEAD` y las notas de integración de las rondas 1 a 8 (`NOTAS_PARA_EL_AUTOR.md`).

> **Leyenda.** Lo marcado como **(pendiente de probar en partida)** compila, y en muchos casos tiene test, pero aún no se ha comprobado en un combate real. Los IDs (`330`, `451`…) son identificadores internos de luchador o forma; un personaje puede ocupar varios IDs, uno por forma.

---

## Índice

1. [Roster](#1-roster)
2. [Personajes y trajes nuevos](#2-personajes-y-trajes-nuevos)
3. [Transformaciones y fusiones](#3-transformaciones-y-fusiones)
4. [Sistema de desgaste (estamina de forma)](#4-sistema-de-desgaste-estamina-de-forma)
5. [Combate y balance](#5-combate-y-balance)
6. [IA (incluido "Muy Difícil")](#6-ia-incluido-muy-difícil)
7. [Voces y audio](#7-voces-y-audio)
8. [HUD, interfaz y selector](#8-hud-interfaz-y-selector)
9. [Torneos y modos](#9-torneos-y-modos)
10. [Estabilidad: crashes corregidos](#10-estabilidad-crashes-corregidos)
11. [Herramientas, tests y portabilidad](#11-herramientas-tests-y-portabilidad)
12. [Integración con la Nightly 2026-12-11](#12-integración-con-la-nightly-2026-12-11)
13. [Limitaciones conocidas y pendientes de probar](#13-limitaciones-conocidas-y-pendientes-de-probar)

---

## 1. Roster

### Bloques de IDs añadidos

| Bloque | IDs | Nº de IDs | Origen de los assets |
|---|---|---|---|
| Beta 8 + Beta 2.5 (Mega Roster) | 330..450 | 121 | ISO Beta 8 y DLC de la Beta 2.5 |
| Multiverse Tribute v1 | 451..522 | 72 | ISO Multiverse Tribute |
| Super Expansion + What-If v2 | 523..598 | 76 | ISO Super Expansion y What-If |
| Personajes nuevos SX (ronda 6) | 599..619 | 21 | ISO Super y What-If |
| Vegeta Majin (ronda 7) | 620..623 | 4 | Assets existentes |

En total son **294 IDs nuevos** (330..623) sobre los 0..329 originales. La rama también aprovecha los nativos 165..252 de la Beta 2.5 y 281..329 de la Beta 8.

### Cambios estructurales

- **Límites ampliados:**
  - `MS_ROSTER` sube a 512 y `CHARA_COUNT` a 540, y después a **1024** como límite general de IDs (`cc9df54`).
  - El cache de retratos pasa a 512 entradas y el de archivos del host a 256.
- **Beta 2.5 integrada en la Beta 8:**
  - Los personajes de la Beta 2.5 tienen bloques propios en el selector moderno, con retratos y stats (`153aae6`).
  - Sus archivos de DLC van por volúmenes dedicados (`dlc/`), no por `pak3us4` (`92fe4bd`, `9104188`).
  - Se importan los luchadores de la 2.5 que en la Beta 8 ocupaban slots stock (418..434), mediante `p25_1`/`p25_2` (`bc87c59`).
- **Modo Beta 2.5 independiente:**
  - La rama da soporte completo al runtime de la 2.5: CIDs 165..252, `DLC.AFS` y cuadrícula de 253 (`8c03bbf`).
  - La 2.5 usa sus propios escenarios, animaciones, bloques de datos y voces. Las tablas de la Beta 8 quedan aisladas para que no se mezclen (`2a2898d`, `6ff896d`, `5639902`, `fca30fa`, `db18b8b`).
- **Roster ordenado por serie y saga (ronda 6, `dfdd7c9`):**
  - 282 casillas: Dragon Ball → sagas Z → películas → GT → arcos de Super (el Torneo del Poder agrupado por universo) → Daima → Heroes → fusiones What-If → Multiverse agrupado por universo.
  - Las casillas duplicadas 364, 425 y 404 se integran en su personaje base. 425 pasa a ser el traje 7 de Vegeta Super.
  - Se recuperan formas que estaban ocultas: 67, 119, 317 y el Rey Piccolo (155).
  - Shorty y Scarface recuperan su Ozaru. Pumbukin y Tottepo se quedan con 592..595.
  - Las casillas de películas de la 2.5 se conservan junto a su equivalente de la Beta 8, porque cargan modelos distintos.
- **Ownership y orden:** `mod_costume_ownership.h` decide a qué casilla pertenece cada traje y `roster_era_order.h` fija el orden por eras.

---

## 2. Personajes y trajes nuevos

### Mega Roster Beta 8 + Beta 2.5 (330..450)

- Luchadores de la DLC de la 2.5:
  - Goku y Vegeta Super con Blue, Blue Evolution, UI y UE.
  - Gohan DBS, Trunks DBS, Black, Zamasu y sus fusiones.
  - Freezer Super (Golden y Black Freezer en casilla propia).
  - Jiren, Hit, Bills, Wiss, Daishinkan, Moro y Seven-Three, entre otros.
- Usan las barras de vida y estadísticas **auténticas de la ISO 2.5** (archivos `+24` de `DLC.AFS`, `23687e6`).
- Se añaden los CIDs 444..450 (`8487f1c`).

### Multiverse Tribute v1 (451..522)

- Todos los trajes, miniaturas, poderes, stats, desgaste y fusiones (`c687cd3`).
- Kakarotto tiene 4 trajes más un 5.º sin Ozaru. Majin Bra pasa a ser personaje independiente.
- Hay fusión Goten + Trunks y Kogu Full Power se integra en Kogu.

### Super Expansion y What-If v2 (523..598)

- **Super Expansion (`cc9df54`):** IDs 523..554 y 27 variantes de traje. Botamo y Magetta tienen armadura.
- **What-If v2 (`d1135b8`):** 24 formas y luchadores (557..580) y 33 variantes de traje.
- **Ampliaciones posteriores:**
  - Kaioken x10 de los guerreros Z de *DB New Hope* (581..584).
  - Rey Vegeta SSJ (585) y Tarble con su SSJ (586..587).
  - Metal Cooler 5.ª forma (588) y Vegeta Dai San Dankai (589).
  - Freezer 4.ª forma What-If (596) y 50 % de poder (597).
  - Vegetto Super SSJ3 (598) y Majin Buu flaco (555).
  - Trunks DBS SSJ2 Full Power (556).
- Hay unas **60 variantes de traje** en total, en `mod_costume_variants.h`.

### Personajes nuevos SX (599..619, ronda 6)

- Granolah, Champa, Vados.
- Brianne / Ribrianne / Gigante.
- Ganos / Forma Verdadera.
- Bergamo / Gigante.
- Piccolo Orange Gigante (solo con el traje 5 de Piccolo Super).
- Gas (base y potenciado por las Dragon Balls) y Gine.
- Gohan (AF) SSJ4 (traje 5 de Gohan Adulto, +35 % de poder).
- Vegeta Daima SSJ4 (solo con el traje 2).
- Goku GT SSJ2.
- Fusiones Potara Vegehan y Gohanks del Futuro.
- Packs de trajes Ultra Ego y Power Awakening.

Los poderes salen de los combates del Torneo del Poder.

### Vegeta Majin (620..623, ronda 7)

- Tiene casilla propia, justo después de Vegeta Fin.
- El traje 1 llega hasta SSJ2 y el traje 2 hasta SSJ3.
- Se fusiona igual que Vegeta Fin y puede formar Vegehan.

### Trajes nuevos o reorganizados (selección)

- **Goku y Vegeta:**
  - Goku Super: trajes 3 (con tope en Blue), 6, 7 y 8 (Blue Perfecto). El traje 3 de Goku Super trae los modelos SSJ2 y SSJ3 de la ISO Super.
  - Vegeta Super: traje 6 (PFE) y traje 7 (PFE + UE).
  - Goku y Vegeta U.18: traje 5.
  - Gogeta: traje 4 (fusión Metamoran).
- **Freezer:** Freezer Super traje 2 (Golden → Black Freezer). King Cold: traje 1 con tope en la 3.ª forma.
- **Moro y Seven-Three:**
  - Moro: 7 trajes, incluidos el Envejecido, Forma 1 Namek y Forma Joven, más un traje de 2B.
  - Seven-Three: 7 trajes.
  - Moro 73 Absorbido: trajes de tier de poder.
- **Trunks y Goten:**
  - Trunks DBS: 7 trajes con modelos de la ISO Super (`cb81f7b`).
  - Trunks GT: 3 trajes. Goten y Trunks GT: traje 4 → Gotenks U16/U18 traje 3.
- **Gohan:** Gohan Adulto, traje 2 (Base → Definitivo).
- **Cell y Majin Buu:** Cell, traje 4 (con tope en Perfecto). Majin Buu, trajes 3 y 4.
- **Ozaru:** trajes con y sin Ozaru para Nappa, Rey Vegeta, Toma, Fasha, Scarface, Shorty, Raditz y Turles.
- **Vegeta (Explorador e Inicio):** Explorador traje 4 (Base, SSJ y SSJ3). Inicio traje 3.
- **Otros:**
  - Roshi: 4 trajes.
  - Beerus: trajes 2 y 3.
  - Zamasu: trajes 3 y 4 sin Potara. Black: traje 5 sin Potara y traje 6.
  - Garlic Jr: trajes 1 a 3 con la etiqueta "(Inmortal)", más 2 trajes nuevos "Saga Garlick Jr" (inmortal y mortal) con valores estimados.
  - Piccolo Daimao: poder canónico por traje (Rejuvenecido 320, Anciano 260).

---

## 3. Transformaciones y fusiones

### Límites de transformación por traje

- Ajuste F1 propio. Usa listas blancas estrictas para que no se puedan saltar (`c6894a8`).
- **Goku y Vegeta (Fin):** el tope depende del traje inicial. Goku Fin traje 1 llega a SSJ3 sin SSJ4 ni God. El traje 4 puede llegar al SSJ4 de Daima (adulto, 200 c=4). Con el límite activo, ningún Majin Buu se transforma.
- **Gohan:**
  - Gohan Adulto llega como máximo a Definitivo: sin SSJ4 en la Beta 8 y sin Bestia en la 2.5.
  - Gohan FnF y Frost respetan los límites de su traje.
- **Broly:** se bloquea hasta LSSJ. Los trajes 4 y 5 permiten LSSJ2/3 y LSSJ4. Bio Broly no puede pasar a Broly.
- **Freezer:** el 100 % de poder solo está en el traje 1. Golden y Black siguen su traje. La 3.ª forma ya no tiene un hueco que lleve a otro personaje.
- **Goku Super:** como máximo SSB Kaioken, sin UI ni MUI.
- **Vegeta Super:** no llega a UE al transformarse; su tope es Blue Evolution.
- **Otros:**
  - Trunks DBS/GT, Moro, Zamasu, Black, Cell, Slug, Turles y Raditz tienen reglas por traje.
  - Vegetto y Gogeta no tienen SSJ4 con el color 1.
  - Buu Multiverse (291..294) y Bills (60) no se transforman en combate.
- **Al destransformar se conserva el traje elegido.**

### Fusiones DBS (`mod_fusion_native.inc`)

- Incluye Vegetto y Gogeta Super, Kefla, Zamasu Fusión, Gotenks Multiverse, Vegehan, Gohanks, Abo + Kado → Abokado y la fusión Black + Zamasu.
- Cada fusión tiene un temporizador, separación automática y drenaje por tier. La duración por defecto se ha ajustado varias veces; ahora ronda los 180-260 s según el modo.
- La CPU puede fusionarse en Tag. Hay una fusión de emergencia y una "admisión por instinto de supervivencia" cuando la CPU está superada 3× o 5×.
- **Correcciones:**
  - Ya no chocan los IDs de compañero: Zamas + Toma, Caulifla + Dorodabo y Goten U.16 + Vegeta.
  - Gotenks MT sale con su forma correcta.
  - La receta de Gogeta de los U.18 es correcta.
  - El objeto del compañero ya no "resucita" después de la fusión (`669fbdb`).

---

## 4. Sistema de desgaste (estamina de forma)

Es una mecánica nueva que no existe en el original (`mod_exhaustion_native.inc`). Se controla con el ajuste `form_exhaustion_enabled`, activado por defecto.

- **Drenaje por forma en 7 tiers:**
  - Las formas fuertes gastan ki y estamina mientras están activas.
  - Kaioken x3/x20/Blue, UI/UE/God, SSJ1/SSJ2 y Dai Ni/Dai San Dankai tienen su propio ritmo.
  - Hay una maestría por guerrero. Por ejemplo, SSJ1 dominado y "control total" gastan menos.
- **Colapso:**
  - Al agotarse, el luchador baja de forma. Si tiene 3 formas o más, puede bajar de dos en dos sin volver a la base.
  - Un golpe fuerte o un Ultimate puede provocar un colapso aleatorio ponderado.
  - El colapso espera a que el luchador quede libre.
  - Hay enfriamiento antes de volver a transformarse.
- **Exenciones:**
  - Formas biológicas como Cell o Buu flaco, Hildegarn y Janemba.
  - Freezer Forma Final no tiene drenaje pasivo.
  - Black, Golden y 100 % Freezer tienen como suelo la Forma Final.
- **Con el interruptor a 0 no queda nada del desgaste:** ni drenaje ni colapsos ni estamina (ronda 5). Las demás mecánicas siguen funcionando: Moro, la copia de 73, la regeneración, la furia de Broly, la ira de Gohan, Hit y Zamasu.
- **Correcciones de la ronda 8:**
  - Los nativos que comparten número con la 2.5 ya no reciben su desgaste.
  - Las formas Mega que se agotaban sin poder caer ya caen.
  - No hay caídas hacia arriba.
  - Cell Perfecto ya no gasta como Super Perfecto.
  - Los tiers de fusión SSJ2 y Dios estaban desplazados y se han corregido.
  - Una caída rechazada 90 veces seguidas se descarta.
  - Las caídas por desgaste quedan exentas de la regla de formas irreversibles de la Nightly.

---

## 5. Combate y balance

### Escala de poder (`port/include/mod_power_units.h`)

- Escala larga: `M` = 10^6, `MM` = 10^9, `B` = 10^12 y `T` = 10^18. Un punto o una coma seguidos de 3 dígitos son separador de miles.
- `PU_Parse` trabaja con `long long`. Su máximo es `PU_MAX` ≈ 9,22T, y el tope se escribe como `"MAX"`.
- **Correcciones:**
  - Wiss, Vegetto UE y Gogeta UE (`100T`) y Daishinkan (`500T-1000T`) desbordaban y daban poder 0. Ahora valen 8T, 6T, 6T y 9T-MAX.
  - `PU_Parse` solo acepta exactamente `"MAX"`. Antes Roshi Máximo Poder salía como MAX.
- **Niveles de poder por traje** (`costume_power_override`). Las barras de HP siguen la curva de poder en Vanilla, Super y Multiverse.

### Armadura y daño

- **Armadura graduada por diferencia de poder** (`PowerArmorTier`, `a530ae5`).
- Los agarres (0x55/0x56 y 0xB5) se saltan la armadura, la super armadura y la armadura anti-lanzamiento (`68071cb`, `fbf76ef`, `6f5b414`).
- **Curva unificada de ataque y defensa** (`84fc218`, `488afae`, `ba87db8`, `ce93a71`): los combates con mucha vida duran unos 1,5-3 minutos en lugar de no acabar nunca. Los golpes cuerpo a cuerpo usan la misma escala que los Super y los Ultimate.
- La armadura por porcentaje de la Nightly se convierte a la escala de armadura 0..4 de la rama.

### Habilidades especiales

- **Black y Ultra Ego:** Black acumula Zenkai y Vegeta Ultra Ego acumula Ego.
- **Regeneración:**
  - Namekiana y de Cell.
  - Inmortalidad de Zamasu y Garlic Jr: regeneración y mitigación.
  - Zamasu Fusión se corrompe por debajo de cierto umbral en la versión anime.
- **Ira y furia:**
  - Ira de Gohan.
  - Furia progresiva de Broly, sin tope y con exceso de ki.
- **Aura Hakai:** Bills, Champa y Bills 429.
- **Salto Temporal de Hit:** el enfriamiento sigue contando aunque Hit esté fuera de pantalla.
- **Moro:** absorbe ki, vida y vida máxima, también de rayos y ráfagas, y su aura drena ki. Los stacks tienen rendimientos decrecientes y un tope de 450. Hay una lista de inmunes (los androides).
- **Seven-Three y Moro 73:** copian el poder del rival con agarres o con Choque Quebrador.
- **Personajes SX:**
  - Bergamo absorbe daño con aritmética saturada.
  - Ganos crece un +1,5 % por segundo.
  - Vados esquiva como ángel.
- **Tapion / Hildegarn:**
  - Hildegarn es gigante.
  - "Sello inestable": más daño a cambio de perder vida, con un mínimo del 10 %.
  - "Cuerpo fantasma": el 15 % de los golpes normales no le hacen daño.
  - Se activa con el ajuste `tapion_hildegarn_seal`.

### Revisión de stats (aprobada, rondas 2 y 8)

- **Poderes corregidos:**
  - Gran Mono Turles: 8M. Tapion: 1M y su traje 4 pasa a 1MM.
  - Gomah: de 320 a 28MM. Babidi: de 0 a 40.
  - Gogeta traje 2: 45MM. Tenshinhan traje 3: 90M.
- **Vida:** Ozaru Dorado 350.000 y Cell Max Perfecto 1.400.000.
- **Alineación:**
  - Las formas que quedaban más débiles que su base se igualan con sus vecinos de poder.
  - Las filas de DLC que tenían 3-4 barras se ajustan.
  - La vida de cada traje cuadra con su poder.
- Super Gomah entra en la lista de gigantes.

---

## 6. IA (incluido "Muy Difícil")

### Piezas añadidas por fases

1. Prioridad de amenazas y guardaespaldas.
2. Fusión de emergencia, furia y orgullo.
3. Tácticas BT4: fatiga, onda de emergencia y premio por esquiva.
4. Retirada táctica y rescate de combos.
5. Árboles de progresión DBS por niveles de forma, condicionados a lo que hay en la ISO.
6. Aprendizaje adaptativo, memoria de antipatrones y balance dinámico (DDA).

### Familias y tiers de forma

- La CPU sabe a qué forma transformarse y cuándo volver (`mod_cpu_form_tiers.inc`).
- Se han corregido casos inalcanzables, como los IDs 549..554/598 que estaban en el switch equivocado.
- Se han ajustado las familias de Goku y Vegeta Fin, Gran Saiyaman, los tiers de Freezer, Gohan, Trunks y Raditz Ozaru.

### Mejoras de la ronda 4

Cada una tiene su interruptor `Port_Setting`:
- `cpu_stamina_care`: la CPU carga ki, baja un tier o hace relevo en Tag usando el cambio nativo.
- `cpu_moro73_smart`: agarres más inteligentes, protección y copia según el poder efectivo.
- `cpu_ego_zenkai_press`: presión con Ego y Zenkai altos.
- `cpu_skill_smart`: usa la regeneración, la ira de Gohan, el vanish de Hit y la furia de Broly en el momento adecuado.

### IA "Muy Difícil" (ronda 6, `dfdd7c9`)

- La CPU mantiene pulsados los botones de verdad, así que la carga y la guardia ya no se cortan.
- Por nivel de dificultad:
  - bandas de dificultad;
  - reacciones con tiempo humano;
  - mezcla de defensas;
  - castigo de huecos;
  - control de distancia por arquetipo;
  - gestión del ki.
- Uso de mecánicas y equipo:
  - se transforma en momentos seguros;
  - hace Tag de forma inteligente;
  - tiene juego propio para cada personaje, también para los nuevos;
  - tiene personalidad.
- Tablas para 16 luchadores.
- Ajustes nuevos en la UI: `cpu_very_hard_mode`, `cpu_reaction_humanize`, `cpu_input_hold`, `cpu_defense_mix`, `cpu_punish_windows`, `cpu_spacing_ai`, `cpu_resource_cheats`, `cpu_transform_windows`, `cpu_smart_tag`, `cpu_character_ai`, `cpu_personality` y `cpu_tactics_story`.
- En el torneo se añade el nivel de CPU Muy Difícil (29).

### Correcciones de IA

- Se usan los IDs reales de acción (`77d2562`). Las acciones 39/40 son la recuperación en el aire y ya no se usan como ataques.
- Ya no hay bucles de carga de ki y vanish ni de acercamiento.
- La CPU ya no vuelve a la forma base cada pocos segundos.
- Se corrige un desbordamiento en `BtlParam_GetSlotCost*100000` que bloqueaba la retransformación.
- Se corrige el acceso fuera de rango en `aiType`.
- `sCpuGrabCooldown` se reinicia en cada combate.

---

## 7. Voces y audio

- **Bancos de voz:** los luchadores 330..450 usan los bancos de voz reales de la Beta 2.5 en combate, presentación y victoria (`5079b24`). Si `Port_Beta8VoiceFileId` falla, se usa un donante (`329ea67`).
- **Búfer de banco:** `BTL_BANK_BUF_SIZE` sube a 1 MB (`1e6bfcf`).
- **Streaming (ronda 8):**
  - Antes las frases en streaming no pasaban por ningún donante: presentación, victoria, derrota, gritos en combate y Referencia de personajes.
  - Ahora `Port_StreamVoiceDonor` asigna a cada ID un hablante stock (0..160), y `File_StartAdxById` abre los volúmenes del port.
  - `Port_VoiceDonorOverride` corrige unos 30 donantes equivocados.
  - El banco de voz ya no cae en Goku por defecto.
- **Donantes concretos:** las voces de Gogeta Super salen del 53.
- **Efectos:** hay sonido y efecto visual de absorción para Seven-Three y Moro 73.
- **Pendiente de probar en partida:** las voces enrutadas. Siguen pendientes las frases propias de los personajes de Super de la 2.5 (418..450) y las voces propias de la ISO Super.

---

## 8. HUD, interfaz y selector

- **Retratos:**
  - Retratos, HUD y barras de vida para todos los bloques nuevos.
  - Los retratos de la DLC se enrutan por su volumen.
  - Se corrige un doble `free` de `ms_art` con los alias de Trunks 445/446.
- **Miniaturas del HUD en combate (ronda 2):**
  - Usan el mismo traje físico que el modelo, así que ya no aparece la cara de otro luchador.
  - El retrato grande consulta las variantes de traje.
  - Nueva `Port_Beta8HudCostume()`.
  - El fallback `FACE_FILE` solo se aplica a los IDs stock 1..160.
- **Etiquetas:**
  - Las de traje "(UI)", "(PFE)" y "(PFE + UE)" estaban en la rama de IDs equivocada y nunca se veían. Corregido.
  - Hay nombres "Super" para Gogeta, Vegetto, Freezer, Broly y Piccolo, y etiquetas por traje con `Port_Beta8CostumeLabel`.
- **Selector y navegador del roster (ronda 5):**
  - El filtro de formas compara siempre con la base del roster, así que ya no desaparecen formas al cambiar de traje.
  - El siguiente hueco se abre con el traje correcto (Raditz recupera su Ozaru).
  - Se corrige un desbordamiento en `TsCell.form[7]`.
  - Al elegir una forma con el ratón se ajusta el traje.
  - Al cambiar de forma, el traje ya no se resetea a uno que esa forma no admite.
- **Cuadrícula:** nunca más de 165 casillas de personaje por página. La de la Beta 2.5 es la del disco.
- **Espectador:** en CPU vs CPU, L3 cambia el luchador seguido, de cualquier equipo.
- **ImGui:** se corrige la aserción `font_size > 0` con la ventana minimizada.
- **Selector y DLC:** las raíces de Super Expansion 523..548, 571, 576, 578..580 y 586 solo aparecen si está instalada la DLC Beta 2.5. Es una decisión de diseño; ver la sección 13.

---

## 9. Torneos y modos

- **Torneo ampliado:** equipos de 1 a 5 con rivales elegidos y modo CPU vs CPU. Los retratos del cuadro ya no se desbordan y hay protección de bucles en el bracket (`3370a4d`, `ed820b5`, `1750a86`).
- **Duelo clásico:** batalla por equipos, también CPU vs CPU, y selección nativa de Duelo.
- **Nivel de CPU:** se añade Muy Difícil (nivel 29).
- **Correcciones:**
  - Yamcha se puede elegir en el borrador.
  - Los trajes y las DLC de la CPU están limitados.
  - Se arregla `entryNum`.
- **Torneo Tag:** antes cancelaba el borrador si había un luchador con ID ≥ 330. Ahora el límite es `TT_CHARACTERS` (1024).
- **Gran Torneo de la Nightly:** los catálogos aceptan todos los IDs (`GRAND_IDS`, 1024).

---

## 10. Estabilidad: crashes corregidos

| Crash / bloqueo | Causa | Arreglo (commit) |
|---|---|---|
| Crash y pantalla negra con Black Goku Base | La lectura de los paquetes de efectos del personaje no estaba protegida (`GetPackEntry`/`EftEmit_LoadSet`). | Lectura con comprobaciones (`da11cc5`). Los flags de efectos se restauraron después para recuperar el aura y el ki (`0687fd3`). |
| Tablas del roster corruptas en 64 bits | Desfase de punteros de 32 a 64 bits. | Corrección del desfase e implementación de `BtlChar_GetTable` (`223f38c`). |
| 0xC0000005 leyendo 0x5 en efectos | Punteros NULL en `EftEmit_InitState`, `EftShotTech`, `EftEmit_UpdateAlive` y los manejadores posteriores. | Guards de NULL (`bdc6e99`, `a96d34c`). |
| 0xC0000005 en el dibujado | NULL y fuera de rango en `ObjSeam_Draw` y `EftShotTech_UpdateParts`. | Guards (`e12af5d`). |
| Crash en colisión y menú de misiones | `ColMesh_WalkBox`, `ColSphere_TestLine` y `MisSel_Draw` sin comprobar límites. | Guards (`38903cf`). |
| Corrupción al descomprimir | `Bpe_Decode` sin límites de entrada, salida y pila. | Comprobaciones estrictas (`871d6c8`). |
| Crash en `TeamSel_Run` | Los retratos de la DLC se buscaban en el volumen equivocado. | Enrutado a `dlc/NNNNN.bin` (`9104188`). |
| Doble `free` de retrato | Alias de retrato de Trunks 445/446. | Sin doble liberación y cache de 512 (`ad3912b`). |
| Crash con modelos de la 2.5 o el Multiverse | `clut` NULL y slots alfa fuera de rango en `BtlObjMdl_InitAlphaSlots`. | Guards (`0222e4c`). |
| Crash en VRAM y partículas con el Multiverse | `EftVram`/`Ptcl` sin protección y `aiType` fuera de rango. | Guards y límites (`7d6fb89`). |
| Puntero de textura inválido | `MdlTex_RebaseChain` con punteros inválidos. | Guard (`003bee3`). |
| Copia de vectores con punteros NULL o desplazados | `Ref_Vec4_Copy`/`Ref_Vec3_Copy`. Además, el guard no se compilaba por un `#ifdef PORT`. | Guards y `#ifdef` retirado (`dab6c53`, `70d8ab6`). |
| NULL en animación | `BtlObjAnim_PromoteLayer`. | Guard (`8a79281`). |
| NULL en ráfagas | `EftVolley_UpdateParts`. | Guard (`3218f2a`). |
| NULL en `set->mask` | `EftKiBlast` y `EftTransform`. | Guards (`a6450dc`, `94f255d`). |
| NULL en reserva de piezas | `BtlObjMdl_AllocParts` y `EftRushShot_CreateModels`. | Guards globales (`063ed46`). |
| Compañero de fusión "resucitado" | `BtlChange_IsLoadedFor`/`SetReady` reactivaban una petición ya terminada (`BTL_CHANGE_DONE`). | Ya no se reactiva (`669fbdb`). |
| Crash en el agarre con acometida de la CPU | Se usaba una acción de agarre insegura. | Se usa la acometida segura 40, con guard para objetivos congelados o en cinemática (`48de6c4`, `4fbef45`). |
| Stub `PS_Strength` ausente | Faltaba un `include` en `mod_exhaustion_native.inc`. | `#include "mod_battle_scale.h"` (`996f92d`). |
| NULL en `gBtlSeq` | `BtlSeq_GetState` llamado antes del combate. | Guard (`93e78c9`). |
| Corrupción del heap en el log de combate | `Port_Malloc` liberado con el `free` de msvcrt. | Asignador y liberador emparejados (`765d57c`). |
| Aserción de ImGui | Tamaño de fuente 0 con la ventana minimizada. | Corregido (`1f7c26d`). |
| Choque de golpes o acometida congelado | En 1v1, el intercambio 0xFC no tiene salida. Además, la IA del port daba órdenes en pleno choque. | Failsafes (`b4f96ce`), `Port_ClashActorBusy` y el watchdog `clash_watchdog` (`2f95a7e`). Causa deducida del código, sin reproducir. |
| Crash al terminar el combate | `BtlSeqWinTalk_Setup` indexaba las tablas de diálogo (161 entradas) con IDs derivados del modelo (unos 7 millones, lectura en `0x2F6D3372`). | El diálogo especial solo se usa entre personajes stock; el resto usa frases genéricas (`fc93510`). |
| "Bala Explosiva" y "Combinación Delta" de Gohan Super rotas | Técnicas con datos inválidos en 440..443. | Sustituidas por el Kamehameha, el Masenko Ultimate y el Ultimate de Gohan U20 (`79cf07d`…`af4d8ec`). |
| Desbordamiento en el selector | Se escribían listas de 8 formas en `TsCell.form[7]`. | Se limita a 7 (`2f95a7e`). |

**Diagnóstico:**
- Los crashes se capturan en `bt3_crash.txt`: SIGABRT, corrupción del heap (0xC0000374), fastfail (0xC0000409) y todas las excepciones NTSTATUS fatales (`78285a1`, `e081a10`).
- `bt3_battle_events.log` guarda los últimos 20 combates.

---

## 11. Herramientas, tests y portabilidad

- **Scripts:**
  - `build_test.sh` (tests + build Windows desde WSL) y `check_baseline.sh`. Ahora son portables: usan `BT3_RUNTIME` y `BT3_SDL3` o la carpeta junto al script.
  - `setup_wsl_env.sh` prepara Ubuntu 22.04 con clang-22, mingw y SDL3.
  - `deploy_piece.py` y `adapt_dat.py` despliegan con un backup previo y comprueban el checksum del `.dat`.
- **Tests:**
  - Los 19 de `port/tests/tag_tournament`, más `check_cpu_tactics`, pasan todos.
  - `test_power_units.c` vuelve a compilar.
  - `test_phase2_dbs_tiers.py` y el nuevo `test_phase3_cpu_brain.py`.
  - Se arreglan `check_modern.py` y `native_hud/check_cpu_tactics.py`.
  - Los tests usan rutas relativas a `__file__`.
- **Repositorio:**
  - Se eliminan 90 archivos `.bak_*` y se añaden a `.gitignore`.
  - `generate_beta25_tables.py` recibe `characters.json` por argumento o con `BT3_CHARACTERS_JSON`. **Aviso:** al regenerar se sobrescriben los valores corregidos de `beta25_data.inc`.
- **Rendimiento:** el cache de archivos del host pasa a 256 slots y el log de combate usa un búfer.
- **Compilación:** `__fixdfdi` se implementa en `plat_libm.c`.

---

## 12. Integración con la Nightly 2026-12-11

| Aspecto | Detalle |
|---|---|
| Merge | En `6e4e602`, con la Nightly `d168a0c`. Antes se había integrado la revisión `esencia-20261125` (`3de5b7f`). |
| Lo que se conserva de la Nightly | Menús 3D, minijuegos, Gran Torneo, Sim Dragon, escenarios, deseos y Opciones, armadura por porcentaje y pisos de poder de las finales. |
| Conflictos | La mayoría eran solo de finales de línea, porque la Nightly pasó muchos archivos de CRLF a LF. En el merge se quitaron duplicados en `btl_seq` y `adx`. |
| Build | Se compila `port/abi/*.c(pp)`, se enlaza `effective-native/private_island_bolts.o` y se aplican los renombrados `objcopy` (`3dc6157`). |
| Lo conectado de los `.i` de `effective-native` (`fc93510`) | Reglas de Bulma (Bills/Switcharoo), rangos de poder de las finales mundiales (`world_final_combat.inc`), niveles y fuerza de Sim Dragon, desbloquear todo sin perder el progreso, dragón de deseos sin repetición, arreglos de takeover/espectador y del día de Sim. |
| No traído a propósito | El `e->chara=224` forzado en `menu_i_d` (parece un resto de prueba) y el `return 6` de `BtlSeqFinish_Update` con selección múltiple. |
| Símbolos duplicados | El árbol `d168a0c` no enlaza tal cual: `BtlText_CopyName`, `BtlText_DrawName` y `Port_EsenciaTitleMusic` están duplicados. Se dejó una sola copia de cada uno. |
| **Choque de assets** | La isla de la Nightly usa `mods/pak3us3/07920-07925`. Multiverse ya usaba **07924/07925** (Raditz U.13, trajes 1 y 2), así que esos archivos pasan a **08896/08897** (`mt_file_id` y `extract_mt_assets.py`). |
| Límites | Los topes de 330 del Gran Torneo y de los catálogos pasan a 1024. |
| Armadura | La armadura por porcentaje se convierte a la escala 0..4 sin mezclar umbrales. |
| Formas irreversibles | Las caídas por desgaste están exentas (`Port_ExhaustionCollapseQueued`). La vuelta voluntaria del jugador y de la IA sí respeta la regla. |

### Otro reubicado de assets

Krillin, Yamcha y Tien U.9 (What-If) usaban los mismos archivos `11112..11122` que Moro y Goku Super SSJ2. Ahora usan los índices 79..81, que corresponden a los archivos **`11316..11326`**. Además, What-If pasó del índice 31 al **89** por una colisión con Super.

---

## 13. Limitaciones conocidas y pendientes de probar

**Pendiente de probar en partida:**

- **IA:**
  - Las mejoras de IA de la ronda 4. Los tests cubren torneo, tiers y desgaste, pero no combates completos.
  - La CPU solo encola la carga de ki (0x37) y la guardia (0x38), así que pueden durar poco si la IA nativa no las mantiene. Con `cpu_input_hold` de la ronda 6 esto debería mejorar.
  - "Forma pesada" se aproxima como un salto de más de un tier hacia el tier 3 o superior.
- **Choque congelado:** la causa se dedujo del código; no se ha podido reproducir.
- **Ronda 6:**
  - Si los IDs 7 y 8 tienen un hueco libre de transformación para Goku GT SSJ2 (615).
  - El tamaño de los gigantes SX.
  - Si las fusiones SX 616/618 se pueden elegir como resultado.
  - Los modelos What-If, identificados con confianza media.
- **Ronda 7:**
  - El texto de poder de 623 y el modelo SSJ3 de Vegeta Majin, que puede verse dañado.
  - Las miniaturas del HUD de 620..623.
  - El tamaño de Hildegarn en combate.
- **Ronda 8:**
  - Las voces enrutadas.
  - Las reglas de Bulma, los pisos de las finales y Sim Dragon.
  - Los trajes nuevos de Garlic Jr, con valores estimados.

**Limitaciones y decisiones de diseño:**

- **Assets fuera del repo:**
  - Los personajes nuevos necesitan modelos, retratos y animaciones sacados de las ISO de los mods: `mods/pak3us3/09xxx.bin` y `11xxx.bin`, más la DLC de la Beta 2.5.
  - Sin esos archivos el juego usa el modelo stock o el de un donante.
  - Hay que copiar los archivos What-If `11112..11122` a `11316..11326` si se usan extracciones antiguas.
- **Selector de Super Expansion ligado a la DLC 2.5:** sin la DLC, esas raíces están instaladas pero no se pueden elegir.
- **Registro de eventos:** `Port_BattleAttackLog` sigue dependiendo de `form_exhaustion_enabled`. Solo afecta al log.
- **Sin aplicar a propósito:** el bloque `cpu_dbs_form_tiers` y la familia 213 de Oceanus, porque `test_phase2_dbs_tiers.py` exige ese comportamiento.
- **Límite de la escala de poder:** cualquier valor de poder ≥ ~9,22T vuelve a dar 0. Para el tope hay que usar `"MAX"`.

---

## Ronda 9 (Gohan AF, Goku GT SSJ2, Gomah, IA de transformación)
- **Gohan (AF) no pasaba de fase 2.** El tope "Definitivo 21" de los límites de forma (`goku_vegeta_form_limits`) bloqueaba 564 y 613, y además había un veto 564 → 613. Ahora el tope es solo para la lista stock y 564/613 siguen controlados por traje: traje 4 (índice 3) llega a SSJ3 y traje 5 (índice 4) a SSJ4. El mismo tope afectaba al otro Gohan SSJ3 (traje 4).
- **Goku (GT) SSJ2 (615) retirado:** fuera de la lista de formas, de los huecos de transformación y de las formas permitidas, tanto en el selector como en combate.
- **Gomah:** traje 2 sin forma gigante (etiquetas "Con / Sin forma gigante"). Adaptación al daño nueva para 260/287/289 con ajuste `gomah_adaptation` (ver 03). Interruptores en la UI para `gomah_adaptation` y `tapion_hildegarn_seal`.
- **IA de transformación:** elige la forma que iguala el poder del rival en vez de subir de una en una, no espera a ir perdiendo vida si el rival es claramente más fuerte, encadena pasos si aún se queda corta y no espera momento seguro con el rival 3× más fuerte. Revisados en los logs el desgaste, los colapsos (todos ejecutados) y la retransformación.

## Ronda 10: CPU "viva" (cerebro con plan de combate)
- **Plan de combate por luchador** (`ct_plan`, cada ~3 s, desde Normal). Lee vida, poder efectivo, desgaste y mecánicas del rival y elige un plan:
  - *neutral*;
  - *presionar*: va ganando, el rival ha colapsado, o es Gomah o Bergamo y hay que tumbarlo antes de que se adapte;
  - *cebar*: el rival está en una forma que desgasta y es al menos un 33 % más fuerte, así que lo hace perseguir y no se transforma para igualarlo mientras tenga más del 50 % de vida;
  - *rematar*: rival por debajo del 25 %;
  - *sobrevivir*: va muy por detrás con poca vida.

  El plan ajusta agresividad, prudencia y distancia sobre la personalidad del personaje, y se registra como `cpu plan:` en el log.
- **Rescate de combo humano:** escapa con vanish cuando el combo ya es serio (−6 % de vida o unos 0,7 s de golpes encadenados; la mitad de umbral con poca vida), no al primer golpe. Por debajo de Muy Difícil a veces se come el combo.
- **Castigo del colapso:** cuando el rival cae de forma por desgaste se abre una ventana de castigo, con super si le queda menos del 40 % de vida.
- **Ki tras el propio colapso:** usa la distancia para recargar ki y tener lista la retransformación.
- **Gomah:** la CPU Gomah encaja golpes al principio para adaptarse y luego pasa a presionar. Contra él, la CPU busca tumbarlo con supers.
- **Errores bajo presión** (idea de la CPU de Street Fighter 6): en el plan sobrevivir y por debajo de Muy Difícil reacciona algo más tarde y falla más.

## Ronda 11: memoria de la pelea y juego en equipo
- **Memoria:** la CPU apunta qué le quita vida (rush y cuerpo a cuerpo, rayos y técnicas, u otros), dando más peso a lo reciente. Si los rushes le entran, defiende más contra ellos y, si va baja de vida, deja de intercambiar golpes. Si son los rayos, esquiva más y, si es de distancia, se acerca para cortar el duelo de rayos.
- **Equipo:** si un aliado está cargando ki o por debajo del 30 % de vida y el rival va a por él, la CPU presiona a ese rival para cubrirlo.

## Ronda 12: Goku U.18, Roshi y transformaciones urgentes
- **Goku (U.18) en 1 contra 2:** no se transformaba hasta quedarse al ~20 % de vida. Bajo presión constante nunca tenía un momento libre, le faltaba reserva para pagar la transformación y el plan *cebar* le frenaba.
  - Las transformaciones *urgentes* (salto con el rival 3× más fuerte, rodeado, en inferioridad o por debajo del 50 % de vida) aprovechan cualquier momento libre y pueden usar antes la reserva de emergencia.
  - *Cebar* solo se aplica en 1 contra 1, con una diferencia moderada (≤2×) y cuando ninguna forma alcanza al rival, sin contar el coste de reserva.
  - Nuevo log `cpu transform blocked` cuando una transformación urgente no encuentra hueco.
- **Roshi:** tenía dos formas musculosas (191 y 67). Queda solo Máximo Poder (191), que es la que usa su hueco de transformación.
- **Revisado sin cambios:** en las tablas de Multiverse y Super Expansion la vida sube con el poder dentro de cada familia y ningún valor llega a 10T. El gasto por forma y la reducción para los experimentados son coherentes.

## Ronda 13: SSJ experimentados por versión
- **SSJ2 experimentado** (30/s en vez de 90/s): Goku (Fin) 5, Vegeta (Fin) 36, Gohan (Adulto) 19, Gohan (Fukkatsu no F) 531, Príncipe Vegeta (U.13) 501, Kakarotto (U.13) 508 y Trunks (DBS) 549. Se suman a los que ya lo eran: Goku y Vegeta (U.18), Gohan (U.20), Vegeta 420/424 y los trajes veteranos de Goten y Trunks.
- **SSJ experimentado:** Príncipe Vegeta (U.13) 500 y Kakarotto (U.13) 507.
- **Sin experiencia, por coherencia con la serie:** Gohan adolescente, Cabba, Caulifla, Kale, Kefla, Goten, Trunks y Gotenks niños, y Bardock (U.3).
- **Revisado:** todas las formas SSJ, SSJ2 y SSJ3 de Multiverse y Super Expansion tienen su clase de desgaste. Los Broly Legendario y el Trunks SSJ2 Full Power tienen un control propio, de 60/s.

## Rondas 14 y 15: regeneración de Buu, transformaciones que no se completaban y Ganos
- **Regeneración de los Buu añadidos:** Skinny/Fit Buu (555) 1,2 %/s, Majin Buu U.20 y su absorción de Piccolo (519/520) 1 %/s, Zen Buu U.20 (521) 1,5 %/s. Antes solo regeneraban los Buu originales.
- **Transformaciones de la CPU que no se completaban:** la transformación quedaba en cola, pero otra entrada la pisaba antes de ejecutarse. Pasaba con Goku U.18 de SSJ2 a Control Total y con Trunks U.16/18 a SSJ2. Desde el segundo intento la transformación se ejecuta directamente (`Port_CpuTransformRetry`), como ya hacía la retransformación tras un colapso.
- **Escapes de combo:** la CPU ya no gasta ki escapando de golpes que no le quitan vida.
- **Ganos (Forma Verdadera)** evoluciona más rápido bajo presión: +1,5 %/s, +3 %/s por debajo de la mitad de vida y +3 % al momento por cada golpe que le quite ≥5 % de vida. Sin límite de diseño, como Broly. Se reinicia si hace relevo o deja la forma.

## Ronda 16: estilos por personaje y aprendizaje entre peleas
- **Estilos por personaje:** agresividad y prudencia según el personaje, detectado por su nombre (vale para todos los rangos de ID). Broly, Kale, Buu y Nappa arriesgan. Vegeta es agresivo. Hit, Piccolo, Roshi y Whis son pacientes. Krilin y Ten Shin Han, prudentes. Cada copia varía ±5. Un nombre desconocido conserva la personalidad anterior (hash).
- **La CPU aprende al jugador humano entre peleas:**
  - Qué tipo de daño le hace (cuerpo a cuerpo, técnica u otro) y sus técnicas favoritas.
  - Se guarda en `bt3_cpu_memory.txt`. Cada pelea que enseña algo resta un 10 % de peso a lo antiguo.
  - Al empezar una pelea contra el humano, la CPU parte de ese perfil y anticipa sus dos técnicas favoritas un intento antes.
  - Ajuste `cpu_learn_player` (activo por defecto). Nunca en línea ni en repeticiones.
- **Superado sin forma que lo iguale** (rival con ≥2× de poder, sin forma alcanzable y vida ≤60 %): pasa al plan "sobrevivir".

## Ronda 17: el desgaste aprendido de 392 combates de CPU contra CPU
- **Qué mostraban los logs:** entre un 22 y un 35 % de las transformaciones a SSJ3 o a las formas finales U.20 acababan en colapso (Goku SSJ3, 20 de 72; Gohan U.20 final, 11 de 31), y la bajada voluntaria de forma solo saltó 19 veces.
- **La causa:** la bajada exigía una forma de la misma familia en la tabla de tiers, y las formas de Multiverse y Super Expansión no tienen familia.
- **El arreglo:** si no hay una forma de la misma familia, baja a la forma más fuerte de las inferiores que pueda alcanzar. Empieza a bajar al 35 % de energía (antes al 25 %) y, si está rematando, aguanta hasta el 15 %.

## Rondas 18 y 19: fusiones, transformaciones bajo presión, supers y choques de ráfagas
- **Fusiones de la CPU:**
  - Ya no rotan por los huecos en un orden fijo (que hacía de Gogeta la elección habitual). Pesa cada receta por poder frente al rival: elige el resultado más débil que le iguala, o el más fuerte si ninguno llega, y si dos están a menos de un 15 % decide al azar.
  - Si una transformación propia basta, se transforma en vez de fusionarse.
  - Nunca se fusiona con un compañero que tenga su propio reloj de fusión, una defusión en curso o el enfriamiento del baile activo. Uno de los crashes registrados vino de eso.
- **Transformaciones bajo presión:** no se vuelve a pedir una transformación que ya está en cola o en curso (antes se pedía cada 10 ticks y se reiniciaba), y la espera entre transformaciones encadenadas pasa de 10 a 30 ticks.
- **Desgaste:** tras bajar de forma por energía, no vuelve a subir en 15 s salvo peligro real.
- **Supers de embestida** (acciones 0x11B..0x120): solo a corta distancia. El definitivo de Goku U.18 Control Total falló 3 de 3 lanzado desde lejos.
- **Voces:** el banco del otro idioma (japonés/original) se mantiene por defecto. El ajuste `beta8_voice_language_fallback` 0 lo desactiva, por si las fusiones de Gogeta vuelven a dar crashes.
- **Choques de ráfagas:**
  - Ante una ráfaga dirigida a ella, la CPU puede responder con otra ráfaga para que choquen de frente y empiece el forcejeo nativo. Los aliados pueden sumarse con las asistencias.
  - Probabilidad según dificultad: 10/30/45/55/65 %. +15 contra un rival de poder parecido; baja si es mucho más débil, si tiene poca vida o si está sobreviviendo.
  - Si no responde, bloquea. Antes no hacía nada: el "módulo de choques" estaba vacío.
  - Ajuste `cpu_beam_clash`.

## Ronda 20: cerebro individual (compromiso, rasgos, ánimo y memoria por rival)
- **Compromiso con el plan:** cada plan dura al menos unos 8 s, salvo algo decisivo (el rival o él mismo por debajo del 25 %, o un 15 % de vida perdido de golpe). Una presión solo se abandona cuando la ventaja baja de 10 puntos.
- **Rasgos de estilo:**
  - Implacable: siempre se acerca y no retrocede.
  - Orgulloso: no retrocede por encima del 30 %, +20 % al choque de ráfagas, y la frustración se vuelve rabia.
  - Contragolpeador: +25 % de castigo y más ventaja necesaria para presionar.
  - A distancia: mantiene la distancia y usa ráfagas.
  - Van en la tabla de estilos por nombre (`kCtStyles`) y se ven en el log como `trait`.
- **Estado de ánimo:** el daño hecho sube la confianza y el recibido la baja, 3 puntos por cada 1 % de vida, y vuelve poco a poco a la calma. Modifica la agresividad (±20) y la prudencia. Log: `cpu mood`.
- **Memoria por rival:** el daño recibido por tipo y las esquivas de cada rival se guardan por separado y vuelven al cambiar de objetivo.

## Ronda 21: texturas HD (pack de Angel06 y HD automático para los luchadores añadidos)

- **Packs de texturas:** los packs de PCSX2 para SLUS-21678 ya funcionaban. Recomendado: *Tenkaichi 3 HD* de
  Angel06, con texturas de Sal9im y optimización de Angel06oficial, en https://angel06a.github.io/BT4-HD/. No se
  redistribuye. `scripts/install_texture_pack.py <zip> <juego>` copia solo las 18.680 texturas, sin las fuentes
  opcionales ni los `desktop.ini`. Guía: `docs/guia/06_texturas_hd.md`.
- **Volcado de texturas** (`texture_dump`, F1 → Vídeo):
  - `gs_texpack.c` guarda el nombre PCSX2 que calcula `TexPack_Lookup` y `TexPack_Dump` escribe la textura con ese
    nombre en `textures_dump/pending`.
  - Las texturas se escriben con el alfa del GS (0x80 = opaco), la escala que ya usan los reemplazos.
  - Funciona sin ningún pack cargado.
- **HD automático** (`texture_hd_auto`, activado por defecto; sin la carpeta `upscaler` no hace nada):
  - Se vuelcan solo las texturas de luchador. Se distinguen por el marcador actor/parte que ya viaja en la lista de
    dibujo (`Port_GsBloodPart`, registro 0x7E).
  - Una lista en memoria evita volver a comprobar en disco las ya escritas.
  - Al salir (`atexit`), `pending` se mueve a `textures_dump/work` y se lanza
    `upscaler/realesrgan-ncnn-vulkan.exe -n realesrgan-x4plus-anime -s 4` hacia `textures/AutoHD`.
  - El reescalador se lanza con `CreateProcessA`, `CREATE_NO_WINDOW` y `BELOW_NORMAL_PRIORITY_CLASS`, después de
    la partida, para no competir por la GPU.
  - Al arrancar se borran de `work` las texturas que ya están en `AutoHD`, y `AutoHD` se carga como un pack más.
  - `scripts/install_upscaler.py <juego>` descarga Real-ESRGAN (BSD-3) desde su release oficial. Probado en una RTX
    3060: conserva el canal alfa y el rango 0..0x80.
- **Pendiente de comprobar en partida:** cuántas texturas de cada luchador salen, y el resultado visual del 4x en los
  personajes con cel-shading.

## Ronda 22: HD para todo el roster sin jugar

- `scripts/roster_hd/texscan.c` incluye `port/src/gs/gs_core.c` (la emulación del GS con sus tablas de swizzle):
  - Recorre los contenedores de `data/gamedata` y encuentra los archivos de textura (`TexFile`, `gfxm_b_b.h`).
  - Sube cada textura como `ObjDraw_UploadTextures`: `BITBLTBUF` más el flujo VIF/GIF del archivo.
  - Calcula el nombre de `TexPack_Lookup`. Los archivos traen TBW 0; se usa el ancho/64.
  - Validación: 19.893 texturas de `pak3us3` dan exactamente nombres del pack de Angel06.
- **Paleta:** `ObjDraw_AddClutPass` reescribe el alfa de la CLUT de cada luchador (0xF4 + `param[3]`), con lo que
  en el pack aparecen alfas de 0 a 11. Por eso:
  - `texscan` prueba los 256 alfas para saber si el pack ya cubre una textura.
  - Las texturas que faltan se nombran con el alfa a 0 y TCC a 1.
  - `TexPack_Lookup` hace una tercera búsqueda con ese nombre normalizado (y, sin paleta, con TCC a 1).
- `make_roster_hd.sh` encadena el escaneo y Real-ESRGAN 4x hacia `textures/RosterHD`. Los volúmenes `pzs3us*` se
  omiten porque son copias de `pak3us*`.
- **Resultado en la instalación de prueba:** 19.864 texturas nuevas (61 MB de origen). No se suben porque derivan de
  los ISOs.
- **Pendiente de comprobar en partida:**
  - Que los personajes añadidos salen en HD.
  - Que el alfa normalizado no da falsos positivos entre luchadores con los mismos píxeles y la misma paleta RGB. En
    ese caso la textura es la misma, así que no debería notarse.

## Ronda 23: actualizador de HD en la carpeta del juego

- `scripts/roster_hd/actualizar_hd.ps1`, instalado en `upscaler\`. Al salir, `autohd_run` (`gs_texpack.c`) lo
  lanza con `CREATE_NO_WINDOW` y `BELOW_NORMAL_PRIORITY_CLASS`; si el script no está, queda el camino anterior. El
  script hace dos cosas:
  - pasa las texturas de `pending` a `work` y de ahí a `AutoHD`;
  - compara tamaño y fecha de cada `.bin` de `gamedata` (sin `pzs3us*`) con `roster_stamp.txt`, pasa los cambiados a
    `texscan.exe -l` y los reescala en `RosterHD`.
  - Usa un bloqueo de 6 horas, escribe un registro y `-Init` solo marca los archivos actuales.
- **texscan sin zlib:** escribe PNG con bloques deflate sin comprimir, solo temporales. Acepta una lista de
  archivos (`-l`) y omite las texturas cuyo nombre normalizado ya existe. Compila para Windows con
  `x86_64-w64-mingw32-gcc-posix -static`.
- **Comprobaciones:**
  - La versión de Windows y la de Linux dan nombres idénticos.
  - Prueba de "archivo nuevo": se quitó una textura de `RosterHD` y se marcó su `.bin` como cambiado. El
    actualizador la regeneró: 1 de 23 texturas, en 35 s.

## Rondas 24 a 26: ragdoll, IA, esquive Ultra Instinto y Mega Roster (170 luchadores)

- Ragdoll visual al recibir golpes (`ragdoll_fx`, apagado por defecto).
- IA: sin alternar transformaciones fallidas, sin vanish de rescate inútil, sin repetir fusión.
- Esquive Ultra Instinto (`ui_dodge`): Goku Instinto Dominado / UI Definitivo y los ángeles.
- 170 luchadores nuevos (ids 624..808) de las ISOs Super, What If y Multiverse, con sus voces de ISO, formas,
  IA, orden por saga, mecánicas por clase (`r26_mechanics`) y texturas HD. Detalle técnico en
  `07_notas_autor_mega_roster.md`; listado completo con poderes en `08_listado_mega_roster_r26.md`.
