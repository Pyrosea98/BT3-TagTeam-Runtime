# Plan de las rondas 43-46 (18-12-2026)

Origen: 6 sesiones de batallas automáticas del 18-12-2026 (unos 75 combates, 152 luchadores, compilación r42),
revisión de Gemini (Hydrogen y Neon) e investigación de competitivo de BT3 (SuperCombo, GameFAQs, Reddit,
YouTube, FightingICE).

## Datos de partida (para comparar con la próxima tanda)

| Medida | r42 |
|---|---|
| Blast 2 por luchador y pelea | 0,23 (35 intentos, 24 aciertos) |
| Ultimates por luchador y pelea | 0,18 (28 intentos, 13 aciertos) |
| MAX POWER desperdiciados | 25 |
| Éxito de combos | 46 % (73 de 158) |
| Quietud a distancia (cpu idle) | 22 casos, d = 230-474 |
| Derrotas por salir del ring | 3 de 75 (~11 s de pelea real) |
| Vanish de rescate | 201, algunos por combos de 1000 HP |
| Daño hecho sumado / recibido | 3.567 % / 9.192 % (no cuenta rayos ni ki) |

### Cierres y cuelgue
1. Prop shot sin modelo ("model file 0: entry 3"): BtlObjMdl_Init rechaza el modelo (ronda 40) y
   EftPropShot_InitProp llama EftObj_SetVisible(-1) -> 0x13F097 (Scarface Great Ape vs Cacao; Devilman,
   Shantza vs Piccoro, Spice Boys, Monaka). Antes era el crash 0x16692 (Yajirobe).
2. Modelo recortado: parte del cuerpo sin hueso -> Vec3_Sub(NULL) en BtlObjBody_UpdateParts
   (Basil, Kogu, Rozie vs Kettle).
3. Nodo de golpe inexistente -> Mtx_MulVec4(NULL) en BtlObjHit_BuildVolumes (Vados vs Rumsshi vs Mule).
4. Cuelgue sin informe (Appule vs Spice Boys vs Rasin).

### Trunks (U.12)
Pide el Ultra SSJ 3 veces antes de que salga (el golpe del rival corta la transformación y cada intento gasta
cupo); 4 cambios de forma en 2:48. Revisar el emparejamiento de trajes SSJ (511) / Ultra SSJ (813).

### Kaioken (hasta r42)
Estado: 60-1350 de ki/s; vida solo desde x10 (0,25-0,75 %/s). Formas: solo x30 quema vida. Jugador: L2 + Círculo
enciende o apaga; no se ve el multiplicador.

## Rondas (en este orden)

### R43: estabilidad y medición
- Prop shot sin modelo: el disparo sigue sin objeto; EftObj_* toleran id < 0.
- Huesos y nodos ausentes: se redirigen al hueso padre o a la raíz al cargar; guardas en UpdateParts y
  BuildVolumes. Aviso en el log.
- Script de revisión de modelos recortados (críticos frente a cosméticos).
- Vigilante de cuelgues (solo en combate, no en pausa ni carga): informe en bt3_crash.txt y volcado.
- Salida del ring en el registro de batallas.
- Contador de daño hecho: rayos, ráfagas, ultimates y salida del ring atribuidos; bt3_cpu_learn.txt empieza
  de cero (versión nueva).

### R46 (parcial): transformaciones
- Transformarse solo en ventana segura (nunca en hitstun ni con el rival atacando cerca); un intento cortado
  no gasta cupo.
- Trunks (U.12): sin cambio bajo presión; trajes emparejados por texturas y huesos; el log apunta el traje.

### R44a: combate determinista (para cualquier personaje, a partir de sus ranuras, alcance y arquetipo)
- MAX POWER solo si el ki máximo paga la ultimate; auditoría ki máximo frente a coste.
- Supers en ventana: rival aturdido (Heavy Finish), guardia rota, cargando, de espaldas o recuperándose de un
  fallo; 3 s sin repetir tras fallar; puntería fijada al decidir.
- Combos: solo a distancia de golpe; el paso 2 solo si el paso 1 conecta; si no, guardia o agarre.
- Romper guardias largas (~18 ticks): agarre, smash cargado o Ground Slash. Rolling Hammer para la espalda.
- Vanish de rescate solo con daño previsto alto o vida baja; guerras de vanish con tope por dificultad y
  probabilidad decreciente.
- Blast 1: Explosive Wave dentro del combo rival; Wild Sense / Afterimage en neutro.
- De lejos: ráfagas de cobertura y Dragon Dash con reserva de ki; cortar la carga del rival.
- Borde: volver al centro, echar al rival (Kiai Cannon, smash).
- Equipos: máximo 2 atacantes por rival; los demás cubren; cambio de pareja defensivo y ofensivo.
- Dificultad: retardo de reacción de 12 (Muy Fácil) a 3 ticks (Muy Difícil); nunca lee el mando.
- Por modo: Historia más espectáculo y algo menos de vanish; Torneo centro y ring-out.

### R44b: aprendizaje y personalidad
- UCB1 entero por personaje con prior por arquetipo; recompensa que resta el castigo tras un fallo.
- Bigramas de acciones del rival.
- Multiplicadores por arquetipo; momentos épicos (último aliento, remate con ultimate).
- Errores humanos ligados a cansancio y presión.

### R45: Kaioken
- Coste gradual de ki y vida por paso según el cuerpo y la maestría de cada guerrero; medidor de tensión;
  vida nunca por debajo del 15 %; cuerpo resentido al apagar según la tensión.
- Controles (cualquier jugador): L2 + Círculo sube un paso (enciende en x2), L2 + Cruz baja (desde x2 apaga),
  mantener L2 + Círculo 1 s apaga.
- "KAIOKEN xN" en pantalla junto a la barra con barra de tensión; sonido por paso, grito desde x10; aura y
  rayos que escalan.
- CPU: sube para castigar, baja después.

### Al final
Compilar y probar en WSL, commits, nota para el autor en GitHub (Kaioken y controles incluidos). Instalar solo
cuando el usuario lo diga.

## Objetivos (Muy Difícil)
Blast 2 1,5-2,5 y ultimates 0,6-1 por luchador y pelea; MAX POWER desperdiciado ~0; combos 65-75 %; quietud de
lejos ~0; ring-outs tontos muy raros; vanish de rescate -60 %; los 4 cierres resueltos.
