# Notas para el autor: Mega Roster (rondas 24 a 26)

Rama `feature/mega-roster-b8-b25` del fork, PR #2. Todo es modo Beta 8; el modo Beta 2.5 no cambia.

## Qué trae

| Ronda | Cambio | Dónde | Ajuste |
|---|---|---|---|
| 24 | Ragdoll visual (muelles en columna y cabeza al recibir golpes), apagado por defecto | `mod_ragdoll.inc`, `btl_char_fx.c` | `ragdoll_fx` (0) |
| 25 | IA: deja de alternar transformaciones fallidas, no hace "vanish de rescate" si el combo no hizo daño, no repite la misma fusión en un combate | `mod_cpu_tactics_native.inc` | - |
| 26 | Esquive Ultra Instinto: Goku Instinto Dominado / UI Definitivo 1 de cada 5 golpes; Whis, Merus, Daishinkan 1 de cada 4 | `mod_exhaustion_native.inc` | `ui_dodge` (1) |
| 26 | 170 luchadores nuevos (ids 624..808) de las ISOs Super, What If y Multiverse | ver abajo | `r26_mechanics` (1) |

## Cómo está hecho el roster nuevo (ids 624..808)

Todo sale de una ficha, `port/tools/r26_roster_plan.csv` (id, ISO, slot, nombre, poder, vida, ki, barras, de qué
forma sale, clase). Nada se escribe a mano:

1. `extract_r26_assets.py`: modelos, dañados, animaciones, ataques y retrato de cada slot de ISO al bloque libre
   `12000 + (id - 557) * 12` (+0..3 trajes, +4..7 dañados, +8 anim, +9 ataques, +10 retrato). Quita trajes duplicados
   por md5 y escribe `r26_assets_manifest.json` (trajes por id). Nunca sobrescribe un archivo existente.
2. `extract_r26_voices.py`: el banco de voces propio de cada uno (US1 `0xBDA+slot` / `0xC7B+slot`, o PAKUS3
   `(slot-165)*26+22` en Super) en `+11` del bloque (idioma 0) y `16000 + (id - 624)` (idioma 1). 155 de 170 lo tienen;
   los demás usan la voz del donante.
3. `gen_r26_tables.py` genera en `port/include/`:
   - `mod_r26_chars.inc`: la tabla `kR26Chars` (mismo formato que `kSuperExpChars`) y `kR26Voice`; `sx_find()` la
     consulta para ids >= 624, así que stats, archivos, trajes, voz y dueño de forma funcionan por el camino de siempre.
   - `mod_r26_roster.h`: enlaces de transformación. El byte de destino se lee contra el personaje de ORIGEN, así que
     cada origen usa 226..249 (250..253 reservados) sin chocar con los tokens SX (129..225) ni con nadie más.
   - `mod_r26_slots.inc` (slots de transformación), `r26_formlist.inc`, `r26_tiers.inc` (familia 600+ para la IA),
     `r26_cells.inc` (148 casillas), `r26_era_rows.inc` (orden por saga), `r26_mechanics.inc`.
4. `upscaler/actualizar_hd.ps1` detecta los archivos nuevos y reescala sus texturas x4 a `textures/RosterHD`.

Los ganchos en archivos existentes son de una línea (un `#include` o una condición de rango) en `mod_super_exp.h`,
`plat_beta8.c`, `battle_load.c` (rango 624..808 para la voz propia), `mod_select_game.inc`, `roster_era_order.h`,
`mod_cpu_form_tiers.inc` y `mod_exhaustion_native.inc`. Ningún personaje existente cambia, salvo los trajes nuevos:
Saganbo traje 2 (inicio saga Moro, 5MM) y Bergamo traje 2 (sin forma gigante).

## Transformaciones y variantes

- Cadenas ordenadas por poder: Kid Vegeta Daima (Base, SSJ, SSJ2, SSJ3, SSJ4), Cooler U8 (5 formas),
  Cold = Ginyu U8 (5), Freezer U8 (Final, Majin, 5ª), Watagash (3), Basil, Hanasia, Syd, Majin Cell, Gryll, chicas de Moro.
- Paparoni se transforma en Anilaza (que además es luchador propio); su traje 2 no tiene la fusión.
- Freezer 5ª forma, Mecha Freezer Full Power y Cell 3er Grado empiezan arriba y bajan a las formas originales
  (91..94, 96, 105..107). No pueden volver a subir: eso pediría tocar a Freezer y Cell originales.

## Mecánicas por clase (`r26_mechanics.inc`, defensivas y deterministas: seguras en online)

Ángel: esquiva 1 de cada 4 golpes. Dios (aura Hakai): -20 % de daño. Armadura U19: -15 %. Bestia: -10 %.
Barrera mágica (XXI, Gran Kaio-shin, Obuni): anula 1 de cada 6. Anilaza (radar): esquiva 1 de cada 5.
Log: `bt3: r26 dodge`, `bt3: r26 barrier`.

## Pendiente / no verificado

- Nada de esto se ha probado jugando todavía: compila, pasa los tests y el paquete instala; falta probar en partida.
- 15 personajes de What If (ranura alta) sin banco de voz propio; frases de intro/victoria = donante (la tabla de
  streams solo tiene el roster original).
- Mecánicas especiales aún sin hacer: cambio de cuerpo de Cold = Ginyu, combate mental de Freezer U8, puñetazo
  dimensional de Anilaza, fusión real de los 4 del U3, magia propia de XXI.

## Assets

Los archivos salen de ISOs: van solo al repositorio PRIVADO `Nigh061tmare/BT3-MegaRoster-Assets`, release
`assets-r26` (`BT3-MegaRoster-R26-gamefiles.zip` y `BT3-MegaRoster-R26-HD.zip`, se descomprimen en la carpeta del
juego). O se regeneran con los tres scripts de `port/tools/` desde las ISOs (rutas al principio de cada script).
