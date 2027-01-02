# Mega Roster · Ronda 27: lista de cambios

Rama `feature/mega-roster-b8-b25`, desde la nightly `d168a0c` (2026-12-11) hasta `8b42470` (2026-12-15). Las notas técnicas completas, por subronda, están en `MEGA-ROSTER-RONDA27.md`. Esta es la lista corta.

English summary below.

## Dr. Raichi (U.3) y sus guerreros fantasma

- **Seis versiones** por traje: 100MM, 10MM, 2B, 20B, 200B y 500B. Cada una tiene su vida, su defensa, el nivel máximo de fantasmas que puede invocar y cuántos mantiene en pie. Raichi pega como su forma (86), pero recibe los golpes como su versión.
- **Director de fantasmas**: cada pelea reparte 9 fantasmas de un catálogo de 267 (sin formas gigantes ni personajes repetidos o casi iguales). El reparto se ajusta al rival y a lo que este puede alcanzar transformándose. Si el rival lo supera, sube la versión de los fantasmas.
- **Economía del odio**: cada fantasma cuesta odio según su nivel. Raichi elige entre cuatro modos:
  - golpe fuerte;
  - reserva (manda morralla y guarda al fuerte);
  - desgaste;
  - aguantar la subida de poder del rival.
- **Como en el manga de Dragon Ball Multiverse**:
  - Escuadrones: la oleada inicial sale como un grupo, y el fantasma fuerte sale acompañado de un compañero que nunca es más fuerte que él.
  - Carga conjunta de todos los fantasmas.
  - Reparto entre varios rivales.
  - Los fantasmas destruidos no vuelven mientras queden otros sin usar.
  - En la revancha salen primero los que no pelearon.
- **Campo y rendimiento**: hay un tope de luchadores en el campo (`lychee_field_max`). Por defecto se aprende de los fps de tu PC (`bt3_lychee_memory.txt`). Si el juego va lento, Raichi retira fantasmas. Si está en inferioridad, siempre tiene los necesarios para igualar los bandos y uno más (hasta 3).
- **Memoria**: Raichi recuerda cuánto aguanta en pie cada fantasma y prefiere un poco a los que duran.

## XXI (U.5)

- **Mecánica de Raichi** en los trajes 2–7. Las versiones 800MM y 20B tienen sus propios catálogos: Janemba primero, villanos de Dragon Ball original en el traje 3.
- **Traje 7**: "20 B Mec. Raichi Full Total", la versión más alta.
- **Arreglo de vida**: XXI tenía la vida del personaje del que toma el modelo (120 000). Ahora usa la suya: 550 000 en los trajes 1–3 y 800 000 en los trajes 4–7.

## Plantel y trajes

- **Vida y estadísticas** de los 163 personajes de la ronda 26: ahora usan sus propios valores de vida, ki y barras de ki, como ya hacían Multiverse y Super.
- **Ginyu**: el Body Change pertenece al alma de Ginyu. Ginyu elige el mejor cuerpo de entre todos los rivales, cambia el cuerpo completo y solo tiene tiempo de espera.
  - Cold = Ginyu: trajes 1–3 y 5.
  - Tagoma (Ginyu): trajes 4–7.
- **Gomah**, como en Dragon Ball Daima: regeneración adaptativa, el Tercer Ojo Maligno y Ojo Dominado.
- **Regeneración namekiana mejorada** para Saonel, Pirina y Gast Carcolh.
- **Limpieza de trajes**:
  - Barbarian se queda con el traje 1.
  - Cooler (U.8) Forma Final y Shisame se quedan con los trajes 1 y 2.
  - Se retiran Gryll y el traje de Tapion de XXI.
- **Transformaciones**: nunca llevan un traje que la forma de destino no tiene, y en combate se respetan los límites de forma de cada traje.

## Arreglos de estabilidad

- Congelamiento en las líneas de velocidad de los disparos: un hueso con una posición disparatada hacía que el efecto diera miles de millones de pasos. Ahora hay un máximo de 64 pasos por tramo.
- Crash en `BtlObjHit_BuildVolumes` al retirar un fantasma en plena ayuda: ahora solo se retiran fantasmas quietos.
- Crash en `BtlObjAnim_Load` cuando un fantasma recién invocado disparaba un súper al instante.
- Fantasmas en pose de T al invocarlos estando de pie.
- Desbordamiento al comparar poderes de 5e18.

---

## English summary

- **Dr. Raichi (U.3)**:
  - Six versions (100MM to 500B), each with its own health, defence, ghost level and standing cap.
  - A ghost director casts 9 of 267 ghosts per fight, shaped by the rival's reach.
  - A hate economy with four modes: strike, reserve, attrition and wearing out a surge.
  - DB Multiverse behaviour: squads (a squadmate never outranks its leader), an all-out charge, ghosts spread over several rivals, destroyed ghosts staying down, and rematches that send the unused ghosts first.
  - A field cap learned from the PC's fps, ghosts called back when the game slows, and parity when outnumbered (enough ghosts to even the sides plus one, up to 3).
- **XXI (U.5)**:
  - Raichi's mechanic on Trajes 2–7, with an 800MM and a 20B catalogue, plus Traje 7 "20 B Mec. Raichi Full Total".
  - Health fixed: it was 120000, the value of the borrowed model. It is now 550000, or 800000 on Trajes 4–7.
- **Roster**:
  - Round 26 characters now use their own health, ki and blast rows.
  - Ginyu's Body Change belongs to his soul: he picks the best body and takes all of it. Cold = Ginyu and Tagoma (Ginyu) get new costumes.
  - Gomah as in Daima.
  - Enhanced Namekian regeneration.
  - Costume clean-up: Barbarian, Cooler U.8 Final Form, Shisame, Gryll and Tapion's outfit.
  - Transformations follow each costume's form limits.
- **Stability**: fixed a freeze in the speed-lines effect, a call-back crash in `BtlObjHit_BuildVolumes`, a super-on-summon crash in `BtlObjAnim_Load`, ghosts in T-pose, and a power overflow.
