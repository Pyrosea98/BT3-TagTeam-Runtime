# Parejas de los ataques combinados

Compañero cerca de quien lanza el definitivo + R3. Todas suman un 25 % de daño, además de la ayuda normal.
Cualquier combinación de dos luchadores tiene ataque: si no hay línea propia, vale la de sus grupos, al final de la tabla.
La tabla está en `port/include/combo_pairs.h`: si dos líneas encajan, vale la primera.

## Ataques especiales: parejas míticas, tríos y grupos

Desde la ronda 201 **todas** las parejas de las tablas de abajo atacan también por turnos y con colocación propia. Los tríos y grupos que salen de juntar parejas están en `docs/PAREJAS-AMPLIADAS.md`.

Tienen su propia colocación y sus turnos: unos abren, otros presionan y otro remata. Se activan solos si los que ayudan forman uno de ellos (R3 cerca de quien lanza el definitivo; si lo lanzas tú, pulsa R3 para llamar a tu compañero; entre la CPU es automático). Vale cualquier versión o forma con ese nombre. La tabla está en `port/include/combo_moves.h`.

### Parejas

| Ataque | Quiénes | Mínimo | Efecto |
|---|---|---|---|
| Resplandor Blue | Goku Blue + Vegeta Blue | 2 | 15 % más de daño, el rival pierde una reserva |
| Big Bang Kamehameha por Cien | Goku SSJ4 + Vegeta SSJ4 | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Dioses en Tierra de Mortales | Goku Instinto + Vegeta Ego | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Revolución Saiyajin | Goku (Kakumei) + Vegeta (Kakumei) | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Viaje al Reino de los Demonios | Goku (Daima) + Vegeta (Daima) | 2 | 15 % más de daño, recuperan un tercio del ki |
| Rivales Eternos | Goku (GT) + Vegeta (GT) | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Travesura de la Revolución | Goten (Kakumei) + Trunks (Kakumei) | 2 | Recuperan un tercio del ki, el ayudante recupera su reserva |
| Furia Gemela de la Revolución | Caulifla (Kakumei) + Kale (Kakumei) | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Maestro y Alumno de la Revolución | Piccolo (Kakumei) + Gohan (Kakumei) | 2 | 15 % más de daño, el rival pierde una reserva |
| Último Tren del Futuro | Gohan Futuro (New Hope) + Trunks (New Hope) | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Príncipes del Otro Mundo | Vegeta (New Hope) + Trunks (New Hope) | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Carne y Metal | Krilin (New Hope) + Androide (New Hope) | 2 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Pacto de Majin | Bojack (New Hope) + Dabura (New Hope) | 2 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Infierno Desatado | Janemba (New Hope) + Cell (New Hope) | 2 | El rival pierde la mitad del ki, absorben un 10 % de vida |
| Triclops de Otra Esperanza | Tenshinhan (New Hope) + Chaoz (New Hope) | 2 | El rival pierde una reserva, el ayudante recupera su reserva |
| Alumno del Gran Viaje | Majuub + Goku (GT) | 2 | Recuperan un tercio del ki, 15 % más de daño |
| Lobo Androide y Maestro Tortuga | Android Yamcha + Krilin (U.9) | 2 | El ayudante recupera su reserva, el rival pierde la mitad del ki |
| Kamehameha Padre e Hijo | Goku + Gohan | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Destello Final Kamehameha | Goku + Vegeta | 2 | 15 % más de daño, el rival pierde una reserva |
| Sacrificio de Rivales | Goku + Piccolo | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Herencia del Futuro | Gohan (Futuro) + Trunks | 2 | 15 % más de daño, recuperan un tercio del ki |
| Danza de la Destrucción | Androide 17 + Androide 18 | 2 | Recuperan un tercio del ki, el ayudante recupera su reserva |
| Doble Travesura Saiyajin | Goten + Trunks (Niño) o Trunks (U.16) o Trunks (GT) | 2 | Recuperan un tercio del ki, el ayudante recupera su reserva |
| Supernova del Clan Frío | Freezer + Cooler | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Galick Ho Padre e Hijo | Vegeta + Trunks | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Makankosappo de Maestro y Alumno | Piccolo + Gohan Bestia | 2 | 15 % más de daño, el rival pierde una reserva |
| Juicio del Plan Cero Humanos | Zamas + Goku Black | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Cañón de Hermanas del Universo 6 | Caulifla + Kale | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Justicia en Estéreo | Gamma 1 + Gamma 2 | 2 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Abuelo y Nieta | Goku (GT) + Pan | 2 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Alumnos de la Escuela Tortuga | Goku (Niño) o Goku (Daima) + Krilin | 2 | Recuperan un tercio del ki, el ayudante recupera su reserva |
| Ladrón del Desierto y Niño con Cola | Goku (Niño) o Goku (Daima) + Yamcha | 2 | Recuperan un tercio del ki, el ayudante recupera su reserva |
| Carrera a Villa Pingüino | Goku (Niño) o Goku (Daima) + Arale | 2 | Recuperan un tercio del ki, 15 % más de daño |
| Bola de Cuatro Estrellas | Goku (Niño) o Goku (Daima) + Abuelo Gohan | 2 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Kamehameha del Maestro | Goku (Niño) o Goku (Daima) + Roshi | 2 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Amistad en la Torre Músculo | Goku (Niño) o Goku (Daima) + Androide 8 | 2 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Amigos de Toda la Vida | Goku + Krilin | 2 | 25 % más de daño si uno está casi sin vida, recuperan un tercio del ki |
| Kamehameha Original | Goku + Roshi | 2 | Recuperan un tercio del ki, 15 % más de daño |
| Cañón del Legado | Goku + Bardock | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Hermanos de Sangre | Goku + Raditz | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Hijo de Gine | Goku + Gine | 2 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Matrimonio del Monte Paoz | Goku + Milk | 2 | Recuperan un 5 % de vida, recuperan un tercio del ki |
| Campeones del Otro Mundo | Goku + Paikuhan | 2 | 15 % más de daño, recuperan un tercio del ki |
| Maestro y Reencarnación | Goku + Uub | 2 | Recuperan un tercio del ki, 25 % más de daño si uno está casi sin vida |
| Puño del Dragón y Espada del Héroe | Goku + Tapion | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Asesino y Guerrero | Goku + Hit | 2 | 15 % más de daño, el rival pierde una reserva |
| Aprendiz de los Ángeles | Goku + Whis | 2 | Recuperan un tercio del ki, 15 % más de daño |
| Patrulla del Instinto | Goku + Merus | 2 | Recuperan un tercio del ki, 15 % más de daño |
| Doble Furia Saiyajin | Goku + Broly (Super) | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Héroe de la Leyenda | Goku + Shallot | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Tregua Imposible | Goku + Freezer | 2 | 25 % más de daño si uno está casi sin vida, el rival pierde una reserva |
| Visitante del Otro Reino | Goku (Daima) + Glorio | 2 | Recuperan un tercio del ki, 15 % más de daño |
| Gran Pareja Justiciera | Gohan + Videl | 2 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Padre e Hija | Gohan + Pan | 2 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Hermanos Son | Gohan + Goten | 2 | 25 % más de daño si uno está casi sin vida, recuperan un tercio del ki |
| Compañeros de Namek | Gohan (Niño) + Krilin | 2 | Recuperan un 5 % de vida, el ayudante recupera su reserva |
| Lección en el Desierto | Gohan (Niño) + Piccolo | 2 | 25 % más de daño si uno está casi sin vida, el rival pierde una reserva |
| Makankosappo y Masenko | Gohan + Piccolo | 2 | 15 % más de daño, el rival pierde una reserva |
| Deja Salir tu Ira | Gohan + Androide 16 | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Poder Oculto Liberado | Gohan + Supremo Kaiosama | 2 | 15 % más de daño, recuperan un tercio del ki |
| Detectives con Capa | Gohan + Gamma | 2 | Recuperan un tercio del ki, 15 % más de daño |
| Gran Saiyaman contra el Mal | Saiyaman + Videl | 2 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Padre e Hijo del Guerrero | Gohan + Milk | 2 | 25 % más de daño si uno está casi sin vida, recuperan un 5 % de vida |
| Amor entre Humano y Androide | Krilin + Androide 18 | 2 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Escuela de la Tortuga | Krilin + Roshi | 2 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Kienzan y Kikoho | Krilin + Tenshinhan | 2 | 15 % más de daño, el rival pierde una reserva |
| Lobo y Disco | Krilin + Yamcha | 2 | Recuperan un tercio del ki, el ayudante recupera su reserva |
| Escuela de la Grulla | Tenshinhan + Chaoz | 2 | El rival pierde una reserva, 25 % más de daño si uno está casi sin vida |
| Lobo y Grulla | Tenshinhan + Yamcha | 2 | Recuperan un tercio del ki, el ayudante recupera su reserva |
| Colmillo Telequinético | Yamcha + Chaoz | 2 | El rival pierde una reserva, recuperan un tercio del ki |
| Lobo y Tortuga | Yamcha + Roshi | 2 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Vieja Rivalidad de Escuelas | Tenshinhan + Roshi | 2 | 15 % más de daño, el ayudante recupera su reserva |
| Maestro del Maestro | Mutaito + Roshi | 2 | Recuperan un tercio del ki, 15 % más de daño |
| Maestros de la Tortuga | Abuelo Gohan + Roshi | 2 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Samurái de Karin | Yajirobe + Krilin | 2 | Recuperan un 5 % de vida, el ayudante recupera su reserva |
| Espada en el Momento Justo | Yajirobe + Goku | 2 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Espada y Grulla | Yajirobe + Tenshinhan | 2 | El ayudante recupera su reserva, el rival pierde una reserva |
| Fusión Namekiana | Piccolo + Nail | 2 | 15 % más de daño, recuperan un 5 % de vida |
| Las Dos Mitades | Piccolo + Kami | 2 | 15 % más de daño, recuperan un 5 % de vida |
| Guardianes del Templo | Kami + Popo | 2 | Recuperan un 5 % de vida, recuperan un tercio del ki |
| Empate en Alta Mar | Piccolo + Androide 17 | 2 | El rival pierde una reserva, recuperan un tercio del ki |
| Capas al Viento | Piccolo + Gamma 2 | 2 | 15 % más de daño, recuperan un tercio del ki |
| Clones y Fantasmas | Piccolo + Gotenks | 2 | Recuperan un tercio del ki, el rival pierde la mitad del ki |
| Niñeros del Templo | Piccolo + Goten o Trunks (Niño) | 2 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Protector de Pan | Piccolo + Pan | 2 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Campeones de Ciudad Satán | Mr. Satan + Videl | 2 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Mejores Amigos | Mr. Satan + Buu | 2 | Absorben un 10 % de vida, 25 % más de daño si uno está casi sin vida |
| Abuelo Campeón | Mr. Satan + Pan | 2 | Recuperan un 5 % de vida, recuperan un tercio del ki |
| La Bondad y su Reencarnación | Majin Buu + Uub | 2 | Absorben un 10 % de vida, recuperan un tercio del ki |
| Nueva Generación | Uub + Pan | 2 | Recuperan un tercio del ki, 15 % más de daño |
| Nueva Era de Guerreros | Uub + Goten o Trunks | 2 | Recuperan un tercio del ki, 15 % más de daño |
| Patrulla de Carretera | Androide 16 + Androide 17 | 2 | El ayudante recupera su reserva, el rival pierde la mitad del ki |
| Gigante y Dama de Hierro | Androide 16 + Androide 18 | 2 | Recuperan un 5 % de vida, el rival pierde la mitad del ki |
| Invasión Saiyajin | Vegeta + Nappa | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Últimos de su Raza | Vegeta + Raditz | 2 | 15 % más de daño, el ayudante recupera su reserva |
| Avanzadilla Saiyajin | Nappa + Raditz | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Jardín de Saibaiman | Nappa + Saibaiman | 2 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Rey y Príncipe | Rey Vegeta + Vegeta | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Príncipes sin Planeta | Vegeta + Tarble | 2 | Recuperan un tercio del ki, 25 % más de daño si uno está casi sin vida |
| Herencia Real | Rey Vegeta + Tarble | 2 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Rebelión contra Freezer | Rey Vegeta + Bardock | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Mentor de Otro Universo | Vegeta + Cabba | 2 | 15 % más de daño, recuperan un tercio del ki |
| Discípulo de la Destrucción | Vegeta + Beerus | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Entrenamiento de Élite | Vegeta + Whis | 2 | Recuperan un tercio del ki, 15 % más de daño |
| Orgullo de la Última Batalla | Vegeta + Toppo | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Príncipe y Princesa | Vegeta + Bra | 2 | 25 % más de daño si uno está casi sin vida, recuperan un 5 % de vida |
| Venganza del Cereal | Vegeta + Granolah | 2 | El rival pierde una reserva, 15 % más de daño |
| Majin por Voluntad Propia | Vegeta Majin o Majin Vegeta + Babidi | 2 | El rival pierde la mitad del ki, 15 % más de daño |
| Protector de la Corporación Cápsula | Vegeta + Androide 18 | 2 | 25 % más de daño si uno está casi sin vida, recuperan un 5 % de vida |
| Amor en el Planeta Vegeta | Bardock + Gine | 2 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Ira de la Clase Baja | Bardock + Raditz | 2 | 15 % más de daño, el ayudante recupera su reserva |
| Camaradas de Escuadrón | Bardock + Toma | 2 | 25 % más de daño si uno está casi sin vida, el ayudante recupera su reserva |
| Guerrera y Líder | Bardock + Fasha | 2 | 15 % más de daño, el ayudante recupera su reserva |
| Madre e Hijo de Otra Historia | Gine + Raditz | 2 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Dobles de la Clase Baja | Turles + Raditz | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Cosecha del Árbol Sagrado | Turles + un esbirro de Turles | 2 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Control Paterno | Broly + Paragus | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Amigos de Vampa | Broly (Super) + Cheelai | 2 | 25 % más de daño si uno está casi sin vida, recuperan un 5 % de vida |
| Leyendas de Dos Universos | Broly + Kale | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Encadenados por el Mal | Cumber + Hearts | 2 | El rival pierde la mitad del ki, 15 % más de daño |
| Sangre de Sadala | Rey Sadala + Cabba | 2 | 15 % más de daño, recuperan un tercio del ki |
| Resistencia del Futuro | Future Mai + Trunks | 2 | 25 % más de daño si uno está casi sin vida, el ayudante recupera su reserva |
| La Espada Prestada | Tapion + Trunks | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Hermanos de la Ocarina | Tapion + Minotia | 2 | Recuperan un 5 % de vida, el rival pierde una reserva |
| Patrullero del Tiempo | Trunks + Goku | 2 | 15 % más de daño, el ayudante recupera su reserva |
| Lágrimas por el Maestro | Gohan (Futuro) + Piccolo | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Doble Fusión | Vegetto + Gogeta | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Tío y Sobrina | Goten + Pan | 2 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Amigos de Otra Generación | Trunks (GT) + Pan | 2 | Recuperan un tercio del ki, el ayudante recupera su reserva |
| Fantasmas y Padres | Gotenks + Vegetto o Gogeta | 2 | Recuperan un tercio del ki, el rival pierde la mitad del ki |
| Destructor y Ángel | Beerus + Whis | 2 | 15 % más de daño, el rival pierde una reserva |
| Dúo Glotón del Universo 6 | Champa + Vados | 2 | Recuperan un tercio del ki, el ayudante recupera su reserva |
| Pelea de Hermanos | Beerus + Champa | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Cetros Hermanos | Whis + Vados | 2 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Destrucción del Universo 11 | Vermoud + Marcarita | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Destrucción del Universo 9 | Sidra + Mojito | 2 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Destrucción del Universo 10 | Rumsshi + Kus | 2 | 15 % más de daño, el rival pierde una reserva |
| Destrucción del Universo 8 | Liquir + Korn | 2 | 15 % más de daño, recuperan un tercio del ki |
| Destrucción del Universo 4 | Quitela + Cognac | 2 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Destrucción del Universo 1 | Iwan + Awamo | 2 | El rival pierde una reserva, recuperan un tercio del ki |
| Destrucción del Universo 2 | Helles + Sour | 2 | 15 % más de daño, recuperan un 5 % de vida |
| Destrucción del Universo 3 | Mosco + Camparri | 2 | 15 % más de daño, el ayudante recupera su reserva |
| Destrucción del Universo 12 | Giin + Martinu | 2 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Destrucción del Universo 5 | Arak + Cucatail | 2 | Recuperan un tercio del ki, el rival pierde la mitad del ki |
| El Gran Sacerdote y su Hijo | Daishinkan + Whis o Merus | 2 | Recuperan un tercio del ki, 15 % más de daño |
| Maestro y Discípulo Caído | Gowasu + Zamas | 2 | Recuperan un 5 % de vida, el rival pierde la mitad del ki |
| Justicia Imparable | Jiren + Toppo | 2 | 15 % más de daño, el rival pierde una reserva |
| Velocidad y Poder | Jiren + Dyspo | 2 | El rival pierde una reserva, 15 % más de daño |
| Luz y Justicia | Toppo + Dyspo | 2 | El rival pierde una reserva, el ayudante recupera su reserva |
| Orgullo de Sadala | Cabba + Caulifla o Kefla | 2 | 15 % más de daño, recuperan un tercio del ki |
| Protector de Kale | Cabba + Kale | 2 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Golpe a Destiempo | Hit + Cabba o Caulifla o Kale o Kefla | 2 | El rival pierde una reserva, 15 % más de daño |
| Namekianos del Universo 6 | Saonel + Pirina | 2 | Recuperan un 5 % de vida, 15 % más de daño |
| Muro del Universo 6 | Botamo + Magetta | 2 | El ayudante recupera su reserva, el rival pierde una reserva |
| Amor en Estéreo | Ribrianne o Brianne + Rozie o Kakunsa | 2 | Recuperan un 5 % de vida, recuperan un tercio del ki |
| Salto de la Pantera | Rozie + Kakunsa | 2 | El rival pierde una reserva, el ayudante recupera su reserva |
| Lobos del Universo 9 | Bergamo + Basil o Lavender | 2 | El rival pierde la mitad del ki, absorben un 10 % de vida |
| Veneno y Patadas | Lavender + Basil | 2 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Emperadores de Dos Universos | Freezer + Frost | 2 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Francotirador y Cazador | Hit + Granolah | 2 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Guardaespaldas Imperiales | Zarbon + Dodoria | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Belleza y Crueldad | Freezer + Zarbon | 2 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Orden de Exterminio | Freezer + Dodoria | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Capitán del Emperador | Freezer + Capitán Ginyu | 2 | El ayudante recupera su reserva, el rival pierde una reserva |
| Padre del Terror | Freezer + Cold | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Herederos del Frío | Cooler + Cold | 2 | 15 % más de daño, el rival pierde una reserva |
| Renacimiento del Emperador | Freezer + Sorbet o Tagoma o Shisame | 2 | El ayudante recupera su reserva, el rival pierde la mitad del ki |
| Infierno en la Tierra | Freezer + Cell | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Escolta Acorazada | Cooler + Salza | 2 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Dúo Acorazado | Neiz o Salza + Dore | 2 | El ayudante recupera su reserva, el rival pierde la mitad del ki |
| Cometa Púrpura | Burter + Jeice | 2 | El rival pierde una reserva, 15 % más de daño |
| Fuerza y Parálisis | Recoome + Guldo | 2 | El rival pierde una reserva, 15 % más de daño |
| Capitán y Mano Derecha | Capitán Ginyu + Jeice | 2 | El ayudante recupera su reserva, recuperan un tercio del ki |
| Pose de Tres Puntos | Capitán Ginyu + Recoome o Burter o Guldo | 2 | Recuperan un tercio del ki, 15 % más de daño |
| Juego de Cell | Cell + Cell Jr. | 2 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Absorción Perfecta | Cell + Androide 17 o Androide 18 | 2 | Absorben un 10 % de vida, 15 % más de daño |
| Maestro y Creación | Dr. Gero + Androide 19 | 2 | El rival pierde la mitad del ki, absorben un 10 % de vida |
| Proyecto de la Patrulla Roja | Dr. Gero + Androide 17 o Androide 18 o Androide 16 | 2 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Red Ribbon Moderna | Gamma + Beta | 2 | 15 % más de daño, recuperan un tercio del ki |
| Dúo de Metal | Androide 14 + Androide 15 | 2 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Genio y Monstruo | Dr. Gero + Cell | 2 | El rival pierde la mitad del ki, 15 % más de daño |
| Invocación de Majin Buu | Babidi + Buu | 2 | El rival pierde la mitad del ki, absorben un 10 % de vida |
| Rey Demonio a Sueldo | Babidi + Dabura | 2 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Nave de Babidi | Pui-Pui + Yakon | 2 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Guardián de la Primera Planta | Dabura + Pui-Pui o Yakon | 2 | El rival pierde una reserva, el ayudante recupera su reserva |
| Maldad Pura y Maldad Infantil | Super Buu + Kid Buu | 2 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Las Dos Caras de Buu | Majin Buu + Kid Buu | 2 | Absorben un 10 % de vida, 25 % más de daño si uno está casi sin vida |
| Piratas de Hera | Bojack + Zangya | 2 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Espada de Hera | Bojack + Kogu | 2 | 15 % más de daño, el rival pierde una reserva |
| Hermanos de la Trampa | Bujin + Bido | 2 | El rival pierde una reserva, el ayudante recupera su reserva |
| Banda del Espacio Profundo | Zangya + Kogu o Bujin o Bido | 2 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Clan de Slug | Slug + un esbirro de Slug | 2 | El rival pierde la mitad del ki, absorben un 10 % de vida |
| Pesadilla del Infierno | Janemba + Hildegarn | 2 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Guardián contra el Caos | Janemba + Paikuhan | 2 | 15 % más de daño, recuperan un 5 % de vida |
| Ciencia Congelada | Wheelo + Kochin | 2 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Odio de los Tsufuru | Lychee + Hatchiyack | 2 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Herederos del Odio | Hatchiyack + Baby | 2 | El rival pierde la mitad del ki, 15 % más de daño |
| Ladrones de Cuerpos | Baby + Capitán Ginyu | 2 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Imperio Tsufuru | Baby + Super 17 | 2 | El rival pierde la mitad del ki, 15 % más de daño |
| Mutante de Otro Planeta | Rilld + Sigma o Luud | 2 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Mar y Veneno | Oceanus + Haze | 2 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Fuego y Hielo | Neo + Eis | 2 | 15 % más de daño, el rival pierde una reserva |
| Trueno y Terremoto | Rage + Naturon | 2 | El rival pierde una reserva, 15 % más de daño |
| La Estrella Mayor | Omega o Syn + Neo o Eis o Haze o Rage o Naturon o Oceanus | 2 | El rival pierde la mitad del ki, 15 % más de daño |
| Reflejos Oscuros | Goku Black + Vegeta Black | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Patrulla Galáctica | Jaco + Merus | 2 | El ayudante recupera su reserva, recuperan un tercio del ki |
| Agentes de Apoyo | Jaco + Goku o Vegeta | 2 | El ayudante recupera su reserva, recuperan un tercio del ki |
| Devorador de Planetas | Moro + Saganbo | 2 | Absorben un 10 % de vida, el rival pierde una reserva |
| Copia y Original | Moro + Seven | 2 | Absorben un 10 % de vida, recuperan un tercio del ki |
| Cerealiano y Heeter | Granolah + Gas | 2 | El rival pierde una reserva, 15 % más de daño |
| Tiempo Corrompido | Towa + Mira | 2 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Hijo de los Demonios | Towa + Fuu | 2 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Núcleo del Universo | Hearts + Zamas o Fuu | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Majins del Tercer Ojo | Kuu + Duu | 2 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Creación de Arinsu | Kuu o Duu + Buu | 2 | Absorben un 10 % de vida, 15 % más de daño |
| Trono del Reino Demoníaco | Gomah + Dabura o Kuu o Duu | 2 | El rival pierde la mitad del ki, 15 % más de daño |
| Guardianes de las Bolas | Tamagami + Tamagami | 2 | El rival pierde una reserva, el ayudante recupera su reserva |
| Reyes Demonio de Dos Épocas | Rey Demonio Piccolo + Dabura | 2 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Padre e Hijo Demonio | Rey Demonio Piccolo + Tambourine o Drum | 2 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Ejército de la Cinta Roja | Tao Pai Pai + General Blue | 2 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Destrucción Revolucionaria | Bills (Kakumei) + Freezer (Kakumei) | 2 | 15 % más de daño, el rival pierde la mitad del ki |
| Herederos de Kakumei | Amaron + Dromel | 2 | 15 % más de daño, el rival pierde una reserva |
| Pacto Demoníaco | Salaga + Doola | 2 | El rival pierde la mitad del ki, absorben un 10 % de vida |
| Armadura de Kebia | Pepino + Amaron o Dromel o Doola o Salaga | 2 | 15 % más de daño, el ayudante recupera su reserva |
| Dos Cuerpos, Dos Mentes | Androides 17 y 18 + Androide 16 | 2 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Dios y Mortal | Goku y Shin + Vegeta | 2 | 15 % más de daño, recuperan un tercio del ki |
| Parásito Divino | Vegetto Black + Zamas | 2 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Linaje de Fusiones | Vegetto (U.16) + Bra | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Hermanastros | Xicor + Gohan Af o Goten | 2 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Cañones del Espacio Muerto | Eleim o Phipsil + Xeniloum o Phipsil | 2 | 15 % más de daño, el rival pierde la mitad del ki |

### Tríos

| Ataque | Quiénes | Mínimo | Efecto |
|---|---|---|---|
| Trío de Ases de la Revolución | Goku (Kakumei) + Vegeta (Kakumei) + Gohan (Kakumei) | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Maestros de la Revolución | Krilin (Kakumei) + Yamcha (Kakumei) + Tenshinhan (Kakumei) | 3 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Última Esperanza | Goten (New Hope) + Krilin (New Hope) + Gohan (New Hope) | 3 | 25 % más de daño si uno está casi sin vida, recuperan un 5 % de vida |
| Guerreros del Otro Mundo | Vegeta (New Hope) + Trunks (New Hope) + Piccolo (New Hope) | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Legión Majin | Dabura (New Hope) + Bojack (New Hope) + Janemba (New Hope) | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Trío Daima | Goku (Daima) + Vegeta (Daima) + Glorio | 3 | Recuperan un tercio del ki, 15 % más de daño |
| Trío Blue | Goku Blue + Vegeta Blue + Vegetto Blue o Gogeta Blue | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Cuarto Nivel | Goku SSJ4 + Vegeta SSJ4 + Gohan SSJ4 o Vegetto SSJ4 o Gogeta SSJ4 | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Kamehameha Familiar | Goku + Gohan + Goten | 3 | 25 % más de daño si uno está casi sin vida, recuperan un 5 % de vida |
| Último Asalto del Universo 7 | Androide 17 + Goku + Freezer | 3 | 25 % más de daño si uno está casi sin vida, el rival pierde una reserva |
| Los Tres Grandes Super Saiyajin | Trunks + Vegeta + Goku | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Gran Viaje Galáctico | Pan + Trunks (GT) + Goku (GT) | 3 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Supervivientes de Namek | Krilin + Gohan (Niño) + Vegeta | 3 | El rival pierde una reserva, 25 % más de daño si uno está casi sin vida |
| Defensores de la Tierra | Yamcha + Krilin + Tenshinhan | 3 | Recuperan un tercio del ki, el ayudante recupera su reserva |
| Frente de la Justicia | Dyspo + Toppo + Jiren | 3 | 15 % más de daño, el rival pierde una reserva |
| Triángulo del Peligro | Bergamo + Basil + Lavender | 3 | El rival pierde la mitad del ki, absorben un 10 % de vida |
| Protocolo: Eliminar a Goku | Androide 15 + Androide 14 + Androide 13 | 3 | El rival pierde la mitad del ki, 15 % más de daño |
| Sentencia del Clan Frío | Cold + Cooler + Freezer | 3 | 15 % más de daño, el rival pierde una reserva |
| Familia Son al Completo | Goku + Milk + Gohan o Goten | 3 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Tres Generaciones | Goku + Gohan + Pan | 3 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Cuatro Estrellas de Familia | Bardock + Raditz + Goku | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Reencuentro de la Clase Baja | Bardock + Gine + Raditz o Goku | 3 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Alumnos del Maestro Tortuga | Roshi + Krilin + Goku o Yamcha | 3 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Gran Torneo de Artes Marciales | Goku (Niño) + Krilin o Yamcha + Tenshinhan o Nam o Chaoz | 3 | Recuperan un tercio del ki, el ayudante recupera su reserva |
| Escuela de la Grulla al Completo | Tao Pai Pai + Tenshinhan + Chaoz | 3 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Kikoho de Apoyo | Chaoz + Yamcha + Tenshinhan | 3 | El rival pierde una reserva, 25 % más de daño si uno está casi sin vida |
| Defensa contra los Saiyajins | Piccolo + Krilin + Gohan (Niño) | 3 | 25 % más de daño si uno está casi sin vida, recuperan un 5 % de vida |
| Batalla Final de Namek | Piccolo + Gohan + Goku | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Trío Saiyajin Invasor | Raditz + Nappa + Vegeta | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Príncipe, Guerrero y Emperador | Vegeta + Goku + Freezer | 3 | 25 % más de daño si uno está casi sin vida, el rival pierde una reserva |
| La Casa Real de Vegeta | Tarble + Vegeta + Rey Vegeta | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Familia Cápsula | Bra + Trunks + Vegeta | 3 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Padres e Hijos contra Broly | Goten + Trunks (Niño) + Gohan o Krilin | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Travesura a Tres Bandas | Goten + Trunks (Niño) + Gotenks o Pan o Videl | 3 | Recuperan un tercio del ki, el ayudante recupera su reserva |
| Niños bajo Vigilancia | Goten + Trunks (Niño) + Piccolo | 3 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Androides Rebeldes | Androide 17 + Androide 18 + Androide 16 | 3 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| La Perfección de Cell | Androide 17 + Androide 18 + Cell | 3 | Absorben un 10 % de vida, 15 % más de daño |
| Salvar el Futuro | Gohan (Futuro) + Trunks + Future Mai o Goku o Vegeta o Piccolo | 3 | 25 % más de daño si uno está casi sin vida, 15 % más de daño |
| Cruzada contra Zamas | Trunks + Goku + Vegeta o Vegetto | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Liga Anti-Buu | Mr. Satan + Majin Buu + Goku o Vegeta o Gohan | 3 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Invasión de Babidi | Pui-Pui o Yakon + Dabura + Babidi o Buu o Vegeta Majin | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Un Buu, Muchas Caras | Majin Buu + Super Buu + Kid Buu | 3 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Los Tres Videntes del Mal | Freezer + Cell + Buu | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Reunión del Infierno | Cell + Freezer o Cooler + Janemba o Bojack o Broly | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Ginyu Azul y Rojo | Burter + Jeice + Capitán Ginyu | 3 | El rival pierde una reserva, recuperan un tercio del ki |
| Fuerza Bruta Ginyu | Guldo + Recoome + Capitán Ginyu o Burter o Jeice | 3 | El rival pierde una reserva, 15 % más de daño |
| Mando Imperial | Zarbon + Dodoria + Freezer | 3 | El ayudante recupera su reserva, el rival pierde la mitad del ki |
| Resurrección F | Sorbet + Tagoma o Shisame + Freezer | 3 | El ayudante recupera su reserva, el rival pierde la mitad del ki |
| Armadura de Cooler | Salza + Dore o Neiz + Cooler | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Conquista de Slug | Angila + Dorodabo + Slug | 3 | El rival pierde la mitad del ki, absorben un 10 % de vida |
| Semillas del Poder | Amond o Daiz + Cacao o Rasin o Lakasei o Daiz + Turles | 3 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Trampa de Hera | Bujin + Bido + Bojack o Zangya o Kogu | 3 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Trágica Familia Legendaria | Paragus + Broly + Bio Broly o Rey Vegeta o Cheelai | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Leyendas Desatadas | Broly + Kale + Cumber o Kefla | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Héroes de la Ocarina | Minotia + Tapion + Trunks | 3 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Caza del Dragón Maligno | Pan + Majuub o Uub + Goku (GT) | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Sombras de Hielo y Fuego | Eis + Neo + Omega o Syn | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Aguas Contaminadas | Haze + Oceanus + Rage o Naturon o Omega o Syn | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Conquista Tsufuru | Hatchiyack o Lychee + Super 17 o Rilld + Baby | 3 | El rival pierde la mitad del ki, absorben un 10 % de vida |
| Supersaiyanos del Universo 6 | Cabba + Caulifla + Kale | 3 | 15 % más de daño, recuperan un tercio del ki |
| Ases del Universo 6 | Cabba o Caulifla o Kale o Kefla + Frost o Botamo o Magetta + Hit | 3 | 15 % más de daño, el rival pierde una reserva |
| Defensa Namekiana | Saonel + Pirina + Piccolo o Nail o Kefla | 3 | Recuperan un 5 % de vida, 15 % más de daño |
| Doncellas del Amor | Kakunsa + Rozie + Ribrianne o Brianne | 3 | Recuperan un 5 % de vida, recuperan un tercio del ki |
| Consejo de Destructores | Champa + Vermoud o Sidra o Quitela o Helles o Iwan o Mosco + Beerus | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Coro de Ángeles | Vados + Marcarita o Merus o Mojito o Cognac o Korn o Kus o Awamo + Whis | 3 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Picnic de los Dioses | Beerus + Whis + Goku o Vegeta | 3 | Recuperan un tercio del ki, el ayudante recupera su reserva |
| Dioses del Universo 6 | Vados + Champa + Hit o Cabba | 3 | Recuperan un tercio del ki, el ayudante recupera su reserva |
| Plan Cero Dioses | Zamas + Goku Black + Vegeta Black o Hearts | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Patrulla Galáctica al Completo | Jaco + Merus + Goku o Vegeta o Buu | 3 | El ayudante recupera su reserva, recuperan un tercio del ki |
| Fuga de la Prisión Galáctica | Saganbo + Seven o Shimorekka o Yunba o Yuzun + Moro | 3 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Ajuste de Cuentas Cerealiano | Granolah + Vegeta o Goku + Gas o Bardock | 3 | El rival pierde una reserva, 15 % más de daño |
| Conspiración Demoníaca | Towa + Mira + Fuu o Janemba o Dabura | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Corte del Rey Demonio | Kuu + Duu + Gomah | 3 | El rival pierde la mitad del ki, 15 % más de daño |
| Guardianes Tamagami | Tamagami + Tamagami + Tamagami | 3 | El rival pierde una reserva, el ayudante recupera su reserva |
| Engendros del Rey Demonio | Tambourine + Drum + Rey Demonio Piccolo | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Superhéroes al Rescate | Gamma 1 + Gamma 2 + Piccolo o Gohan | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Ciencia de la Patrulla Roja | Androide 19 + Androide 16 o Androide 17 o Androide 18 + Dr. Gero | 3 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Fusiones Legendarias | Gotenks + Gogeta + Vegetto | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Familia Crilin | Krilin + Androide 18 + Roshi o Androide 17 o Gohan o Goku | 3 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Justicia de Ciudad Satán | Mr. Satan + Videl + Saiyaman o Gohan o Pan | 3 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Dragon Ball: los Comienzos | Roshi o Abuelo Gohan + Yamcha o Krilin o Yajirobe + Goku (Niño) | 3 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Saiyajins del Multiverso | Nappa (U.13) + Raditz (U.13) + Vegeta (U.13) o Goku (U.13) | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Familia Vegetto | Gohan o Videl o Pan + Bra + Vegetto (U.16) | 3 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Secretos de Kakumei | Dromel + Amaron + Pepino o Salaga o Doola | 3 | 15 % más de daño, el rival pierde una reserva |
| Trío Triclops | Tenshinhan + Krilin + Piccolo | 3 | El rival pierde una reserva, 15 % más de daño |
| Muro de Hierro | Androide 16 + Androide 8 o Androide 19 + Androide 13 o Androide 14 o Androide 15 o Gamma | 3 | El ayudante recupera su reserva, el rival pierde la mitad del ki |
| El Precio de la Inmortalidad | Garlic + Dabura + Malvados | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Espadas del Mañana | Tapion + Dabura + Trunks | 3 | 15 % más de daño, el ayudante recupera su reserva |
| Duelo de Titanes Verdes | Broly + Kale + Piccolo | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Ruta de la Serpiente | Goku + Yamcha + Tenshinhan o Chaoz | 3 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Entrenamiento con Kaio | Goku + Piccolo + Tenshinhan o Yamcha | 3 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Cien Veces la Gravedad | Vegeta + Trunks + Goku | 3 | 15 % más de daño, recuperan un tercio del ki |
| Habitación del Tiempo | Vegeta + Goku + Gohan | 3 | 15 % más de daño, recuperan un tercio del ki |
| Generaciones de la Sala del Tiempo | Piccolo + Gotenks + Gohan | 3 | Recuperan un tercio del ki, 25 % más de daño si uno está casi sin vida |
| Cena en Casa de los Son | Milk + Goku + Goten | 3 | Recuperan un 5 % de vida, recuperan un tercio del ki |
| Madre Coraje | Milk + Videl + Androide 18 | 3 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Madres de Guerreros | Gine + Milk + Androide 18 o Videl | 3 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Dos Madres, Un Hijo | Gine + Milk + Goku | 3 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Abuelos de Pan | Mr. Satan + Goku + Pan | 3 | Recuperan un 5 % de vida, recuperan un tercio del ki |
| Padres Orgullosos | Gohan + Videl + Pan | 3 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Tía 18 al Rescate | Androide 18 + Pan + Videl | 3 | Recuperan un 5 % de vida, el rival pierde una reserva |
| Nietos de Leyenda | Pan + Bra + Goten o Trunks | 3 | Recuperan un tercio del ki, 15 % más de daño |
| Azul contra las Sombras | Gogeta + Goku (GT) + Vegeta (GT) | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Maestros de Goku | Abuelo Gohan + Roshi + Goku (Niño) | 3 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Del Maestro al Alumno | Mutaito + Roshi + Goku | 3 | Recuperan un tercio del ki, 15 % más de daño |
| Sellado Maligno | Mutaito o Roshi + Piccolo + Goku | 3 | El rival pierde una reserva, 25 % más de daño si uno está casi sin vida |
| El Mafuba y el Demonio | Mutaito + Roshi + Rey Demonio Piccolo | 3 | El rival pierde una reserva, 15 % más de daño |
| Palacio de Kami | Popo + Kami + Goku o Piccolo | 3 | Recuperan un 5 % de vida, recuperan un tercio del ki |
| Tres en Uno | Kami + Nail + Piccolo | 3 | 15 % más de daño, recuperan un 5 % de vida |
| Torre Sagrada | Yajirobe + Popo + Goku (Niño) | 3 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Emboscada Samurái | Yajirobe + Gohan + Krilin | 3 | El rival pierde una reserva, 25 % más de daño si uno está casi sin vida |
| Rabo Cortado | Yajirobe + Krilin + Vegeta | 3 | El rival pierde una reserva, 25 % más de daño si uno está casi sin vida |
| Lluvia de Discos | Krilin + Androide 18 + Freezer | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Kienzan Triple | Krilin + Vegeta + Frost o Freezer o Goku | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Kamehameha de Tres Generaciones | Goku + Gohan + Goten | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Kamehameha Padre, Hijo y Nieta | Goten + Gohan + Pan | 3 | 15 % más de daño, recuperan un 5 % de vida |
| Kamehameha de Linaje | Bardock + Goku + Gohan o Goten | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Galick Gun en Familia | Rey Vegeta + Vegeta + Trunks o Bra | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Big Bang en Familia | Vegeta + Trunks + Goten | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Señores de la Élite | Rey Vegeta + Nappa + Vegeta | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Tres de la Nave Espacial | Saibaiman + Nappa + Vegeta | 3 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Saibaiman a la Carga | Saibaiman + Nappa + Raditz | 3 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Secuestro de Gohan | Raditz + Piccolo + Goku | 3 | El rival pierde una reserva, 15 % más de daño |
| Sacrificio de Hermanos | Raditz + Piccolo + Gohan (Niño) | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Raditz Redimido | Raditz + Gohan + Goku | 3 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| El Último Ozaru | Gran Mono Vegeta + Nappa + Raditz | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Luna Llena | Gran Mono Bardock + Gran Mono Turles o Raditz + Gran Mono Vegeta | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Escuadrón de Bardock | Toma + Fasha + Bardock | 3 | 25 % más de daño si uno está casi sin vida, el ayudante recupera su reserva |
| Últimas Palabras de Toma | Toma + Borgos + Bardock | 3 | 25 % más de daño si uno está casi sin vida, 15 % más de daño |
| Carne de Meat Planet | Dodoria + Toma + Bardock | 3 | El rival pierde una reserva, 25 % más de daño si uno está casi sin vida |
| Traición Imperial | Dodoria + Zarbon + Vegeta | 3 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Elegancia Imperial | Zarbon + Jeice + Frost o Freezer | 3 | Recuperan un tercio del ki, el rival pierde una reserva |
| Cazadores de Bolas de Namek | Cui + Dodoria + Zarbon | 3 | El rival pierde una reserva, el ayudante recupera su reserva |
| Tres Élites Imperiales | Appule o Cui + Zarbon + Vegeta | 3 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Defensores de Namek | Nail + Krilin + Gohan (Niño) | 3 | Recuperan un 5 % de vida, 15 % más de daño |
| Última Defensa de Nail | Nail + Piccolo + Freezer | 3 | Recuperan un 5 % de vida, el rival pierde una reserva |
| Furia en Namek | Krilin + Freezer + Goku | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Ginyu en Cuerpo Ajeno | Jeice + Goku + Capitán Ginyu | 3 | El rival pierde una reserva, el ayudante recupera su reserva |
| Ranas de Namek | Capitán Ginyu + Vegeta + Gohan o Krilin | 3 | El rival pierde una reserva, recuperan un tercio del ki |
| Equipo de Reserva Ginyu | Guldo + Jeice + Burter o Recoome | 3 | El rival pierde una reserva, recuperan un tercio del ki |
| Carrera de Velocidad | Burter + Dyspo + Hit o Jiren | 3 | El rival pierde una reserva, 15 % más de daño |
| Tiempo Detenido | Guldo + Hit + Malvados | 3 | El rival pierde una reserva, 15 % más de daño |
| Llegada del Joven Misterioso | Cold + Freezer + Trunks | 3 | 15 % más de daño, el ayudante recupera su reserva |
| Dinastía del Frío | Frost + Cooler + Freezer | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Tres Coronas de Hielo | Cold + Frost + Freezer | 3 | 15 % más de daño, el rival pierde una reserva |
| Legión Metal Cooler | Metal Cooler + Metal Cooler + Metal Cooler | 3 | El ayudante recupera su reserva, el rival pierde la mitad del ki |
| Escuadra Blindada | Salza + Dore + Neiz | 3 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Venganza de Cooler | Cooler + Salza + Goku | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Duelo bajo el Glaciar | Cooler + Piccolo + Goku | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Despertar del Doctor | Dr. Gero + Androide 17 + Androide 18 | 3 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Chatarra Peligrosa | Androide 8 + Androide 16 + Androide 19 | 3 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Corazón de Máquina | Androide 8 + Androide 16 + Arale | 3 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Inventos Imposibles | Arale + Androide 8 + Androide 18 | 3 | Recuperan un tercio del ki, 15 % más de daño |
| Hermanos contra el Destino | Androide 17 + Androide 18 + Piccolo | 3 | 25 % más de daño si uno está casi sin vida, el rival pierde una reserva |
| El Bio-Androide y sus Hijos | Cell Jr. + Cell Jr. + Cell | 3 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Juego Sangriento | Cell + Androide 16 + Gohan | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Últimos Segundos del Torneo | Androide 16 + Mr. Satan + Gohan | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Retransmisión en Directo | Mr. Satan + Cell + Goku o Gohan | 3 | El rival pierde una reserva, recuperan un tercio del ki |
| Ciclo Vital | Cell 1ª o Cell Imperfecto o Cell + Cell (Super) + Cell Max | 3 | Absorben un 10 % de vida, 15 % más de daño |
| Creaciones de Gero | Androide 8 + Androide 19 + Cell | 3 | El ayudante recupera su reserva, el rival pierde la mitad del ki |
| Dos Cell, Un Doctor | Dr. Gero + Cell Jr. + Cell | 3 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Androides contra Zamas | Androide 17 + Androide 18 + Trunks | 3 | 25 % más de daño si uno está casi sin vida, el rival pierde una reserva |
| Mañana sin Esperanza | Androide 17 + Androide 18 + Gohan (Futuro) | 3 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Discípulos del Futuro | Gohan (Futuro) + Trunks + Tapion | 3 | 25 % más de daño si uno está casi sin vida, 15 % más de daño |
| Viajeros del Tiempo | Trunks + Future Mai + Goku Black | 3 | Recuperan un tercio del ki, 25 % más de daño si uno está casi sin vida |
| Ataque a la Nave | Piccolo + Krilin + Gohan | 3 | 15 % más de daño, el rival pierde una reserva |
| Supremos en Peligro | Supremo Kaio-shin + Kibitoshin + Gohan o Goku | 3 | Recuperan un 5 % de vida, recuperan un tercio del ki |
| Escalera de Babidi | Pui-Pui + Yakon + Babidi | 3 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Escupitajo de Piedra | Dabura + Babidi + Buu | 3 | El rival pierde una reserva, el ayudante recupera su reserva |
| La Herencia de Majin Buu | Majin Buu + Uub + Mr. Satan | 3 | Absorben un 10 % de vida, recuperan un tercio del ki |
| Absorción Múltiple | Gotenks + Piccolo + Buu | 3 | Absorben un 10 % de vida, 15 % más de daño |
| Hambre Sin Fin | Buu + Cell + Moro | 3 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Bestia contra Majin | Gohan + Buu + Vegetto | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| La Esperanza Son los Campeones | Mr. Satan + Vegeta + Goku | 3 | Recuperan un 5 % de vida, 15 % más de daño |
| Dos Goku, Un Príncipe | Goku + Goku (GT) + Vegeta | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Hijo de la Luna y Piratas | Bojack + Trunks + Gohan | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Galáctico Sin Fronteras | Zangya + Bojack + Kogu | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Anillo del Otro Mundo | Paikuhan + Goku + Janemba | 3 | 15 % más de daño, recuperan un 5 % de vida |
| Gran Torneo del Más Allá | Abo o Abokado o Paikuhan + Goku + Cell o Freezer | 3 | Recuperan un tercio del ki, 15 % más de daño |
| Festival de Kaios | King Kai o Kaio del Norte + un Kaio + Paikuhan | 3 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Cárcel Espiritual | Janemba + Gogeta + Paikuhan | 3 | El rival pierde una reserva, 25 % más de daño si uno está casi sin vida |
| Fusión en el Infierno | Goku + Vegeta + Gogeta | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Fusión de los Pendientes | Goku + Vegeta + Vegetto | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Fusión de los Niños | Goten + Trunks + Gotenks | 3 | Recuperan un tercio del ki, el ayudante recupera su reserva |
| Fusión del Universo 6 | Caulifla + Kale + Kefla | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Fusiones Divinas | Kefla + Vegetto + Gogeta | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Danza de la Metamorphosis | Goten + Gotenks + Gogeta | 3 | Recuperan un tercio del ki, 15 % más de daño |
| Aura Legendaria | Kefla + Broly + Gogeta | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Rugido del Kashvar | Hildegarn + Minotia + Tapion | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Magia Antigua | Babidi + Hildegarn + Janemba | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Cabezas de Ciencia | Dr. Gero + Kochin + Wheelo | 3 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Laboratorio del Terror | Lychee + Dr. Gero + Wheelo | 3 | El rival pierde la mitad del ki, absorben un 10 % de vida |
| Odio Concentrado | Lychee + Baby + Hatchiyack | 3 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Guerreros Fantasma | Turles + Slug + Cooler | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Gigantes sin Piedad | Slug Gigante + Hildegarn + Gran Mono Vegeta o Gran Mono Baby | 3 | 15 % más de daño, el ayudante recupera su reserva |
| Gemelos del Árbol | Rasin + Cacao + Turles | 3 | El rival pierde una reserva, recuperan un tercio del ki |
| Invierno de Slug | Dorodabo + Angila + Piccolo | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Demonio Namekiano | Slug + Rey Demonio Piccolo + Garlic | 3 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Familia Legendaria | Paragus + Kid Broly o Broly + Gine | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Trío de la Destrucción Saiyajin | Broly + Cumber + Broly (Super) | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Cuidado con Broly | Piccolo + Trunks + Broly | 3 | 15 % más de daño, el rival pierde una reserva |
| Mano a Mano en Nueva Vegeta | Vegeta + Paragus + Broly | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Hielo de Vampa | Paragus + Freezer + Broly (Super) | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Un Hogar en Vampa | Cheelai + Goku + Broly (Super) | 3 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Batalla del Polo | Goku + Vegeta + Broly (Super) | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Padres de Dos Mundos | Bardock + Rey Vegeta + Paragus | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Carrera de la Fortaleza | Pan + Piccolo + Gamma 2 | 3 | El ayudante recupera su reserva, el rival pierde una reserva |
| Sacrificio de Gamma 2 | Gamma 1 + Gamma 2 + Cell Max | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Alumna de Piccolo | Pan + Gohan + Piccolo | 3 | Recuperan un tercio del ki, 25 % más de daño si uno está casi sin vida |
| Magenta y sus Héroes | Magenta + Gamma 1 + Gamma 2 | 3 | El ayudante recupera su reserva, 15 % más de daño |
| Los Errores de la Red Ribbon | Magenta + Androide 8 + Cell Max | 3 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Soldados de la Torre | General Blue + Tao Pai Pai + General Blue o Androide 8 | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Mercenarios | Tao Pai Pai + General Blue + Cell o Dr. Gero | 3 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Grulla contra Tortuga | Tao Pai Pai + Roshi + Tenshinhan | 3 | 15 % más de daño, el rival pierde una reserva |
| Piloto contra Niños | Pilaf + Pilaf + Goku (Niño) | 3 | Recuperan un tercio del ki, el rival pierde una reserva |
| Torneo de los Inicios | Nam + Roshi + Yamcha o Krilin | 3 | Recuperan un tercio del ki, 15 % más de daño |
| Retadores del 22.º Torneo | Tenshinhan + Chaoz + Krilin o Yamcha | 3 | Recuperan un tercio del ki, el rival pierde una reserva |
| Semillas del Demonio | Drum + Tambourine + Piccolo | 3 | El rival pierde la mitad del ki, absorben un 10 % de vida |
| Majins de Arinsu | Kuu + Duu + Buu | 3 | El rival pierde la mitad del ki, absorben un 10 % de vida |
| Los Tres Mundos Demoníacos | Glorio + Tamagami + Goku (Daima) | 3 | Recuperan un tercio del ki, 15 % más de daño |
| Golpe a Gomah | Goku (Daima) + Piccolo + Gomah | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Batalla del Tercer Ojo | Vegeta (Daima) + Goku (Daima) + Gomah | 3 | El rival pierde la mitad del ki, 15 % más de daño |
| Bolas del Reino Demoníaco | Tamagami + Glorio + Vegeta (Daima) | 3 | El ayudante recupera su reserva, el rival pierde una reserva |
| Caos Temporal | Mira + Fuu + Goku Black o Zamas | 3 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Experimento de Fuu | Fuu + Cumber + Hearts | 3 | El rival pierde una reserva, 15 % más de daño |
| Prisión del Planeta Prison | Cumber + Goku + Vegeta | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Guerreros del Núcleo | Hearts + Cumber + Zamas | 3 | El rival pierde la mitad del ki, 15 % más de daño |
| Devorar la Galaxia | Moro + Seven + Buu | 3 | Absorben un 10 % de vida, el rival pierde una reserva |
| Magia contra Instinto | Moro + Vegeta + Goku | 3 | El rival pierde una reserva, recuperan un tercio del ki |
| Fisión del Espíritu | Vegeta + Merus + Moro | 3 | El rival pierde una reserva, recuperan un 5 % de vida |
| Maestros del Instinto | Whis + Merus + Goku | 3 | Recuperan un tercio del ki, 15 % más de daño |
| Banda de Moro | Shimorekka + Yunba + Moro | 3 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Gemelos de Moro | Miza o Iwaza o Kikaza + Yuzun o Zauyogi + Saganbo | 3 | Absorben un 10 % de vida, el rival pierde una reserva |
| Padre contra Gas | Bardock + Gas + Goku | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| El Más Fuerte del Universo | Granolah + Gas + Freezer | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Sangre Azul y Ojo Rojo | Granolah + Vegeta + Beerus | 3 | El rival pierde una reserva, 15 % más de daño |
| Retador de Bills | Goku + Vegeta + Beerus | 3 | 15 % más de daño, recuperan un tercio del ki |
| Siesta Interrumpida | Mr. Satan + Beerus + Whis | 3 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Banquete Estelar | Champa + Beerus + Whis o Vados | 3 | Recuperan un tercio del ki, el ayudante recupera su reserva |
| Juicio Divino | Beerus + Zamas + Gowasu | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Traición en el Templo | Gowasu + Zamas + Goku Black | 3 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Supremos del Cielo | Gowasu + Supremo Kaio-shin + Kibitoshin | 3 | Recuperan un 5 % de vida, recuperan un tercio del ki |
| Torneo de Zeno | Daishinkan + Guardaespaldas + Zeno o Whis | 3 | 15 % más de daño, recuperan un tercio del ki |
| La Cima del Poder | Black Freezer + Goku Instinto + Vegeta Ego | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Bestia Despierta | Piccolo + Gohan Bestia + Pan o Goku | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Trío Dorado | Golden Freezer + Goku + Vegeta | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Estrategia de Gohan | Gohan + Piccolo + Androide 17 o Androide 18 | 3 | El rival pierde una reserva, recuperan un 5 % de vida |
| Última Plataforma | Androide 17 + Goku + Jiren | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Poder contra Confianza | Jiren + Vegeta + Goku | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Tropas de Asalto del Orgullo | Kahseral + Zoire o Cocotte + Dyspo | 3 | 15 % más de daño, el ayudante recupera su reserva |
| Barrera del Orgullo | Cocotte + Kettle o Kunshi + Toppo | 3 | Recuperan un 5 % de vida, el rival pierde una reserva |
| Canción de Amor | Ribrianne o Brianne + Kakunsa + Vikal o Harmira | 3 | Recuperan un 5 % de vida, recuperan un tercio del ki |
| Francotiradores de Amor | Prum + Harmira + Ribrianne o Brianne | 3 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Gas Venenoso | Lavender + Haze + Basil | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Ladrones del Universo 9 | Hop + Comfey + Chappil o Oregano | 3 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Mechas del Universo 3 | Biarra + Nigrissi o Narirama + Koitsukai | 3 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Fusión Mecánica | Koitsukai + Panchia o Bollarator + Anilaza | 3 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Invisibles e Insectos | Gamisaras + Damom + Ganos o Quitela | 3 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Ilusiones del Universo 4 | Shantza + Caway + Dercori o Monna | 3 | El rival pierde una reserva, el ayudante recupera su reserva |
| Técnica del Universo 10 | Murichim + Obuni + Rubalt o Murisam o Methiop | 3 | 25 % más de daño si uno está casi sin vida, 15 % más de daño |
| Batalla de Obuni | Obuni + Gohan + Piccolo | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Muros y Metales | Botamo + Magetta + Frost | 3 | El ayudante recupera su reserva, el rival pierde la mitad del ki |
| Sicario y Campeones | Hit + Goku + Jiren | 3 | 15 % más de daño, el rival pierde una reserva |
| Alumna Rebelde | Cabba + Vegeta + Caulifla | 3 | Recuperan un tercio del ki, 15 % más de daño |
| Chispa Saiyajin | Caulifla + Goku + Kefla o Kale | 3 | 15 % más de daño, recuperan un tercio del ki |
| Chicas de Dos Universos | Caulifla + Kale + Androide 18 o Videl | 3 | Recuperan un tercio del ki, 15 % más de daño |
| Sombras de la Tierra | Rage + Haze + Naturon | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Fuego, Hielo y Mar | Oceanus + Neo + Eis | 3 | 15 % más de daño, el rival pierde una reserva |
| Dragón de Siete Estrellas | Naturon + Pan + Goku (GT) | 3 | El rival pierde una reserva, 25 % más de daño si uno está casi sin vida |
| Honor de Cuatro Estrellas | Neo + Goku (GT) + Eis o Omega o Syn | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Última Batalla de GT | Vegeta (GT) + Goku (GT) + Omega o Syn | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Cuerpo Robado | Baby + Vegeta (GT) + Goku (GT) | 3 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Uub Supera a Buu | Majin Buu + Majuub + Goku (GT) | 3 | Recuperan un tercio del ki, 15 % más de daño |
| Gemelos Infernales | Androide 17 + Super 17 + Dr. Gero | 3 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Infierno de GT | Super 17 + Cell + Freezer | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Mutantes de M-2 | Luud + Rilld + Baby o Sigma | 3 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Muñecas de Luud | Luud + Pan + Trunks | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Kefla y la Revolución | Kefla (Kakumei) + Broly (Kakumei) + Goku (Kakumei) | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Destructor de la Revolución | Amaron + Dromel + Bills (Kakumei) | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Traidores de Kebia | Salaga + Doola + Dromel | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| El Rey y sus Guerreros | Rey Sadala + Cabba + Caulifla | 3 | 15 % más de daño, recuperan un tercio del ki |
| Magia de Otra Esperanza | Janemba (New Hope) + Cell (New Hope) + Dabura (New Hope) | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Androides y Esperanza | Krilin (New Hope) + Androide (New Hope) + Tenshinhan (New Hope) | 3 | El ayudante recupera su reserva, el rival pierde la mitad del ki |
| Kaioken de la Tierra | Krilin (New Hope) + Chaoz (New Hope) + Goten (New Hope) | 3 | 15 % más de daño, recuperan un tercio del ki |
| Tres Humanos, Mil Batallas | Krilin + Yamcha + Chaoz | 3 | 25 % más de daño si uno está casi sin vida, recuperan un tercio del ki |
| Viejos y Sabios | Roshi + Abuelo Gohan + Kami | 3 | Recuperan un 5 % de vida, recuperan un tercio del ki |
| Sangre de Dos Gohan | Abuelo Gohan + Gohan + Goku | 3 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Padre y Maestro | Piccolo + Goku + Gohan | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Príncipe, Ladrón y Triclops | Vegeta + Yamcha + Tenshinhan | 3 | Recuperan un tercio del ki, 25 % más de daño si uno está casi sin vida |
| Cabezas Rapadas | Krilin + Tenshinhan + Nappa o Jiren | 3 | Recuperan un tercio del ki, el ayudante recupera su reserva |
| Cascarrabias | Vegeta + Piccolo + Beerus | 3 | 15 % más de daño, el rival pierde una reserva |
| Espadas Cruzadas | Trunks + Tapion + Yajirobe o Dabura | 3 | 15 % más de daño, el rival pierde una reserva |
| Magos Oscuros | Babidi + Towa + Moro | 3 | El rival pierde una reserva, absorben un 10 % de vida |
| Inmortales | Garlic + Zamas + Cell o Moro | 3 | Recuperan un 5 % de vida, el rival pierde la mitad del ki |
| Ladrones de Energía | Androide 19 + Dr. Gero + Yakon o Moro | 3 | Absorben un 10 % de vida, recuperan un tercio del ki |
| Gigantes de Hierro | Rilld + Magetta + Androide 16 o Metal Cooler | 3 | El ayudante recupera su reserva, el rival pierde la mitad del ki |
| Rugosos y Bravos | Nappa + Dodoria + Recoome | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Reyes sin Trono | Rey Vegeta + Cold + Slug o Rey Sadala | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Cazadores de Recompensas | Granolah + Hit + Tao Pai Pai | 3 | El rival pierde una reserva, 15 % más de daño |
| Guerreras Implacables | Androide 18 + Zangya + Towa o Fasha | 3 | 15 % más de daño, el rival pierde una reserva |
| Chicas de la Tierra | Videl + Androide 18 + Pan o Bra o Arale | 3 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Saiyajins de Pura Cepa | Caulifla + Fasha + Gine o Kale | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Maldad Azul | Zarbon + Burter + General Blue o Zangya | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Rivales Honorables | Hit + Paikuhan + Jiren o Obuni | 3 | 15 % más de daño, recuperan un tercio del ki |
| Aliados por Necesidad | Vegeta + Piccolo + Androide 17 o Androide 18 | 3 | 25 % más de daño si uno está casi sin vida, 15 % más de daño |
| Enemigos Redimidos | Piccolo + Vegeta + Buu o Androide 18 o Tenshinhan | 3 | 25 % más de daño si uno está casi sin vida, recuperan un 5 % de vida |
| Traidores al Imperio | Vegeta + Capitán Ginyu + Tagoma | 3 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Ambición Desmedida | Freezer + Goku Black + Cell | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Señores del Mal | Rey Demonio Piccolo + Freezer + Buu | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Terror de Tres Épocas | Vegeta + Cell + Freezer | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Trío de Saiyajins Oscuros | Turles + Cumber + Goku Black | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Rosa, Azul y Dorado | Goku Black + Goku + Vegeta | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Mandato Divino del Universo 1 | (U.1) + Awamo + Iwan | 3 | 15 % más de daño, recuperan un tercio del ki |
| Mandato Divino del Universo 2 | (U.2) + Sour + Helles | 3 | 15 % más de daño, recuperan un tercio del ki |
| Mandato Divino del Universo 3 | (U.3) + Camparri + Mosco | 3 | 15 % más de daño, recuperan un tercio del ki |
| Mandato Divino del Universo 4 | (U.4) + Cognac + Quitela | 3 | 15 % más de daño, recuperan un tercio del ki |
| Mandato Divino del Universo 5 | (U.5) + Cucatail + Arak | 3 | 15 % más de daño, recuperan un tercio del ki |
| Mandato Divino del Universo 6 | (U.6) + Vados + Champa | 3 | 15 % más de daño, recuperan un tercio del ki |
| Mandato Divino del Universo 7 | Goku o Vegeta o Gohan + Whis + Beerus | 3 | 15 % más de daño, recuperan un tercio del ki |
| Mandato Divino del Universo 8 | (U.8) + Korn + Liquir | 3 | 15 % más de daño, recuperan un tercio del ki |
| Mandato Divino del Universo 9 | (U.9) + Mojito + Sidra | 3 | 15 % más de daño, recuperan un tercio del ki |
| Mandato Divino del Universo 10 | (U.10) + Kus + Rumsshi | 3 | 15 % más de daño, recuperan un tercio del ki |
| Mandato Divino del Universo 11 | (U.11) + Marcarita + Vermoud | 3 | 15 % más de daño, recuperan un tercio del ki |
| Mandato Divino del Universo 12 | (U.12) + Martinu + Giin | 3 | 15 % más de daño, recuperan un tercio del ki |

### Grupos (si falta alguien, sale igual con un solo efecto)

| Ataque | Quiénes | Mínimo | Efecto |
|---|---|---|---|
| Ejército de la Revolución | Krilin (Kakumei) o Yamcha (Kakumei) o Tenshinhan (Kakumei) + Goten (Kakumei) o Trunks (Kakumei) o Gotenks (Kakumei) + Piccolo (Kakumei) o Gohan (Kakumei) + Vegeta (Kakumei) o Cabba (Kakumei) + Goku (Kakumei) o Broly (Kakumei) | 3 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| La Resistencia de New Hope | Krilin (New Hope) o Tenshinhan (New Hope) + Yamcha (New Hope) o Chaoz (New Hope) + Piccolo (New Hope) o Vegeta (New Hope) + Trunks (New Hope) o Goten (New Hope) + Gohan (New Hope) o Goku (New Hope) | 3 | 25 % más de daño si uno está casi sin vida, recuperan un 5 % de vida |
| ¡Formación Especial Ginyu! | Guldo + Burter + Jeice + Recoome + Capitán Ginyu | 3 | El rival pierde una reserva, recuperan un tercio del ki |
| Asalto de Clase Baja | Tottepo o Borgos + Pumbukin + Fasha + Toma o Tora + Bardock | 3 | 15 % más de daño, el ayudante recupera su reserva |
| Emboscada de la Banda de Hera | Bujin + Bido + Zangya + Kogu + Bojack | 3 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Cacería del Escuadrón Acorazado | Neiz + Dore + Salza + Cooler | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Cataclismo de las Siete Estrellas | Haze o Eis o Oceanus + Haze o Eis o Oceanus o Naturon + Neo o Nuova o Rage o Naturon + Neo o Nuova o Rage o Naturon + Omega o Syn | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Voluntad del Universo 7 | Cinco del Universo 7 (Goku, Vegeta, Gohan, Piccolo, Krilin, Tenshinhan, Freezer, 17, 18, Roshi), con Freezer, 17, 18 o Roshi | 4 | 25 % más de daño si uno está casi sin vida, recuperan un tercio del ki |
| Ofensiva de los Guerreros Z | Cinco guerreros Z (Krilin, Tenshinhan, Yamcha, Chaoz, Piccolo, Goku, Gohan, Vegeta), con dos terrícolas o Piccolo al menos | 4 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Exterminio Imperial | Freezer + hasta cuatro entre Zarbon, Dodoria, Tagoma, Shisame y sus soldados | 3 | El ayudante recupera su reserva, el rival pierde la mitad del ki |
| Ejército Majin | Pui-Pui + Yakon + Dabura + Vegeta Majin + Buu o Babidi | 3 | El rival pierde la mitad del ki, absorben un 10 % de vida |
| Imperio de los Demonios del Frío | Cold + Frost + Metal Cooler o Salza + Cooler + Freezer | 3 | 15 % más de daño, el rival pierde una reserva |
| Batallón Androide | Androide 19 o Androide 8 o Dr. Gero + Androide 16 o Androide 13 o Androide 14 + Androide 17 o Androide 15 + Androide 18 + Cell o Super 17 o Gamma | 4 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Familia Son y Cápsula | Pan o Bra o Videl + Goten + Trunks + Vegeta o Gohan + Goku | 4 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Saiyajins Unidos | Raditz o Turles o Nappa + Bardock o Rey Vegeta + Gohan o Goten o Trunks o Cabba o Caulifla o Kale + Vegeta + Goku o Broly | 4 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Liga de los Villanos | Bojack o Janemba o Broly o Turles o Slug + Buu o Dabura + Baby o Omega o Zamas + Cell + Freezer o Cooler | 4 | 15 % más de daño, el rival pierde la mitad del ki |
| Universo 6 al Ataque | Botamo o Magetta o Frost + Saonel o Pirina + Cabba + Caulifla o Kale o Kefla + Hit | 3 | 15 % más de daño, recuperan un tercio del ki |
| Tropas del Orgullo | Cocotte o Zoire o Kunshi o Kettle + Kahseral o Tupper o Vewon + Dyspo + Toppo + Jiren | 4 | 15 % más de daño, el rival pierde una reserva |
| Brigada del Amor | Zarbuto o Rabanra o Zirloin o Jimizu + Vikal o Harmira o Prum + Kakunsa + Rozie + Ribrianne o Brianne | 3 | Recuperan un 5 % de vida, recuperan un tercio del ki |
| Asesinos del Universo 9 | Hop o Hyssop o Oregano o Chappil o Comfey + Sorrel o Hoh o Roselle + Basil + Lavender + Bergamo | 4 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Ingenieros del Universo 3 | Narirama o Nigrissi o Biarra + Katopesla o Bollarator + Maji-Kayo o Panca + Koitsukai o Paparoni + Anilaza o Mosco | 3 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Guerreros Invisibles del Universo 4 | Gamisaras + Damom + Shantza o Nink o Majora + Caway o Monna o Dercori + Ganos o Quitela | 3 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Honor del Universo 10 | Lilibeu o Napapa o Jilcol + Murisam o Rubalt o Zircor + Murichim o Methiop o Dium + Obuni + Rumsshi o Kus | 3 | 25 % más de daño si uno está casi sin vida, 15 % más de daño |
| Mesa de los Destructores | Iwan o Helles o Mosco o Arak + Quitela o Liquir o Giin + Sidra o Rumsshi + Champa o Vermoud + Beerus | 4 | 15 % más de daño, el rival pierde la mitad del ki |
| Corte de los Ángeles | Awamo o Sour o Camparri + Cognac o Cucatail o Korn o Martinu + Mojito o Kus o Merus + Vados o Marcarita + Whis o Daishinkan | 4 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Consejo de los Kaio-shin | un Kaio + Kaio-shin del Norte o Kaio-shin del Sur o Kaio del Norte + Kaio-shin del Este o Kaio-shin del Oeste + Supremo Kaio-shin o Kibitoshin o Gowasu + Gran Kaio-shin o Grand Kaioshin | 3 | Recuperan un 5 % de vida, recuperan un tercio del ki |
| Fusiones Imposibles | Gokhan o Vegehan o Truhan o Gokoro + Gohanks o Gotenks + Gogetto o Majuubl + Kefla o Gogeta + Vegetto | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Aullido de los Grandes Monos | Gran Mono Raditz o Gran Mono Nappa o Raditz (Gran Mono) + Gran Mono Bardock o Gran Mono Fasha o Toma (Gran Mono) + Gran Mono Turles o Shorty (Gran Mono) o Scarface (Gran Mono) + Gran Mono Rey o Gran Mono Vegeta + Gran Mono Baby o Ozaru | 3 | 15 % más de daño, el rival pierde la mitad del ki |
| Ejército de Slug | Slug + Angila + Dorodabo + un esbirro de Slug + Slug Gigante | 3 | El rival pierde la mitad del ki, absorben un 10 % de vida |
| Tropa del Árbol Sagrado | Turles + Amond + Daiz + Cacao o Rasin + Rasin o Lakasei | 3 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Corte del Reino Demoníaco | Tamagami + Kuu + Duu + Dabura o Towa o Mira + Gomah | 4 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Patrulla del Tiempo Oscura | Towa + Mira + Fuu + Black o Zamas + Hearts o Cumber | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Evasión Galáctica | Shimorekka o Yunba + Yuzun o Zauyogi + Miza o Iwaza o Kikaza + Saganbo o Seven + Moro | 4 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Clásicos del Torneo | Roshi o Nam o Chaoz + Yamcha + Krilin + Tenshinhan + Goku (Niño) o Piccolo | 4 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Guerreros GT | Pan + Goten (GT) o Gohan (GT) + Trunks (GT) o Uub + Vegeta (GT) + Goku (GT) | 4 | 25 % más de daño si uno está casi sin vida, recuperan un 5 % de vida |
| Ejército Saibaiman | Saibaiman + Raditz + Nappa + Saibaiman + Vegeta | 3 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Escuadrón de las Guerreras | Videl o Milk + Pan o Bra o Arale + Gine o Fasha o Zangya o Towa + Caulifla o Kale o Cheelai + Androide 18 o Kefla | 4 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Alianza Namekiana | Kami + Nail + Saonel + Pirina + Piccolo | 3 | Recuperan un 5 % de vida, 15 % más de daño |
| Aliados Inesperados | Mr. Satan o Yajirobe o Jaco + Androide 17 o Androide 18 o Androide 16 + Buu o Hit o Jiren o Toppo + Freezer + Goku o Vegeta | 4 | 25 % más de daño si uno está casi sin vida, 15 % más de daño |
| La Batalla de los Dioses | Krilin o Piccolo o Androide 18 + Gohan o Gotenks + Vegeta + Goku + Beerus o Whis | 4 | 15 % más de daño, recuperan un tercio del ki |
| Clan Saiyajin de Bardock | Gine + Raditz + Goten o Gohan + Goku + Bardock | 4 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gran Familia Son | Milk o Videl + Pan + Goten + Gohan + Goku | 4 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Familia Briefs Ampliada | Bra + Tarble + Trunks + Rey Vegeta + Vegeta | 4 | Recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Supervivientes de Namek | Krilin + Gohan + Nail o Piccolo + Vegeta + Goku | 4 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Ejército en Namek | Cui o Appule + Dodoria + Zarbon + Capitán Ginyu + Freezer | 4 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Asalto a Namek | Recoome + Burter + Jeice + Capitán Ginyu + Freezer | 4 | El rival pierde una reserva, el rival pierde la mitad del ki |
| Contra los Androides | Tenshinhan o Yamcha + Krilin + Piccolo + Trunks + Vegeta o Goku | 4 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Juegos de Cell | Krilin + Androide 16 + Trunks + Goku o Vegeta + Gohan | 4 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Camada de Cell | Cell Jr. + Cell Jr. + Cell Jr. + Cell Jr. + Cell | 3 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Dr. Gero y Compañía | Androide 19 + Androide 16 + Androide 17 + Androide 18 + Dr. Gero | 4 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Todos los Cuerpos de Cell | Androide 17 + Androide 18 + Cell Jr. + Dr. Gero + Cell | 4 | Absorben un 10 % de vida, 15 % más de daño |
| Invasión Majin Completa | Pui-Pui + Yakon + Babidi + Dabura + Buu | 4 | El rival pierde la mitad del ki, absorben un 10 % de vida |
| Todos contra Buu | Mr. Satan + Piccolo + Gotenks + Gohan + Goku o Vegeta o Vegetto | 4 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Mil Caras de Majin | Majin Buu + Super Buu + Buu Pura + Buu Gotenks o Buu Gohan + Kid Buu | 3 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Saga del Otro Mundo | King Kai o Kaio del Norte o un Kaio + Paikuhan + Abo o Gine + Cell o Freezer + Goku | 4 | Recuperan un tercio del ki, 15 % más de daño |
| Aquelarre de Brujos | Babidi + Towa + Garlic + Janemba + Moro | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Dinastía de la Ciencia | Kochin + Lychee + Rotta o Magenta + Dr. Gero + Wheelo | 3 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Señores del Cine | Slug + Turles + Cooler + Bojack + Janemba o Broly | 4 | 15 % más de daño, el rival pierde la mitad del ki |
| Escuadrón Cooler Completo | Neiz + Dore + Salza + Metal Cooler + Cooler | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Huérfanos de Vegeta | Tarble + Nappa + Raditz + Broly + Vegeta | 4 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Ejército Saiyajin | Toma + Fasha + Paragus + Nappa + Rey Vegeta o Bardock | 4 | 15 % más de daño, el rival pierde la mitad del ki |
| Vampa en Llamas | Cheelai + Paragus + Freezer + Gogeta o Goku + Broly (Super) | 4 | 15 % más de daño, el rival pierde la mitad del ki |
| Batalla contra Broly | Piccolo + Trunks + Gohan + Vegeta + Goku | 4 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Superhéroes Red Ribbon | Magenta + Gamma 1 + Gamma 2 + Pan + Piccolo o Gohan | 4 | El ayudante recupera su reserva, 15 % más de daño |
| Contra Cell Max | Krilin o Androide 18 + Gotenks + Gamma 2 + Piccolo + Gohan | 4 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Patrulla Roja Clásica | Dr. Gero + Androide 19 + Androide 8 + General Blue + Tao Pai Pai | 3 | El rival pierde la mitad del ki, el ayudante recupera su reserva |
| Recuerdos de la Infancia | Arale + Krilin + Yamcha + Roshi + Goku (Niño) | 4 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Hijos del Rey Demonio | Tambourine + Drum + Piccolo + Garlic + Rey Demonio Piccolo | 3 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Gran Aventura | Pan + Trunks (GT) + Uub o Majuub + Vegeta (GT) + Goku (GT) | 4 | Recuperan un tercio del ki, recuperan un 5 % de vida |
| Imperio de Baby | Sigma o Luud + Rilld + Lychee o Hatchiyack + Super 17 + Baby | 3 | El rival pierde la mitad del ki, absorben un 10 % de vida |
| Infierno de la Tierra GT | Androide 19 o Dr. Gero + Cell + Freezer + Androide 17 + Super 17 | 4 | 15 % más de daño, el rival pierde la mitad del ki |
| Torneo del Poder: Universo 7 | Roshi + Krilin o Tenshinhan + Androide 17 o Androide 18 + Freezer + Goku o Gohan o Vegeta | 5 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Finalistas del Torneo | Androide 17 + Freezer + Toppo + Goku o Vegeta + Jiren | 4 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Campeones de los Universos | Obuni + Ribrianne o Brianne o Bergamo + Hit o Kefla + Goku + Jiren | 4 | 15 % más de daño, recuperan un tercio del ki |
| Aullido del Universo 9 | Hop + Chappil o Comfey o Oregano + Basil + Lavender + Bergamo | 4 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Escuadrón del Amor | Prum o Harmira o Jimizu + Rozie + Kakunsa + Vikal + Ribrianne o Brianne | 4 | Recuperan un 5 % de vida, recuperan un tercio del ki |
| Jóvenes de Sadala | Cabba + Caulifla + Kale + Rey Sadala + Kefla | 4 | 15 % más de daño, recuperan un tercio del ki |
| Reyes de los Universos | Champa + Vados + Beerus + Whis + Daishinkan o Zeno | 4 | Recuperan un tercio del ki, 15 % más de daño |
| Corte de Zeno | Guardaespaldas + Daishinkan + Angeles + Destructores + Zeno | 3 | 15 % más de daño, recuperan un tercio del ki |
| Patrulla contra Moro | Jaco + Merus + Majin Buu + Vegeta + Goku | 4 | El ayudante recupera su reserva, recuperan un tercio del ki |
| Fugitivos de Moro | Presos + Presos + Presos + Seven o Saganbo + Moro | 4 | Absorben un 10 % de vida, el rival pierde la mitad del ki |
| Saga de Granolah | Gas + Granolah + Bardock + Vegeta + Goku | 4 | El rival pierde una reserva, 15 % más de daño |
| Batalla de Dioses Oscuros | Zamas + Vegeta Black + Goku Black + Hearts + Cumber | 4 | 15 % más de daño, el rival pierde la mitad del ki |
| Futuro en Llamas | Future Mai + Gohan (Futuro) + Trunks + Vegeta + Goku o Vegetto | 4 | 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Expedición Daima | Supremo Kaio-shin o Piccolo + Glorio + Tamagami + Vegeta (Daima) + Goku (Daima) | 4 | Recuperan un tercio del ki, 15 % más de daño |
| Torneo de Tamagamis | Tamagami + Tamagami + Tamagami + Glorio + Goku (Daima) | 3 | El rival pierde una reserva, el ayudante recupera su reserva |
| Ejército Demoníaco | Reinodemonio + Reinodemonio + Reinodemonio + Reinodemonio + Gomah o Dabura o Garlic | 4 | El rival pierde la mitad del ki, el rival pierde una reserva |
| Salto a la Revolución | Cabba (Kakumei) + Caulifla (Kakumei) + Kale (Kakumei) + Broly (Kakumei) + Kefla (Kakumei) o Goku (Kakumei) | 4 | 15 % más de daño, recuperan un tercio del ki |
| Enemigos de la Revolución | Salaga + Doola + Dromel + Amaron + Bills (Kakumei) o Freezer (Kakumei) | 4 | 15 % más de daño, el rival pierde la mitad del ki |
| Escuela de Artes Marciales | Tortuga + Tortuga + Grulla + Grulla + Goku | 4 | Recuperan un tercio del ki, recuperan un 5 % de vida |

**Remate en cadena:** si un compañero lanza al rival por los aires, tienes un segundo para seguir con tu Blast 2 (R3). Una vez por lanzamiento.

## Todas las parejas

| Pareja | Ataque | Efecto propio |
|---|---|---|
| Gohan Futuro y Trunks | Maestro y aprendiz del futuro | Los dos atacan, 15 % más de daño |
| Future Mai y Trunks | Última esperanza del futuro | Los dos atacan, recuperan un tercio del ki |
| Tapion y Trunks | La espada del héroe | Los dos atacan, 15 % más de daño |
| Tapion y Minotia | Hermanos de la ocarina | Los dos atacan, recuperan un 5 % de vida, el rival pierde la mitad del ki |
| Goku Black y Zamas | Plan Cero Humanos | Los dos atacan, el rival pierde la mitad del ki, 15 % más de daño |
| Goku Black y Vegeta Black | Reflejos oscuros | Los dos atacan, el rival pierde la mitad del ki |
| Black Freezer y Freezer | Todo el poder del emperador | Los dos atacan, 15 % más de daño |
| Gowasu y Zamas | Maestro y discípulo caído | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Rey Vegeta y Vegeta | Sangre real saiyan | Los dos atacan, 15 % más de daño |
| Rey Vegeta y Tarble | Sangre real saiyan | Los dos atacan, recuperan un tercio del ki |
| Rey Vegeta y Bardock | Rebelión saiyan | Los dos atacan, 15 % más de daño |
| Rey Vegeta y Paragus | Vieja deuda | Los dos atacan, el rival pierde la mitad del ki |
| Rey Sadala y Vegeta | La primera corona | Los dos atacan, 15 % más de daño |
| Cualquier Baby y Vegeta | Cuerpo robado | Los dos atacan, el rival pierde la mitad del ki, 15 % más de daño |
| Super Buu y Gotenks | Puerta a otra dimensión | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Buu Gotenks y Gohan | La trampa de Buu | Los dos atacan, 15 % más de daño, absorben un 10 % de vida |
| Buu Gotenks y Piccolo | La trampa de Buu | Los dos atacan, 15 % más de daño, absorben un 10 % de vida |
| Buu Gotenks y Goku | Fantasmas robados | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Buu Gohan y Goku | Pendientes en el último segundo | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Buu Gohan y Vegeta | Orgullo a regañadientes | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Buu Gohan y Vegetto | Partido de fútbol espacial | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Buu Gohan y Satan | El último amigo | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Buu Absorbed y Goku | El héroe robado | Los dos atacan, absorben un 10 % de vida, 15 % más de daño |
| Buu Absorbed y Vegeta | El príncipe robado | Los dos atacan, absorben un 10 % de vida, 15 % más de daño |
| Buu Absorbed y Gohan | Rescate dentro de Buu | Los dos atacan, recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Buu Absorbed y Satan | Reconoce a tu amigo | Los dos atacan, recuperan un 5 % de vida, el rival pierde una reserva |
| Buu Absorbe y Goku | Los saiyans devorados | Los dos atacan, absorben un 10 % de vida, 15 % más de daño |
| Buu Absorbe y Vegeta | Los saiyans devorados | Los dos atacan, absorben un 10 % de vida, 15 % más de daño |
| Buu Gotenks y Trunks | Fantasmas robados | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Buu Gotenks y Goten | Fantasmas robados | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Gohan Af y Xicor | Hermanastros | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Vegetto Black y Goku | El parásito divino | Los dos atacan, absorben un 10 % de vida, el rival pierde la mitad del ki |
| Vegetto Black y Vegeta | El parásito divino | Los dos atacan, absorben un 10 % de vida, el rival pierde la mitad del ki |
| Vegetto Black y Zamas | Dioses corrompidos | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vegetto Black y Vegetto | El reflejo parásito | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vegetto Black y Goku Black | Dioses corrompidos | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Seven y Moro | Copia perfecta | Los dos atacan, absorben un 10 % de vida, recuperan un tercio del ki |
| Seven y Piccolo | Copia de Namek | Los dos atacan, absorben un 10 % de vida, recuperan un tercio del ki |
| Seven y Gohan | Tres habilidades robadas | Los dos atacan, absorben un 10 % de vida, el rival pierde una reserva |
| Seven y C-17 | Tres habilidades robadas | Los dos atacan, absorben un 10 % de vida, el rival pierde una reserva |
| Seven y Goku | Tres habilidades robadas | Los dos atacan, absorben un 10 % de vida, el rival pierde una reserva |
| Androides y Goku | Dos cuerpos, una mente | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Androides y Cell | Absorción doble | Los dos atacan, absorben un 10 % de vida, 15 % más de daño |
| Androides y Trunks | El terror del futuro | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Androides y Krilin | Dos cuerpos, una mente | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Androides y Vegeta | Orgullo contra los androides | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku Y Shin y Vegeta | El dios y el príncipe | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Goku Y Shin y Buu | El dios que ayuda | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Goku Y Shin y Gohan | El dios que ayuda | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Goku Y Shin y Bills | Consejo celestial | Los dos atacan, recuperan un tercio del ki, 15 % más de daño |
| Super Great Saiyaman y Goten | Justicia en familia | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Super Great Saiyaman y Pan | Justicia en familia | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Super Great Saiyaman y Krilin | Policía y superhéroe | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Oceanus y Goku | La dragona del mar | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Oceanus y Pan | La dragona del mar | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Haze y Pan | Aguas envenenadas | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Haze y Goku | Aguas envenenadas | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Rage y Goku | Corriente eléctrica | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Rage y Pan | Corriente eléctrica | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Naturon y Pan | Atrapada en el dragón | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Naturon y Goku | Atrapada en el dragón | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Eis y Goku | Hielo de tres estrellas | Los dos atacan, el rival pierde una reserva |
| Neo Shenron y Goku | Fuego con honor | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Neo Shenron y Eis | Hermanos de hielo y fuego | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Omega y Goku | El final de las bolas | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Omega y Vegeta | El final de las bolas | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Goku Blue y Vegeta Blue | Destello Blue definitivo | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Vegetto Blue y Gogeta Blue | Las dos caras del Blue | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vegetto Saiyajin 4 y Gogeta Saiyajin 4 | Fusión de cuarto nivel | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku Saiyajin 4 y Vegeta Saiyajin 4 | Big Bang Kamehameha por cien | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Goku Instinto y Vegeta Ego | Instinto y Ego | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku Instinto y Vegeta Instinto | Doble instinto | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku Instinto y Jiren | Más allá del límite | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Goku Instinto y Freezer | Último asalto por el Universo 7 | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Goku Instinto y Moro | El planeta que respira | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Goku Dios y Bills | El Dios que buscaba Beerus | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Goku Dios y Broly | Fuego divino | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku Blue y Golden Freezer | Oro y azul | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku Blue y Hit | Salto temporal roto | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Goku Blue y Zamas | Kamehameha contra la inmortalidad | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vegeta Blue y Toppo | Explosión final del orgullo | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Vegeta Blue y Jiren | Orgullo contra fuerza | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Golden Freezer y Cooler | Oro del clan Frío | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Golden Freezer y Cell Golden | La edad de oro del mal | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku Kaioken y Vegeta | Kaioken contra Galick Ho | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Goku Kaioken y Krilin | La Genkidama confiada | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Goku Kaioken y Nappa | Kaioken fulminante | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Gohan Saiyajin 2 y Cell | Los Juegos de Célula | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gohan Saiyajin 2 y Goku | Kamehameha a una mano | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gohan Saiyajin 2 y C-16 | Deja salir tu ira | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gohan Bestia y Piccolo Orange | Despertar de maestro y alumno | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Gohan Bestia y Cell Max | Makankosappo de la Bestia | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Piccolo Orange y Gamma | Héroes contra Cell Max | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Piccolo Orange y Cell Max | Gigantes frente a frente | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Gamma y Cell Max | Sacrificio de un superhéroe | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Magenta y Cell Max | El arma final | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Gohan Definitivo y Gotenks | Esperanza contra Super Buu | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Gohan Definitivo y Kefla | Definitivo contra Potara | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Gohan Definitivo y Dyspo | Atrapado en la barrera | Los dos atacan, el rival pierde una reserva, 25 % más de daño si uno está casi sin vida |
| Broly y Kale | Furia legendaria | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Vegeta Majin y Goku | Duelo majin a muerte | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vegeta Majin y Trunks | Adiós, hijo | Los dos atacan, recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Vegeta Majin y Buu | La expiación final | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Vegeta Majin y Dabura | La marca de Babidi | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Kid Buu y Goku | Genkidama universal | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Kid Buu y Vegeta | Resistir un minuto | Los dos atacan, recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Goku Black y Trunks | Choque con el futuro oscuro | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Goku Black y Goku | La misma cara, otro corazón | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku Black y Vegeta | Robo de identidad | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Goku Black y Towa | Ki de otra línea temporal | Los dos atacan, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Trunks y Zamas | La espada de la esperanza | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vegetto y Zamas | Duelo de Potara | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Bills y Zamas | Hakai a un traidor | Los dos atacan, el rival pierde la mitad del ki, 15 % más de daño |
| Goku y Zamas | Justicia divina | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Gogeta y Broly | La batalla definitiva | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Gogeta y Janemba | Polvo de estrellas purificador | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Gogeta y Shenron | Big Bang contra el dragón | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Vegetto y Buu | Caramelo invencible | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vegetto y Bra | Hija de la fusión | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Vegetto y Goku | El poder de los Potara | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Vegetto y Vegeta | El poder de los Potara | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Gogeta y Goku | La danza de la fusión | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Gogeta y Vegeta | La danza de la fusión | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Goten y Gotenks | Ataque kamikaze de los fantasmas | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Trunks y Gotenks | Ataque kamikaze de los fantasmas | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Caulifla y Kefla | Hermanas en una | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Kale y Kefla | Hermanas en una | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Goku (niño) y Krilin | Rivales de la infancia | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Goku (niño) y Roshi | El primer Kamehameha | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Goku (niño) y Yamcha | El bandido del desierto | Los dos atacan, el rival pierde la mitad del ki |
| Goku (niño) y Milk | Promesa de boda | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Goku (niño) y Arale | Carrera a Villa Pingüino | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Goku (niño) y C-8 | Asalto a la Torre Músculo | Los dos atacan, 15 % más de daño, recuperan un 5 % de vida |
| Goku (niño) y Tenshinhan | Final del 22.º Torneo | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku (niño) y Rey Demonio | Puño que atraviesa al demonio | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Goku (niño) y General Blue | La cueva pirata | Los dos atacan, el rival pierde una reserva |
| Goku y Rey Demonio | Puño que atraviesa al demonio | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Goku y Tambourine | Por Krilin | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Goku y Tao | Venganza en la Torre de Karin | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku y Kami | Alumno de Kamisama | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Kami y Popo | Guardianes del Palacio | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Piccolo y Popo | Guardianes del Palacio | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Kami y Garlic | Aspirantes al trono de Kami | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Roshi y Rey Demonio | Mafuba | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Roshi y Jiren | Mafuba contra el gris | Los dos atacan, el rival pierde una reserva |
| Roshi y Frost | Mafuba al tramposo | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Roshi y Ganos | El viejo y el fénix | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Roshi y Caway | A prueba de tentaciones | Los dos atacan, el rival pierde una reserva |
| Roshi y Tao | Tortuga contra Grulla | Los dos atacan, el rival pierde la mitad del ki |
| Tenshinhan y Rey Demonio | Kikoho hasta el final | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Mutaito y Rey Demonio | El sello original | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Krilin y General Blue | Problemas en la cueva | Los dos atacan, el rival pierde la mitad del ki |
| Arale y Vegeta | ¡N'cha al príncipe! | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Arale y General Blue | Venganza pingüina | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Arale y Freezer | La niña más fuerte | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku y Bills | Batalla de dioses | Los dos atacan, recuperan un tercio del ki, 15 % más de daño |
| Bills y Buu | Por un pudin | Los dos atacan, recuperan un 5 % de vida, el rival pierde una reserva |
| Bills y Quitela | Rivales eternos | Los dos atacan, el rival pierde la mitad del ki, 15 % más de daño |
| Bills y Toppo | Candidatos a destructor | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Raditz y Piccolo | Makankosappo decisivo | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Nappa y Piccolo | Sacrificio por Gohan | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Nappa y Tenshinhan | Kikoho final | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Nappa y Chaoz | Adiós, Ten | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Nappa y Krilin | Kienzan a traición | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Nappa y Gohan | Masenko por el maestro | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Saibaiman y Yamcha | Autodestrucción a traición | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Saibaiman y Krilin | Kakusandan vengador | Los dos atacan, el rival pierde la mitad del ki |
| Vegeta y Yajirobe | Corte por la espalda | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Gohan y Yajirobe | Cola cortada | Los dos atacan, el rival pierde la mitad del ki |
| Krilin y Yajirobe | Los últimos de la Tierra | Los dos atacan, recuperan un tercio del ki, 25 % más de daño si uno está casi sin vida |
| Vegeta y Cui | Fuegos artificiales | Los dos atacan, el rival pierde la mitad del ki |
| Vegeta y Zarbon | La bella y la bestia | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Vegeta y Dodoria | La verdad del planeta Vegeta | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vegeta y Recoome | Humillación en Namek | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Vegeta y Ginyu | Cuerpos equivocados | Los dos atacan, el rival pierde una reserva |
| Gohan y Recoome | Valor infantil | Los dos atacan, recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Gohan y Guldo | Tiempo detenido | Los dos atacan, el rival pierde una reserva |
| Krilin y Guldo | Tiempo detenido | Los dos atacan, el rival pierde una reserva |
| Goku y Ginyu | ¡Cambio de cuerpo! | Los dos atacan, el rival pierde una reserva, recuperan un tercio del ki |
| Goku y Jeice | Demasiado rápido | Los dos atacan, el rival pierde la mitad del ki |
| Goku y Burter | El más rápido del universo | Los dos atacan, el rival pierde la mitad del ki |
| Goku y Recoome | Un solo codazo | Los dos atacan, 15 % más de daño |
| Nail y Freezer | Ganar tiempo | Los dos atacan, recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Freezer y Krilin | ¡Freezer, no lo hagas! | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Freezer y Gohan | Rabia infantil | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Freezer y Piccolo | Duelo de segunda forma | Los dos atacan, el rival pierde la mitad del ki |
| Freezer y Vegeta | Orgullo roto | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Freezer y Trunks | Cortado en pedazos | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Freezer y Bardock | La última rebeldía | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Freezer y Broly | Rabia manipulada | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Freezer y Hit | Asesino a sueldo | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Freezer y Jiren | Un aliado incómodo | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Freezer y Granolah | El último cerealiano | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Freezer y Dyspo | Sadismo a toda velocidad | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Freezer y Toppo | Hakai desviado | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Freezer y Buu | Pesadilla rosa | Los dos atacan, 15 % más de daño, absorben un 10 % de vida |
| Freezer y Satan | El terror del campeón | Los dos atacan, recuperan un 5 % de vida, el rival pierde una reserva |
| Black Freezer y Goku | Diez años de entrenamiento | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Black Freezer y Vegeta | Diez años de entrenamiento | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Black Freezer y Gas | El más fuerte del universo | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Black Freezer y Granolah | El deseo superado | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Cold y Trunks | La espada que no bastó | Los dos atacan, el rival pierde una reserva |
| Trunks y Cooler | El hermano olvidado | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Metal Cooler y Vegeta | Rescate en Nuevo Namek | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Metal Cooler y Goku | Contra la Gran Gete Star | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Goku y Cooler | Supernova devuelta | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Gohan y Cooler | Poder para mi padre | Los dos atacan, recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Piccolo y Cooler | Makankosappo al escuadrón | Los dos atacan, el rival pierde la mitad del ki |
| Piccolo y Salza | Makankosappo al escuadrón | Los dos atacan, el rival pierde la mitad del ki |
| Cell y Goku | Duelo en el ring de Célula | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Cell y Vegeta | Final Flash perfecto | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Cell y Trunks | El futuro que no llegó | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Cell y Piccolo | El brazo robado | Los dos atacan, absorben un 10 % de vida |
| Cell y Tenshinhan | Kikoho desesperado | Los dos atacan, el rival pierde una reserva, 25 % más de daño si uno está casi sin vida |
| Cell y Krilin | Kienzan inútil | Los dos atacan, el rival pierde una reserva, 25 % más de daño si uno está casi sin vida |
| Cell y Gohan | Kamehameha del Juego de Célula | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Cell y Buu | Banquete perfecto | Los dos atacan, absorben un 10 % de vida |
| Cell y Satan | Un truco con cable | Los dos atacan, recuperan un 5 % de vida, el rival pierde una reserva |
| Cell y C-16 | Autodestrucción fallida | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Cell y Gotenks | Generaciones enfrentadas | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Gohan Futuro y C-17 | La última lluvia | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gohan Futuro y C-18 | La última lluvia | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Trunks y C-17 | El terror del futuro | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Trunks y C-18 | El terror del futuro | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vegeta y C-18 | Brazo roto, orgullo roto | Los dos atacan, el rival pierde la mitad del ki, 25 % más de daño si uno está casi sin vida |
| Vegeta y C-17 | Barrera y orgullo | Los dos atacan, 15 % más de daño, el ayudante recupera su reserva |
| C-18 y Satan | El pacto de los veinte millones | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| C-17 y Jiren | Barrera imposible | Los dos atacan, recuperan un 5 % de vida, el ayudante recupera su reserva |
| C-17 y Toppo | Autodestrucción protectora | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| C-17 y Ribrianne | El amor no puede con todo | Los dos atacan, el rival pierde la mitad del ki |
| Gero y C-17 | Creador traicionado | Los dos atacan, el rival pierde una reserva |
| Gero y C-18 | Creador traicionado | Los dos atacan, el rival pierde una reserva |
| Gero y Goku | Años espiando | Los dos atacan, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Gero y Yamcha | El golpe del androide | Los dos atacan, absorben un 10 % de vida |
| C-19 y Goku | El virus del corazón | Los dos atacan, el rival pierde una reserva, absorben un 10 % de vida |
| C-19 y Vegeta | Big Bang al androide | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| C-16 y Goku | Objetivo: Goku | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| C-16 y Krilin | Reparado con cariño | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| C-16 y Trunks | Protector de la naturaleza | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| C-13 y Goku | La Genkidama absorbida | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| C-14 y Trunks | Duelo en la nieve | Los dos atacan, el rival pierde la mitad del ki |
| C-15 y Vegeta | Duelo en la nieve | Los dos atacan, el rival pierde la mitad del ki |
| Gohan y Dabura | Duelo de espadas | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Piccolo y Dabura | Escupitajo de piedra | Los dos atacan, el rival pierde una reserva |
| Krilin y Dabura | Escupitajo de piedra | Los dos atacan, el rival pierde una reserva |
| Goku y Yakon | Demasiada luz | Los dos atacan, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Vegeta y Pui | Gravedad de casa | Los dos atacan, 15 % más de daño |
| Videl y Spopovich | Revancha del Torneo | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gohan y Spopovich | Ki robado | Los dos atacan, absorben un 10 % de vida, el rival pierde la mitad del ki |
| Piccolo y Babidi | Cortado por la mitad | Los dos atacan, el rival pierde una reserva |
| Goten y Milk | Madre y entrenadora | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Videl y C-18 | Las chicas del Torneo | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Satan y Gohan | El secreto del Delivery Boy | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Satan y Goku (niño) | Dos campeones | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Goku y Broly Super | Mundos distorsionados | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goten y Broly | El llanto que lo despertó | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gohan y Broly | Kamehameha de los tres Son | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Trunks y Broly | El demonio legendario | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Piccolo y Broly | Dame tu energía | Los dos atacan, recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Videl y Broly | Valor ante el monstruo | Los dos atacan, recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Satan y Broly | ¡Truco barato! | Los dos atacan, recuperan un 5 % de vida, el rival pierde una reserva |
| Bio Broly y C-18 | Contra el clon | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku y Janemba | Juego dimensional | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vegeta y Janemba | Permiso del Otro Mundo | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Paikuhan y Janemba | ¡Insultos al guardián! | Los dos atacan, recuperan un tercio del ki |
| Paikuhan y Cell | Torbellino de fuego del Más Allá | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Paikuhan y Freezer | Orden en el infierno | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku y Hildegarn | Puño del Dragón | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Gotenks y Hildegarn | Donuts contra el coloso | Los dos atacan, el rival pierde una reserva |
| Trunks y Hildegarn | La espada y el coloso | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gohan y Hildegarn | Despertar del coloso | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Goku y Bojack | Kamehameha entre mundos | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Gohan y Bojack | La ira contra los piratas | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Trunks y Bojack | Espada contra piratas | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Trunks y Kogu | Espada contra piratas | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku y Slug | El falso Super Saiyan | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Piccolo y Slug | Sangre namek corrupta | Los dos atacan, 15 % más de daño, absorben un 10 % de vida |
| Gohan y Slug | El silbido que lo derrota | Los dos atacan, el rival pierde una reserva |
| Goku y Wheelo | El cuerpo más fuerte | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Roshi y Wheelo | El más fuerte del mundo | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Piccolo y Wheelo | Control mental | Los dos atacan, el rival pierde una reserva |
| Goku y Garlic | Rescate de Gohan | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Gohan y Garlic | Poder oculto | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Piccolo y Garlic | Rencor de demonios | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Piccolo y Turles | El Árbol del Poder | Los dos atacan, absorben un 10 % de vida, recuperan un tercio del ki |
| Gohan y Turles | El nieto saiyan | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Turles y Raditz | Clones de clase baja | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku y Lychee | Nacidos del rencor | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku y Hatchiyack | Kamehameha contra el odio | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Vegeta y Hatchiyack | El pecado de los saiyans | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Goku y Shenron | El Puño del Dragón | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Vegeta y Shenron | Orgullo contra las sombras | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Pan y Shenron | Lágrimas del abuelo | Los dos atacan, recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Goku y Super C-17 | Puño perforador | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Vegeta y Super C-17 | Orgullo ante la absorción | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku y Cualquier Baby | Genkidama saiyan | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Trunks y Cualquier Baby | Parásito tsufuru | Los dos atacan, absorben un 10 % de vida, el rival pierde la mitad del ki |
| Gohan y Cualquier Baby | Parásito tsufuru | Los dos atacan, absorben un 10 % de vida, el rival pierde la mitad del ki |
| Goten y Cualquier Baby | Parásito tsufuru | Los dos atacan, absorben un 10 % de vida, el rival pierde la mitad del ki |
| Uub y Cualquier Baby | ¡Conviértete en caramelo! | Los dos atacan, 15 % más de daño, absorben un 10 % de vida |
| Pan y Cualquier Baby | Devuélveme al abuelo | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Goku y Rilld | Prisión de metal | Los dos atacan, el rival pierde una reserva |
| Trunks y Rilld | Prisión de metal | Los dos atacan, el rival pierde una reserva |
| Pan y Luud | La muñeca de Luud | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Trunks y Luud | Punto débil encontrado | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Uub y Vegeta | Nuevo rival | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Uub y Goten | Nueva generación de la Tierra | Los dos atacan, recuperan un tercio del ki |
| Vegeta y Goten | Tarde de parque prometida | Los dos atacan, recuperan un tercio del ki |
| Vegeta y Piccolo | Los rivales de Goku | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vegeta y Satan | El orgullo y la mentira | Los dos atacan, recuperan un 5 % de vida, el rival pierde una reserva |
| Vegeta y Bardock | Príncipe y soldado | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Vegeta y Hit | Tiempo contra orgullo | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Vegeta y Frost | Impostor descubierto | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vegeta y Kefla | Blue contra Potara | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Gine y Raditz | La cápsula de la despedida | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Piccolo y Frost | Aguja envenenada | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Piccolo y Jiren | Defensa imposible | Los dos atacan, recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Hit y Dyspo | Más rápido que el tiempo | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Hit y Bills | Contrato con un dios | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Champa y Hit | El campeón de Champa | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Champa y Cabba | Reclutas del Universo 6 | Los dos atacan, recuperan un tercio del ki |
| Champa y Frost | Trampa de Champa | Los dos atacan, el rival pierde la mitad del ki |
| Vermoud y Jiren | El dios y su campeón | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Vermoud y Toppo | El sucesor | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Kahseral y Cocotte | Formación de las Tropas | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Kunshi y Cocotte | Formación de las Tropas | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Kunshi y Tupper | Formación de las Tropas | Los dos atacan, el rival pierde la mitad del ki, 15 % más de daño |
| Vewon y Kettle | Formación de las Tropas | Los dos atacan, el rival pierde la mitad del ki, 15 % más de daño |
| Bergamo y Basil | Trío de Dangers | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Bergamo y Lavender | Trío de Dangers | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Basil y Lavender | Trío de Dangers | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku y Bergamo | El golpe que lo hizo gigante | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Gohan y Lavender | Combate a ciegas | Los dos atacan, el rival pierde la mitad del ki, 25 % más de daño si uno está casi sin vida |
| Buu y Basil | Patada invisible | Los dos atacan, el rival pierde la mitad del ki, recuperan un 5 % de vida |
| Ribrianne y Kakunsa | Doncellas del amor | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Ribrianne y Rozie | Doncellas del amor | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Kakunsa y Rozie | Doncellas del amor | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Brianne y Ribrianne | Belleza transformada | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Paparoni y Koitsukai | Ingeniería del Universo 3 | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Koitsukai y Panca | Ingeniería del Universo 3 | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Koitsukai y Bollarator | Ingeniería del Universo 3 | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Paparoni y Anilaza | Fusión de último recurso | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Goku y Anilaza | Todo el Universo 7 a una | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Gohan y Obuni | Duelo de honor | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Obuni y Rubalt | Guerreros del Universo 10 | Los dos atacan, recuperan un tercio del ki |
| Murichim y Napapa | Fuerza del Universo 10 | Los dos atacan, 15 % más de daño |
| Quitela y Damom | El guerrero invisible | Los dos atacan, el rival pierde una reserva |
| Quitela y Gamisaras | El guerrero invisible | Los dos atacan, el rival pierde una reserva |
| Quitela y Ganos | La trampa de Quitela | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Quitela y Caway | La trampa de Quitela | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Piccolo y Gamisaras | Golpes invisibles | Los dos atacan, el rival pierde una reserva |
| Iwan y Awamo | Destrucción del Universo 1 | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Helles y Sour | Destrucción del Universo 2 | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Mosco y Camparri | Destrucción del Universo 3 | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Quitela y Cognac | Destrucción del Universo 4 | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Arak y Cucatail | Destrucción del Universo 5 | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Liquir y Korn | Destrucción del Universo 8 | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Sidra y Mojito | Destrucción del Universo 9 | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Rumsshi y Kus | Destrucción del Universo 10 | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Vermoud y Marcarita | Destrucción del Universo 11 | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Giin y Martinu | Destrucción del Universo 12 | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Moro y Goku | Energía devorada | Los dos atacan, absorben un 10 % de vida, el rival pierde la mitad del ki |
| Moro y Vegeta | Fisión espiritual | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Moro y Merus | El poder prohibido del ángel | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Moro y Buu | El sello del Gran Kaio | Los dos atacan, absorben un 10 % de vida, el rival pierde la mitad del ki |
| Moro y Piccolo | Namek arrasado | Los dos atacan, absorben un 10 % de vida, 25 % más de daño si uno está casi sin vida |
| Vegeta y Merus | Entrenamiento en Yardrat | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Goku y Jaco | Patrulleros de paso | Los dos atacan, recuperan un tercio del ki |
| Vegeta y Jaco | Patrulleros de paso | Los dos atacan, recuperan un tercio del ki |
| Granolah y Gas | Rencor de Cereal | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Granolah y Macki | Rencor de Cereal | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Granolah y Bardock | Deuda de cuarenta años | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Gas y Bardock | El grito de Bardock | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gas y Goku | Persecución entre planetas | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Gas y Vegeta | Deseo sin límite | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Glorio y Piccolo | Escolta en el Mundo Demonio | Los dos atacan, recuperan un tercio del ki |
| Gomah y Goku | La caída del Rey Demonio | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gomah y Vegeta | La caída del Rey Demonio | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gomah y Piccolo | Golpe en la nuca | Los dos atacan, el rival pierde una reserva |
| Gomah y Dabura | Trono del Mundo Demonio | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Tamagami y Vegeta | Prueba para un príncipe | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Tamagami y Glorio | Bola de tres ojos | Los dos atacan, recuperan un tercio del ki |
| Cumber y Broly | Saiyans malignos | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Cumber y Fuu | El Planeta Prisión | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Fuu y Goku | Experimento saiyan | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Hearts y Jiren | Gravedad contra fuerza | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Hearts y Gogeta | Matadioses contra fusión | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Hearts y Zamas | Enemigos de los dioses | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Mira y Goku | El guerrero más fuerte de la historia | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Mira y Broly | Poder reforzado | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Towa y Broly | Poder reforzado | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Towa y Janemba | Magia del infierno | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Shallot y Broly | Dos eras legendarias | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Rey Sadala y Pepino | El trono de Sadala | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Rey Sadala y Goku | Sangre de los primeros saiyans | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Rey Sadala y Cabba | El planeta que pudo ser | Los dos atacan, 15 % más de daño, recuperan un 5 % de vida |
| Pepino y Salaga | Conspiración saiyan | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Salaga y Doola | Pacto demoníaco | Los dos atacan, absorben un 10 % de vida, el rival pierde la mitad del ki |
| Amaron y Dromel | Destrucción gemela | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Saonel y Gohan | Contra los namek del Universo 6 | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Kid Vegeta y Kid Broly | El príncipe y el exiliado | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Kid Vegeta y Kid Raditz | Pequeños saiyans | Los dos atacan, recuperan un tercio del ki |
| Kid Broly y Paragus | Desterrados a Vampa | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Cheelai y Goku | Visita a Vampa | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Cheelai y Vegeta | Visita a Vampa | Los dos atacan, el rival pierde la mitad del ki |
| Yamcha y Tao | Colmillo del Lobo a la Grulla | Los dos atacan, el rival pierde la mitad del ki |
| Yamcha y C-19 | Drenado en la ciudad | Los dos atacan, absorben un 10 % de vida |
| King Kai y Yamcha | Alumnos de King Kai | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| King Kai y Tenshinhan | Alumnos de King Kai | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| King Kai y Piccolo | Alumnos de King Kai | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| King Kai y Vegeta | ¡No en mi planeta! | Los dos atacan, recuperan un tercio del ki, el rival pierde una reserva |
| King Kai y Cell | ¡No en mi planeta! | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Paikuhan y Gohan | Cita en el Otro Mundo | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Paikuhan y Vegeta | Rivales de Goku en el Más Allá | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Nail y Dodoria | Cazadores de namekianos | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Nail y Gohan | Mensaje para Porunga | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Nail y Krilin | Mensaje para Porunga | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Abuelo Gohan y Gohan | El nombre que perdura | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Abuelo Gohan y Devilman | Combate en casa de Baba | Los dos atacan, el rival pierde la mitad del ki |
| Abuelo Gohan y Milk | Suegros ausentes | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Nam y Krilin | Agua para la aldea | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Nam y Roshi | Agua para la aldea | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Nam y Tenshinhan | Salto cruzado | Los dos atacan, el rival pierde la mitad del ki |
| Devilman y Krilin | Rayo del corazón puro | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Devilman y Roshi | Rayo del corazón puro | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Devilman y Buu | Rayo del corazón impuro | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Fasha y Turles | Saiyans sin piedad | Los dos atacan, el rival pierde la mitad del ki |
| Fasha y Gine | Compañeras de escuadrón | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Fasha y Nappa | Conquista planetaria | Los dos atacan, 15 % más de daño |
| Fasha y Vegeta | Conquista planetaria | Los dos atacan, 15 % más de daño |
| Toma y Gine | Amigos de Bardock | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Toma y Freezer | El planeta Meat | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Toma y Dodoria | Emboscada en Meat | Los dos atacan, el rival pierde la mitad del ki, 25 % más de daño si uno está casi sin vida |
| Toma y Raditz | Tropa de clase baja | Los dos atacan, 15 % más de daño |
| Tora y Fasha | Emboscada en Meat | Los dos atacan, el rival pierde la mitad del ki, 25 % más de daño si uno está casi sin vida |
| Tora y Dodoria | Emboscada en Meat | Los dos atacan, el rival pierde la mitad del ki, 25 % más de daño si uno está casi sin vida |
| Borgos y Tora | Fuerza de asalto saiyan | Los dos atacan, 15 % más de daño |
| Borgos y Nappa | Los gigantes saiyans | Los dos atacan, 15 % más de daño |
| Pumbukin y Tottepo | Hombro con hombro | Los dos atacan, 15 % más de daño, recuperan un 5 % de vida |
| Pumbukin y Bardock | El escuadrón de Bardock | Los dos atacan, recuperan un tercio del ki, 25 % más de daño si uno está casi sin vida |
| Tottepo y Bardock | El escuadrón de Bardock | Los dos atacan, recuperan un tercio del ki, 25 % más de daño si uno está casi sin vida |
| Pumbukin y Toma | El escuadrón de Bardock | Los dos atacan, recuperan un tercio del ki |
| Tottepo y Toma | El escuadrón de Bardock | Los dos atacan, recuperan un tercio del ki |
| Pumbukin y Dodoria | Emboscada en Meat | Los dos atacan, el rival pierde la mitad del ki, 25 % más de daño si uno está casi sin vida |
| Tottepo y Dodoria | Emboscada en Meat | Los dos atacan, el rival pierde la mitad del ki, 25 % más de daño si uno está casi sin vida |
| Appule y Vegeta | Un paso en falso | Los dos atacan, el rival pierde la mitad del ki |
| Appule y Raspberry | Patrulla de Namek | Los dos atacan, recuperan un tercio del ki |
| Appule y Cui | Patrulla de Namek | Los dos atacan, recuperan un tercio del ki |
| Raspberry y Flayk | Tropas de asalto | Los dos atacan, el rival pierde la mitad del ki |
| Raspberry y Freezer | Tropas de asalto | Los dos atacan, el rival pierde la mitad del ki |
| Flayk y Freezer | Tropas de asalto | Los dos atacan, el rival pierde la mitad del ki |
| Flayk y Vegeta | Traición en Namek | Los dos atacan, el rival pierde la mitad del ki |
| Flayk y Cui | Rivales del cuartel | Los dos atacan, recuperan un tercio del ki |
| Zangya y Gohan | Hilos de energía | Los dos atacan, el rival pierde una reserva |
| Zangya y Trunks | Hilos de energía | Los dos atacan, el rival pierde una reserva |
| Zangya y Krilin | Belleza peligrosa | Los dos atacan, el rival pierde la mitad del ki |
| Zangya y Bujin | Hilos de energía | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Zangya y Bido | Hilos de energía | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Zangya y Kogu | Hilos de energía | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Bujin y Bido | Los cuatro de Hera | Los dos atacan, el rival pierde la mitad del ki |
| Bujin y Kogu | Los cuatro de Hera | Los dos atacan, el rival pierde la mitad del ki |
| Bido y Kogu | Los cuatro de Hera | Los dos atacan, el rival pierde la mitad del ki |
| Bujin y Gohan | Atrapado por los hilos | Los dos atacan, el rival pierde una reserva |
| Bido y Gohan | Atrapado por los hilos | Los dos atacan, el rival pierde una reserva |
| Kogu y Goku | Espada de otra galaxia | Los dos atacan, 15 % más de daño |
| Minotia y Gohan | Un amigo de la ocarina | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Minotia y Goten | Un amigo de la ocarina | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Tapion y Gohan | Melodía del héroe | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Tapion y Goku | Melodía del héroe | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Mucchi y Goku | El látigo de Mucchi | Los dos atacan, el rival pierde la mitad del ki |
| Mucchi y Trunks | Espada contra látigo | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Mucchi y Pan | Convertida en muñeca | Los dos atacan, el rival pierde una reserva |
| Kaioshin y King Kai | Cadena de mando divina | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Grand Kaioshin y Goku | El sello del Gran Kaio | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Grand Kaioshin y Buu | Prisionero de millones de años | Los dos atacan, recuperan un tercio del ki, absorben un 10 % de vida |
| Grand Kaioshin y Vegeta | Regla del Sagrado Mundo | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| South Kai y Dabura | El más fuerte de los Kaio | Los dos atacan, 15 % más de daño |
| South Kai y Buu | La primera guerra de Buu | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| South Kai y Goku | El más fuerte de los Kaio | Los dos atacan, 15 % más de daño |
| Kaio Norte y Goku | Escuela del Norte | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Kaio Norte y Paikuhan | Torneo del Otro Mundo | Los dos atacan, recuperan un tercio del ki, 15 % más de daño |
| Kaio-shin y Gohan | Los Kaio-shin del Universo 1 | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Kaio-shin y Goku | Los Kaio-shin del Universo 1 | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Kaio-shin y Buu | Venganza de los Kaio-shin | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Kaiosama y Buu | El enemigo de toda la vida | Los dos atacan, recuperan un tercio del ki, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Kaiosama y Vegeta | Una disculpa divina | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Kaiosama y Babidi | Hijos de viejos enemigos | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Kibitoshin y Vegeta | El Sagrado Mundo | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Kibitoshin y Buu | Protege el Sagrado Mundo | Los dos atacan, recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Mutaito y Tao | Escuelas del pasado | Los dos atacan, el rival pierde la mitad del ki |
| Mutaito y Goku | Raíz de las artes marciales | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Mutaito y Krilin | Raíz de las artes marciales | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Ebifurya y Goku | Cárcel de hielo | Los dos atacan, el rival pierde una reserva |
| Kishime y Goku | Látigos eléctricos | Los dos atacan, el rival pierde la mitad del ki |
| Kishime y Gohan | Látigos eléctricos | Los dos atacan, el rival pierde la mitad del ki |
| Ebifurya y Krilin | Cárcel de hielo | Los dos atacan, el rival pierde una reserva |
| Kishime y Ebifurya | Trueno y hielo | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Wheelo y Gohan | El laboratorio helado | Los dos atacan, el rival pierde la mitad del ki |
| Kochin y Roshi | Secuestro del maestro | Los dos atacan, el rival pierde una reserva |
| Xicor y Vegeta | El hijo de la discordia | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Xicor y Gohan | Hermanastros | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Xicor y Goten | Hermanastros | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Xicor y Trunks | Fantasía AF | Los dos atacan, 15 % más de daño |
| Amond y Daiz | Los piratas de Turles | Los dos atacan, el rival pierde la mitad del ki |
| Amond y Cacao | Los piratas de Turles | Los dos atacan, el rival pierde la mitad del ki |
| Daiz y Cacao | Los piratas de Turles | Los dos atacan, el rival pierde la mitad del ki |
| Amond y Goku | Kaioken contra cinco | Los dos atacan, 15 % más de daño |
| Daiz y Goku | Kaioken contra cinco | Los dos atacan, 15 % más de daño |
| Cacao y Goku | Kaioken contra cinco | Los dos atacan, 15 % más de daño |
| Rasin y Goku | Kaioken contra cinco | Los dos atacan, 15 % más de daño |
| Amond y Turles | Fruto compartido | Los dos atacan, absorben un 10 % de vida, recuperan un tercio del ki |
| Daiz y Turles | Fruto compartido | Los dos atacan, absorben un 10 % de vida, recuperan un tercio del ki |
| Cacao y Turles | Fruto compartido | Los dos atacan, absorben un 10 % de vida, recuperan un tercio del ki |
| Rasin y Turles | Fruto compartido | Los dos atacan, absorben un 10 % de vida, recuperan un tercio del ki |
| Rasin y Krilin | Emboscada en la montaña | Los dos atacan, el rival pierde la mitad del ki |
| Amond y Yamcha | Emboscada en la montaña | Los dos atacan, el rival pierde la mitad del ki |
| Daiz y Gohan | Emboscada en la montaña | Los dos atacan, el rival pierde la mitad del ki |
| Cacao y Tenshinhan | Emboscada en la montaña | Los dos atacan, el rival pierde la mitad del ki |
| Angila y Dorodabo | Invasión congelada | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Angila y Slug | Congelad la Tierra | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Dorodabo y Slug | Congelad la Tierra | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Angila y Piccolo | Brazos extensibles | Los dos atacan, el rival pierde la mitad del ki |
| Dorodabo y Goku | Sudor que cansa | Los dos atacan, absorben un 10 % de vida |
| Angila y Goku | Defensa de la Tierra | Los dos atacan, 15 % más de daño |
| Dorodabo y Gohan | Defensa de la Tierra | Los dos atacan, 15 % más de daño |
| Dore y Piccolo | Emboscada en el bosque | Los dos atacan, el rival pierde la mitad del ki |
| Neiz y Piccolo | Emboscada en el bosque | Los dos atacan, el rival pierde la mitad del ki |
| Neiz y Krilin | Rayo paralizante | Los dos atacan, el rival pierde una reserva |
| Dore y Goku | Un solo golpe | Los dos atacan, 15 % más de daño |
| Salza y Goku | Cuchilla de Salza | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Dore y Cooler | Guardia de élite | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Neiz y Cooler | Guardia de élite | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Salza y Jeice | Capitanes rivales | Los dos atacan, 15 % más de daño |
| Salza y Ginyu | Capitanes rivales | Los dos atacan, 15 % más de daño |
| Pui y Babidi | Primera planta | Los dos atacan, recuperan un tercio del ki |
| Pui y Dabura | Primera planta | Los dos atacan, recuperan un tercio del ki |
| Yakon y Dabura | Oscuridad total | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Yamu y Videl | Trampa en el Torneo | Los dos atacan, absorben un 10 % de vida, el rival pierde la mitad del ki |
| Yamu y Gohan | Trampa en el Torneo | Los dos atacan, absorben un 10 % de vida, el rival pierde la mitad del ki |
| Yamu y Babidi | Energía para Buu | Los dos atacan, recuperan un tercio del ki, absorben un 10 % de vida |
| Yamu y Vegeta | Fin del ladrón | Los dos atacan, 15 % más de daño |
| Gokhan y Goku | Fusión de padre e hijo | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Gokhan y Gohan | Fusión de padre e hijo | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Gokhan y Cell | Lo que pudo ser contra Célula | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gokhan y Vegehan | Dos medias naranjas | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Gokhan y Gogetto | Fusiones que nadie vio | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Gokhan y Vegetto | Primera elección | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Gogetto y Vegetto | Danza y Potara a la vez | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Gogetto y Gogeta | Danza y Potara a la vez | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Gogetto y Goku | Fusión sobre fusión | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Gogetto y Vegeta | Fusión sobre fusión | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Gogetto y Zamas | Fusiones inmortales | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Gogetto y Buu | El final de todo mal | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Majuubl y Goku | Maestro, alumno y Majin | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Majuubl y Buu | Tres almas, un cuerpo | Los dos atacan, 15 % más de daño, recuperan un 5 % de vida |
| Majuubl y Gokhan | Fusiones de otra era | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Gokoro y Goku | El héroe por duplicado | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Gokoro y Vegetto | Fusiones de otra era | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Gokoro y Gokhan | Fusiones de otra era | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vegehan y Vegeta | Orgullo y potencial | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Vegehan y Gohan | Orgullo y potencial | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Vegehan y Gotenks | La siguiente generación | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Gohanks y Gohan | Maestro y aprendiz en uno | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gohanks y Trunks | Maestro y aprendiz en uno | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gohanks y C-17 | Justicia para el futuro | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gohanks y C-18 | Justicia para el futuro | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gohanks y Cell | Justicia para el futuro | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gohanks y Goku Black | El futuro no se rinde | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Truhan y Trunks | Hijos de dos mundos | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Truhan y Gohan | Hijos de dos mundos | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Truhan y Gotenks | Fusiones de la nueva era | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Truhan y Zamas | El futuro no se rinde | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gokhan y Bills | Prueba para una fusión | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Kuu y Vegeta | Majin contra príncipe | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Duu y Goku | Chocolate y golpes | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Kuu y Gomah | Soldados de la doctora | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Duu y Tamagami | Reto de los Tamagami | Los dos atacan, 15 % más de daño |
| Kuu y Tamagami | Reto de los Tamagami | Los dos atacan, 15 % más de daño |
| Kuu y Goku | Chocolate y golpes | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Sigma y Trunks | La fuerza Sigma | Los dos atacan, el rival pierde la mitad del ki |
| Sigma y Pan | La fuerza Sigma | Los dos atacan, el rival pierde la mitad del ki |
| Sigma y Goku | La fuerza Sigma | Los dos atacan, el rival pierde la mitad del ki |
| Rilld y Cualquier Baby | Mutantes de M-2 | Los dos atacan, 15 % más de daño, absorben un 10 % de vida |
| Rilld y Super C-17 | Máquinas perfectas | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Lychee y Vegeta | Máquina del rencor | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Lychee y Freezer | Fantasmas guerreros | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Lychee y Cooler | Fantasmas guerreros | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Lychee y Turles | Fantasmas guerreros | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Lychee y Slug | Fantasmas guerreros | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Hatchiyack y Gohan | Cinco contra el odio | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Hatchiyack y Trunks | Cinco contra el odio | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Hatchiyack y Piccolo | Cinco contra el odio | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Drum y Goku | Demonio de repuesto | Los dos atacan, 15 % más de daño |
| Drum y Tenshinhan | Demonio de repuesto | Los dos atacan, 15 % más de daño |
| Tambourine y Krilin | El golpe por la espalda | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Tambourine y Roshi | Cacería de luchadores | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Tambourine y Yajirobe | Cacería de luchadores | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Shorty y Goku | Discípulos renegados | Los dos atacan, el rival pierde la mitad del ki |
| Scarface y Goku | Discípulos renegados | Los dos atacan, el rival pierde la mitad del ki |
| Shorty y Raditz | Clase baja en apuros | Los dos atacan, el rival pierde la mitad del ki |
| Scarface y Raditz | Clase baja en apuros | Los dos atacan, el rival pierde la mitad del ki |
| Shorty y Nappa | Tropa de choque | Los dos atacan, 15 % más de daño |
| Scarface y Nappa | Tropa de choque | Los dos atacan, 15 % más de daño |
| Daishinkan y Bills | Reunión de los dioses | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Daishinkan y Jiren | Anfitrión del Torneo | Los dos atacan, recuperan un tercio del ki, 15 % más de daño |
| Daishinkan y C-17 | El superdeseo | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Daishinkan y Wiss | El padre estricto | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Zeno y Bills | Borrado universal | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki, el rival pierde una reserva |
| Zeno y Zamas | Borrado del futuro | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki, el rival pierde una reserva |
| Zeno y C-17 | El universo salvado | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Guardaespaldas y Goku | ¡Más respeto! | Los dos atacan, el rival pierde una reserva |
| Guardaespaldas y Toppo | Protección real | Los dos atacan, 15 % más de daño |
| Monaka y Satan | Héroes de mentira | Los dos atacan, recuperan un 5 % de vida, el rival pierde una reserva |
| Monaka y Botamo | La victoria imposible | Los dos atacan, recuperan un 5 % de vida, el rival pierde una reserva |
| Monaka y Vegeta | El secreto mejor guardado | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Gast y Piccolo | Dos legados de Namek | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Gast y Goku | El namekiano definitivo | Los dos atacan, recuperan un tercio del ki, 15 % más de daño |
| Gast y Vegeta | El namekiano definitivo | Los dos atacan, recuperan un tercio del ki, 15 % más de daño |
| Gast y Vegetto | El namekiano definitivo | Los dos atacan, recuperan un tercio del ki, 15 % más de daño |
| Copy Vegeta y Goku | El original y la copia | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Copy Vegeta y Trunks | El original y la copia | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Copy Vegeta y Gotenks | Rescate de Potofu | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Copy Vegeta y Monaka | Rescate de Potofu | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Botamo y Goku | ¡Fuera del ring! | Los dos atacan, el rival pierde una reserva |
| Botamo y Piccolo | Resistencia de goma | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Botamo y Gohan | Resistencia de goma | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Magetta y Hit | Vapor y silencio | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Magetta y Cabba | Vapor y orgullo | Los dos atacan, 15 % más de daño |
| Magetta y Frost | Equipo de Champa | Los dos atacan, el rival pierde la mitad del ki |
| Frost y Hit | Equipo de Champa | Los dos atacan, el rival pierde la mitad del ki |
| Frost y Goku | Juego sucio | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Pirina y Gohan | Duelo de cuatro namekianos | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Saonel y Kefla | Últimos del Universo 6 | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Pirina y Kefla | Últimos del Universo 6 | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Rotta y Frost | Ayuda equivocada | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Rotta y Hit | El doctor y el asesino | Los dos atacan, el rival pierde la mitad del ki |
| Kefla y Gohan | Agotar a Kefla | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Kefla y Jiren | Amenaza inesperada | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Caulifla y Vegeta | La saiyan descarada | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Kale y Goku | Celos de saiyan | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Kale y C-17 | Cañones cruzados | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Kale y C-18 | Cañones cruzados | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Caulifla y C-18 | Duelo de hermanas | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Saganbo y Piccolo | Asalto a la Tierra | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Saganbo y Gohan | Asalto a la Tierra | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Saganbo y Goku | El preso compadecido | Los dos atacan, recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Shimorekka y Krilin | Presos en la ciudad | Los dos atacan, el rival pierde la mitad del ki |
| Shimorekka y Gohan | Presos en la ciudad | Los dos atacan, el rival pierde la mitad del ki |
| Yunba y Piccolo | Presos en la ciudad | Los dos atacan, el rival pierde la mitad del ki |
| Yunba y C-17 | Presos en la ciudad | Los dos atacan, el rival pierde la mitad del ki |
| Yuzun y Tenshinhan | Presos en la ciudad | Los dos atacan, el rival pierde la mitad del ki |
| Yuzun y Yunba | Guardaespaldas de Moro | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Zauyogi y Roshi | Presos en la ciudad | Los dos atacan, el rival pierde la mitad del ki |
| Zauyogi y Yuzun | Guardaespaldas de Moro | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Miza y C-17 | Presos en la ciudad | Los dos atacan, el rival pierde la mitad del ki |
| Miza y Iwaza | Hermanos de celda | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Iwaza y C-18 | Presos en la ciudad | Los dos atacan, el rival pierde la mitad del ki |
| Kikaza y Krilin | Presos en la ciudad | Los dos atacan, el rival pierde la mitad del ki |
| Kikaza y Miza | Hermanos de celda | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Shimorekka y Saganbo | Banda de Saganbo | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Yunba y Saganbo | Banda de Saganbo | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Yuzun y Saganbo | Banda de Saganbo | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Zauyogi y Saganbo | Banda de Saganbo | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Miza y Saganbo | Banda de Saganbo | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Iwaza y Saganbo | Banda de Saganbo | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Kikaza y Saganbo | Banda de Saganbo | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Merus y Yunba | Arresto galáctico | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Merus y Seven | Arresto galáctico | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Merus y Saganbo | Arresto galáctico | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Abo y Goten | Duelo de hermanos | Los dos atacan, el rival pierde la mitad del ki |
| Abo y Trunks | Duelo de hermanos | Los dos atacan, el rival pierde la mitad del ki |
| Kado y Goten | Duelo de hermanos | Los dos atacan, el rival pierde la mitad del ki |
| Kado y Trunks | Duelo de hermanos | Los dos atacan, el rival pierde la mitad del ki |
| Abo y Gotenks | Fusión contra fusión | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Abokado y Gotenks | Fusión contra fusión | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Abokado y Goku | Reunión en casa de Satán | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Abo y Freezer | Vieja lealtad | Los dos atacan, 15 % más de daño |
| Kado y Freezer | Vieja lealtad | Los dos atacan, 15 % más de daño |
| Tarble y Goku | El príncipe amable | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Tarble y Trunks | Tío y sobrino reales | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Brianne y C-17 | Transformación interrumpida | Los dos atacan, el rival pierde una reserva |
| Ribrianne y C-18 | El amor de Krilin gana | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Ribrianne y Vegeta | Amor contra orgullo | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Ribrianne y Goku | Lluvia de corazones | Los dos atacan, recuperan un 5 % de vida, el rival pierde la mitad del ki |
| Kakunsa y C-18 | Garras del amor | Los dos atacan, el rival pierde la mitad del ki |
| Rozie y Goku | Puños del amor | Los dos atacan, el rival pierde la mitad del ki |
| Rozie y C-17 | Puños del amor | Los dos atacan, el rival pierde la mitad del ki |
| Rabanra y Zirloin | Pretendientes del Universo 2 | Los dos atacan, 15 % más de daño, recuperan un 5 % de vida |
| Rabanra y Vegeta | Golpe sin mirar | Los dos atacan, el rival pierde la mitad del ki |
| Zirloin y Ribrianne | Amor en equipo | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Rabanra y Ribrianne | Amor en equipo | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Zarbuto y Ribrianne | Amor en equipo | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Zarbuto y Zirloin | Belleza masculina | Los dos atacan, 15 % más de daño, recuperan un 5 % de vida |
| Zarbuto y Rabanra | Belleza masculina | Los dos atacan, 15 % más de daño, recuperan un 5 % de vida |
| Jimizu y Goku | Teletransporte cruzado | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Jimizu y Hit | Tiempo y espacio | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Jimizu y Ribrianne | Transporte del amor | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Vikal y Ribrianne | Alas del Universo 2 | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Vikal y Harmira | Aire y puntería | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Harmira y Tenshinhan | Duelo de francotiradores | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Harmira y Prum | Disparo reflejado | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Prum y Krilin | Disparo reflejado | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Prum y Tenshinhan | Duelo de francotiradores | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Helles y Ribrianne | La diosa de la belleza | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Helles y Goku | Una flecha divina | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Katopesla y Vegeta | ¡Justicia policial! | Los dos atacan, el rival pierde la mitad del ki |
| Katopesla y Hit | ¡Justicia policial! | Los dos atacan, el rival pierde la mitad del ki |
| Katopesla y Kahseral | Dos cuerpos de policía | Los dos atacan, recuperan un tercio del ki |
| Maji-kayo y Jiren | Cuerpo líquido | Los dos atacan, absorben un 10 % de vida, el rival pierde la mitad del ki |
| Maji-kayo y Dyspo | Cuerpo líquido | Los dos atacan, absorben un 10 % de vida, el rival pierde la mitad del ki |
| Maji-kayo y Paparoni | Laboratorio del Universo 3 | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Bollarator y Goku | Motor universal | Los dos atacan, 15 % más de daño |
| Bollarator y Panca | Piezas de Anilaza | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Bollarator y Paparoni | Piezas de Anilaza | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Panca y Paparoni | Piezas de Anilaza | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Panca y Gohan | Escudo mecánico | Los dos atacan, recuperan un 5 % de vida |
| Narirama y Goku | Peonza de combate | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Narirama y Hit | Peonza de combate | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Narirama y Basil | Peonza y patada | Los dos atacan, el rival pierde la mitad del ki |
| Biarra y C-18 | Peso pesado | Los dos atacan, 15 % más de daño |
| Biarra y Narirama | Máquinas del Universo 3 | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Mule y Kettle | Artillería cruzada | Los dos atacan, el rival pierde la mitad del ki |
| Mule y Biarra | Máquinas del Universo 3 | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Anilaza y C-17 | Salto al núcleo | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Anilaza y C-18 | Sacrificio de una hermana | Los dos atacan, recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Anilaza y Freezer | Portales de energía | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Mosco y Paparoni | Traducción simultánea | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Mosco y Anilaza | El dios y su máquina | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Majora y Krilin | Olfato perdido | Los dos atacan, el rival pierde una reserva |
| Majora y C-18 | Combate sin ojos | Los dos atacan, el rival pierde la mitad del ki |
| Majora y Shosa | Los animales del Universo 4 | Los dos atacan, el rival pierde la mitad del ki |
| Shosa y Krilin | Zorro acorralado | Los dos atacan, el rival pierde la mitad del ki |
| Shosa y C-18 | Zorro acorralado | Los dos atacan, el rival pierde la mitad del ki |
| Shosa y Caway | Astucia del Universo 4 | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Nink y Goku | Abrazo hasta caer | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Nink y Vegeta | Abrazo hasta caer | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Nink y Monna | Los pesados del Universo 4 | Los dos atacan, 15 % más de daño |
| Monna y Cabba | Bola rodante | Los dos atacan, 15 % más de daño |
| Monna y Goku | Bola rodante | Los dos atacan, 15 % más de daño |
| Shantza y C-17 | Ilusiones de guerra | Los dos atacan, el rival pierde una reserva |
| Shantza y Gohan | Ilusiones de guerra | Los dos atacan, el rival pierde una reserva |
| Shantza y Gamisaras | Trucos del Universo 4 | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Dercori y Roshi | Ilusiones de ninja | Los dos atacan, el rival pierde una reserva |
| Dercori y Ganos | Trucos del Universo 4 | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Dercori y Goku | Ilusiones de ninja | Los dos atacan, el rival pierde una reserva |
| Damom y Gohan | El insecto invisible | Los dos atacan, el rival pierde una reserva |
| Damom y C-17 | El insecto invisible | Los dos atacan, el rival pierde una reserva |
| Damom y Gamisaras | Los invisibles | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Caway y Ganos | Jóvenes del Universo 4 | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Caway y Krilin | Encanto peligroso | Los dos atacan, el rival pierde una reserva |
| Ganos y Goku | Trueno del ave | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Cognac y Goku | Un ángel tranquilo | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Arak y Bills | Dioses exentos | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Cucatail y Wiss | Ángeles exentos | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Liquir y Bills | El zorro de las colas | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Liquir y Goku | El zorro de las colas | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Korn y Wiss | Informes angelicales | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Sidra y Freezer | Energía de destrucción | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Sidra y Roselle | Trato de asesinos | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Mojito y Wiss | La sonrisa del ángel | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Sidra y Bergamo | El dios y sus lobos | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Hop y Sorrel | Fieras del Universo 9 | Los dos atacan, el rival pierde la mitad del ki |
| Hop y Goku | Última ofensiva del Universo 9 | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Hop y Vegeta | Última ofensiva del Universo 9 | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Sorrel y Goku | Última ofensiva del Universo 9 | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Sorrel y Vegeta | Última ofensiva del Universo 9 | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Hoh y Basil | Fuerza del Universo 9 | Los dos atacan, 15 % más de daño |
| Hoh y Goku | Última ofensiva del Universo 9 | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Hyssop y Vegeta | Aliento helado | Los dos atacan, el rival pierde una reserva |
| Hyssop y Oregano | Hielo y seda | Los dos atacan, el rival pierde una reserva |
| Hyssop y Goku | Aliento helado | Los dos atacan, el rival pierde una reserva |
| Oregano y Goku | Telaraña del Universo 9 | Los dos atacan, el rival pierde una reserva |
| Oregano y Vegeta | Telaraña del Universo 9 | Los dos atacan, el rival pierde una reserva |
| Roselle y Goku | Emboscada aérea | Los dos atacan, el rival pierde la mitad del ki |
| Roselle y Comfey | Emboscada aérea | Los dos atacan, el rival pierde la mitad del ki |
| Comfey y Lavender | Emboscada venenosa | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Comfey y Goku | Última ofensiva del Universo 9 | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Chappil y Goku | Escamas de metal | Los dos atacan, 15 % más de daño |
| Chappil y Bergamo | Escamas y colmillos | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Chappil y Vegeta | Escamas de metal | Los dos atacan, 15 % más de daño |
| Rumsshi y Obuni | La fe de un dios | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Rumsshi y Gowasu | Dioses del Universo 10 | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Kus y Wiss | La hermana mayor | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Gowasu y Kus | Dioses del Universo 10 | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Gowasu y Goku Black | El aprendiz perdido | Los dos atacan, recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Lilibeu y Dyspo | Vuelo interceptado | Los dos atacan, el rival pierde la mitad del ki |
| Lilibeu y Obuni | Alas del Universo 10 | Los dos atacan, recuperan un tercio del ki |
| Murichim y Dyspo | Músculo contra velocidad | Los dos atacan, 15 % más de daño |
| Murichim y Obuni | Guerreros del Universo 10 | Los dos atacan, recuperan un tercio del ki |
| Rubalt y Lilibeu | Guerreros del Universo 10 | Los dos atacan, recuperan un tercio del ki |
| Rubalt y C-17 | El más disciplinado | Los dos atacan, el rival pierde la mitad del ki |
| Napapa y Basil | Sumo universal | Los dos atacan, 15 % más de daño |
| Napapa y Goku | Sumo universal | Los dos atacan, 15 % más de daño |
| Murisam y Frost | Trampa en la arena | Los dos atacan, el rival pierde una reserva |
| Murisam y Zircor | Fuerza del Universo 10 | Los dos atacan, 15 % más de daño |
| Zircor y Murichim | Fuerza del Universo 10 | Los dos atacan, 15 % más de daño |
| Jilcol y Goku | Dentellada del Universo 10 | Los dos atacan, el rival pierde la mitad del ki |
| Jilcol y Murisam | Dentellada del Universo 10 | Los dos atacan, el rival pierde la mitad del ki |
| Dium y Vegeta | Mazazo del Universo 10 | Los dos atacan, 15 % más de daño |
| Dium y Methiop | Mazazo del Universo 10 | Los dos atacan, 15 % más de daño |
| Methiop y Goku | Puños del Universo 10 | Los dos atacan, 15 % más de daño |
| Methiop y Napapa | Puños del Universo 10 | Los dos atacan, 15 % más de daño |
| Kahseral y Jiren | Capitán de las Tropas | Los dos atacan, 15 % más de daño, recuperan un 5 % de vida |
| Kahseral y C-17 | Hojas de justicia | Los dos atacan, el rival pierde la mitad del ki |
| Kahseral y Toppo | Capitán de las Tropas | Los dos atacan, 15 % más de daño, recuperan un 5 % de vida |
| Cocotte y C-18 | Zona cerrada | Los dos atacan, el rival pierde una reserva |
| Cocotte y Caulifla | Zona cerrada | Los dos atacan, el rival pierde una reserva |
| Cocotte y Jiren | Barrera de justicia | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Tupper y C-18 | Peso de roca | Los dos atacan, 15 % más de daño |
| Tupper y Krilin | Peso de roca | Los dos atacan, 15 % más de daño |
| Tupper y Zoire | Tropas de asalto justicieras | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Zoire y Kunshi | Tropas de asalto justicieras | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Zoire y Kale | Contra la berserker | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Kettle y Kale | Contra la berserker | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Kettle y Kahseral | Fuego de cobertura | Los dos atacan, el rival pierde la mitad del ki |
| Vewon y Kale | Contra la berserker | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Vewon y Toppo | Fuego de cobertura | Los dos atacan, el rival pierde la mitad del ki |
| Kunshi y Dyspo | Hilos de justicia | Los dos atacan, el rival pierde una reserva |
| Kunshi y Goku | Hilos de justicia | Los dos atacan, el rival pierde una reserva |
| Marcarita y Wiss | Risas de ángel | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Marcarita y Toppo | El payaso y la justicia | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Giin y Bills | Dioses exentos | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Martinu y Wiss | Ángeles exentos | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Iwan y Bills | Dioses exentos | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Awamo y Wiss | Ángeles exentos | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Sour y Wiss | Consejo de ángeles | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Camparri y Wiss | Consejo de ángeles | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Xeniloum y Eleim | Ultra Armaduras del Universo 19 | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Phipsil y Eleim | Ultra Armaduras del Universo 19 | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Phipsil y Xeniloum | Ultra Armaduras del Universo 19 | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Xeniloum y Vegetto | Visitantes del Multiverso | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Eleim y Vegetto | Visitantes del Multiverso | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Phipsil y Goku | Visitantes del Multiverso | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Xxi y Vegetto | Combate del Multiverso | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Xxi y Goku | Combate del Multiverso | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Xxi y Gohan | Combate del Multiverso | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Hanasia y Bardock | Sangre saiyan del Universo 3 | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Hanasia y Vegeta | Reina y príncipe | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Hanasia y Rey Vegeta | Reina y rey | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Hanasia y Goku | Reina y clase baja | Los dos atacan, 15 % más de daño |
| Mary y Goku | Demasiado perfecta | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Mary y Vegeta | Demasiado perfecta | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Jet y Goku | Combate del Multiverso | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Jet y Syd | Dúo del Universo 6 | Los dos atacan, el rival pierde la mitad del ki |
| Syd y Goku | Combate del Multiverso | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Syd y Vegeta | Combate del Multiverso | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Chrono y Hit | Tiempo contra tiempo | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Chrono y Trunks | Viajeros del tiempo | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Neko y Goku | Trato de gatos | Los dos atacan, 15 % más de daño, recuperan un 5 % de vida |
| Neko y Vegeta | El gato y el príncipe | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Neko y Buu | Dos Majin muy raros | Los dos atacan, recuperan un 5 % de vida |
| Toribot y Goku | El dibujante | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Toribot y Arale | Visita del creador | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Toribot y Neko | Visita del creador | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Preecho y Goku | Combate del Multiverso | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Preecho y Jiren | Combate del Multiverso | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Nigrissi y Goku | Combate del Multiverso | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Nigrissi y Ribrianne | Combate del Multiverso | Los dos atacan, recuperan un 5 % de vida, el rival pierde la mitad del ki |
| Carmine y Gamma | Puntería de la Cinta Roja | Los dos atacan, el rival pierde la mitad del ki |
| Carmine y Pan | Secuestro fallido | Los dos atacan, el rival pierde una reserva |
| Magenta y Gero | Herencia de la Cinta Roja | Los dos atacan, recuperan un tercio del ki, 15 % más de daño |
| Carmine y Piccolo | Infiltrado en la base | Los dos atacan, el rival pierde la mitad del ki |
| Magenta y Piccolo | Infiltrado en la base | Los dos atacan, el rival pierde la mitad del ki |
| Beta y Piccolo | Infiltrado en la base | Los dos atacan, el rival pierde la mitad del ki |
| Beta y Gohan | Prototipo de héroe | Los dos atacan, el rival pierde la mitad del ki |
| Macki y Vegeta | Asalto en Cereal | Los dos atacan, el rival pierde la mitad del ki |
| Macki y Goku | Asalto en Cereal | Los dos atacan, el rival pierde la mitad del ki |
| Macki y Freezer | Socios del crimen | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Gas y Freezer | Socios del crimen | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Barbarian y Jaco | El caso Watagash | Los dos atacan, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Barbarian y Goten | Fuerza parasitada | Los dos atacan, 15 % más de daño |
| Barbarian y Gohan | Fuerza parasitada | Los dos atacan, 15 % más de daño |
| Watagash y Gohan | El parásito y el héroe | Los dos atacan, 15 % más de daño, absorben un 10 % de vida |
| Watagash y Gotenks | El parásito y la fusión | Los dos atacan, 15 % más de daño, absorben un 10 % de vida |
| Spice y Gohan | El rapto de Gohan | Los dos atacan, el rival pierde la mitad del ki |
| Spice y Piccolo | Ataque al castillo | Los dos atacan, el rival pierde la mitad del ki |
| Spice y Krilin | Ataque al castillo | Los dos atacan, el rival pierde la mitad del ki |
| Yurin y Tenshinhan | Compañeros de la Grulla | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Yurin y Roshi | Magia del sello | Los dos atacan, el rival pierde una reserva |
| Yurin y Chaoz | Compañeros de la Grulla | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Yurin y Goku | Encuentro inesperado | Los dos atacan, el rival pierde la mitad del ki |
| Future Mai y Goku | Resistencia del futuro | Los dos atacan, recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Future Mai y Vegeta | Resistencia del futuro | Los dos atacan, recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Future Mai y Gohan Futuro | Resistencia del futuro | Los dos atacan, recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Future Mai y Goku Black | Bala trampa | Los dos atacan, el rival pierde una reserva |
| Future Yajirobe y Trunks | Resistencia del futuro | Los dos atacan, recuperan un 5 % de vida, 25 % más de daño si uno está casi sin vida |
| Muesli y Penne | Vida de campeones | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Muesli y Goku | Un día tranquilo | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Muesli y Satan | Un día tranquilo | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Penne y Satan | Un día tranquilo | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Penne y Goku | Un día tranquilo | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Penne y Monaka | Mensajeros sin poder | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Redict y Goku | Choque inesperado | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Redict y Vegeta | Choque inesperado | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Redict y Trunks | Choque inesperado | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Cellbuzer y Cell | Suma de villanos | Los dos atacan, absorben un 10 % de vida, 15 % más de daño |
| Cellbuzer y Freezer | Suma de villanos | Los dos atacan, absorben un 10 % de vida, 15 % más de daño |
| Cellbuzer y Buu | Suma de villanos | Los dos atacan, absorben un 10 % de vida, 15 % más de daño |
| Cellbuzer y Goku | Todos los rivales a la vez | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Fusion Chicas y Goku | Baile de chicas | Los dos atacan, 15 % más de daño, recuperan un 5 % de vida |
| Fusion Chicas y Gotenks | Baile de chicas | Los dos atacan, 15 % más de daño, recuperan un 5 % de vida |
| Fusion Chicas y Videl | Baile de chicas | Los dos atacan, 15 % más de daño, recuperan un 5 % de vida |
| Fusion Chicas y C-18 | Baile de chicas | Los dos atacan, 15 % más de daño, recuperan un 5 % de vida |
| Kirano y New Hope | La nueva esperanza | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Vegeta Black y Trunks | El padre equivocado | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Vegeta Black y Goku | Rosé contra azul | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vegeta Black y Vegeta | Reflejo del príncipe | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vegeta Black y Zamas | Plan Cero Saiyans | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Salaga y Goku | Corrupción de Sadala | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Salaga y Vegeta | Corrupción de Sadala | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Salaga y Dromel | Generales de Sadala | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Doola y Goku | Sacrificio demoníaco | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Doola y Vegeta | Sacrificio demoníaco | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Doola y Dabura | Sacrificio demoníaco | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Doola y Broly | Sacrificio demoníaco | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Dromel y Bills | Aprendices de destructor | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Amaron y Bills | Aprendices de destructor | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Dromel y Vegeta | Aprendices de destructor | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Amaron y Vegeta | Aprendices de destructor | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Amaron y Caulifla | Furia desatada | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Pepino y Goku | La armadura Kebia | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Pepino y Vegeta | La armadura Kebia | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Pepino y Broly | La armadura Kebia | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Rey Sadala y Caulifla | Heredera de Sadala | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Rey Sadala y Kale | Heredera de Sadala | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Rey Sadala y Broly | Los primeros legendarios | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Rey Sadala y Shallot | Saiyans de la antigüedad | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Rey Sadala y Rey Vegeta | Dos coronas saiyans | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vados y Goku | Lección de Vados | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Vados y Hit | Lección de Vados | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Vados y Cabba | Lección de Vados | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Vados y Caulifla | Lección de Vados | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Paragus y Vegeta | Una venganza paciente | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Paragus y Goku | Una venganza paciente | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Paragus y Freezer | Trato con el emperador | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Cheelai y Freezer | El rastreador robado | Los dos atacan, recuperan un 5 % de vida, el rival pierde una reserva |
| Sorbet y Gohan | Disparo por la espalda | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Sorbet y Goku | Disparo por la espalda | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Shisame y Piccolo | Invasión de los mil | Los dos atacan, 15 % más de daño |
| Shisame y Roshi | Invasión de los mil | Los dos atacan, 15 % más de daño |
| Tagoma y Gohan | Veterano cruel | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Tagoma y Ginyu | Cuerpo prestado | Los dos atacan, 15 % más de daño, el rival pierde una reserva |
| Tagoma y Gotenks | Un cabezazo oportuno | Los dos atacan, el rival pierde una reserva |
| C-17 y C-18 Super | Ráfaga de energía infinita | Los dos atacan, recuperan un tercio del ki, el ayudante recupera su reserva |
| Majin Duu y Vegeta | Majin contra príncipe | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vegetto y Gogeta | Las dos fusiones | Los dos atacan, 15 % más de daño |
| Kefla y Vegetto | Potara de dos universos | Los dos atacan, 15 % más de daño |
| Kefla y Goku | Choque de universos | Los dos atacan, 15 % más de daño |
| Gotenks y Piccolo | Entrenamiento en la Habitación | Los dos atacan, recuperan un tercio del ki |
| Gotenks y Gohan | Hermanos mayores y menores | Los dos atacan, 15 % más de daño |
| Gotenks y Buu | Batalla en la Habitación | Los dos atacan, el rival pierde la mitad del ki |
| Goku y Gohan | Kamehameha padre e hijo | Los dos atacan, 15 % más de daño |
| Goku y Vegeta | Destello Final Kamehameha | Los dos atacan, 15 % más de daño |
| Vegeta y Trunks | Destello padre e hijo | Los dos atacan, 15 % más de daño |
| Goten y Trunks | Ataque de los mejores amigos | Los dos atacan, recuperan un tercio del ki |
| C-17 y C-18 | Ráfaga de energía infinita | Los dos atacan, recuperan un tercio del ki, el ayudante recupera su reserva |
| Piccolo y Gohan | Masenko del maestro | Los dos atacan, el rival pierde la mitad del ki |
| Goku y Krilin | Kamehameha de la escuela Tortuga | Los dos atacan, recuperan un tercio del ki |
| Caulifla y Kale | Hermanas del Universo 6 | Los dos atacan, 15 % más de daño |
| Goku y Goten | Kamehameha en familia | Los dos atacan, recuperan un 5 % de vida |
| Gohan y Goten | Kamehameha de los hermanos | Los dos atacan, recuperan un tercio del ki |
| Gohan y Pan | Kamehameha padre e hija | Los dos atacan, recuperan un 5 % de vida |
| Goku y Pan | Kamehameha de abuelo y nieta | Los dos atacan, recuperan un 5 % de vida |
| Videl y Pan | Madre e hija | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Pan y Trunks | Viaje por las estrellas | Los dos atacan, recuperan un tercio del ki |
| Pan y Satan | Orgullo del abuelo | Los dos atacan, recuperan un 5 % de vida, el ayudante recupera su reserva |
| Piccolo y Pan | Niñera namekiana | Los dos atacan, recuperan un 5 % de vida |
| Vegeta y Bra | La niña de sus ojos | Los dos atacan, recuperan un 5 % de vida |
| Trunks y Bra | Herederos de la Corporación Cápsula | Los dos atacan, recuperan un tercio del ki |
| Pan y Bra | Nueva generación | Los dos atacan, recuperan un tercio del ki |
| Gohan y Videl | Los Grandes Saiyaman | Los dos atacan, recuperan un 5 % de vida |
| Goten y Videl | Primera lección de vuelo | Los dos atacan, recuperan un tercio del ki |
| Videl y Satan | Orgullo de la familia Satán | Los dos atacan, recuperan un 5 % de vida, el ayudante recupera su reserva |
| Goku y Milk | Matrimonio Son | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Gohan y Milk | Los deberes, lo primero | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Abuelo Gohan y Goku | Kamehameha del abuelo | Los dos atacan, recuperan un 5 % de vida |
| Abuelo Gohan y Roshi | Maestro y primer alumno | Los dos atacan, recuperan un tercio del ki |
| Goku y Bardock | Lazo de sangre saiyan | Los dos atacan, 15 % más de daño |
| Gohan y Bardock | Abuelo y nieto saiyan | Los dos atacan, 15 % más de daño |
| Goku y Gine | El recuerdo de una madre | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Goku y Raditz | Hermanos de sangre | Los dos atacan, 15 % más de daño |
| Gohan y Raditz | Tío y sobrino | Los dos atacan, el rival pierde la mitad del ki |
| Bardock y Raditz | Padre e hijo de clase baja | Los dos atacan, 15 % más de daño |
| Bardock y Gine | Amor saiyan | Los dos atacan, recuperan un 5 % de vida |
| Bardock y Toma | El escuadrón de Bardock | Los dos atacan, el ayudante recupera su reserva |
| Bardock y Fasha | El escuadrón de Bardock | Los dos atacan, el ayudante recupera su reserva |
| Bardock y Tora | El escuadrón de Bardock | Los dos atacan, el ayudante recupera su reserva |
| Bardock y Borgos | El escuadrón de Bardock | Los dos atacan, el ayudante recupera su reserva |
| Toma y Fasha | El escuadrón de Bardock | Los dos atacan, recuperan un tercio del ki |
| Krilin y C-18 | Matrimonio imparable | Los dos atacan, recuperan un 5 % de vida |
| Vegeta y Tarble | Príncipes de los saiyans | Los dos atacan, recuperan un tercio del ki |
| Vegeta y Cabba | Orgullo de maestro saiyan | Los dos atacan, recuperan un tercio del ki |
| Caulifla y Cabba | Saiyans del Universo 6 | Los dos atacan, recuperan un tercio del ki |
| Kale y Cabba | Saiyans del Universo 6 | Los dos atacan, recuperan un tercio del ki |
| Goku y Caulifla | Lección de Super Saiyan | Los dos atacan, recuperan un tercio del ki |
| Goku y Uub | Maestro y heredero | Los dos atacan, recuperan un tercio del ki |
| Uub y Buu | La otra mitad | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Pan y Uub | Los alumnos de Goku | Los dos atacan, recuperan un tercio del ki |
| Goku y Roshi | Kamehameha del maestro | Los dos atacan, recuperan un tercio del ki |
| Krilin y Roshi | Lección de la Tortuga | Los dos atacan, recuperan un tercio del ki |
| Yamcha y Roshi | Lección de la Tortuga | Los dos atacan, recuperan un tercio del ki |
| Mutaito y Roshi | La técnica del sello | Los dos atacan, el rival pierde la mitad del ki |
| Goku y Yamcha | Viejos rivales del desierto | Los dos atacan, recuperan un tercio del ki |
| Goku y Tenshinhan | Finalistas del Torneo | Los dos atacan, el rival pierde la mitad del ki |
| Goku y Yajirobe | Compañeros de Karin | Los dos atacan, recuperan un 5 % de vida |
| Goku y Arale | Encuentro en Villa Pingüino | Los dos atacan, 15 % más de daño |
| Goku y Popo | Entrenamiento en el Palacio | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Goku y Nam | Honor en la arena | Los dos atacan, recuperan un tercio del ki |
| Tenshinhan y Chaoz | Kikoho de la escuela Grulla | Los dos atacan, el rival pierde la mitad del ki |
| Tenshinhan y Yamcha | Guerreros de la Tierra | Los dos atacan, recuperan un tercio del ki |
| Tenshinhan y Krilin | Escuelas rivales | Los dos atacan, el rival pierde la mitad del ki |
| Tenshinhan y Roshi | Paz entre escuelas | Los dos atacan, recuperan un 5 % de vida |
| Tenshinhan y Tao | Alumno y maestro asesino | Los dos atacan, el rival pierde la mitad del ki |
| Yamcha y Chaoz | Alumnos de Kaio | Los dos atacan, recuperan un tercio del ki |
| Krilin y Chaoz | Duelo de cálculo | Los dos atacan, recuperan un tercio del ki |
| Krilin y Yamcha | Discípulos de la Tortuga | Los dos atacan, recuperan un tercio del ki |
| Krilin y Gohan | Supervivientes de Namek | Los dos atacan, recuperan un 5 % de vida |
| Krilin y Vegeta | Tregua en Namek | Los dos atacan, el rival pierde la mitad del ki |
| Vegeta y Gohan | Orgullo contra Célula | Los dos atacan, 15 % más de daño |
| Goku y Trunks | Viajero del tiempo | Los dos atacan, recuperan un tercio del ki |
| Gohan y Trunks | Entrenamiento de media saiyans | Los dos atacan, recuperan un tercio del ki |
| Goku y Satan | El verdadero campeón | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Satan y Buu | Amigos del alma | Los dos atacan, recuperan un 5 % de vida, el ayudante recupera su reserva |
| Goku y Buu | Pelea y pasteles | Los dos atacan, recuperan un 5 % de vida |
| Goku y Piccolo | Rivales de siempre | Los dos atacan, el rival pierde la mitad del ki |
| Piccolo y Nail | Fusión de almas namek | Los dos atacan, recuperan un 5 % de vida |
| Piccolo y Kami | Dos mitades | Los dos atacan, recuperan un tercio del ki |
| Piccolo y Rey Demonio | Herencia demoníaca | Los dos atacan, el rival pierde la mitad del ki |
| Piccolo y Daimaoh | Herencia demoníaca | Los dos atacan, el rival pierde la mitad del ki |
| Rey Demonio y Drum | Hijos del Rey Demonio | Los dos atacan, el rival pierde la mitad del ki |
| Rey Demonio y Tambourine | Hijos del Rey Demonio | Los dos atacan, el rival pierde la mitad del ki |
| Tambourine y Drum | Hijos del Rey Demonio | Los dos atacan, el rival pierde la mitad del ki |
| Saonel y Pirina | Guerreros de Namek 6 | Los dos atacan, recuperan un 5 % de vida |
| Piccolo y Saonel | Namek de dos universos | Los dos atacan, recuperan un 5 % de vida |
| Piccolo y Pirina | Namek de dos universos | Los dos atacan, recuperan un 5 % de vida |
| Piccolo y Krilin | Tensión en el Palacio | Los dos atacan, el rival pierde la mitad del ki |
| Piccolo y Tenshinhan | Defensa del Palacio | Los dos atacan, el rival pierde la mitad del ki |
| Piccolo y C-17 | Defensores de la Tierra | Los dos atacan, el rival pierde la mitad del ki |
| Goku y King Kai | Lección de Kaio | Los dos atacan, recuperan un tercio del ki, 15 % más de daño |
| Goku y Paikuhan | Campeones del Otro Mundo | Los dos atacan, 15 % más de daño |
| Goku y Kaiosama | La ayuda de los dioses | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Goku y Kibitoshin | La ayuda de los dioses | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Gohan y Kaiosama | La Espada Z | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Gohan y Kibitoshin | La Espada Z | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Freezer y Cooler | Hermanos del clan Frío | Los dos atacan, el rival pierde la mitad del ki |
| Freezer y Cold | Padre e hijo del clan Frío | Los dos atacan, el rival pierde la mitad del ki |
| Cooler y Cold | Imperio del clan Frío | Los dos atacan, el rival pierde la mitad del ki |
| Freezer y Frost | Emperadores de dos universos | Los dos atacan, el rival pierde la mitad del ki |
| Freezer y Ginyu | Su mejor capitán | Los dos atacan, el ayudante recupera su reserva |
| Freezer y Sorbet | Resurrección | Los dos atacan, recuperan un 5 % de vida, el rival pierde la mitad del ki |
| Freezer y Tagoma | Entrenamiento cruel | Los dos atacan, 15 % más de daño |
| Freezer y Zarbon | Escoltas de Freezer | Los dos atacan, el ayudante recupera su reserva |
| Freezer y Dodoria | Escoltas de Freezer | Los dos atacan, el ayudante recupera su reserva |
| Zarbon y Dodoria | Escoltas de Freezer | Los dos atacan, el rival pierde la mitad del ki |
| Zarbon y Cui | Ejército de Freezer | Los dos atacan, el rival pierde la mitad del ki |
| Dodoria y Cui | Ejército de Freezer | Los dos atacan, el rival pierde la mitad del ki |
| Dodoria y Appule | Ejército de Freezer | Los dos atacan, el rival pierde la mitad del ki |
| Cooler y Salza | El Escuadrón Acorazado | Los dos atacan, el ayudante recupera su reserva |
| Salza y Dore | El Escuadrón Acorazado | Los dos atacan, el rival pierde la mitad del ki |
| Salza y Neiz | El Escuadrón Acorazado | Los dos atacan, el rival pierde la mitad del ki |
| Dore y Neiz | El Escuadrón Acorazado | Los dos atacan, el rival pierde la mitad del ki |
| Burter y Jeice | Cometa púrpura | Los dos atacan, recuperan un tercio del ki |
| Ginyu y Jeice | Fuerzas Especiales Ginyu | Los dos atacan, el rival pierde la mitad del ki |
| Ginyu y Burter | Fuerzas Especiales Ginyu | Los dos atacan, el rival pierde la mitad del ki |
| Ginyu y Recoome | Fuerzas Especiales Ginyu | Los dos atacan, el rival pierde la mitad del ki |
| Ginyu y Guldo | Fuerzas Especiales Ginyu | Los dos atacan, el rival pierde la mitad del ki |
| Recoome y Burter | Fuerzas Especiales Ginyu | Los dos atacan, el rival pierde la mitad del ki |
| Recoome y Jeice | Fuerzas Especiales Ginyu | Los dos atacan, el rival pierde la mitad del ki |
| Recoome y Guldo | Fuerzas Especiales Ginyu | Los dos atacan, el rival pierde la mitad del ki |
| Burter y Guldo | Fuerzas Especiales Ginyu | Los dos atacan, el rival pierde la mitad del ki |
| Jeice y Guldo | Fuerzas Especiales Ginyu | Los dos atacan, el rival pierde la mitad del ki |
| Vegeta y Nappa | Élite saiyan | Los dos atacan, 15 % más de daño |
| Nappa y Raditz | Invasores saiyans | Los dos atacan, el rival pierde la mitad del ki |
| Vegeta y Raditz | Invasores saiyans | Los dos atacan, el rival pierde la mitad del ki |
| Nappa y Saibaiman | Cosecha de Saibaiman | Los dos atacan, el rival pierde la mitad del ki |
| Saibaiman y Saibaiman | Cosecha de Saibaiman | Los dos atacan, el rival pierde la mitad del ki |
| Turles y Goku | La misma cara | Los dos atacan, 15 % más de daño |
| Turles y Crusher | El Ejército Trituradora | Los dos atacan, recuperan un tercio del ki |
| Turles y Bardock | Saiyans de clase baja | Los dos atacan, 15 % más de daño |
| Cell y Cell Jr | Perfección en familia | Los dos atacan, 15 % más de daño |
| Cell y C-17 | Absorción perfecta | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Cell y C-18 | Absorción perfecta | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Cell y Freezer | Los villanos del infierno | Los dos atacan, el rival pierde la mitad del ki |
| Cell y Gero | La obra maestra | Los dos atacan, recuperan un tercio del ki, 15 % más de daño |
| C-16 y C-17 | Los androides de Gero | Los dos atacan, recuperan un tercio del ki |
| C-16 y C-18 | Los androides de Gero | Los dos atacan, recuperan un tercio del ki |
| C-16 y Gohan | Protege la vida que amo | Los dos atacan, 15 % más de daño |
| Gero y C-19 | Drenaje de energía | Los dos atacan, el rival pierde la mitad del ki, recuperan un 5 % de vida |
| C-13 y C-14 | Trío de androides | Los dos atacan, el rival pierde la mitad del ki |
| C-13 y C-15 | Trío de androides | Los dos atacan, el rival pierde la mitad del ki |
| C-14 y C-15 | Trío de androides | Los dos atacan, el rival pierde la mitad del ki |
| C-8 y Goku | El amigo de la montaña | Los dos atacan, recuperan un 5 % de vida |
| Gamma C-1 y Gamma C-2 | Doble Gamma | Los dos atacan, recuperan un tercio del ki |
| Gamma y Piccolo | Superhéroes | Los dos atacan, 15 % más de daño |
| Gamma y Gohan | Superhéroes | Los dos atacan, 15 % más de daño |
| Dabura y Babidi | Magia del mundo demonio | Los dos atacan, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Babidi y Buu | Conjuro de Majin | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Babidi y Vegeta | Orgullo Majin | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Babidi y Spopovich | Los siervos de Babidi | Los dos atacan, el rival pierde la mitad del ki, el ayudante recupera su reserva |
| Spopovich y Yamu | Ladrones de energía | Los dos atacan, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Pui y Yakon | La nave de Babidi | Los dos atacan, el rival pierde la mitad del ki |
| Dabura y Buu | Bajo el mismo sello | Los dos atacan, el rival pierde la mitad del ki |
| Janemba y Dabura | Puertas del infierno | Los dos atacan, el rival pierde la mitad del ki |
| Towa y Mira | Los señores del tiempo | Los dos atacan, el rival pierde la mitad del ki |
| Mira y Fuu | Experimento oscuro | Los dos atacan, 15 % más de daño |
| Towa y Fuu | Experimento oscuro | Los dos atacan, el rival pierde la mitad del ki |
| Towa y Dabura | Hermanos del mundo demonio | Los dos atacan, el rival pierde la mitad del ki |
| Bojack y Zangya | Piratas galácticos | Los dos atacan, el rival pierde la mitad del ki |
| Bojack y Kogu | Piratas galácticos | Los dos atacan, el rival pierde la mitad del ki |
| Bojack y Bido | Piratas galácticos | Los dos atacan, el rival pierde la mitad del ki |
| Bojack y Bujin | Piratas galácticos | Los dos atacan, el rival pierde la mitad del ki |
| Garlic y Spice | Los demonios de Garlic | Los dos atacan, el rival pierde la mitad del ki |
| Slug y Clan | El clan de Slug | Los dos atacan, el rival pierde la mitad del ki |
| Goku Daima y Glorio | Rumbo al Mundo de los Demonios | Los dos atacan, recuperan un tercio del ki |
| Glorio y Vegeta | Rumbo al Mundo de los Demonios | Los dos atacan, recuperan un tercio del ki |
| Broly y Paragus | Ira heredada | Los dos atacan, 15 % más de daño, el ayudante recupera su reserva |
| Broly y Cheelai | Los exiliados de Vampa | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Goku y Broly | Saiyans sin límite | Los dos atacan, 15 % más de daño |
| Vegeta y Broly | Sangre de élite | Los dos atacan, 15 % más de daño |
| Shenron y Shenron | Dragones oscuros | Los dos atacan, el rival pierde la mitad del ki |
| Rilld y Rilld | Metal de M-2 | Los dos atacan, recuperan un tercio del ki |
| Goku y C-17 | Últimos del Universo 7 | Los dos atacan, recuperan un tercio del ki |
| Goku y Freezer | Alianza del Torneo del Poder | Los dos atacan, 15 % más de daño |
| Freezer y C-17 | Trampa del Universo 7 | Los dos atacan, el rival pierde la mitad del ki |
| Goku y Jiren | Rivales del Torneo | Los dos atacan, 15 % más de daño |
| Goku y Hit | Asesino y guerrero | Los dos atacan, el rival pierde la mitad del ki |
| Hit y Cabba | Campeones del Universo 6 | Los dos atacan, recuperan un tercio del ki |
| Hit y Jiren | Tiempo y fuerza | Los dos atacan, el rival pierde la mitad del ki |
| Vegeta y Magetta | Metal y orgullo | Los dos atacan, el rival pierde la mitad del ki |
| Magetta y Botamo | Muralla del Universo 6 | Los dos atacan, recuperan un 5 % de vida |
| Frost y Cabba | Equipo del Universo 6 | Los dos atacan, el rival pierde la mitad del ki |
| Bills y Wiss | Destrucción angelical | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Champa y Vados | Destrucción del Universo 6 | Los dos atacan, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Bills y Champa | Dioses gemelos | Los dos atacan, el rival pierde la mitad del ki |
| Wiss y Vados | Hermanos ángeles | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Goku y Wiss | Entrenamiento divino | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Vegeta y Bills | Camino de la destrucción | Los dos atacan, el rival pierde la mitad del ki |
| Vegeta y Wiss | Entrenamiento divino | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Goku y Merus | El sacrificio del ángel | Los dos atacan, recuperan un 5 % de vida |
| Merus y Jaco | Patrulla Galáctica | Los dos atacan, recuperan un tercio del ki |
| Goku y Granolah | Contra los Heeter | Los dos atacan, 15 % más de daño |
| Vegeta y Granolah | Contra los Heeter | Los dos atacan, 15 % más de daño |
| Gas y Macki | El clan Heeter | Los dos atacan, el rival pierde la mitad del ki |
| Moro y Saganbo | Los presos de Moro | Los dos atacan, el rival pierde la mitad del ki, recuperan un 5 % de vida |
| Jiren y Toppo | Orgullo de las Tropas | Los dos atacan, 15 % más de daño |
| Jiren y Dyspo | Justicia veloz | Los dos atacan, 15 % más de daño |
| Toppo y Dyspo | Tropas del Orgullo | Los dos atacan, recuperan un tercio del ki |
| Hatchiyack y Lychee | Venganza de los Tsufuru | Los dos atacan, el rival pierde la mitad del ki |
| Cualquier Baby y Lychee | Venganza de los Tsufuru | Los dos atacan, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Cualquier Baby y Hatchiyack | Venganza de los Tsufuru | Los dos atacan, el rival pierde la mitad del ki |
| Wheelo y Kochin | El laboratorio de hielo | Los dos atacan, el rival pierde la mitad del ki |
| Wheelo y Bioguerreros | El laboratorio de hielo | Los dos atacan, el rival pierde la mitad del ki |
| Kochin y Bioguerreros | El laboratorio de hielo | Los dos atacan, el rival pierde la mitad del ki |
| Esbirros de Turles y Esbirros de Turles | El Ejército Trituradora | Los dos atacan, el rival pierde la mitad del ki |
| Hildegarn y Tapion | El monstruo y su prisión | Los dos atacan, 15 % más de daño |
| Hildegarn y Minotia | El monstruo y su prisión | Los dos atacan, 15 % más de daño |
| Hildegarn y Janemba | Terror de película | Los dos atacan, 15 % más de daño |
| Escuadrón de Bardock y Escuadrón de Bardock | El escuadrón de Bardock | Los dos atacan, recuperan un tercio del ki |
| Shorty y Scarface | Saiyans renegados | Los dos atacan, el rival pierde la mitad del ki |
| Abo y Kado | Los gemelos de Freezer | Los dos atacan, recuperan un tercio del ki |
| Abokado y Freezer | Los gemelos de Freezer | Los dos atacan, el rival pierde la mitad del ki |
| Abokado y Tarble | Visita inesperada | Los dos atacan, el rival pierde la mitad del ki |
| Hearts y Cumber | El Núcleo del Mal | Los dos atacan, 15 % más de daño |
| Hearts y Cualquier Black | El Núcleo del Mal | Los dos atacan, el rival pierde la mitad del ki |
| Cumber y Goku | Instinto saiyan primitivo | Los dos atacan, 15 % más de daño |
| Cumber y Vegeta | Instinto saiyan primitivo | Los dos atacan, 15 % más de daño |
| Shallot y Goku | Leyenda saiyan | Los dos atacan, 15 % más de daño |
| Shallot y Vegeta | Leyenda saiyan | Los dos atacan, 15 % más de daño |
| Xicor y Goku | El hijo desconocido | Los dos atacan, 15 % más de daño |
| Luud y Mucchi | El culto de Luud | Los dos atacan, el rival pierde la mitad del ki, 15 % más de daño |
| Super C-17 y Gero | La trampa del infierno | Los dos atacan, el rival pierde la mitad del ki |
| Super C-17 y C-18 | Hermanos separados | Los dos atacan, 15 % más de daño |
| Super C-17 y C-17 | Las dos mitades de 17 | Los dos atacan, recuperan un tercio del ki |
| Gomah y Duu | El Rey Demonio Gomah | Los dos atacan, el rival pierde la mitad del ki |
| Gomah y Glorio | Doble agente | Los dos atacan, el rival pierde la mitad del ki |
| Gomah y Gomah | El Tercer Ojo Maligno | Los dos atacan, 15 % más de daño |
| Kuu y Duu | Los majin de Arinsu | Los dos atacan, recuperan un 5 % de vida |
| Kuu y Buu | Familia Majin | Los dos atacan, recuperan un 5 % de vida |
| Duu y Buu | Familia Majin | Los dos atacan, recuperan un 5 % de vida |
| Tamagami y Tamagami | Guardianes de las bolas | Los dos atacan, 15 % más de daño |
| Tamagami y Goku | La prueba del guardián | Los dos atacan, recuperan un tercio del ki |
| Buu y Buu | Majin multiplicado | Los dos atacan, recuperan un 5 % de vida |
| Buu y Gohan | Fuerza absorbida | Los dos atacan, 15 % más de daño |
| Buu y Gotenks | Fuerza absorbida | Los dos atacan, 15 % más de daño |
| Pilaf y Goku | Viejos conocidos | Los dos atacan, recuperan un tercio del ki |
| Pilaf y Rey Demonio | El que abrió la olla | Los dos atacan, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Pilaf y Pilaf | La banda de Pilaf | Los dos atacan, 15 % más de daño |
| General Blue y Tao | El Ejército de la Cinta Roja | Los dos atacan, el rival pierde la mitad del ki |
| General Blue y C-8 | El Ejército de la Cinta Roja | Los dos atacan, el rival pierde la mitad del ki |
| General Blue y Goku | La cueva del pirata | Los dos atacan, recuperan un tercio del ki |
| Magenta y Carmine | El Ejército de la Cinta Roja | Los dos atacan, el rival pierde la mitad del ki, recuperan un tercio del ki |
| Magenta y Gamma | Los héroes de Magenta | Los dos atacan, recuperan un tercio del ki |
| Magenta y Cell | El arma secreta | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Beta y Gamma | Nueva serie de androides | Los dos atacan, recuperan un tercio del ki |
| Sigma y Rilld | Metal de M-2 | Los dos atacan, recuperan un tercio del ki |
| Devilman y Nam | El torneo de Baba | Los dos atacan, el rival pierde la mitad del ki |
| Devilman y Goku | El torneo de Baba | Los dos atacan, el rival pierde la mitad del ki |
| Monaka y Goku | El más fuerte del universo | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Monaka y Bills | El más fuerte del universo | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Copy Vegeta y Vegeta | Doble copia | Los dos atacan, 15 % más de daño |
| Shisame y Sorbet | Restos del ejército | Los dos atacan, el rival pierde la mitad del ki |
| Shisame y Tagoma | Restos del ejército | Los dos atacan, el rival pierde la mitad del ki |
| Sorbet y Tagoma | Restos del ejército | Los dos atacan, el rival pierde la mitad del ki |
| Shisame y Freezer | Restos del ejército | Los dos atacan, el ayudante recupera su reserva |
| Soldados de Freezer y Soldados de Freezer | Ejército de Freezer | Los dos atacan, el rival pierde la mitad del ki |
| Freezer y Soldados de Freezer | Ejército de Freezer | Los dos atacan, el ayudante recupera su reserva |
| Watagash y Jaco | Caso cerrado | Los dos atacan, recuperan un tercio del ki |
| Watagash y Barbarian | El parásito | Los dos atacan, 15 % más de daño |
| Saiyaman y Videl | Los Grandes Saiyaman | Los dos atacan, recuperan un 5 % de vida |
| Saiyaman y Satan | Héroes de la ciudad | Los dos atacan, recuperan un 5 % de vida |
| Ozaru y Ozaru | Noche de luna llena | Los dos atacan, 15 % más de daño |
| Gran Mono y Gran Mono | Noche de luna llena | Los dos atacan, 15 % más de daño |
| Ozaru y Gran Mono | Noche de luna llena | Los dos atacan, 15 % más de daño |
| Moro y Presos de Moro | Los presos de Moro | Los dos atacan, el rival pierde la mitad del ki, recuperan un 5 % de vida |
| Presos de Moro y Presos de Moro | Los presos de Moro | Los dos atacan, el rival pierde la mitad del ki |
| Gohan y Chaoz | Los pequeños contra Nappa | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Gohan y Yamcha | Pícnic de guerreros | Los dos atacan, recuperan un 5 % de vida |
| Gohan y Tenshinhan | Kikoho de rescate | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gohan y Roshi | Nieto de la Tortuga | Los dos atacan, recuperan un tercio del ki |
| Gohan y C-18 | Compañeros del Universo 7 | Los dos atacan, recuperan un tercio del ki |
| Gohan y C-17 | Compañeros del Universo 7 | Los dos atacan, recuperan un tercio del ki |
| Gohan y Hit | Sincronía en el Torneo | Los dos atacan, 15 % más de daño |
| Gohan y Toppo | Honor de guerreros | Los dos atacan, 15 % más de daño |
| Gohan y Jiren | El precio del potencial | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Gohan y Wiss | Un talento desperdiciado | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Gohan y Bills | Despertar ante un dios | Los dos atacan, 15 % más de daño |
| Gohan y Uub | Los dos elegidos | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Gohan y Tarble | Los saiyans amables | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Gohan y Gine | El nieto que no conoció | Los dos atacan, recuperan un 5 % de vida |
| Gohan y Popo | Tardes en el Palacio | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Gohan y Arale | Empollón y prodigio | Los dos atacan, 15 % más de daño |
| Vegeta y Yamcha | Vieja rivalidad por Bulma | Los dos atacan, el rival pierde la mitad del ki |
| Vegeta y Tenshinhan | Orgullo de dos escuelas | Los dos atacan, 15 % más de daño |
| Vegeta y Roshi | Respeto al viejo maestro | Los dos atacan, recuperan un 5 % de vida |
| Vegeta y Pan | La nieta de Kakarot | Los dos atacan, recuperan un 5 % de vida |
| Vegeta y Videl | Padres de familia | Los dos atacan, recuperan un 5 % de vida |
| Vegeta y Gine | Refugiados de Vegeta | Los dos atacan, recuperan un 5 % de vida |
| Vegeta y Turles | Saiyans sin planeta | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vegeta y Cooler | Cuentas con la familia Frío | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Vegeta y Cold | Cuentas con la familia Frío | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Vegeta y Jeice | Orgullo renacido | Los dos atacan, 15 % más de daño |
| Vegeta y Burter | Orgullo renacido | Los dos atacan, 15 % más de daño |
| Vegeta y Guldo | Corte limpio | Los dos atacan, el rival pierde la mitad del ki |
| Vegeta y Saibaiman | Ejecución ejemplar | Los dos atacan, 15 % más de daño |
| Vegeta y Gero | Caza en el laboratorio | Los dos atacan, el rival pierde la mitad del ki |
| Vegeta y C-16 | Orgullo y calma | Los dos atacan, recuperan un 5 % de vida |
| Vegeta y Dabura | Bajo el control de la M | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Vegeta y Jiren | El orgullo no se rinde | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Vegeta y Toppo | Explosión final contra la destrucción | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Vegeta y Dyspo | Cazar al veloz | Los dos atacan, el rival pierde la mitad del ki |
| Vegeta y Kale | Lección a una berserker | Los dos atacan, 15 % más de daño |
| Vegeta y Kami | Dios y príncipe | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Vegeta y Popo | Sala de entrenamiento | Los dos atacan, recuperan un tercio del ki |
| Vegeta y Hildegarn | Golpe al gigante | Los dos atacan, 15 % más de daño |
| Vegeta y Tapion | Defensa de la ciudad | Los dos atacan, recuperan un 5 % de vida |
| Trunks y Piccolo | Consejo de guerra | Los dos atacan, el rival pierde la mitad del ki |
| Trunks y Krilin | Guardianes de la cápsula | Los dos atacan, recuperan un 5 % de vida |
| Trunks y Tenshinhan | Defensa de los campos | Los dos atacan, recuperan un tercio del ki |
| Trunks y Yamcha | Tregua para Trunks | Los dos atacan, recuperan un 5 % de vida |
| Trunks y Gero | Destruir el laboratorio | Los dos atacan, el rival pierde una reserva |
| Trunks y Dabura | Impedir el despertar | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Trunks y Babidi | Impedir el despertar | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Trunks y Kaiosama | Discípulo del Kaio-shin | Los dos atacan, recuperan un tercio del ki |
| Trunks y C-13 | Batalla en el hielo | Los dos atacan, el rival pierde la mitad del ki |
| Trunks y Towa | Patrulla del tiempo | Los dos atacan, recuperan un tercio del ki |
| Trunks y Mira | Patrulla del tiempo | Los dos atacan, recuperan un tercio del ki |
| Trunks y Fuu | Un hermano extraño | Los dos atacan, el rival pierde la mitad del ki |
| Trunks y Cumber | Prisión planetaria | Los dos atacan, 15 % más de daño |
| Trunks y Hearts | Prisión planetaria | Los dos atacan, 15 % más de daño |
| Trunks y Videl | Equipo del torneo | Los dos atacan, recuperan un 5 % de vida |
| Trunks y Satan | El campeón juvenil | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Trunks y Uub | Viaje pendiente | Los dos atacan, recuperan un tercio del ki |
| Trunks y Bardock | Saiyans fuera de su tiempo | Los dos atacan, 15 % más de daño |
| Trunks y Rey Vegeta | El nieto del rey | Los dos atacan, 15 % más de daño |
| Goten y C-18 | Combate enmascarado | Los dos atacan, el rival pierde la mitad del ki |
| Goten y Krilin | Pequeños Kamehameha | Los dos atacan, recuperan un tercio del ki |
| Goten y Piccolo | Maestro del Palacio | Los dos atacan, recuperan un tercio del ki |
| Goten y Roshi | El último alumno | Los dos atacan, recuperan un tercio del ki |
| Goten y Bardock | El vivo retrato | Los dos atacan, 15 % más de daño |
| Goten y Buu | El pequeño fantasma | Los dos atacan, 15 % más de daño |
| Goten y Pan | Tío y sobrina | Los dos atacan, recuperan un 5 % de vida |
| Goten y Bra | Amigos de la familia | Los dos atacan, recuperan un 5 % de vida |
| Goten y Tarble | Visita en casa de Satán | Los dos atacan, recuperan un 5 % de vida |
| Goten y Satan | Fiesta del campeón | Los dos atacan, recuperan un 5 % de vida |
| Goten y Raditz | El sobrino desconocido | Los dos atacan, 15 % más de daño |
| Goten y Bills | Una siesta interrumpida | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Goten y Wiss | Postre para el ángel | Los dos atacan, recuperan un 5 % de vida |
| Goku y C-18 | Revancha pendiente | Los dos atacan, 15 % más de daño |
| Goku y C-14 | Batalla en el hielo | Los dos atacan, 15 % más de daño |
| Goku y C-15 | Batalla en el hielo | Los dos atacan, 15 % más de daño |
| Goku y Cold | Honor ante el rey | Los dos atacan, 15 % más de daño |
| Goku y Zarbon | Lo que Namek no vio | Los dos atacan, 15 % más de daño |
| Goku y Guldo | Tiempo detenido | Los dos atacan, el rival pierde una reserva |
| Goku y Nappa | Más de ocho mil | Los dos atacan, 15 % más de daño |
| Goku y Saibaiman | Entrenamiento de Kaio | Los dos atacan, recuperan un tercio del ki |
| Goku y Dabura | Reyes de dos mundos | Los dos atacan, 15 % más de daño |
| Goku y Babidi | Mente limpia | Los dos atacan, el rival pierde una reserva |
| Goku y Nail | Relevo en Namek | Los dos atacan, recuperan un 5 % de vida |
| Goku y Chaoz | Finalistas de otra época | Los dos atacan, recuperan un tercio del ki |
| Goku y Bra | Viejo amigo de la familia | Los dos atacan, recuperan un 5 % de vida |
| Goku y Videl | Suegro despistado | Los dos atacan, recuperan un 5 % de vida |
| Goku y Cabba | Lección del Universo 7 | Los dos atacan, recuperan un tercio del ki |
| Goku y Toppo | Prueba de Zeno | Los dos atacan, 15 % más de daño |
| Goku y Dyspo | Velocidad del Orgullo | Los dos atacan, recuperan un tercio del ki |
| Goku y Champa | Apuesta de cocineros | Los dos atacan, recuperan un 5 % de vida |
| Goku y Luud | Dentro de la máquina | Los dos atacan, el rival pierde una reserva |
| Goku y Towa | Intrusos en la historia | Los dos atacan, el rival pierde la mitad del ki |
| Goku y Hearts | El Núcleo contra el cielo | Los dos atacan, 15 % más de daño |
| Goku y Spopovich | Limpieza del torneo | Los dos atacan, 15 % más de daño |
| Goku y Shisame | Calentamiento | Los dos atacan, recuperan un tercio del ki |
| Goku y Rey Vegeta | El rey y el soldado raso | Los dos atacan, 15 % más de daño |
| Piccolo y Roshi | El hijo del demonio y el maestro | Los dos atacan, el rival pierde la mitad del ki |
| Piccolo y Yamcha | Defensa de la Tierra | Los dos atacan, recuperan un tercio del ki |
| Piccolo y C-16 | Vigilantes silenciosos | Los dos atacan, recuperan un 5 % de vida |
| Piccolo y C-18 | Defensa del Palacio | Los dos atacan, el rival pierde la mitad del ki |
| Piccolo y Vegetto | Fe en la fusión | Los dos atacan, recuperan un tercio del ki |
| Piccolo y Bills | Dioses y guardianes | Los dos atacan, recuperan un tercio del ki |
| Piccolo y Satan | Terapia del campeón | Los dos atacan, recuperan un 5 % de vida |
| Piccolo y Magetta | Resistencia y vapor | Los dos atacan, el rival pierde la mitad del ki |
| Piccolo y Uub | Fuerza y estrategia | Los dos atacan, recuperan un tercio del ki |
| Piccolo y Videl | Tutor de la familia | Los dos atacan, recuperan un 5 % de vida |
| Piccolo y Bra | Niñera de guardia | Los dos atacan, recuperan un 5 % de vida |
| Krilin y C-17 | Cuñados | Los dos atacan, recuperan un 5 % de vida |
| Krilin y Satan | Policía y campeón | Los dos atacan, recuperan un 5 % de vida |
| Krilin y Pan | Padrino de la Tortuga | Los dos atacan, recuperan un 5 % de vida |
| Krilin y Recoome | Paliza en Namek | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Krilin y Spopovich | Trampa en el Torneo | Los dos atacan, el rival pierde la mitad del ki |
| Krilin y Jaco | Agentes de la ley | Los dos atacan, recuperan un tercio del ki |
| Krilin y Videl | Patrulla de la ciudad | Los dos atacan, recuperan un 5 % de vida |
| Krilin y Gamma | Patrulla de la ciudad | Los dos atacan, recuperan un tercio del ki |
| Krilin y Toppo | Rayo solar justiciero | Los dos atacan, el rival pierde una reserva |
| C-18 y Roshi | La Casa Tortuga | Los dos atacan, recuperan un 5 % de vida |
| C-18 y Yamcha | La Casa Tortuga | Los dos atacan, recuperan un 5 % de vida |
| C-18 y Tenshinhan | Kikoho a Célula | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| C-18 y Freezer | Universo 7 a la fuerza | Los dos atacan, el rival pierde la mitad del ki |
| C-18 y Pan | Tía de acero | Los dos atacan, recuperan un 5 % de vida |
| C-18 y Bra | Moda y puñetazos | Los dos atacan, recuperan un tercio del ki |
| C-17 y Pan | Rebelde y nieta | Los dos atacan, recuperan un tercio del ki |
| C-17 y Hit | Trabajo de profesionales | Los dos atacan, el rival pierde la mitad del ki |
| C-17 y Kefla | Barrera contra Potara | Los dos atacan, recuperan un 5 % de vida |
| C-17 y Tenshinhan | Compañeros del Universo 7 | Los dos atacan, recuperan un tercio del ki |
| C-17 y Roshi | Compañeros del Universo 7 | Los dos atacan, recuperan un tercio del ki |
| C-18 y Jiren | Compañeros por un día | Los dos atacan, recuperan un tercio del ki |
| Tenshinhan y Raditz | Guerreros caídos | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Tenshinhan y Buu | Regreso al Palacio | Los dos atacan, el rival pierde una reserva |
| Tenshinhan y Yajirobe | Vida de montaña | Los dos atacan, recuperan un 5 % de vida |
| Tenshinhan y Freezer | El Ejército vuelve | Los dos atacan, el rival pierde la mitad del ki |
| Yamcha y Nappa | Guerreros caídos | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Yamcha y Raditz | Guerreros caídos | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Yamcha y Recoome | Combate en casa de Kaio | Los dos atacan, 15 % más de daño |
| Yamcha y Burter | Combate en casa de Kaio | Los dos atacan, recuperan un tercio del ki |
| Yamcha y Jeice | Combate en casa de Kaio | Los dos atacan, recuperan un tercio del ki |
| Yamcha y Yajirobe | Reservas de la Tierra | Los dos atacan, recuperan un 5 % de vida |
| Yamcha y Satan | Estrellas de la televisión | Los dos atacan, recuperan un 5 % de vida |
| Yamcha y Videl | Béisbol del Universo 7 | Los dos atacan, recuperan un tercio del ki |
| Roshi y Satan | Maestros de otra época | Los dos atacan, recuperan un 5 % de vida |
| Roshi y Freezer | El viejo maestro lucha | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Roshi y Yajirobe | Glotones de la isla | Los dos atacan, recuperan un 5 % de vida |
| Broly y Vegetto | Fusión contra leyenda | Los dos atacan, 15 % más de daño |
| Broly y Gotenks | Leyenda y fantasmas | Los dos atacan, 15 % más de daño |
| Broly y Cell | Monstruos perfectos | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Broly y Janemba | Furia del Infierno | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Broly y Bardock | Dos padres, dos destinos | Los dos atacan, 15 % más de daño |
| Broly y Caulifla | Fuerza salvaje | Los dos atacan, 15 % más de daño |
| Broly y Bills | Rabia frente a un dios | Los dos atacan, 15 % más de daño |
| Broly y Rey Vegeta | El exilio de Vampa | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Broly y Jiren | Fuerza incalculable | Los dos atacan, 15 % más de daño |
| Broly y Nappa | Fuerza de élite | Los dos atacan, 15 % más de daño |
| Bardock y Dodoria | Traición en Meat | Los dos atacan, el rival pierde la mitad del ki, 25 % más de daño si uno está casi sin vida |
| Bardock y Nappa | Soldados del rey | Los dos atacan, 15 % más de daño |
| Freezer y Bills | El encargo del dios | Los dos atacan, el rival pierde la mitad del ki |
| Freezer y Turles | Mercado de planetas | Los dos atacan, el rival pierde la mitad del ki |
| Freezer y Slug | Tiranos del espacio | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Freezer y Bojack | Tiranos del espacio | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Freezer y Moro | Devoradores de planetas | Los dos atacan, absorben un 10 % de vida, el rival pierde la mitad del ki |
| Freezer y Nappa | Orden de conquista | Los dos atacan, el rival pierde la mitad del ki |
| Freezer y Raditz | Orden de conquista | Los dos atacan, el rival pierde la mitad del ki |
| Freezer y Recoome | Tropas del emperador | Los dos atacan, el ayudante recupera su reserva |
| Freezer y Jeice | Tropas del emperador | Los dos atacan, el ayudante recupera su reserva |
| Freezer y Burter | Tropas del emperador | Los dos atacan, el ayudante recupera su reserva |
| Freezer y Guldo | Tropas del emperador | Los dos atacan, el ayudante recupera su reserva |
| Freezer y Rey Vegeta | Traición al rey | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Freezer y Gero | Piezas de emperador | Los dos atacan, recuperan un tercio del ki |
| Cooler y Cell | Regeneración sin fin | Los dos atacan, absorben un 10 % de vida |
| Cooler y Turles | Mercado de planetas | Los dos atacan, el rival pierde la mitad del ki |
| Cooler y Slug | Tiranos del espacio | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Cooler y Bojack | Tiranos del espacio | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Cooler y Broly | Terror de película | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Cooler y Janemba | Terror de película | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Turles y Slug | Terror de película | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Turles y Nappa | Reclutamiento saiyan | Los dos atacan, el rival pierde la mitad del ki |
| Bojack y Cell | Libre por la muerte de Kaio | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Janemba y Buu | Dulces del Infierno | Los dos atacan, absorben un 10 % de vida, el rival pierde la mitad del ki |
| Janemba y Freezer | Revuelta en el Infierno | Los dos atacan, el rival pierde la mitad del ki |
| Paikuhan y Krilin | Dos mundos | Los dos atacan, recuperan un tercio del ki |
| Buu y Vegeta | Pagarás por todo | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Buu y Krilin | Todos dulces | Los dos atacan, absorben un 10 % de vida |
| Buu y Piccolo | Ganar tiempo | Los dos atacan, el rival pierde una reserva |
| Buu y C-18 | Todos dulces | Los dos atacan, absorben un 10 % de vida |
| Buu y Trunks | Radar en peligro | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Buu y Videl | Bondad de Majin | Los dos atacan, recuperan un 5 % de vida |
| Buu y Jiren | Puesto vacante | Los dos atacan, recuperan un 5 % de vida |
| Buu y Wiss | El último pudin | Los dos atacan, recuperan un 5 % de vida |
| Vegetto y Freezer | Tirano contra Potara | Los dos atacan, 15 % más de daño |
| Vegetto y Cell | Perfección contra Potara | Los dos atacan, 15 % más de daño |
| Vegetto y Jiren | El combate soñado | Los dos atacan, 15 % más de daño |
| Vegetto y Bills | Rival para un dios | Los dos atacan, 15 % más de daño |
| Vegetto y Gohan | Padre y maestro en uno | Los dos atacan, recuperan un 5 % de vida |
| Vegetto y Cumber | Prisión planetaria | Los dos atacan, 15 % más de daño |
| Vegetto y Trunks | Una familia extraña | Los dos atacan, recuperan un 5 % de vida |
| Vegetto y Gotenks | Fusión de padres e hijos | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Gogeta y Gotenks | Danza de dos generaciones | Los dos atacan, 15 % más de daño, recuperan un tercio del ki |
| Gogeta y Freezer | El único testigo | Los dos atacan, 15 % más de daño |
| Gogeta y Bills | Rival para un dios | Los dos atacan, 15 % más de daño |
| Gogeta y Jiren | El combate soñado | Los dos atacan, 15 % más de daño |
| Gogeta y Cooler | Terror de película | Los dos atacan, 15 % más de daño |
| Gogeta y Zamas | Justicia mestiza | Los dos atacan, 15 % más de daño |
| Gogeta y Kefla | Fusiones de dos universos | Los dos atacan, 15 % más de daño |
| Gotenks y Kefla | Fusiones de dos universos | Los dos atacan, 15 % más de daño |
| Gotenks y Satan | Autógrafos para todos | Los dos atacan, recuperan un 5 % de vida |
| Gotenks y Bills | Atrevimiento divino | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Gotenks y Janemba | Fuera de mi mundo | Los dos atacan, 15 % más de daño |
| Gotenks y Krilin | Fantasmas de la Tortuga | Los dos atacan, recuperan un tercio del ki |
| Gotenks y Pan | Fantasmas de la guardería | Los dos atacan, recuperan un 5 % de vida |
| Hit y Vegetto | El combate soñado | Los dos atacan, 15 % más de daño |
| Hit y Caulifla | Campeones del Universo 6 | Los dos atacan, recuperan un tercio del ki |
| Hit y Kale | Campeones del Universo 6 | Los dos atacan, recuperan un tercio del ki |
| Hit y Goku Black | Paradoja temporal | Los dos atacan, el rival pierde una reserva |
| Jiren y Wiss | Más allá de los dioses | Los dos atacan, 15 % más de daño |
| Jiren y Bills | Más fuerte que un dios | Los dos atacan, 15 % más de daño |
| Jiren y Zamas | Justicia torcida | Los dos atacan, el rival pierde la mitad del ki |
| Zamas y Kaiosama | La vergüenza de los Kaio | Los dos atacan, el rival pierde la mitad del ki |
| Zamas y Freezer | Tiranía inmortal | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Zamas y Cell | Seres perfectos | Los dos atacan, 15 % más de daño, absorben un 10 % de vida |
| Goku Black y Freezer | Tiranía inmortal | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Goku Black y Gohan | El rostro de su padre | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Goku Black y Broly | Mortales a pesar suyo | Los dos atacan, 15 % más de daño |
| Goku Black y Jiren | Juicio divino | Los dos atacan, 15 % más de daño |
| Goku Black y Gogeta | Fusión contra Rosé | Los dos atacan, 15 % más de daño |
| Goku Black y Vegetto | Fusión contra Rosé | Los dos atacan, 15 % más de daño |
| Goku Black y Bills | La lección de Bills | Los dos atacan, el rival pierde la mitad del ki |
| Moro y Cell | Energía ajena | Los dos atacan, absorben un 10 % de vida |
| Moro y Broly | Hambre y furia | Los dos atacan, absorben un 10 % de vida |
| Granolah y Gohan | Ojos de francotirador | Los dos atacan, el rival pierde la mitad del ki |
| Granolah y Piccolo | Amistad con Namek | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Granolah y Broly | Los últimos de su raza | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Cell y Gomah | Ambición sin fin | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Cell y Mira | Seres de laboratorio | Los dos atacan, absorben un 10 % de vida |
| Gamma y C-18 | Androides de hoy y de ayer | Los dos atacan, recuperan un tercio del ki |
| Gamma y C-17 | Androides de hoy y de ayer | Los dos atacan, recuperan un tercio del ki |
| Gamma y Pan | Rescate de la guardería | Los dos atacan, recuperan un 5 % de vida |
| Gamma y Satan | Héroes de la televisión | Los dos atacan, recuperan un 5 % de vida |
| Gamma y Goku | Superhéroes | Los dos atacan, 15 % más de daño |
| Gamma y Vegeta | Superhéroes | Los dos atacan, 15 % más de daño |
| Gamma y Jiren | Justicia sin capa | Los dos atacan, 15 % más de daño |
| Gamma y Toppo | Poses de justicia | Los dos atacan, 15 % más de daño, recuperan un 5 % de vida |
| Arale y C-18 | Androides de otro mundo | Los dos atacan, 15 % más de daño |
| Arale y Krilin | Fuerza de Villa Pingüino | Los dos atacan, 15 % más de daño |
| Arale y Bills | ¡Un dios de broma! | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Arale y Satan | ¡Eres muy fuerte! | Los dos atacan, recuperan un 5 % de vida |
| Arale y Buu | Dulce y dinamita | Los dos atacan, 15 % más de daño |
| Arale y Jaco | De otro cómic | Los dos atacan, recuperan un tercio del ki |
| Satan y Jaco | Héroes con capa | Los dos atacan, recuperan un 5 % de vida |
| Satan y Tao | Combate comprado | Los dos atacan, el rival pierde una reserva |
| Satan y Bills | Banquete del campeón | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Satan y Wiss | Banquete del campeón | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Satan y Milk | Consuegros | Los dos atacan, recuperan un 5 % de vida |
| Satan y Spopovich | Venganza de un padre | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Videl y Milk | Suegra y nuera | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Milk y Pan | Abuela y nieta | Los dos atacan, recuperan un 5 % de vida |
| Milk y Roshi | El abanico de fuego | Los dos atacan, 15 % más de daño |
| Tarble y Bills | Encuentro de príncipes | Los dos atacan, recuperan un 5 % de vida |
| Cualquier Baby y Bra | Posesión en familia | Los dos atacan, absorben un 10 % de vida, el rival pierde la mitad del ki |
| Cualquier Baby y Pan | La nieta que resistió | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Cualquier Baby y Uub | El rival inesperado | Los dos atacan, 15 % más de daño |
| Cualquier Baby y Buu | Dos parásitos | Los dos atacan, absorben un 10 % de vida |
| Cualquier Baby y Freezer | Odio a los saiyans | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Cualquier Baby y Satan | Planeta Plant | Los dos atacan, el rival pierde una reserva |
| Omega y Cualquier Baby | Los males de GT | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Omega y Super C-17 | Los males de GT | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Pan y Broly | Dos furias | Los dos atacan, 15 % más de daño |
| Bra y Satan | De compras con el campeón | Los dos atacan, recuperan un 5 % de vida |
| Uub y Krilin | El siguiente de la fila | Los dos atacan, recuperan un tercio del ki |
| Uub y Satan | Una bolsa para la aldea | Los dos atacan, recuperan un 5 % de vida |
| Uub y Gotenks | Herederos del mañana | Los dos atacan, 15 % más de daño |
| Mira y Bardock | Máscara del tiempo | Los dos atacan, 15 % más de daño |
| Towa y Bardock | Máscara del tiempo | Los dos atacan, 15 % más de daño |
| Towa y Turles | Tiempo corrompido | Los dos atacan, el rival pierde la mitad del ki |
| Towa y Slug | Tiempo corrompido | Los dos atacan, el rival pierde la mitad del ki |
| Fuu y Hearts | Prisión planetaria | Los dos atacan, 15 % más de daño |
| Hearts y Freezer | Un aliado incómodo | Los dos atacan, el rival pierde la mitad del ki |
| Zeno y Daishinkan | Palacio del Rey de Todo | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Zeno y Guardaespaldas | Palacio del Rey de Todo | Los dos atacan, 15 % más de daño |
| Zeno y Goku | El amigo de Zeno | Los dos atacan, recuperan un 5 % de vida, 15 % más de daño |
| Daishinkan y Ángeles | Padre de los ángeles | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Daishinkan y Goku | Lección suprema | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Ángeles y Ángeles | Coro de ángeles | Los dos atacan, recuperan un 5 % de vida, recuperan un tercio del ki |
| Dioses de la Destrucción y Dioses de la Destrucción | Consejo de la Destrucción | Los dos atacan, el rival pierde la mitad del ki |
| Kaios y Kaios | Consejo de los Kaio | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Goku y Kaios | La ayuda de los dioses | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Fusiones y Fusiones | Fusiones imposibles | Los dos atacan, 15 % más de daño |
| Goku y Fusiones | Mitad y mitad | Los dos atacan, 15 % más de daño |
| Vegeta y Fusiones | Mitad y mitad | Los dos atacan, 15 % más de daño |
| Gohan y Fusiones | Mitad y mitad | Los dos atacan, 15 % más de daño |
| Trunks y Fusiones | Mitad y mitad | Los dos atacan, 15 % más de daño |
| Kakumei y Kakumei | Revolución | Los dos atacan, 15 % más de daño |
| New Hope y New Hope | Nueva esperanza | Los dos atacan, recuperan un tercio del ki |
| What-If y What-If | Realidades cruzadas | Los dos atacan, 15 % más de daño |
| U.1 y U.1 | Equipo del Universo 1 | Los dos atacan, recuperan un tercio del ki |
| U.2 y U.2 | Equipo del Universo 2 | Los dos atacan, recuperan un tercio del ki |
| U.3 y U.3 | Equipo del Universo 3 | Los dos atacan, recuperan un tercio del ki |
| U.4 y U.4 | Equipo del Universo 4 | Los dos atacan, recuperan un tercio del ki |
| U.5 y U.5 | Equipo del Universo 5 | Los dos atacan, recuperan un tercio del ki |
| U.6 y U.6 | Equipo del Universo 6 | Los dos atacan, recuperan un tercio del ki |
| U.8 y U.8 | Equipo del Universo 8 | Los dos atacan, recuperan un tercio del ki |
| U.9 y U.9 | Equipo del Universo 9 | Los dos atacan, recuperan un tercio del ki |
| U.10 y U.10 | Equipo del Universo 10 | Los dos atacan, recuperan un tercio del ki |
| U.11 y U.11 | Equipo del Universo 11 | Los dos atacan, recuperan un tercio del ki |
| U.12 y U.12 | Equipo del Universo 12 | Los dos atacan, recuperan un tercio del ki |
| U.13 y U.13 | Equipo del Universo 13 | Los dos atacan, recuperan un tercio del ki |
| U.16 y U.16 | Equipo del Universo 16 | Los dos atacan, recuperan un tercio del ki |
| U.17 y U.17 | Equipo del Universo 17 | Los dos atacan, recuperan un tercio del ki |
| U.18 y U.18 | Equipo del Universo 18 | Los dos atacan, recuperan un tercio del ki |
| U.20 y U.20 | Equipo del Universo 20 | Los dos atacan, recuperan un tercio del ki |
| Invitados y Invitados | Invitados de otros mundos | Los dos atacan, 15 % más de daño |
| Familia de Freezer y Familia de Freezer | Dinastía del frío | Los dos atacan, el rival pierde la mitad del ki, el rival pierde una reserva |
| Familia de Freezer y Fuerzas Ginyu | Pose del emperador | Los dos atacan, el ayudante recupera su reserva |
| Fuerzas Ginyu y Fuerzas Ginyu | Fuerzas Especiales Ginyu | Los dos atacan, el rival pierde la mitad del ki |
| Fuerzas Ginyu y Saiyans | Entrenamiento de élite | Los dos atacan, recuperan un tercio del ki |
| Fuerzas Ginyu y Namekianos | Asalto a la aldea | Los dos atacan, el rival pierde la mitad del ki |
| Familia de Freezer y Namekianos | Las cenizas de Namek | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Familia de Freezer y Saiyans | El fin del planeta Vegeta | Los dos atacan, 15 % más de daño, 25 % más de daño si uno está casi sin vida |
| Familia de Freezer y Escuela Tortuga | Deuda de Namek | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Familia de Freezer y Androides y Célula | Tiranía mecánica | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Familia de Freezer y Magos y demonios | Tronos del mal | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Namekianos y Namekianos | Almas de Namek | Los dos atacan, recuperan un 5 % de vida |
| Namekianos y Saiyans | Fuerza de dos mundos | Los dos atacan, 15 % más de daño |
| Namekianos y Escuela Tortuga | Guardia del Palacio | Los dos atacan, el rival pierde la mitad del ki |
| Namekianos y Escuela Grulla | Guardia del Palacio | Los dos atacan, el rival pierde la mitad del ki |
| Namekianos y Androides y Célula | Regeneración total | Los dos atacan, recuperan un 5 % de vida |
| Namekianos y Magos y demonios | Luz y tinieblas | Los dos atacan, el rival pierde la mitad del ki |
| Androides y Célula y Androides y Célula | Proyecto perfecto | Los dos atacan, recuperan un tercio del ki |
| Androides y Célula y Escuela Tortuga | Carne y circuitos | Los dos atacan, recuperan un tercio del ki |
| Androides y Célula y Escuela Grulla | Carne y circuitos | Los dos atacan, recuperan un tercio del ki |
| Androides y Célula y Magos y demonios | Ciencia y brujería | Los dos atacan, el rival pierde una reserva |
| Magos y demonios y Magos y demonios | Corte del Mundo Demoníaco | Los dos atacan, el rival pierde la mitad del ki |
| Magos y demonios y Escuela Tortuga | Exorcismo de la Tortuga | Los dos atacan, el rival pierde una reserva |
| Magos y demonios y Escuela Grulla | Exorcismo de la Grulla | Los dos atacan, el rival pierde una reserva |
| Escuela Tortuga y Escuela Tortuga | Muévete, estudia, come y descansa | Los dos atacan, recuperan un 5 % de vida |
| Escuela Grulla y Escuela Grulla | Vuelo de la Grulla | Los dos atacan, el rival pierde la mitad del ki |
| Escuela Tortuga y Escuela Grulla | Duelo de escuelas | Los dos atacan, el rival pierde la mitad del ki |
| Saiyans y Escuela Tortuga | Alumnos de la Tortuga | Los dos atacan, recuperan un tercio del ki |
| Saiyans y Escuela Grulla | Kikoho del relevo | Los dos atacan, el rival pierde la mitad del ki |
| Patrulla Galáctica y Saiyans | Refuerzos de la Patrulla | Los dos atacan, recuperan un tercio del ki |
| Patrulla Galáctica y Villanos | Orden de arresto | Los dos atacan, el rival pierde una reserva |
| Patrulla Galáctica y Guerreros de la Tierra | Refuerzos de la Patrulla | Los dos atacan, recuperan un tercio del ki |
| Luchadoras y Luchadoras | Guerreras sin miedo | Los dos atacan, 15 % más de daño, recuperan un 5 % de vida |
| Saiyans y Saiyans | Sangre de guerreros | Los dos atacan, 15 % más de daño |
| Guerreros de la Tierra y Guerreros de la Tierra | Defensores de la Tierra | Los dos atacan, recuperan un 5 % de vida |
| Saiyans y Guerreros de la Tierra | Los guerreros Z | Los dos atacan, recuperan un tercio del ki |
| Villanos y Villanos | Alianza del mal | Los dos atacan, el rival pierde la mitad del ki |
| Dragones oscuros y Dragones oscuros | Dragones oscuros | Los dos atacan, el rival pierde la mitad del ki |
| Dragones oscuros y Villanos | Energía negativa | Los dos atacan, el rival pierde la mitad del ki |
| Dragones oscuros y Saiyans | El peso de los deseos | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Dragones oscuros y Guerreros de la Tierra | El peso de los deseos | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Majins y Villanos | Hambre de destrucción | Los dos atacan, absorben un 10 % de vida |
| Majins y Saiyans | Fuerza mágica | Los dos atacan, recuperan un 5 % de vida |
| Majins y Guerreros de la Tierra | Fuerza mágica | Los dos atacan, recuperan un 5 % de vida |
| Dioses y ángeles y Saiyans | Alumnos de los dioses | Los dos atacan, recuperan un tercio del ki, 15 % más de daño |
| Dioses y ángeles y Guerreros de la Tierra | Bendición divina | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Dioses y ángeles y Dioses y ángeles | Orden del cosmos | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Dioses y ángeles y Villanos | Pacto prohibido | Los dos atacan, el rival pierde la mitad del ki, 15 % más de daño |
| Dioses y ángeles y Luchadores de los universos 1 a 12 | Orgullo de un universo | Los dos atacan, recuperan un tercio del ki, 15 % más de daño |
| Dioses y ángeles y Fusiones | Poder para los dioses | Los dos atacan, 15 % más de daño |
| Luchadores de los universos 1 a 12 y Luchadores de los universos 1 a 12 | Alianza entre universos | Los dos atacan, recuperan un tercio del ki |
| Luchadores de los universos 1 a 12 y Saiyans | Alianza entre universos | Los dos atacan, recuperan un tercio del ki |
| Luchadores de los universos 1 a 12 y Guerreros de la Tierra | Alianza entre universos | Los dos atacan, recuperan un tercio del ki |
| Luchadores de los universos 1 a 12 y Villanos | Trato entre universos | Los dos atacan, el rival pierde la mitad del ki |
| Luchadores de los universos 1 a 12 y Majins | Refuerzos del Torneo | Los dos atacan, recuperan un 5 % de vida |
| Luchadores del Multiverso y Luchadores del Multiverso | Encuentro del Multiverso | Los dos atacan, 15 % más de daño |
| Luchadores del Multiverso y Saiyans | Encuentro del Multiverso | Los dos atacan, 15 % más de daño |
| Luchadores del Multiverso y Guerreros de la Tierra | Encuentro del Multiverso | Los dos atacan, 15 % más de daño |
| Luchadores del Multiverso y Luchadores de los universos 1 a 12 | Encuentro del Multiverso | Los dos atacan, 15 % más de daño |
| Luchadores del Multiverso y Villanos | Amenaza del Multiverso | Los dos atacan, el rival pierde la mitad del ki |
| Fusiones y Guerreros de la Tierra | La mejor defensa | Los dos atacan, recuperan un tercio del ki |
| Fusiones y Villanos | Poder sin control | Los dos atacan, el rival pierde la mitad del ki |
| Fusiones y Luchadores de los universos 1 a 12 | Refuerzos del Torneo | Los dos atacan, 15 % más de daño |
| Saiyans y Villanos | Tregua forzada | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| Guerreros de la Tierra y Villanos | Tregua forzada | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| New Hope y Saiyans | Dos historias, una familia | Los dos atacan, recuperan un tercio del ki |
| New Hope y Guerreros de la Tierra | Dos historias, una familia | Los dos atacan, recuperan un tercio del ki |
| Kakumei y Saiyans | Revolución saiyan | Los dos atacan, 15 % más de daño |
| Kakumei y Guerreros de la Tierra | Aliados de la revolución | Los dos atacan, 15 % más de daño |
| What-If y Saiyans | Lo que pudo ser | Los dos atacan, 15 % más de daño |
| What-If y Guerreros de la Tierra | Lo que pudo ser | Los dos atacan, 15 % más de daño |
| What-If y Villanos | Lo que nadie quería ver | Los dos atacan, el rival pierde la mitad del ki |
| Cualquier Black y Saiyans | Reflejo oscuro | Los dos atacan, el rival pierde la mitad del ki |
| Cualquier Black y Guerreros de la Tierra | Reflejo oscuro | Los dos atacan, el rival pierde la mitad del ki |
| Cualquier Black y Villanos | Reflejo oscuro | Los dos atacan, el rival pierde la mitad del ki |
| Cualquier Baby y Saiyans | Huésped involuntario | Los dos atacan, absorben un 10 % de vida |
| Cualquier Baby y Guerreros de la Tierra | Huésped involuntario | Los dos atacan, absorben un 10 % de vida |
| Cualquier Baby y Villanos | Parásito aliado | Los dos atacan, absorben un 10 % de vida |
| Rey Vegeta y Saiyans | La corona saiyan | Los dos atacan, 15 % más de daño |
| Rey Vegeta y Guerreros de la Tierra | La corona saiyan | Los dos atacan, 15 % más de daño |
| Rey Vegeta y Villanos | La corona saiyan | Los dos atacan, 15 % más de daño |
| Rey Sadala y Villanos | La corona saiyan | Los dos atacan, 15 % más de daño |
| Rey Vegeta y Luchadores de los universos 1 a 12 | La corona saiyan | Los dos atacan, 15 % más de daño |
| Rey Sadala y Luchadores de los universos 1 a 12 | La corona saiyan | Los dos atacan, 15 % más de daño |
| Invitados y Saiyans | Choque de mundos | Los dos atacan, 15 % más de daño |
| Invitados y Guerreros de la Tierra | Un aliado inesperado | Los dos atacan, recuperan un 5 % de vida |
| Invitados y Majins | Ni magia ni ciencia | Los dos atacan, absorben un 10 % de vida |
| Invitados y Dioses y ángeles | Más allá de los dioses | Los dos atacan, recuperan un tercio del ki, 15 % más de daño |
| Invitados y Fusiones | Tres héroes, dos cuerpos | Los dos atacan, 15 % más de daño |
| Invitados y Luchadores de los universos 1 a 12 | Luchador de fuera del Torneo | Los dos atacan, recuperan un tercio del ki |
| Invitados y Luchadores del Multiverso | Más allá del Multiverso | Los dos atacan, 15 % más de daño |
| Invitados y Villanos | Pacto entre mundos | Los dos atacan, el rival pierde la mitad del ki |
| Invitados y Dragones oscuros | Un deseo de otro mundo | Los dos atacan, el rival pierde una reserva |
| Invitados y What-If | Dos mundos imposibles | Los dos atacan, 15 % más de daño |
| Invitados y New Hope | Dos mundos imposibles | Los dos atacan, 15 % más de daño |
| Invitados y Kakumei | Dos mundos imposibles | Los dos atacan, 15 % más de daño |
| Invitados y Cualquiera | Visita de otro mundo | Los dos atacan, 15 % más de daño |
| Fusiones y Saiyans | Mitad y mitad | Los dos atacan, 15 % más de daño |
| Villanos y New Hope | El mal también vuelve | Los dos atacan, el rival pierde la mitad del ki |
| Villanos y Kakumei | Contrarrevolución | Los dos atacan, el rival pierde la mitad del ki |
| Dragones oscuros y Luchadores de los universos 1 a 12 | Deseos de otros universos | Los dos atacan, el rival pierde la mitad del ki |
| Dragones oscuros y Luchadores del Multiverso | Deseos del Multiverso | Los dos atacan, el rival pierde la mitad del ki |
| Dragones oscuros y Dioses y ángeles | El precio de los deseos | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Dragones oscuros y Majins | Magia de siete estrellas | Los dos atacan, absorben un 10 % de vida |
| Dragones oscuros y Fusiones | Siete estrellas fundidas | Los dos atacan, 15 % más de daño |
| Dragones oscuros y New Hope | Las bolas de una nueva era | Los dos atacan, 15 % más de daño |
| Dragones oscuros y What-If | El deseo equivocado | Los dos atacan, el rival pierde una reserva |
| Dragones oscuros y Kakumei | Dragones de la revolución | Los dos atacan, 15 % más de daño |
| Dragones oscuros y Cualquier Black | Estrellas negras | Los dos atacan, el rival pierde la mitad del ki |
| Dragones oscuros y Cualquier Baby | Bolas de estrellas negras | Los dos atacan, absorben un 10 % de vida |
| Luchadores de los universos 1 a 12 y New Hope | El Torneo de una nueva era | Los dos atacan, recuperan un tercio del ki |
| Luchadores de los universos 1 a 12 y What-If | El Torneo que no fue | Los dos atacan, 15 % más de daño |
| Luchadores de los universos 1 a 12 y Kakumei | Universos en rebelión | Los dos atacan, 15 % más de daño |
| Luchadores de los universos 1 a 12 y Cualquier Black | Un intruso en el Torneo | Los dos atacan, el rival pierde la mitad del ki |
| Luchadores de los universos 1 a 12 y Cualquier Baby | Eliminado por dentro | Los dos atacan, absorben un 10 % de vida |
| Luchadores del Multiverso y Dioses y ángeles | Jueces del Multiverso | Los dos atacan, recuperan un tercio del ki, 15 % más de daño |
| Luchadores del Multiverso y Majins | Dulces de otro universo | Los dos atacan, absorben un 10 % de vida |
| Luchadores del Multiverso y Fusiones | Finalistas del Multiverso | Los dos atacan, 15 % más de daño |
| Luchadores del Multiverso y New Hope | Dos historias alternativas | Los dos atacan, 15 % más de daño |
| Luchadores del Multiverso y What-If | Infinitas posibilidades | Los dos atacan, 15 % más de daño |
| Luchadores del Multiverso y Kakumei | Rebelión del Multiverso | Los dos atacan, 15 % más de daño |
| Luchadores del Multiverso y Cualquier Black | Viajeros prohibidos | Los dos atacan, el rival pierde la mitad del ki |
| Luchadores del Multiverso y Cualquier Baby | Contagio del Multiverso | Los dos atacan, absorben un 10 % de vida |
| Dioses y ángeles y Majins | El sello de los dioses | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Dioses y ángeles y New Hope | Bendición de una nueva era | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Dioses y ángeles y What-If | Un destino reescrito | Los dos atacan, recuperan un tercio del ki, 15 % más de daño |
| Dioses y ángeles y Kakumei | Dioses derrocados | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Dioses y ángeles y Cualquier Black | Divinidad caída | Los dos atacan, 15 % más de daño, el rival pierde la mitad del ki |
| Dioses y ángeles y Cualquier Baby | Dios infectado | Los dos atacan, 15 % más de daño, absorben un 10 % de vida |
| Majins y Majins | Familia Majin | Los dos atacan, recuperan un 5 % de vida |
| Majins y Fusiones | Fusión de chicle | Los dos atacan, absorben un 10 % de vida |
| Majins y New Hope | Un Majin para el mañana | Los dos atacan, recuperan un 5 % de vida |
| Majins y What-If | Un hechizo distinto | Los dos atacan, recuperan un 5 % de vida |
| Majins y Kakumei | Magia y revolución | Los dos atacan, recuperan un 5 % de vida |
| Majins y Cualquier Black | Dulce veneno | Los dos atacan, absorben un 10 % de vida |
| Majins y Cualquier Baby | Dos parásitos | Los dos atacan, absorben un 10 % de vida |
| Fusiones y New Hope | Fusión de una nueva era | Los dos atacan, 15 % más de daño |
| Fusiones y What-If | Fusión de dos destinos | Los dos atacan, 15 % más de daño |
| Fusiones y Kakumei | Danza de la revolución | Los dos atacan, 15 % más de daño |
| Fusiones y Cualquier Black | Fusión en la sombra | Los dos atacan, el rival pierde la mitad del ki |
| Fusiones y Cualquier Baby | Huésped de dos almas | Los dos atacan, absorben un 10 % de vida |
| New Hope y What-If | Otra oportunidad | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| New Hope y Kakumei | Esperanza y revolución | Los dos atacan, 15 % más de daño |
| New Hope y Cualquier Black | Esperanza contra Rosé | Los dos atacan, 25 % más de daño si uno está casi sin vida |
| New Hope y Cualquier Baby | Esperanza infectada | Los dos atacan, absorben un 10 % de vida |
| What-If y Kakumei | Historias paralelas | Los dos atacan, 15 % más de daño |
| What-If y Cualquier Black | Futuros oscuros | Los dos atacan, el rival pierde la mitad del ki |
| What-If y Cualquier Baby | Un huésped inesperado | Los dos atacan, absorben un 10 % de vida |
| Kakumei y Cualquier Black | Revolución oscura | Los dos atacan, el rival pierde la mitad del ki |
| Kakumei y Cualquier Baby | Revolución Tsufuru | Los dos atacan, absorben un 10 % de vida |
| Cualquier Black y Cualquier Black | Doble Rosé | Los dos atacan, el rival pierde la mitad del ki |
| Cualquier Black y Cualquier Baby | Cuerpos robados | Los dos atacan, absorben un 10 % de vida |
| Cualquier Baby y Cualquier Baby | Colonia Tsufuru | Los dos atacan, absorben un 10 % de vida |
| Abuelo Gohan y Cualquiera | Baile bajo la luna | Los dos atacan, recuperan un 5 % de vida |
| Rey Vegeta y Cualquiera | Por orden del rey | Los dos atacan, 15 % más de daño |
| Super C-17 y Cualquiera | Hell Flash compartido | Los dos atacan, absorben un 10 % de vida |
| General Blue y Cualquiera | Telequinesis del general | Los dos atacan, el rival pierde una reserva |
| Zamas y Cualquiera | Justicia divina | Los dos atacan, el rival pierde la mitad del ki |
| Vegito y Cualquiera | Resplandor Potara | Los dos atacan, 15 % más de daño |
| Copy Vegeta y Cualquiera | Copia al rescate | Los dos atacan, absorben un 10 % de vida |
| Buu con absorbidos y Cualquiera | El poder de los absorbidos | Los dos atacan, absorben un 10 % de vida |
| Buu con absorbidos y Cualquiera | El poder de los absorbidos | Los dos atacan, absorben un 10 % de vida |
| Kaio-shin y Cualquiera | La mano del Kaio-shin | Los dos atacan, recuperan un tercio del ki, recuperan un 5 % de vida |
| Ozaru y Cualquiera | Rugido del gran mono | Los dos atacan, 15 % más de daño |
| Gran Mono y Cualquiera | Rugido del gran mono | Los dos atacan, 15 % más de daño |
| Cualquiera y Cualquiera | Compañeros de batalla | Los dos atacan, recuperan un tercio del ki |
