# Ronda 28c: plan de arreglos basado en los logs (16-12-2026)

Base: las dos peleas jugadas con la Ronda 28/28b.

- **Pelea 1:** Freezer Super solo contra Bardock, Fasha, Toma, Pumbukin y Tottepo, todos en Muy Difícil.
- **Pelea 2:** Raichi y 9 fantasmas contra los mismos 5 saiyans.

Copias del log en el scratchpad: `r28f1.txt` y `r28f2.txt`.

Regla de la ronda: cada cambio lleva
1. la prueba del log que lo motiva;
2. la causa comprobada en el código;
3. un test automático en `test_phase3_cpu_brain.py`, que compila el cerebro real sobre estado simulado;
4. una métrica del log con el umbral que debe cumplir en las siguientes peleas;
5. un ajuste en `bt3_settings` para desactivarlo si sale mal.

## Paso 0: medir antes de tocar

Crear `scripts/cpu_log_check.py`. El script:
- lee `game.log`;
- separa las peleas;
- saca la tabla de métricas que usa este plan: combos empezados, completados y cortados con su distancia; Blast 1 por ranura; Blast 2 y Ultimate acertados y fallados; MAX POWER usado y perdido, con el ki al entrar; lecturas y rescates; recargas reales y fallidas; cambios reales de objetivo; ráfagas; acorralado; tirones.

Se ejecuta ya sobre `r28f1` y `r28f2` para tener la línea base congelada. Después de los cambios se ejecuta sobre las peleas nuevas y se comparan las dos tablas. Así no se cuenta nada a mano.

## Arreglos (de más a menos importante)

### A. La recarga de ki falla bajo presión, y las ráfagas a 16 unidades vacían el ki

- **Prueba:**
  - Freezer intentó "recargar" con 16470, 16470, 12003, 12003, 2011, 2011 y 2011 de ki: el valor no cambia, así que la carga nunca llegó a ocurrir.
  - Se quedó 21 veces sin poder leer un ataque por falta de ki.
  - Disparó 7 ráfagas, casi todas a 16–17 unidades, pegado a los rivales.
  - El resto de luchadores sí recarga de verdad: su ki cambia entre intentos.
- **Causa:**
  - La recarga se cancela sola por la amenaza (`CT_HOLD_CANCEL_ON_THREAT`), pero se anota como hecha.
  - Las ráfagas se permiten desde 15 unidades.
- **Cambio:**
  - Solo se recarga si nadie está a menos de 30 unidades, y se anota cuando el ki sube de verdad.
  - Las ráfagas, a partir de 20 unidades, salvo que el luchador esté esperando turno.
  - Ráfagas y ki cargado solo con ki por encima de 30.000, para dejar el de la defensa.
  - Rodeado y sin ki, no se intenta recargar: el cerebro pasa a guardia, paso lateral y combate cuerpo a cuerpo.
- **Test:** con un rival a 20 unidades no se recarga; con el ki en 25.000 no se dispara.
- **Métrica:**
  - "low ki" de un luchador rodeado: de 21 a menos de 8;
  - 0 recargas anotadas con el ki sin cambiar.

### B. El MAX POWER se pierde porque se entra sin ki para el Ultimate

- **Prueba:** Toma entró en MAX POWER con 17421 de ki, completó un combo y su MAX POWER se acabó sin usar. Su Ultimate cuesta 80.000–100.000. En la pelea 1 se perdieron 5 de 8.
- **Causa:**
  - La regla de MAX POWER para rematar no exige el ki lleno.
  - Dentro de MAX POWER el cerebro gasta ki en ráfagas y llega a intentar recargar.
- **Cambio:**
  - Solo se carga hacia el MAX POWER con el ki que pide su Ultimate (se lee el coste de verdad, `BtlSuper_GetKiCost(c,4)`).
  - Dentro de MAX POWER, ni ráfagas ni recargas: el ki se guarda para el Ultimate.
  - El log anota el ki al entrar y al perderse.
- **Test:** con el ki por debajo del coste del Ultimate no se carga hacia el MAX POWER; dentro de MAX POWER el arsenal no dispara.
- **Métrica:** perdidos menos del 30 % de los activados (ahora 9 de 23, un 39 %; en la pelea 1, 5 de 8).

### C. Freezer no hace ni un combo

- **Prueba:** 0 combos. Su único cuerpo a cuerpo propio llega por las ventanas de castigo. A 16–17 unidades eligió ráfagas en vez de acercarse.
- **Causa:**
  - Los combos del cerebro solo empiezan a 15 unidades o menos y casi siempre desde una ventana de castigo.
  - El arsenal tiene preferencia sobre acercarse.
- **Cambio:**
  - Nuevo paso "entrar":
    - con turno libre, plan de presión, remate o furia, y el rival entre 9 y 20 unidades: un dash de acercamiento;
    - ya a 9 unidades o menos: el combo.
  - Para un luchador rodeado que domina en poder (como Freezer) el turno siempre está libre.
- **Test:** a 18 unidades, en plan de presión y con turno, se pide un dash; a 8 unidades, un combo.
- **Métrica:** Freezer contra 5: al menos 4 combos.

### D. Combos cortados en el primer golpe

- **Prueba:** 16 de 27 en la pelea 2, todos "drops at step 1 (no hit to confirm)": el primer golpe no conecta.
- **Causa probable:** se empieza a 15 unidades y el golpe no llega, o el rival se cubre o se aparta. La distancia no se anota, así que hay que medirla antes de afinar.
- **Cambio:**
  - Anotar la distancia y la acción del rival al empezar y al cortar.
  - Empezar solo a 9 unidades o menos (lo prepara el arreglo C).
  - Si el rival está en guardia, empezar con un golpe que rompa la guardia o cambiar de ruta.
- **Test:** a 12 unidades no empieza; a 8 sí.
- **Métrica:** cortados en el primer golpe por debajo del 35 % (ahora 59 %).

### E. El objetivo propio: muchas líneas de log y poco efecto

- **Prueba:** 432 líneas "picks". Algunas repiten el mismo objetivo hasta 7 veces seguidas. Casi todas son "el más cercano".
- **Causa (en el código):** cuando a alguien le pegan, el motor le pone como objetivo a quien le golpeó durante 2 s (`Port_TargetHit`). Lo necesita para la física del golpe. Al acabar el compromiso, el cerebro vuelve a elegir el mismo rival y lo anota como si fuera nuevo.
- **Cambio:**
  - Anotar solo cuando cambia el objetivo comprometido, y contar esos cambios reales.
  - No tocar la reasignación del motor al recibir un golpe.
  - Peso real a "rematable", "de espaldas" y "cubrir aliado": la distancia deja de dominar la puntuación.
- **Test:** volver a elegir el mismo objetivo no escribe nada; un rival al 20 % a 30 unidades gana a uno al 90 % a 20.
- **Métrica:** menos de 60 líneas por pelea, y al menos un 25 % de elecciones por un motivo distinto de "el más cercano".

### F. La 2ª ranura de Blast 1 casi no sale

- **Prueba:** 17 usos de la ranura 1 frente a 9 de la 2ª, y los 9 de la 2ª son mejoras.
- **Causa:** casi todos los saiyans llevan una mejora en la 2ª ranura (ids 28, 41, 46, 59, 60, 73) y solo se usa en presión o remate, entre 15 y 60 unidades.
- **Cambio:** las mejoras también en plan neutral, entre 15 y 60 unidades, con el rival por encima del 25 %, si no se ha usado ninguna en 20 s.
- **Test:** en plan neutral a 30 unidades se usa la mejora.
- **Métrica:** la 2ª ranura en al menos un 35 % de los usos.

### G. Informe al acabar cada pelea

- **Prueba:** la pelea de Raichi no tiene informe: solo se escribe al empezar la siguiente.
- **Cambio:** escribirlo también cuando queda un solo equipo en pie, una sola vez, y repetirlo al reiniciar si no salió.
- **Test:** con un equipo eliminado se escribe una vez.
- **Métrica:** un informe por pelea.

### H. Fuera de la IA, solo se apunta

- Los tirones de imagen al empezar la pelea 1: 199, con un máximo de 374 ms.
- Los 24–28 fps de la pelea de Raichi con 15 luchadores.
- Fasha, Toma, Tottepo y Shisame sin carácter propio. Propuesta: Toma protector, Fasha rival orgullosa, Tottepo estratega.

## Orden y forma de comprobar

1. Paso 0: analizador y línea base.
2. A + B: el ki, que también arrastra a la defensa y al MAX POWER.
3. C + D: entrar y combos.
4. E, F y G.
5. Por cada grupo:
   - compilar en WSL con los 19 tests más los nuevos;
   - desplegar solo con el juego cerrado;
   - una nota en el documento de la ronda.
6. Peleas de prueba recomendadas: repetir Freezer contra los 5 saiyans y la de Raichi con el mismo equipo, para comparar contra la misma línea base.
7. Ejecutar el analizador. Se acepta cada arreglo si cumple su métrica; si no, se desactiva con su ajuste y se revisa.

## Riesgos

- **C ("entrar"):** puede volver a crear acoso en grupo. Lo limitan los turnos de ataque, y la métrica de Freezer contra 5 también mira el daño que recibe.
- **A:** con menos ráfagas habrá menos presión a distancia. Los zoners mantienen su preferencia a partir de 20 unidades.
