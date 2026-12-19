# 03 · Mecánicas

## Escala de poder
Cada forma tiene un poder (`"75M"`, `"7.5MM"`, `"25MM"`…). La diferencia de poder escala el daño y la defensa en combate, y es lo que mira la CPU para decidir cuándo y a qué forma transformarse.

## Desgaste de formas (`form_exhaustion_enabled`)
- Cada transformación gasta estamina de forma mientras se mantiene; las formas más altas gastan más.
- Al agotarse, o con poca vida, el luchador **colapsa** a una forma inferior (o a la base) y esa forma queda en enfriamiento.
- Cuando el enfriamiento caduca puede volver a transformarse. La CPU elige la forma más barata que iguale al rival.
- La destransformación voluntaria sigue disponible (slot de vuelta a base).

## Mecánicas por personaje
| Personaje | Mecánica |
|---|---|
| Vegeta Ultra Ego (425) | Ego: cada golpe recibido suma hasta +150 % de poder |
| **Gomah / Super Gomah / Gigante (260/287/289)** | **Adaptación (ronda 9, `gomah_adaptation`)**: cada golpe recibido da 8–60 cargas (×1,5 en gigante). +1,5 % de poder por carga, sin tope de diseño (solo satura la aritmética), y hasta un 55 % de reducción de daño (1 % cada 4 cargas). Se mantiene al transformarse entre sus formas; se pierde al hacer relevo. Inspirado en Dragon Ball Daima, donde Gomah se vuelve más duro cuanto más le golpean. Más fuerte y rápido que el Ego de Vegeta. |
| Bergamo (607/608) | Absorción: 10–40 cargas por golpe, +1 % de poder por carga y hasta 40 % del impacto absorbido |
| Ganos FV (606) | +1,5 % de poder por segundo de combate |
| Broly | Furia acumulada; el LSSJ se queda en LSSJ |
| Black Goku / Zamasu | Zenkai al recibir daño |
| Moro | Absorbe poder y energía |
| Hildegarn | Intangible ante golpes normales; un super potente rompe la intangibilidad |
| Tapion (U.3) Modo Hildegarn (496) | Sello inestable (−0,5 % de vida/s) y cuerpo fantasma |
| Garlic Jr. Inmortal | No puede morir por daño (formas gigantes incluidas) |
| Bills, Champa, Toppo | Hakai: reducen el daño de golpes ligeros |

## IA de la CPU
- **Muy Difícil** (`cpu_very_hard_mode`): todas las tácticas al máximo. Mantiene pulsados los botones, mezcla defensas, castiga huecos, controla la distancia por arquetipo, gestiona el ki, hace relevos inteligentes y usa las mecánicas de cada personaje.
- **Transformaciones (revisadas en la ronda 9):**
  - Se transforma cuando un rival alcanza el 85 % de su poder, le rodean o le castigan mucho.
  - Con preset normal o agresivo, si el rival es claramente más fuerte (≥110 %) no espera a ir perdiendo en vida.
  - Elige directamente la forma más baja de su familia que iguala el poder del rival, en vez de subir una cada vez. Con el rival muy por encima, toma la forma más barata que le supera en un 10 % o, si ninguna lo hace, la más fuerte.
  - Si la forma elegida aún se queda corta, encadena el siguiente paso con espera corta.
  - Con el rival tres veces más fuerte o más, no espera a un momento seguro.
  - Si le saca cinco veces de poder al rival, baja una forma para ahorrar estamina. Tras colapsar por desgaste, vuelve a la forma justa cuando acaba el enfriamiento.

- **Plan de combate (ronda 10):** cada CPU elige cada pocos segundos entre neutral, presionar, cebar, rematar o sobrevivir según la vida, el poder, el desgaste y las mecánicas del rival. Ese plan cambia cómo pelea: distancia, agresividad, defensa, si se transforma y cuándo usa supers. Escapa de los combos como una persona (no al primer golpe), castiga tus colapsos de forma y recarga ki tras los suyos.
