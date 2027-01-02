# Resumen del 21 y 22 de diciembre de 2026 (rondas 96–124)

Las rondas 96–110 ya están resumidas en los comentarios del PR del 21-12. Aquí van, en breve, las del 21 por la noche y todo el 22. El detalle técnico de cada ronda está en `docs/NOTAS-MEGA-ROSTER.md`.

## 21-12 por la noche: la CPU por escalones (rondas 110–116)
- **r110**: escalera de dificultad de la CPU con las curvas de reacción, defensa y aprendizaje medidas en la IA de Sparking! ZERO (cabecera de Neon, `ai_r110.h`, 33/33). Los choques Power, Speed y Blast Impact siguen esas curvas.
- **r111**: escalera calibrada:
  - la lectura de repeticiones se suma encima de la defensa de siempre, sin bajarla nunca;
  - una lectura por combo;
  - aciertos atribuidos al luchador que golpea;
  - plan de 10 s mezclado con la postura;
  - suelo de reflejos por escalón;
  - 7 líneas de auditoría por pelea.
- **r112**: escalón por bando y para las peleas automáticas, en el menú.
- **r113**:
  - Hit y Dyspo por niveles y visibles (aura y HUD), con 4 trajes de Hit;
  - barra de desgaste de forma sobre la cabeza y fatiga al volver a transformarse;
  - auditoría de la CPU en archivo.
- **r114**:
  - la definitiva del Blue de la familia Goku Super ya dispara;
  - registro de técnicas de esa familia;
  - barra de desgaste más clara.
- **r115**: las peleas automáticas se relanzan solas tras un cierre o un cuelgue; cada familia de forma tiene su color y su efecto en la barra de desgaste.
- **r116**: Hit es control del tiempo, no velocidad: reloj más lento, ventanas ciegas más largas y gasto de ki por segundo. Dyspo llega a x2 en el paso 3.

## 22-12: la CPU recuerda y castiga (rondas 117–118)
- **r117**:
  - la dificultad decide el escalón;
  - la CPU guarda un libro de aperturas por rival entre peleas;
  - olvida más despacio;
  - tiene un suelo de castigo por escalón y una ventana nueva tras tu combo bloqueado;
  - matriz escalón contra escalón e informe en español (`bt3_cpu_informe.txt`);
  - arreglados el crash de `EftRushShot_Draw` y los cuelgues de `Mathf_WrapAngle` de la noche.
- **r118**:
  - lectura por tipo y familia de apertura con olvido lento;
  - castigo de cadenas bloqueadas;
  - cuatro ventanas de castigo nuevas: fin de ráfaga de ki, esquiva en vacío, aterrizaje y técnica de cerca;
  - matriz 1 contra 1 con empates.

## 22-12: trajes, auras, barras e invitados (rondas 119–123)
- **r119**:
  - Gohan (AF) con Trajes 6 y 7 (el SSJ4 con su propio modelo);
  - opción de auras brillantes (suaves o completas);
  - barras de mecánicas sobre la cabeza (absorciones de Moro, adaptación de Gomah, furia de Broly, Ultra Ego);
  - barra del Kaioken rehecha;
  - siete familias de color nuevas en el desgaste.
- **r120**: tres invitados (ids 825, 826 y 827; modelos de **Kinnikuchu**, gracias):
  - el 825 se adapta y tiene una forma 826 que solo se abre al cumplir una condición;
  - el 827 sube por fases de porcentaje.
- **r121**:
  - música aleatoria en cada combate;
  - opciones de auras y barras en su pestaña;
  - las auras suaves conservan el tono;
  - retrato de respaldo en la galería.
- **r122**:
  - congelamiento al elegir escenario: faltaba un retrato grande y se pedía en cada fotograma; ahora hay respaldo en el código y retratos generados;
  - crash al empezar un combate con 825: la puerta de la forma 826 leía ranuras de luchador vacías.
- **r123**: 825–827 medidos contra el rival:
  - su poder adaptado ya llega al daño;
  - se adaptan por tipo de golpe (cuerpo a cuerpo, ki y técnicas);
  - desvían ráfagas de ki;
  - **r123b**: la CPU rival mide su poder real, así que se siente presionada y se transforma, y si el rival escala, ellos responden. Prueba: el rival pasó por 7 formas y acabó con un 17 % de vida.

## 22-12: la rueda de adaptación (ronda 124, diseño de Neon)
- Cuando un luchador que se adapta completa su adaptación, la rueda gira 1/8, la barra vuelve a empezar y se cura un 10, 8, 6 y 5 % (luego nada). Entre dos giros pasan al menos 2,5 s.
- **825/826**: cada vuelta le sube un escalón frente al rival, sin bajar nunca al girar. Normal: del 70 al 150 %. Forma 826: del 100 al 190 %.
- **Gomah**: sus acumulaciones llenan la rueda, y cada vuelta cuesta más.
- **Hildegarn**: ahora tiene barra. Cada vuelta le deja un 6 % de resistencia permanente (tope del 55 % en total). Un golpe fuerte le agrieta la rueda.
- **827**: un dial de porcentaje. **Moro, Broly y Ego**: un pulso por cuarto de barra.
- **HUD**:
  - rueda de 8 radios con giro con rebote, onda, chispas y la curación flotando;
  - vueltas en números romanos y aura en la V;
  - grietas y temblor al romperse.
- Opción «Rueda de adaptación» en HUD de combate. Apagada en red y en repeticiones. Tests 48/48.

## Estado
- Todo compila sin stubs nuevos. 26 bloques de tests en verde: los de la CPU, los trajes, el torneo y las cabeceras r110–r124.
- Todo lo nuevo se apaga en red y en repeticiones, y el cifrado de juego en red no cambia.
