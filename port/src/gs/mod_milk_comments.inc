struct RbMilkLine { const char *es, *en; };
static const RbMilkLine rbMilkLines[] = {
    {"Goku, Gohan apenas aprendió a leer. ¡No le enseñes a pelear antes de que aprenda a escribir!", "Goku, Gohan can barely read. Let him learn to write before you teach him to fight!"}, // 0
    {"Volviste de entrenar en el espacio y lo primero que preguntas es qué hay de comer. Ese sí es mi Goku.", "Back from training in space and your first question is what's for dinner. That's my Goku."}, // 1
    {"¡Rubio! ¿Y así ibas a presentarte en la escuela de Gohan?", "Blond! Were you planning to show up at Gohan's school like that?"}, // 2
    {"Guardé tu taza todos esos años. Qué gusto da volver a ponerla en la mesa.", "I kept your cup all those years. It feels good to set it on the table again."}, // 3
    {"De rubio y todo, te quedaste dormido mientras te hablaba. Eso no te lo cambia ni una transformación.", "Blond hair and all, you fell asleep while I was talking. No transformation can change that."}, // 4
    {"Si te saltan chispas de los hombros, Goku, deja que yo abrace primero a los niños.", "If your shoulders are sparking, Goku, let me hug the boys first."}, // 5
    {"¿Y tus cejas? ¡Goku, mírame cuando te hablo! Ay, sí me estabas mirando.", "Where are your eyebrows? Goku, look at me when I speak! Oh. You were."}, // 6
    {"¡Otra vez de ese tamaño! Ahora sí vas a admitir que no alcanzas el frasco de arriba.", "Little again! Now will you admit you can't reach the jar on the top shelf?"}, // 7
    {"Chiquito, rubio y con ese apetito. Con solo verte ya sé qué olla sacar.", "Little, blond, and hungry as ever. One look tells me which pot I'll need."}, // 8
    {"Entre la cola y esa melena, Goku, vas a necesitar dos toallas.", "Between the tail and all that hair, Goku, you'll need two towels."}, // 9
    {"Con esos ojos me diste un susto. Luego sonó tu estómago y se me pasó.", "Those eyes gave me a fright. Then your stomach growled, and I felt better."}, // 10
    {"Con ese báculo y esa carita me prometió matrimonio. ¡Y tuve que recordárselo yo!", "That's the boy who promised to marry me, staff in hand. I had to remind him myself!"}, // 11
    {"¿Así era Vegeta antes de conocer a Bulma? Ella sí que tiene paciencia.", "So that's Vegeta before he met Bulma? That woman has patience."}, // 12
    {"Ese sombrerito con la esfera… Lo cosí para que le durara. ¡Qué chiquitas tenía las orejas!", "That little hat with the Dragon Ball… I sewed it to last. Look at those tiny ears!"}, // 13
    {"Gohan, te dejé un marcador en la página donde ibas. Tu libro puede esperar un abrazo.", "Gohan, I marked your place. Your book can wait long enough for a hug."}, // 14
    {"Cuando se hizo rubio pensé que se había vuelto un rebelde. Luego me pidió permiso para salir.", "I thought going blond meant he'd turned into a delinquent. Then he asked permission to go outside."}, // 15
    {"Todo el mundo se acuerda de los rayos. Yo me acuerdo de que mi niño estaba llorando.", "Everyone remembers the lightning. I remember that my little boy was crying."}, // 16
    {"¡Mi hijo en la preparatoria! Le hice almuerzo para dos por si se animaba a conocer a alguien.", "My boy in high school! I packed lunch for two in case he made a friend."}, // 17
    {"Hijo, si quieres pasar desapercibido en clase, empieza por bajarle el brillo a ese pelo.", "Son, if you're trying to blend in at school, start by turning down that glow."}, // 18
    {"Reconozco esa mirada. Gohan, respira un momento antes de salir corriendo a ayudar.", "I know that look. Take a breath, Gohan, before you rush off to help."}, // 19
    {"¿Otra aventura? Por una vez, Goku, empieza el cuento por cómo terminaste con el uniforme así.", "Another adventure? For once, Goku, start with how your uniform ended up like that."}, // 20
    {"Ni un pelo rubio y todos dan un paso atrás. ¡Qué orgullosa estoy de ti, Gohan!", "Not one blond hair, and everyone takes a step back. I'm so proud of you, Gohan!"}, // 21
    {"¿Que te llevaste a Gohan a entrenar cuánto tiempo? ¡Si todavía dormía con su mantita!", "You took Gohan training for how long? He still slept with his baby blanket!"}, // 22
    {"Piccoro, guardé un vaso de agua para ti también. Sé lo que hiciste por mi hijo.", "Piccolo, I set out a glass of water for you, too. I know what you did for my son."}, // 23
    {"Cuidaste de tu anciano hasta el final. En mi casa siempre tendrás un lugar.", "You stayed by your elder to the end. There'll always be a place for you in my home."}, // 24
    {"Krilin, trae a Marron la próxima vez. Goten ya preguntó tres veces si venía.", "Krillin, bring Marron next time. Goten's asked three times if she's coming."}, // 25
    {"Yamcha, todavía me acuerdo de aquel encuentro en el desierto. ¡Y de tus excusas también!", "Yamcha, I still remember meeting you in the desert. I remember your excuses, too!"}, // 26
    {"Tenshinhan, con esos modales puedes entrar. Hasta Goku podría aprender cómo se saluda.", "Tien, a man with manners like yours is welcome here. Goku could learn a thing or two."}, // 27
    {"¡Gracias, Chaoz! Nunca había visto a nadie poner la mesa sin tocar un solo plato.", "Thank you, Chiaotzu! I've never seen anyone set the table without touching a plate."}, // 28
    {"Vegeta, quítate ese aparato del ojo. Puedes preguntarme de frente a qué hora vuelve Goku.", "Vegeta, take that thing off your eye. You can ask me to my face when Goku is coming home."}, // 29
    {"¡Ese mono habla con la voz de Vegeta! Gohan, detrás de mí. Ahora.", "That ape has Vegeta's voice! Gohan, get behind me. Now."}, // 30
    {"Vegeta dice que viene por su rival. Bien que sabe en qué días hago arroz frito.", "Vegeta says he's here for his rival. Funny how he knows which days I make fried rice."}, // 31
    {"¿También tú, Vegeta? Pobre Bulma, dos rubios en la familia en cuanto le toque a Trunks.", "You too, Vegeta? Poor Bulma. As soon as Trunks learns that trick she'll have two blonds at home."}, // 32
    {"Vegeta, esos hombros ya no pasan por la puerta de la cocina. Saluda desde ahí.", "Vegeta, those shoulders won't fit through the kitchen door anymore. Say hello from there."}, // 33
    {"Mira cómo busca a Trunks de reojo. Se puede ser príncipe y papá al mismo tiempo.", "Look at him keeping one eye on Trunks. A prince can be a dad, too."}, // 34
    {"¡Ya te vio Trunks, Vegeta! Puedes dejar de presumir y venir a comer.", "Trunks saw you, Vegeta! You can stop showing off and come eat now."}, // 35
    {"Vegeta, si tú y Goku tienen algo pendiente, ¡no lo arreglen en medio del torneo de los niños!", "Vegeta, whatever you and Goku need to settle, don't do it at the children's tournament!"}, // 36
    {"Con los años Vegeta aprendió a esperar en la puerta. A sonreír para la foto, todavía no.", "Over the years Vegeta learned to wait at the door. We're still working on smiling for photos."}, // 37
    {"Esa cola roja le va a dar a Bulma en la cara si sigue cruzado de brazos y se da la vuelta.", "That red tail's going to catch Bulma in the face if he turns around with his arms folded."}, // 38
    {"Trunks, el muchacho de la espada. Nunca olvidaré la medicina que trajo para Goku.", "Trunks, the young man with the sword. I'll never forget the medicine he brought Goku."}, // 39
    {"Con la espada en una mano y el pelo dorado supe que venías a protegernos. Gracias, Trunks.", "One hand on your sword, hair shining gold. I knew you'd come to protect us. Thank you, Trunks."}, // 40
    {"¿Entrenaste un año entero con tu padre? Siéntate y cuéntame cómo sobreviviste a sus desayunos.", "A whole year training with your father? Sit down and tell me how you survived his breakfasts."}, // 41
    {"Esos músculos te costaron mucho trabajo, Trunks. ¿Y quién te remienda las mangas?", "Those muscles took work, Trunks. Who's been letting out your sleeves?"}, // 42
    {"Muchacho, si te pesa hasta levantar un brazo, tal vez ya te hiciste bastante fuerte por hoy.", "Young man, if it takes effort just to lift your arm, maybe that's enough strength for today."}, // 43
    {"Trunks, si Goten dice que tuvieron una idea, ya sé de quién fue la idea.", "Trunks, when Goten says the two of you had an idea, I know whose idea it was."}, // 44
    {"Con ese pelo rubio te pareces a tu papá. Esa sonrisita cuando haces travesuras es de Bulma.", "With blond hair you look like your dad. That little grin when you're up to something is Bulma's."}, // 45
    {"Goten, ven acá. Te dejaste un botón abierto otra vez. Quietecito, ya casi termino.", "Goten, come here. You missed a button again. Hold still, I'm almost done."}, // 46
    {"¡Se volvió rubio mientras entrenaba conmigo! Casi me caigo sentada del susto.", "He went blond while he was sparring with me! I nearly landed on my backside."}, // 47
    {"¡Goten! ¡Trunks! No crean que con un solo cuerpo les toca la mitad del regaño.", "Goten! Trunks! Sharing one body doesn't mean you're getting half a scolding."}, // 48
    {"Tardaron más en ponerle nombre al ataque que en hacerlo. Esos dos sí que se encontraron.", "Naming that attack took longer than doing it. Those boys really did find each other."}, // 49
    {"¿Conseguimos que se peinen dos niños y ahora tengo esta melena? ¡Tráiganme otro peine!", "I finally got two boys to comb their hair and now look at this mane! Somebody get me another comb!"}, // 50
    {"Esa sonrisa es de Vegeta. Llegar tarde a cenar, en cambio, es cosa de Goku.", "That smirk is Vegeta's. Showing up late for dinner is all Goku."}, // 51
    {"Si llevas los aretes puestos, ¿te sirvo un plato o dos? Mejor dos, por si acaso.", "With those earrings on, do I set out one plate or two? Two, just to be safe."}, // 52
    {"Goku, si aprendiste esos pasos con tanta precisión, puedes aprender a doblar una sábana.", "Goku, if you can get those dance steps exactly right, you can learn to fold a sheet."}, // 53
    {"Dos colas, dos orgullos y al final un solo guerrero. ¡Y todavía le sobra tiempo para bromear!", "Two tails, two mighty egos, and finally one fighter. And he's still got time for jokes!"}, // 54
    {"Señor Satán, Pan ya sabe que la adora. No hace falta llegar con otro camión de regalos.", "Mr. Satan, Pan knows you love her. You don't need another truckload of presents."}, // 55
    {"Videl, quédate a tomar té. Quiero oír tu versión de cómo conociste a mi hijo.", "Videl, stay for tea. I want to hear your side of how you met my son."}, // 56
    {"Se le puso el pelo rojo y hasta parece más tranquilo. Goku, ¿te sientes bien de veras?", "His hair went red and he actually looks calmer. Goku, are you sure you feel all right?"}, // 57
    {"Supremo Kaiosama, le confié a mi hijo. Lo menos que puede hacer es avisarme dónde anda.", "Supreme Kai, I trusted you with my son. The least you can do is tell me where he is."}, // 58
    {"¡Aretes y cola roja! Voy a necesitar un álbum entero para las fotos de esta familia.", "Earrings and a red tail! I'll need a whole album just for this family."}, // 59
    {"Señor Bills, queda otro pudín. Pero espere a que los niños terminen el suyo, por favor.", "Lord Beerus, there's another pudding. Please let the children finish theirs first."}, // 60
    {"¿También en el otro mundo hay torneos? Ahora entiendo por qué Goku nunca tenía prisa por volver.", "They hold tournaments in the Other World, too? That explains why Goku was never in a hurry."}, // 61
    {"Tapion, toca un poquito más. Hace rato que no veía a Trunks escuchar tan callado.", "Play a little longer, Tapion. I haven't seen Trunks listen this quietly in ages."}, // 62
    {"Pan, ven con tu abuela. Quiero saber qué aprendiste antes de que tu abuelo te enseñe otra cosa.", "Pan, come sit with Grandma. Tell me what you learned before Grandpa teaches you something else."}, // 63
    {"Uub, ¿tu familia sabe cuánto entrenas con Goku? Te llevarás una olla para compartir con todos.", "Uub, does your family know how hard Goku works you? Take a pot of food home for everyone."}, // 64
    {"Con esa fuerza todavía hablas bajito para no asustar a nadie. Eso sí que me gusta, Uub.", "All that strength and you still speak softly so you won't scare anyone. I like that, Uub."}, // 65
    {"Maestro Roshi, hoy Goku vuelve antes de cenar. Se lo encargo a usted personalmente.", "Master Roshi, Goku is coming home before dinner today. I'm putting you personally in charge."}, // 66
    {"¿Y ahora quién va a explicarle a la tortuga por qué su maestro rompió otra camisa?", "Who's going to explain to Turtle why his master split yet another shirt?"}, // 67
    {"Así que usted crio a Goku. Venga, abuelo Gohan. Tengo años de preguntas que hacerle.", "So you're the man who raised Goku. Come in, Grandpa Gohan. I've got years of questions."}, // 68
    {"Nam, mi padre también sabe lo que es velar por todo un pueblo. Lleve agua para el camino.", "Nam, my father knows what it means to look after a whole village. Take some water for the road."}, // 69
    {"Goku me habló de ti, Ocho. Un corazón así de bueno vale más que cualquier invento de la Patrulla Roja.", "Goku told me about you, Eighter. A heart that kind is worth more than anything the Red Ribbon Army built."}, // 70
    {"¿El padre de Vegeta? Esa manera de levantar la barbilla no se la tuvo que enseñar nadie.", "Vegeta's father? Nobody had to teach his son that way of lifting his chin."}, // 71
    {"Gohan ya tiene su propia familia. Eso no quiere decir que pueda salir de casa sin una bufanda.", "Gohan has a family of his own. He can still catch cold if he goes out without a scarf."}, // 72
    {"Bardock, mírame un momento. Ah, sí. Goku pone exactamente esa cara cuando quiere salirse con la suya.", "Bardock, look at me a moment. Oh, yes. Goku makes that very face when he wants his way."}, // 73
    {"Trunks, ¿quién atiende la empresa mientras andas por el espacio? Mejor no le preguntemos a Bulma.", "Trunks, who's running the company while you're off in space? Perhaps we'd better not ask Bulma."}, // 74
    {"Fasha, entre tantos saiyajin gritones, tú pareces de las que se hacen escuchar sin levantar la voz.", "Fasha, surrounded by all those shouting Saiyans, you look like you can make yourself heard without yelling."}, // 75
    {"¡Goku, no toques ese hielo con la mano! A ese dragón le conviene que te confíes.", "Goku, don't touch that ice with your bare hand! That dragon wants you to let your guard down."}, // 76
    {"Que seas hermano de Goku no te daba derecho a llevarte a mi Gohan.", "Being Goku's brother never gave you the right to take my Gohan."}, // 77
    {"Raditz ya daba trabajo de tamaño normal. ¡Ahora la cola sola ocupa todo el camino!", "Raditz was enough trouble at his usual size. Now his tail alone blocks the whole road!"}, // 78
    {"¿Estos bichos salen de semillas? Goten, antes de plantar nada me enseñas la bolsita.", "Those things grow from seeds? Goten, show me the packet before you plant anything."}, // 79
    {"¿Arrasaste una ciudad para anunciar tu llegada? ¡Qué clase de saludo es ese, Nappa!", "You flattened a city just to announce your arrival? What kind of greeting is that, Nappa?"}, // 80
    {"Goten, puedes llamar a tu novia después. Mientras estés aquí, come con las dos manos en la mesa.", "Goten, you can call your girlfriend later. While you're here, both hands at the table."}, // 81
    {"Zarbon, con tanto mirarte en el espejo se te va a pasar la hora del combate.", "Zarbon, keep staring in that mirror and you'll miss your own fight."}, // 82
    {"¿Tanto presumir la cara bonita para acabar así? Por eso yo siempre pregunto por los modales.", "All that fuss over a handsome face and it ends like this? That's why I always ask about manners."}, // 83
    {"Dodoria, ¿también necesitabas esas púas para asustar a los niños de Namek? Qué vergüenza.", "Dodoria, did you really need those spikes to frighten children on Namek? Shame on you."}, // 84
    {"Cui, si tu plan depende de que Vegeta se distraiga, más vale que tengas otro.", "Cui, if your plan depends on Vegeta losing focus, you'd better have a second one."}, // 85
    {"Capitán Ginyu, devuelve ese cuerpo. ¡Reconozco a mi marido hasta cuando lo maneja otro!", "Captain Ginyu, give that body back. I know my husband even when someone else is driving!"}, // 86
    {"Recoome, tu presentación ya duró más que el recreo de Goten. ¿Vas a pelear o a saludar otra vez?", "Recoome, your introduction lasted longer than Goten's recess. Are you fighting or taking another bow?"}, // 87
    {"Burter presume de ser el más rápido. A ver si llega primero cuando toque lavar los platos.", "Burter says he's the fastest. Let's see who gets to the sink first when the dishes need doing."}, // 88
    {"Jeice, con ese pelo tan cuidado debiste de madrugar mucho antes que tus compañeros.", "Jeice, hair that tidy means you must get up long before the rest of your squad."}, // 89
    {"¿Detienes el tiempo aguantando el aire? Guldo, Goten ya lo intentó y acabó con hipo.", "You stop time by holding your breath? Guldo, Goten tried that and got the hiccups."}, // 90
    {"Freezer, puedes bajarte de esa sillita para escuchar lo que te tengo que decir sobre Namek.", "Frieza, get down from that little chair. I've got a thing or two to say to you about Namek."}, // 91
    {"¿De qué te sirven esos cuernos? Todavía te tienes que agachar para oír a alguien decirte que no.", "What good are those horns? You still have to bend down to hear somebody tell you no."}, // 92
    {"Esa cabeza sigue creciendo hacia atrás. ¡Krilin, no te quedes justo detrás de él!", "That head keeps growing backward. Krillin, don't stand right behind him!"}, // 93
    {"Tan pequeño y con esa voz tan tranquila. Gohan, de este sí que no te fíes.", "So small, and such a quiet voice. Gohan, this is one you really can't trust."}, // 94
    {"Si tienes que temblar así para usar toda tu fuerza, Freezer, hasta yo sé que no te va a durar.", "If using all your power makes you shake like that, Frieza, even I know it won't last."}, // 95
    {"Te reconstruyeron pieza por pieza y lo primero que haces es venir a la Tierra. ¡Qué fijación!", "They rebuilt you piece by piece and the first thing you did was come to Earth. Talk about holding a grudge!"}, // 96
    {"Ahora conozco al padre de Freezer. Ya veo que en esa familia nadie enseñaba a pedir perdón.", "So this is Frieza's father. I can see nobody in that family taught their children to apologize."}, // 97
    {"Appule, si te mandaron vigilar a Vegeta, te tocó el peor turno de todos.", "Appule, if they put you on Vegeta watch, you drew the worst shift of all."}, // 98
    {"Muchacho, ese uniforme de Freezer no te obliga a seguir órdenes crueles.", "Young man, wearing Frieza's uniform doesn't mean you have to carry out cruel orders."}, // 99
    {"Dieciséis, mira en ese árbol. Si guardamos silencio, tal vez los polluelos asomen la cabeza.", "Sixteen, look in that tree. If we're quiet, the chicks might poke their heads out."}, // 100
    {"Diecisiete, ¿de verdad te ocupas de una isla entera? Pan querrá ver cada animal que proteges.", "Seventeen, you really look after a whole island? Pan will want to see every animal you protect."}, // 101
    {"Dieciocho, si Marron se queda a jugar, quédate tú también. Que por una tarde nos sirvan el té a nosotras.", "Eighteen, if Marron stays to play, stay with her. For once, let somebody else pour us the tea."}, // 102
    {"Diecinueve, muy bonita la reverencia. Ahora quita esas manos de mi marido.", "Nineteen, that's a lovely bow. Now take those hands off my husband."}, // 103
    {"Doctor Gero, tantos años de estudio desperdiciados persiguiendo a un solo hombre.", "Dr. Gero, all those years of study wasted chasing one man."}, // 104
    {"¡Oí ese ruido de cigarra y se me heló la sangre! Niños, entren hasta que sepa dónde está Cell.", "That cicada sound made my blood run cold! Boys, stay inside until I know where Cell is."}, // 105
    {"Te tragaste a Diecisiete y ya estás buscando a su hermana. ¡Deja en paz a esa familia!", "You swallowed Seventeen and now you're after his sister. Leave that family alone!"}, // 106
    {"Cell llamó a aquello un juego. Yo vi a mi hijo entrar solo en aquel cuadrilátero.", "Cell called it a game. I saw my son walk into that ring alone."}, // 107
    {"Regresaste incluso después de lo que hizo Goku. Nunca olvidaré el precio de aquella pelea.", "You came back even after what Goku did. I'll never forget what that fight cost us."}, // 108
    {"Son chiquitos como niños y se ríen cuando alguien cae. De su padre aprendieron lo peor.", "Tiny as children, and they laugh when somebody falls. They got the worst of their father."}, // 109
    {"Gogeta, dime la verdad. ¿Cuántas veces pisó Goku a Vegeta antes de que les saliera la fusión?", "Tell me the truth, Gogeta. How many times did Goku step on Vegeta before they got that fusion right?"}, // 110
    {"Dabura, en mi casa escupir ya era de mala educación antes de saber que convertías gente en piedra.", "Dabura, spitting was already bad manners in my house before I learned you turn people to stone."}, // 111
    {"Buu, hice dulces para compartir. Si te comes la bandeja, luego ¿en qué sirvo los demás?", "Buu, I made sweets to share. If you eat the tray, what am I supposed to serve the rest on?"}, // 112
    {"Ese Buu gris me da escalofríos. Hasta el otro Buu parece necesitar que alguien lo defienda.", "That gray Buu gives me chills. Even the other Buu looks like he needs someone on his side."}, // 113
    {"¿Tú eres el que convirtió a la gente en dulces? ¡Mírame bien antes de levantar esa antena!", "Are you the one who turned people into sweets? Look me in the eye before you raise that antenna!"}, // 114
    {"Reconozco ese chaleco, Buu. Devuélveme a los niños y después hablamos.", "I know that vest, Buu. Give the boys back. Then we'll talk."}, // 115
    {"¡Quítate la ropa de mi hijo! Gohan, si puedes oírme, aquí está mamá.", "Take my son's clothes off! Gohan, if you can hear me, Mom's right here."}, // 116
    {"Ese pequeñajo mira un planeta como Goten mira una pelota. ¡Ni se le ocurra lanzarlo!", "That little fellow looks at a planet the way Goten looks at a ball. He'd better not throw it!"}, // 117
    {"Garlic, todavía me acuerdo de tus hombres llevándose a Gohan. Él apenas sabía decir tu nombre.", "Garlic, I remember your men taking Gohan. He could barely pronounce your name."}, // 118
    {"Puedes crecer todo lo que quieras, Garlic. Todavía recuerdo al cobarde que secuestró a mi niño.", "Grow all you like, Garlic. I still remember the coward who kidnapped my little boy."}, // 119
    {"Doctor Wheelo, si necesita un cuerpo, constrúyase uno. El de Goku ya tiene familia.", "Dr. Wheelo, if you need a body, build one. Goku's already has a family."}, // 120
    {"Turles se parece a Goku hasta que sonríe. A mi marido nunca le vi esa crueldad en la cara.", "Turles looks like Goku right up until he smiles. I've never seen that cruelty on my husband's face."}, // 121
    {"Vaya, Vegeta cambió de peinado. Espero que le preguntara a Bulma antes de tocarse el bigote.", "Well, Vegeta changed his hair. I hope he asked Bulma before doing anything to that mustache."}, // 122
    {"Slug, ¿has venido de tan lejos solo para robarnos el sol? ¡Que aquí vive gente!", "Slug, did you come all this way just to steal our sunlight? People live here!"}, // 123
    {"¡Mira dónde pones esos pies, Slug! Desde allá arriba tal vez no veas nuestra casa, pero está aquí.", "Watch those feet, Slug! You may not see our house from up there, but it's right here."}, // 124
    {"Salza, esa espada de luz se apaga antes de entrar. Ya tengo cuchillos suficientes.", "Salza, switch off that blade before you come in. I own plenty of knives."}, // 125
    {"Cooler, ¿viniste a vengar a tu hermano o a demostrar que eras mejor? Decídete.", "Cooler, did you come to avenge your brother or prove you're better than him? Make up your mind."}, // 126
    {"Esa máscara te tapa la boca, Cooler. Quizá así por fin escuchemos a alguien más.", "That mask covers your mouth, Cooler. Maybe somebody else will finally get a word in."}, // 127
    {"Goku dijo que destruyó a Cooler. ¡Se le olvidó contarme que había toda una fila esperando turno!", "Goku said he destroyed Cooler. He forgot to mention the whole line waiting for a turn!"}, // 128
    {"Trece, ese sombrero sería muy simpático si dejaras de hablar de matar a mi esposo.", "Thirteen, that hat would be downright charming if you'd stop talking about killing my husband."}, // 129
    {"¿Te armaste con las piezas de tus compañeros? Ni Bulma desordena así su taller.", "You put yourself together with your partners' parts? Even Bulma keeps a tidier workshop."}, // 130
    {"Broly, siéntate donde estés cómodo. Goku puede esperar afuera hasta que termines de comer.", "Broly, sit wherever you're comfortable. Goku can wait outside until you've finished eating."}, // 131
    {"Broly, te oigo desde la montaña. Baja un poco la voz y dime qué te pasó.", "Broly, I can hear you from the mountain. Lower your voice a little and tell me what's wrong."}, // 132
    {"Con esa fuerza podrías arrancar la montaña. ¡Y es precisamente por eso que te pido que pares!", "You could uproot the mountain with that strength. That's exactly why I'm asking you to stop!"}, // 133
    {"Zangya, no me gustó nada cómo miraste a los chicos en aquel torneo.", "Zangya, I didn't like the way you were looking at the boys at that tournament."}, // 134
    {"Bojack, un torneo para jóvenes no es una invitación para tu banda.", "Bojack, a tournament for youngsters isn't an invitation for your gang."}, // 135
    {"¿Eso llamas ser capitán, Bojack? Hasta tus propios compañeros tendrían que cuidarse la espalda.", "Is that what you call being a captain, Bojack? Even your own crew has to watch its back."}, // 136
    {"Janemba se ríe como un bebé. Nunca había oído una risa tan alegre que me diera tanto miedo.", "Janemba laughs like a baby. I've never heard such a happy sound give me such a fright."}, // 137
    {"Hace un momento eras redondo y ahora hasta espada tienes. ¡Goku, no le des tiempo a cambiar otra vez!", "A moment ago you were round, and now you've got a sword. Goku, don't let him change again!"}, // 138
    {"Tapion, ¿esa criatura cabía dentro de ti? Con razón te costaba tanto conciliar el sueño.", "Tapion, that creature fit inside you? No wonder you had such trouble sleeping."}, // 139
    {"Baby, reconozco la cara de Vegeta. Lo que dice esa boca no lo diría él.", "Baby, I recognize Vegeta's face. I know those words aren't his."}, // 140
    {"Vegeta tiene a Bulma y a sus hijos. ¡Suéltalo, Baby! Ya tiene una vida a la que volver.", "Vegeta has Bulma and his children. Let him go, Baby! He's got a life to get back to."}, // 141
    {"Cada vez que Baby gana fuerza, Vegeta parece más lejos. Trunks, háblale. Tal vez te oiga.", "Every time Baby gets stronger, Vegeta seems further away. Talk to him, Trunks. He might hear you."}, // 142
    {"Un mono dorado con la voz de Baby. ¡Vaya día para que Goku se olvide de contarme su plan!", "A golden ape with Baby's voice. What a day for Goku to forget to tell me his plan!"}, // 143
    {"¿Dos Diecisiete en uno? Dieciocho sabría decirme si queda algo de su hermano ahí dentro.", "Two Seventeens in one? Eighteen could tell me if any of her brother is still in there."}, // 144
    {"Con ese calor doras el pan desde la otra punta de la cocina. ¡Y también las cortinas, cuidado!", "With that heat you could toast bread across the kitchen. And the curtains, so be careful!"}, // 145
    {"Una sola estrella y ya traes semejantes problemas. Ahora entiendo por qué había que cuidar las esferas.", "One star and already this much trouble. Now I understand why those Dragon Balls needed looking after."}, // 146
    {"¿Te comiste las siete esferas? ¡Goten, ni se te ocurra preguntar a qué saben!", "You swallowed all seven Dragon Balls? Goten, don't you dare ask what they taste like!"}, // 147
    {"Tao Pai Pai, en esta familia ya tuvimos bastante con los que cobran por hacer daño.", "Mercenary Tao, this family's had enough of people who make a living hurting others."}, // 148
    {"Con esa melena Vegetto tarda más en salir de la fusión que en enredarse el pelo.", "With hair that long, Vegito will get it tangled before the fusion even wears off."}, // 149
    {"General Blue, puede alisarse el uniforme cuanto quiera. Yo sigo viendo el emblema de la Patrulla Roja.", "General Blue, straighten your uniform all you like. I can still see the Red Ribbon badge."}, // 150
    {"¿Tu rayo busca la maldad del corazón? Con Goku escogiste al hombre equivocado.", "Your beam looks for wickedness in the heart? You picked the wrong man in Goku."}, // 151
    {"¿Pilaf necesita toda esa máquina para ser más alto? Mi papá le prestaría un banquito.", "Pilaf needs that whole machine just to be taller? My father would lend him a stool."}, // 152
    {"Hatchiyack, guardar tanto rencor ha de pesar más que esa armadura.", "Hatchiyack, carrying that much hatred must weigh more than the armor."}, // 153
    {"Tambourine, Krilin era amigo de Goku. En esta casa nadie se ha olvidado de él.", "Tambourine, Krillin was Goku's friend. Nobody in this house has forgotten him."}, // 154
    {"Goku era un niño cuando se enfrentó a ese rey demonio. Ahora que soy madre me tiembla todo de pensarlo.", "Goku was a child when he faced that Demon King. Now that I'm a mother, just thinking about it makes me shake."}, // 155
    {"Arale, puedes jugar con Goten. Una sola regla: ¡la montaña se queda en una pieza!", "Arale, you can play with Goten. Just one rule: the mountain stays in one piece!"}, // 156
    {"¡Pero si soy yo! Papá guardó ese casco. Me pregunto si todavía me entrará.", "That's me! Daddy kept that helmet. I wonder if it still fits."}, // 157
    {"Videl se levantó una y otra vez. Tú, Spopovich, debiste bajar los puños mucho antes.", "Videl kept getting back up. You should have lowered your fists long before that, Spopovich."}, // 158
    {"Ese Gohan tuvo que crecer demasiado pronto. Hijo, aquí puedes descansar todo el tiempo que quieras.", "That Gohan had to grow up far too soon. Son, you can rest here as long as you like."}, // 159
    {"Hasta herido siguió protegiendo a Trunks. Me gustaría que alguien hubiera podido protegerlo a él.", "Even hurt, he kept protecting Trunks. I wish someone could have been there to protect him."}, // 160
    {"Goku, te quedó enorme el cuenco otra vez. Ya sé, ya sé: la ración sigue siendo la misma.", "Goku, that bowl looks enormous on you again. I know, I know: same portion as usual."}, // 161
    {nullptr, nullptr}, // 162
    {"Trunks, mira bien a tu maestro. Esos rayos tuyos me recuerdan a los de él.", "Trunks, take a good look at your teacher. Your lightning reminds me of his."}, // 163
    {"Zeno, te aparté un asiento pequeño. Pero antes de borrar nada, me preguntas.", "Zeno, I saved you a little seat. But ask me before you erase anything."}, // 164
    {"Por un momento pensé que iba a hacerse rubio. Goku, ¿cuántas sorpresas guardas todavía?", "For a moment I thought he was about to turn blond. Goku, how many surprises are you keeping from me?"}, // 165
    {"Oigo el chisporroteo de los aretes desde aquí. Vegetto, aléjate del tendedero.", "I can hear those earrings crackling from here. Vegito, step away from the clothesline."}, // 166
    {"Piccoro, en Namek fuiste en busca de Gohan. Por eso no te cierro la puerta cuando vienes sin avisar.", "Piccolo, you went looking for Gohan on Namek. That's why my door's open even when you come unannounced."}, // 167
    {"Pilaf, ¿están los tres apretados en ese aparato? ¡Por lo menos déjales abrir una ventana!", "Pilaf, are all three of you squeezed into that contraption? At least let them open a window!"}, // 168
    {"¡Ese brillo dorado se ve desde el valle! Goku, dime que ese enorme mono te reconoce.", "That golden glow is visible from the valley! Goku, tell me that great ape recognizes you."}, // 169
    {"Vegeta, ¿también te encogiste tú? Voy a tener que bajar otro estante.", "Vegeta, did you shrink too? I'll have to lower another shelf."}, // 170
    {"Kibitoshin, si transportas a Gohan sin avisar, déjame al menos una nota.", "Kibito Kai, if you whisk Gohan away, leave me a note at the very least."}, // 171
    {"Gogeta, con tanto pelo no veo cuál de los dos pone esa sonrisa. Aunque podría adivinarlo.", "Gogeta, all that hair makes it hard to tell whose smile that is. I could take a guess, though."}, // 172
    {"Garlic, la inmortalidad te dejó mucho tiempo para pensar. Qué pena que sigas pensando en lo mismo.", "Garlic, immortality gave you plenty of time to think. A shame you're still thinking the same old thoughts."}, // 173
    {"Fasha, hasta en forma de mono distingo esa mirada. Ojalá puedas reconocer a los tuyos.", "Fasha, even as an ape I recognize that look. I hope you can recognize your own people."}, // 174
    {"Si el Nappa de antes hacía temblar las ventanas, con ese tamaño tendremos que recoger los vidrios.", "Nappa used to shake the windows. At that size we'll be sweeping up glass."}, // 175
    {"¿También el papá de Goku se hacía mono? En esta familia las viejas fotos necesitan explicación.", "Goku's father turned into an ape too? The old family photos could use some captions."}, // 176
    {"Glorio, si Goku te ofrece manejar, dile que yo recomendé que siguieras conduciendo tú.", "Glorio, if Goku offers to drive, tell him I said you should keep the wheel."}, // 177
    {"Shallot, que hayas olvidado de dónde vienes no quiere decir que debas cenar solo.", "Shallot, forgetting where you came from doesn't mean you have to eat alone."}, // 178
    {"Minotia, tu hermano te guarda un lugar. Siéntate; me gustaría oírlos tocar juntos.", "Minotia, your brother's saving you a seat. Sit down. I'd love to hear the two of you play together."}, // 179
    {"Goku, si esa cola empieza a moverse al salir la luna, te quiero lejos de las casas.", "Goku, if that tail starts twitching at moonrise, I want you well away from the houses."}, // 180
    {"Uub llegó al torneo pensando en su aldea. Así se reconoce a un buen muchacho.", "Uub went to the tournament thinking about his village. That's how you recognize a good boy."}, // 181
    {"Gohan, mi niño, enséñame las rodillas. Sabía que ese paseo había sido más que un paseo.", "Gohan, sweetheart, let me see your knees. I knew that walk was more than a walk."}, // 182
    {"Mucchi Mocchi, nadie necesita un látigo para que lo escuchen en mi mesa.", "Mucchi Mocchi, nobody needs a whip to be heard at my table."}, // 183
    {"Gran Supremo Kaiosama, su risa me deja más tranquila. ¡Siéntese, que se enfría el té!", "Grand Supreme Kai, your laugh puts me at ease. Take a seat before the tea gets cold!"}, // 184
    {"Guardián de la segunda esfera, ¿de verdad hay que pelear antes de que contestes una pregunta?", "Guardian of the second Dragon Ball, do we really have to fight before you'll answer one question?"}, // 185
    {"Pan, llevas la misma cara de traviesa que ponía Gohan cuando creía que no lo veía.", "Pan, that's the very same mischievous look Gohan wore when he thought I couldn't see him."}, // 186
    {"Señor Popo, me gustaría ver cómo cuida su jardín. En Paozu las hierbas crecen hasta en las macetas vacías.", "Mr. Popo, I'd love to see how you tend your garden. In Paozu weeds grow even in the empty pots."}, // 187
    {"Raditz, ni con semejantes colmillos puedes asustarme más que el día que te llevaste a mi hijo.", "Raditz, even those fangs can't frighten me more than the day you took my son."}, // 188
    {"Mutaito, usted le enseñó al maestro Roshi. ¿De casualidad le quedaron apuntes sobre disciplina?", "Mutaito, you taught Master Roshi. You wouldn't happen to have kept your notes on discipline?"}, // 189
    {"Toma, si peleaste junto a Bardock, quizá puedas contarles a mis hijos cómo era su abuelo.", "Tora, if you fought alongside Bardock, perhaps you can tell my boys what their grandfather was like."}, // 190
    {"Maestro, ya vi los músculos. Puede soltar el aire antes de que se le empañen las gafas.", "Master Roshi, I've seen the muscles. You can breathe now before your sunglasses fog up."}, // 191
    {"Ebifurya, guarda ese aliento helado para cuando se nos descomponga el refrigerador.", "Ebifurya, save that icy breath for the next time our refrigerator breaks down."}, // 192
    {"Trunks, si vas a transformarte en plena nave, comprueba primero que Pan esté bien sujeta.", "Trunks, if you're going to transform aboard the ship, make sure Pan is strapped in first."}, // 193
    {"Xicor, ya oí lo que dices de tu origen. Ahora quisiera oír lo que tienes pensado hacer con tu vida.", "Xicor, I've heard what you say about your origins. I'd rather hear what you plan to do with your life."}, // 194
    {"Pumbukin, a juzgar por esa sonrisa, tú también vienes a preguntar si repito ración.", "Fasha's friend Shugesh, isn't it? Judging by that grin, you're here to ask about seconds."}, // 195
    {"Turles, de mono podrías arrancar ese árbol de una vez. ¡Por fin le darías un uso decente a tu fuerza!", "Turles, as an ape you could uproot that tree for good. A decent use for all that strength at last!"}, // 196
    {"Tottepo, no hace falta que hables mucho. Acércame tu cuenco cuando quieras más.", "Borgos, you don't have to say much. Just pass me your bowl when you want more."}, // 197
    {"Amond, dile a Turles que sus hombres tampoco tienen permiso para plantar nada aquí.", "Amond, tell Turles his men don't have permission to plant anything here either."}, // 198
    {"Bardock, con esa cola roja sí que se nota el parecido con Goku. Ven, que los niños quieren verte.", "Bardock, that red tail really brings out the family resemblance. Come over, the boys want to see you."}, // 199
    {"Goku, llevas tanto pelo rojo encima que esta vez sí te creeré si dices que no necesitas abrigo.", "Goku, you're covered in so much red fur I'll believe you if you say you don't need a coat."}, // 200
    {"¡Dejen de lanzarle energía a Super Diecisiete! Hasta desde aquí veo cómo le vuelve el color a la cara.", "Stop throwing energy at Super Seventeen! Even from here I can see the color coming back to his cheeks."}, // 201
    {"Vegeta, déjame sacarte una foto así. Quiero ver la cara de Bulma cuando le enseñe la cola.", "Vegeta, hold still for a picture. I want to see Bulma's face when I show her the tail."}, // 202
    {"Angila, guarda esos brazos largos. Si quieres el salero, en esta casa se pide por favor.", "Angila, pull those long arms back. In this house you ask someone to pass the salt."}, // 203
    {"Dorodabo, con esas alas ya puedes ir cerrando la ventana por fuera. Se nos mete el frío.", "Dorodabo, while you're out there with those wings, shut the window. You're letting the cold in."}, // 204
    {"Pui-Pui, a Vegeta no lo vas a impresionar hablándole de gravedad. ¡Pregúntale a Bulma!", "Pui Pui, you won't impress Vegeta by talking about gravity. Just ask Bulma!"}, // 205
    {"Dore, ¿te hicieron ese casco a medida? Goten lleva un rato preguntándome si pesa más que él.", "Dore, was that helmet made to measure? Goten keeps asking if it weighs more than he does."}, // 206
    {"Neiz, puedes esconder la cabeza cuanto quieras. Igual te oigo refunfuñar.", "Neiz, tuck your head away all you like. I can still hear you grumbling."}, // 207
    {"Kaio del Norte, ¿puede pasarle un recado a Goku? Dígale que los niños preguntan por él.", "King Kai, could you pass Goku a message? Tell him the boys have been asking for him."}, // 208
    {"Rasin, si tu compañero viene también, avísame. No me gusta dejar a nadie sin asiento.", "Rasin, let me know if your partner's coming too. I don't like leaving anyone without a chair."}, // 209
    {"Spopovich, en el público había niños mirando cómo tratabas a Videl. ¿Eso querías enseñarles?", "Spopovich, there were children in the stands watching what you did to Videl. Is that what you wanted to teach them?"}, // 210
    {"Zarbon, después de cambiar así tendrás que mandar a ensanchar esa armadura por los dos lados.", "Zarbon, after that transformation you'll have to let that armor out on both sides."}, // 211
    {"Yamu, aleja ese aparato de Gohan. Nadie te dio permiso de tomarle su energía.", "Yamu, get that contraption away from Gohan. Nobody gave you permission to take his energy."}, // 212
    {"Esa muchacha del mar parece salida de un cuento. Goten, espera a conocerla antes de acercarte al agua.", "That girl from the sea looks like somebody from a fairy tale. Goten, get to know her before you go near the water."}, // 213
    {"¿Goku y Gohan juntos? ¿A cuál de los dos le pregunto quién se terminó el arroz?", "Goku and Gohan together? Which one do I ask about who finished the rice?"}, // 214
    {"Vegetto, después de tantos años sigues levantando una ceja igual que Vegeta.", "Vegito, after all these years you still raise one eyebrow exactly like Vegeta."}, // 215
    {"Gokhan, me sonríes como mi hijo y pides otra ración como su padre. Ya voy entendiendo la fusión.", "Gokhan, you smile like my son and ask for seconds like his father. I'm starting to understand fusion."}, // 216
    {"Broly, te creció hasta la cola. Si estás confundido, quédate aquí hasta que pase el susto.", "Broly, even your tail's grown. If you're confused, stay here until the fright passes."}, // 217
    {"Esas chispas son de Gohan, Gokhan. Las conozco desde que mi hijo apenas me llegaba al hombro.", "Those sparks are Gohan's, Gokhan. I've known them since my boy barely came up to my shoulder."}, // 218
    {"Gokhan, entre esa melena y el hambre de los dos, vamos a tener que turnarnos para ir al mercado.", "Gokhan, between that mane and both of your appetites, we'll have to take turns going to market."}, // 219
    {"Vegetto, ya vi el pelo dorado. ¿Les quedó algo de energía para visitar a sus dos familias?", "Vegito, I've seen the golden hair. Have you got any energy left to visit both families?"}, // 220
    {"Vegetto, avisa antes de encender esas chispas. Pan estaba a punto de darte la mano.", "Vegito, warn us before you start sparking. Pan was about to take your hand."}, // 221
    {"Vegetto, si esa melena te tapa los aretes, ¿cómo sé cuándo vuelvo a tener marido?", "Vegito, if that mane hides the earrings, how will I know when I've got my husband back?"}, // 222
    {"Pan, ese señor con aretes y cola se parece al abuelo por una muy buena razón. Siéntate, va para largo.", "Pan, there's a good reason that man with the earrings and tail looks like Grandpa. Sit down, it's a long story."}, // 223
    {"Gogetto, empecemos por lo sencillo. ¿Cuántos pares de zapatos hay que dejar a la entrada?", "Gogetto, let's start with something simple. How many pairs of shoes do we leave by the door?"}, // 224
    {"Gogetto, hasta el reflejo del cucharón se puso dorado. ¡Qué manera de anunciar que llegaste!", "Gogetto, even the reflection in my ladle turned gold. That's one way to announce your arrival!"}, // 225
    {"Con tanto poder junto, Gogetto, me conformo con que controles una sola cosa: el volumen de tu voz.", "With all that power together, Gogetto, I'd settle for you controlling one thing: the volume of your voice."}, // 226
    {"Uub, lo primero que hiciste fue preguntar por los demás. Tu aldea puede estar orgullosa.", "Uub, the first thing you did was ask after everybody else. Your village can be proud of you."}, // 227
    {"¿Un rey que se vuelve mono? Espero que se acuerde de dónde dejó la corona al amanecer.", "A king who turns into an ape? I hope he remembers where he left his crown come morning."}, // 228
    {"Gogetto, esa melena necesitaría su propio asiento. Pásala por encima del respaldo.", "Gogetto, that mane could use a chair of its own. Just drape it over the back."}, // 229
    {"Gogetto, ya sé que es una cola de verdad. ¡No hacía falta tirar mi cesto para demostrármelo!", "Gogetto, I know it's a real tail. You didn't have to knock over my basket to prove it!"}, // 230
    {"Goku, hasta tres puedo contar contigo. Pero si ese Kaioken te duele, me lo dices.", "Goku, I can count to three along with you. But if that Kaio-ken hurts, tell me."}, // 231
    {"¿Veinte veces? ¡Goku, el doctor te pidió reposo y tú convertiste eso en un problema de multiplicar!", "Twenty times? Goku, the doctor said to rest and you turned it into a multiplication problem!"}, // 232
    {"Ahora entiendo para qué le daban energía todos. Goku, acuérdate de darles las gracias uno por uno.", "Now I see why everyone lent you their energy. Goku, remember to thank them one by one."}, // 233
    {"Gogetto, voy a dibujar un árbol familiar solo para saber en qué oreja va cada arete.", "Gogetto, I'll have to draw a family tree just to work out which earring goes on which ear."}, // 234
    {"Gogetto, entre esos aretes y ese brillo, no hay forma de que entres a casa de puntillas.", "Gogetto, with those earrings and that glow, there's no sneaking into the house on tiptoe."}, // 235
    {"Vegeta, aún te saltan rayos cuando te emocionas. Los años tampoco te quitaron la paciencia que me debes.", "Vegeta, you still spark when you get excited. And after all these years you still owe me a little patience."}, // 236
    {"Vegeta, ¿ya viste tu peinado de perfil? Trunks quiere saber cuánto tardará el suyo en crecer así.", "Vegeta, have you seen your hair from the side? Trunks wants to know how long it'll take his to grow like that."}, // 237
    {"Gogetto, dime si esos aretes también aguantan los rayos. Me gustaría devolverlos enteros.", "Gogetto, tell me those earrings can take the lightning. I'd like to give them back in one piece."}, // 238
    {"Gogetto, levanta esa melena para que pueda contarte los aretes. ¡Una pierde la cuenta!", "Gogetto, lift that mane so I can count the earrings. A woman loses track!"}, // 239
    {"Vegeta sigue rubio y sigue diciendo que el entrenamiento es urgente. Hay cosas que ni los años cambian.", "Vegeta's still blond and still says training is urgent. Some things don't change with age."}, // 240
    {"Gogetto, los aretes ya me explican una cosa. ¿Quién me explica ahora el pelaje rojo?", "Gogetto, the earrings explain one thing. Now who's going to explain the red fur?"}, // 241
    {"Kishime, guarda esa electricidad. Con una lámpara nos alcanza para iluminar la mesa.", "Kishime, put that electricity away. One lamp gives us plenty of light at the table."}, // 242
    {"Goten, hacerte rubio para salir con una chica cuenta como arreglarte solo si también te peinas.", "Goten, going blond for a date only counts as getting ready if you actually comb your hair."}, // 243
    {"Vegeta, ¿el rastreador todavía funciona con esa cola roja? Apuesto a que ni él sabe cuánto marcas.", "Vegeta, does the scouter still work with that red tail? I bet even it can't tell how strong you are."}, // 244
    {"¡Así que esa era tu verdadera cara, dragón del mar! Me alegro de haber sacado a Goten del agua.", "So that's your real face, sea dragon! I'm glad I got Goten out of the water."}, // 245
    {"Gohan, Pan te está mirando. Si te transformas, hazlo despacio para que ella pueda verlo bien.", "Gohan, Pan's watching. If you're going to transform, do it slowly so she can get a good look."}, // 246
    {"Gokoro, te vi de lejos y preparé arroz. Luego pensé en Piccoro y también saqué un vaso de agua.", "Gokoro, I saw you coming and made rice. Then I thought of Piccolo and set out a glass of water too."}, // 247
    {"Broly, con ese pelo tan largo casi no veo tus ojos. Quiero saber si todavía puedes oírme.", "Broly, I can barely see your eyes through all that hair. I want to know if you can still hear me."}, // 248
    {"Gogeta, la danza les salió perfecta. Las chispas del final ya me parecen una presumidera.", "Gogeta, the dance was perfect. I think the sparks at the end are just showing off."}, // 249
    {"Gohan, hasta con el pelaje rojo reconocería esa mirada. Ven a darle un abrazo a tu madre.", "Gohan, I'd know those eyes even with all that red fur. Come give your mother a hug."}, // 250
    {"Daiz, ¿toda la banda de Turles tiene que entrar a la vez? Mi cocina tiene una sola puerta.", "Daiz, does Turles's whole gang have to come in at once? My kitchen only has one door."}, // 251
    {"Catorce, con esos brazos podrías cargar toda la leña del invierno de una sola vez.", "Fourteen, with those arms you could carry a winter's worth of firewood in one trip."}, // 252
    {"Quince, ya vi lo que llevas en esa botella. Déjala afuera si vas a sentarte con los niños.", "Fifteen, I saw what's in that bottle. Leave it outside if you're sitting with the children."}, // 253
    {"Bujin, suelta esos hilos. En un torneo los chicos deberían poder mover sus propios brazos.", "Bujin, let go of those strings. A boy ought to be able to move his own arms in a tournament."}, // 254
    {"Baby, por pequeño que seas, en esta casa nadie entra en el cuerpo de otra persona.", "Baby, however small you are, nobody in this house gets to climb inside somebody else."}, // 255
    {"Kuu, antes de salir pregunta si Duu quiere acompañarte. Los hermanos deben cuidarse.", "Kuu, ask Duu if he wants to come along before you head out. Brothers should look after each other."}, // 256
    {"Kogu, si Trunks guarda la espada, guarda tú la tuya. Que empiecen en igualdad de condiciones.", "Kogu, if Trunks puts his sword away, put yours away too. Give him a fair start."}, // 257
    {"¿Super Sigma necesita a todo un equipo para moverse? Por fin unos muchachos que aprendieron a coordinarse.", "It takes a whole team to move Super Sigma? Finally, some youngsters who learned to work together."}, // 258
    {"Duu, las golosinas van después de la comida. Puedes poner esa cara todo lo que quieras.", "Duu, candy comes after your meal. You can keep making that face all you want."}, // 259
    {"Gomah, ser rey no te da permiso de cambiar la edad de una familia entera.", "Gomah, being king doesn't give you permission to change a whole family's age."}, // 260
    {"¡Qué olor trae ese dragón de dos estrellas! Goten, ni una gota de esa agua.", "What a smell that two-star dragon brings! Goten, don't drink a drop of that water."}, // 261
    {"Yakon, Goku no es una lámpara para que te comas su luz. ¡Ya verás lo que te cuesta la cena!", "Yakon, Goku isn't a lamp for you to feed on. Wait until you see what that dinner costs you!"}, // 262
    {"¿Otro Cooler de metal? Voy a reconocer ese ruido de pasos hasta con los ojos cerrados.", "Another metal Cooler? I'd know those footsteps with my eyes shut."}, // 263
    {"Redict, ven a la luz. No voy a juzgar a un visitante al que todavía no le he visto la cara.", "Redict, step into the light. I won't judge a visitor before I've even seen his face."}, // 264
    {"Bido, con esos hombros tapas la salida. Deja pasar a los chicos cuando termine el torneo.", "Bido, those shoulders are blocking the exit. Let the boys through when the tournament ends."}, // 265
    {"¡Luud ya está despierto del todo! Pan, si me oyes, dale una señal a tu abuela.", "Luud's wide awake now! Pan, if you hear me, give Grandma a sign."}, // 266
    {"¿Qué le hicieron a Broly en ese laboratorio? Hasta la bata de Gohan se queda fuera si trae algo de eso.", "What did they do to Broly in that lab? Even Gohan's lab coat stays outside if there's any of that on it."}, // 267
    {"Towa, a mi familia ya le cuesta bastante llegar a tiempo sin que alguien cambie la historia.", "Towa, my family has enough trouble being on time without someone changing history."}, // 268
    {"General Rilld, no convierta las casas en metal. Hay gente adentro que merece salir primero.", "General Rilldo, don't turn the houses to metal. The people inside deserve a chance to get out."}, // 269
    {"Kaio del Sur, si viene a presumir de sus alumnos, le presento al mío. ¡Gohan, trae tu diploma!", "South Kai, if you're here to brag about your students, meet mine. Gohan, bring your diploma!"}, // 270
    {"Tamagami Uno, deja la esfera donde puedas verla. Yo también cuento mis cosas antes de aceptar un reto.", "Tamagami Number One, put the ball where you can see it. I count my things before accepting a challenge too."}, // 271
    {"Baby, puedes copiarle la cara a Goku. No sabes cómo pronuncia mi nombre al volver a casa.", "Baby, you can copy Goku's face. You don't know how he says my name when he comes home."}, // 272
    {"Mira, si Towa te dice que pelees, ¿alguna vez te detienes a pensar qué quieres tú?", "Mira, when Towa tells you to fight, do you ever stop to think about what you want?"}, // 273
    {"Cellbuzer, ya reconocí más de una cara conocida en ti. Ninguna me trae buenos recuerdos.", "Cellbuzer, I can see more than one familiar face in you. None of them bring back happy memories."}, // 274
    {"¡Cinco estrellas y rayos por todas partes! Desconecta la radio, Goten, que se nos va a quemar.", "Five stars and lightning everywhere! Unplug the radio, Goten, before it burns out."}, // 275
    {"Dragón de siete estrellas, sal de debajo de la tierra. Una conversación se tiene cara a cara.", "Seven-star dragon, come up out of the ground. A conversation ought to be face to face."}, // 276
    {"Doctor Lychee, ¿de verdad estudió tantos años para seguir dándole vueltas al mismo rencor?", "Dr. Lychee, did you really study all those years just to keep nursing the same grudge?"}, // 277
    {"Tamagami Tres, una prueba de ingenio después de la pelea me parece muy bien. ¡Goku, pon atención!", "Tamagami Number Three, a test of wits after the fight sounds sensible. Goku, pay attention!"}, // 278
    {"Drum, si vas a obedecer al rey demonio, al menos pregúntate a quién le haces daño.", "Drum, if you're going to obey the Demon King, at least ask yourself who gets hurt."}, // 279
    {"Kami, desde su templo se ve todo. ¿Tan difícil era avisarme que Gohan estaba allá arriba?", "Kami, you can see everything from your lookout. Was it so hard to tell me Gohan was up there?"}, // 280
    {"Hijo, ni en ese futuro tan duro perdiste las ganas de ayudar. Déjame apartarte el pelo de los ojos.", "Son, even in that terrible future you still wanted to help. Let me brush that hair out of your eyes."}, // 281
    {"Shallot, ¿te acordaste de algo cuando se te puso el pelo dorado? Ven y cuéntamelo con calma.", "Shallot, did you remember anything when your hair went gold? Come tell me about it in your own time."}, // 282
    {"Shallot, con esa melena ya te reconoceré yo por los dos. Tú sigue buscando tus recuerdos.", "Shallot, with that mane I'll recognize you for both of us. You keep looking for your memories."}, // 283
    {"Gohan, tan pequeño y ya rubio. ¿Te parece si hoy te leo yo el cuento y mañana entrenamos?", "Gohan, so little and already blond. How about I read you a story today and we train tomorrow?"}, // 284
    {"Baby, te vi cuando todavía cabías en una mano. Desde entonces desconfío de todo lo que se arrastra.", "Baby, I saw you when you still fit in a hand. I've been wary of anything that crawls ever since."}, // 285
    {"Rilld, ¿todo ese metal sigue siendo parte de tu cuerpo? ¡Goten, baja ese imán ahora mismo!", "Rilldo, is all that metal still part of your body? Goten, put that magnet down right now!"}, // 286
    {"Gomah, tener un ojo más no te vuelve más sensato. Úsalo para mirar el desastre que hiciste.", "Gomah, another eye doesn't make you wiser. Use it to look at the mess you've made."}, // 287
    {"Gomah, ya te vemos desde todas las ventanas. Puedes dejar de ponerte de puntitas para parecer importante.", "Gomah, we can see you from every window. You can stop standing on tiptoe to look important."}, // 288
    {"¡Gomah, con ese tercer ojo tan grande deberías ver perfectamente dónde estás pisando!", "Gomah, with a third eye that enormous you should be able to see exactly where you're stepping!"}, // 289
    {"Rilld, aunque te confundas con el suelo de metal, sigo oyendo cómo te acercas.", "Rilldo, even if you blend into the metal floor, I can still hear you coming."}, // 290
    {"Buu, de todos los mundos que podías visitar, escogiste justamente aquel donde viven mis hijos.", "Buu, of all the worlds you could visit, you picked the very one where my boys live."}, // 291
    {"Buu, esa forma de fruncir el ceño es de Vegeta. ¡Bulma también se va a dar cuenta!", "Buu, that scowl belongs to Vegeta. Bulma's going to notice too!"}, // 292
    {"¿Te tragaste a Goku? Entonces tendrás su hambre y mi enojo. A ver qué haces con los dos.", "You swallowed Goku? Then you've got his appetite and my temper to deal with. Good luck with both."}, // 293
    {"Buu, aunque juntes toda esa fuerza, no vas a conseguir que deje de pedirte que los devuelvas.", "Buu, gather all the strength you want. I'll keep asking until you give them back."}, // 294
    {"Freezer, tanto arreglo nuevo y sigues con cara de que nadie te ha dicho que no.", "Frieza, all those new parts, and you still look like nobody has ever told you no."}, // 295
    {"Rey Cold, así que usted también cambia de forma. Eso explica unas cuantas cosas de su hijo.", "King Cold, so you change forms too. That explains a few things about your son."}, // 296
    {"Majestad, a este paso su retrato real va a necesitar tres marcos distintos.", "Your Majesty, at this rate your royal portrait will need three separate frames."}, // 297
    {"¿Esta sí es su última forma, rey Cold? Me gustaría saber con quién estoy hablando antes de seguir.", "Is this really your final form, King Cold? I'd like to know who I'm talking to before we go on."}, // 298
    {"Rey Cold, agrandarse no le da la razón. Y desde allá arriba va a tener que agacharse para escucharme.", "King Cold, getting bigger doesn't make you right. From up there you'll have to bend down to hear me."}, // 299
    {"Mucchi, creí que el látigo era lo que había que vigilar. ¡Ahora resulta que tiene voluntad propia!", "Mucchi, I thought the whip was the thing to watch. Turns out it's got a mind of its own!"}, // 300
    {"Yajirobe, toma una ración para Karin. Esta vez tiene que llegarle algo más que el plato vacío.", "Yajirobe, take a portion to Korin. This time I expect more than the empty plate to reach him."}, // 301
    {"Goku, con ese cuerpecito y el pelo dorado pareces Goten. Menos mal que todavía reconozco tu risa.", "Goku, small and blond like that you look like Goten. Good thing I still know your laugh."}, // 302
    {"Goku, esas chispas te quedan enormes ahora que eres chiquito. Ten cuidado con los demás pasajeros.", "Goku, those sparks look enormous now you're little. Mind the other passengers."}, // 303
    {"¡Mira ese pelo, Goku! En el Reino Demoníaco vas a tener que pedir asiento para dos.", "Goku, look at that hair! You'll have to ask for two seats in the Demon Realm."}, // 304
    {"Goku, ya conocía tu mirada. Lo de volver así del Reino Demoníaco sí que me tomó por sorpresa.", "Goku, I'd know that look anywhere. Coming back from the Demon Realm like this did catch me by surprise."}, // 305
    {"Vegeta, Bulma te distinguiría entre cien pequeños saiyajin rubios. Esa ceja levantada te delata.", "Vegeta, Bulma would pick you out of a hundred little blond Saiyans. The raised eyebrow gives you away."}, // 306
    {"Tan pequeño y ya con rayos, Vegeta. ¿También les dan permiso de hacer eso bajo techo allá?", "So little and already sparking, Vegeta. Do they let you do that indoors over there too?"}, // 307
    {"Vegeta, tendré que mirar la melena para saber que eres tú. ¡No alcanzo a verte las cejas!", "Vegeta, I'll have to go by the mane to tell it's you. I can barely find your eyebrows!"}, // 308
    {"Vegeta, ¿te creería tu rastreador si le dijeras que ese saiyajin rubio eres tú?", "Vegeta, would your scouter believe you if you told it that blond Saiyan was you?"}, // 309
    {"Vegeta, si sigues usando el rastreador con esa melena, algún día vas a perderlo entre tanto pelo.", "Vegeta, wear that scouter with hair that long and one day you'll lose it in the mane."}, // 310
    {"Baby, hasta te quedaste con el rastreador de Vegeta. Lo que tienes que aprender es a dejarlo en paz.", "Baby, you even kept Vegeta's scouter. What you need to learn is how to leave him alone."}, // 311
    {"Trunks, no apoyes la espada en la mesa mientras te saltan chispas. Tu madre me daría la razón.", "Trunks, don't rest your sword on the table while you're sparking. Your mother would agree."}, // 312
    {"Trunks, recógete esa melena antes de desenvainar. ¡No quiero verte cortándote el pelo por accidente!", "Trunks, tie that mane back before you draw your sword. I don't want you giving yourself an accidental haircut!"}, // 313
    {"Bardock, ojalá tuvieras un espejo. Así verías la cara que pone Goku cuando se vuelve rubio.", "Bardock, I wish you had a mirror. You'd see the look Goku gets when he turns blond."}, // 314
    {"Bardock, con el pelo por la espalda te pareces tanto a Goku que casi te llamé a cenar por su nombre.", "Bardock, with your hair down your back you look so much like Goku I nearly called his name for dinner."}, // 315
    {"Así que Vegeta también soñaba con volverse dorado. No hace falta que finjas que te da igual.", "So Vegeta dreamed of turning gold too. You don't have to pretend it means nothing to you."}, // 316
    {"¿Esto es Hildegarn antes de cambiar? Tapion, avísame cuando deba taparles los ojos a los niños.", "This is Hirudegarn before he changes? Tapion, tell me when I should cover the children's eyes."}, // 317
    {"Vegeta, ni ese rastreador ni el pelo dorado van a convencerme de que cabes por la puerta.", "Vegeta, neither that scouter nor the golden fur is going to convince me you can fit through the door."}, // 318
    {"Luud, una niña no es una muñeca. ¡Devuélveme a mi nieta!", "Luud, a little girl isn't a doll. Give me back my granddaughter!"}, // 319
    {"Supremo Kaio del Norte, ¿le apetece té? Me gustaría oír cómo era su región antes de tanto alboroto.", "North Supreme Kai, would you like some tea? I'd love to hear what your region was like before all the trouble."}, // 320
    {"Diecisiete, si estás aquí en la Tierra, busca a tu hermana. Creo que ella también necesita hablar contigo.", "Seventeen, if you're here on Earth, find your sister. I think she needs to talk to you too."}, // 321
    {"Un Diecisiete del infierno… Esta vez esperaré a que Dieciocho me diga en quién confiar.", "A Seventeen from Hell… This time I'll wait for Eighteen to tell me who to trust."}, // 322
    {"Shorty, cuando Nappa empiece a presumir, no te subas a nada para mirarlo a los ojos. Que se agache él.", "Shorty, when Nappa starts bragging, don't climb on anything to look him in the eye. Make him bend down."}, // 323
    {"Scarface, esa cicatriz seguro tiene una historia. Puedes contarla después de que se duerman los niños.", "Scarface, that scar must have a story. You can tell it after the children are asleep."}, // 324
    {"Cacao, si llegaste con Turles, te diré lo mismo que a él. Aquí los árboles los plantamos nosotros.", "Cacao, if you came with Turles, I'll tell you what I told him. We plant our own trees here."}, // 325
    {"Shorty, ahora sí te ven todos. ¡No hace falta que golpees el pecho para llamar la atención!", "Shorty, everybody can see you now. No need to beat your chest to get attention!"}, // 326
    {"Scarface, con esos colmillos ya vas bastante armado. Déjame sacar a los niños del camino.", "Scarface, those fangs are weapons enough. Let me get the boys out of your way."}, // 327
    {"Toma, Bardock confiaba en ti. Ojalá recuerdes a tu compañero incluso bajo la luna llena.", "Tora, Bardock trusted you. I hope you remember your friend even under the full moon."}, // 328
    {"Bardock, ya vi ese brillo rojo en tu hijo. Me alegra que mis niños puedan verlo también en su abuelo.", "Bardock, I've seen that red glow on your son. I'm glad my boys can see it on their grandfather too."}, // 329
};
