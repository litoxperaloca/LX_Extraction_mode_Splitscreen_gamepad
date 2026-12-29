# LX Extraction Mode Split-Screen + Gamepad [B42]

![LX Extraction Mode Split-Screen + Gamepad [B42]](42/poster.png)

`Project Zomboid B42.21+` · `v1.3.0` · `CC0`

[English](#english) · [Español](#español) · [Русский](#русский)

---

## English

Splitscreen / split screen / local couch co-op and gamepad support for the Extraction Mode mod (by Zakreon) in Project Zomboid Build 42 (B42), for two players with a controller each.

### What it does

- **One HUD per player** — The original only draws player 1's. Each player now has their own, inside their half, with their own state, messages and minimap markers.
- **Windows that no longer fight** — Destination, Upgrades, Contacts and Garage were a single window shared by both players: opening one closed or took over the other's. Each player now has their own, inside their half.
- **Everything works with a gamepad** — Garage, Deploy, Hideout, administration, debug tools and the confirmation dialogs had no controller support. The D-pad moves, A presses, B closes. The D-pad right menu gains the actions only the mouse HUD had.
- **Everything from the context menu** — X (or right click) gains an Extraction Mode section for that player: destination, ready, upgrades, generator, quests, barters, garage and, during a raid, the way back to the hideout with distances. No windows needed.
- **Bandits in every raid, and they want your helicopter** — With the Bandits mod, every raid gets at least one hostile group. When you call the helicopter, bandits come too: some try to leave on it, others shoot at it and can bring it down. Singleplayer and split-screen only.
- **A hideout on the map** — The hideout is now a real building, the construction depot in Fallas Lake. You walk or drive out of its door, travel by hand and come back by getting into the building. Go out for supplies whenever you want. Works in Free Roam and in normal raids, and you can switch between them without starting another save.
- **The helicopter is the way out** — Whoever is aboard when it leaves wins, and the screen names who did not make it. If it is shot down, you go back to the hideout by hand. Nobody bitten gets on without 2 antibiotics.
- **Staying behind and coming back** — Opt Out never worked in split-screen, and a player who extracted early or was rescued stayed locked in the hideout until the raid ended. Now they can stay, and they can rejoin.
- **Where your partner is** — A line above each HUD says how far the other player is and in which direction ("P2: 120 m NE", with an arrow). It hides when you are together.
- **Each save has its own rules** — The hideout on the map, the bandits, the helicopter and the raid mode follow the mod options, and each save can choose its own from the hideout: context menu → Extraction Mode → Rules of this save.
- **A death no longer closes the destination** — The original locks the town where someone died for a while, and that also locked going out with no destination. The other player can now go back right away. The old behaviour is one of the rules.
- **A real hideout, if you want it** — A save can move to the Fallas Lake depot for good: the building itself becomes the hideout, with its kitchen, fridge, bathroom and shelves, plus two beds and starting supplies. You walk in and out, roam freely without a raid, and nothing in it is indestructible. Upgrades, fuel and quests move with you; what you stored and the garage vehicles stay in the old one, and you can go back. Context menu → Extraction Mode → Move to a real hideout, or a mod option for new saves.
- **It can be attacked** — Every one or two days a horde, or a group of bandits, comes for the real hideout from one side. Zombies break doors and windows as usual, so barricade. The original hideout is outside the map and nobody can reach it.
- **Civilians asking for help** — With the Bandits mod, now and then a civilian comes up to you outside and asks for something common. Whoever gives it becomes their leader. You can set guard posts for your companions.
- **Fixes** — Quest item rewards go to whoever turned the quest in, player 2 no longer drops out of the raid when a save is loaded, fuel is refunded if the vehicle cannot be staged, typing a vehicle name is no longer erased, and the extraction music and helicopter keep playing for whoever is still in the raid.
- **Lighter** — With two players apart, twice as much map is loaded, and for every tile of it the original worked out again where the hideout is: that was the main source of stutter. It now checks once and moves on. Panels, map overlays and rope markers no longer rebuild everything every frame, and the search for a helicopter clearing is not repeated in full every second.
- **Nothing of Extraction Mode is redistributed** — Its files are read from your installed copy and patched in memory. If an update changes a snippet, only that part goes back to the original, with a notice on screen and the detail in console.txt.

### Controls

X opens the context menu with an Extraction Mode section; D-pad right opens the same actions as a window. D-pad moves, **A** presses or enters a list, **B** goes back or closes.

### Options

Main menu → Options → MODS. **Compact HUD with a gamepad** hides the HUD buttons a controller cannot press. **Rejoin a raid in progress**, the **context menu**, **bandits in every raid**, the **fight for the helicopter**, the **hideout on the map**, **winning by helicopter**, the **bite check** and **where your partner is** can each be turned off. **A death closes that destination** brings back the original lock. **Raid mode** switches between normal raids and Free Roam. **Real hideout in new saves**, the **attacks on it** and the **civilians** have their own switches. The rules can also be chosen for a single save, from the hideout.

### Installing

Copy the folder to `Zomboid/mods/` (or subscribe on the Workshop) and enable it **after** [Extraction Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3785397275). Tested against Extraction Mode 0.9.86.

### Known limits

The world editors (raid locations, quests, barters, contacts) need a mouse and keyboard. The compass, light column and beacon lights only exist in the Viewpoint mod's views and follow player 1. On multiplayer servers, the rule fixes only apply if the server runs this mod. The real hideout, its attacks and the civilians are for singleplayer and split-screen; in the real hideout there is no virtual garage, vehicles are parked outside.

---

## Español

Pantalla dividida (splitscreen, split screen, coop local de sillón) y mando para el mod Extraction Mode (de Zakreon) en Project Zomboid Build 42 (B42), para dos jugadores con un mando cada uno.

### Qué hace

- **Un HUD por jugador** — El original solo dibuja el del jugador 1. Ahora cada uno tiene el suyo, en su mitad, con su estado, sus mensajes y sus marcas en el minimapa.
- **Ventanas que ya no se pelean** — Destino, Mejoras, Contactos y Garage eran una sola ventana para los dos: abrir una cerraba o se quedaba con la del otro. Ahora cada jugador tiene la suya, en su mitad.
- **Todo se maneja con mando** — Garage, Deploy, Refugio, administración, depuración y los diálogos de confirmación no tenían soporte de mando. La cruceta mueve, A activa, B cierra. El menú de cruceta derecha suma las acciones que solo tenía el HUD con ratón.
- **Todo desde el menú contextual** — X (o clic derecho) suma una sección Extraction Mode para ese jugador: destino, listo, mejoras, generador, misiones, trueques, garage y, en la incursión, cómo volver al refugio con las distancias. Sin abrir ventanas.
- **Bandidos en cada incursión, y quieren tu helicóptero** — Con el mod Bandits, cada incursión tiene al menos un grupo hostil. Cuando pedís el helicóptero también vienen ellos: unos intentan irse en él y otros le disparan y pueden derribarlo. Solo en un jugador y pantalla dividida.
- **Un refugio en el mapa** — El refugio ahora es un edificio de verdad, el depósito de la constructora de Fallas Lake. Se sale por su puerta a pie o en auto, se viaja a mano y se vuelve entrando al edificio. Se puede salir a abastecer cuando quieras. Anda en Free Roam y en incursiones normales, y se cambia de uno a otro sin empezar otra partida.
- **El helicóptero es la salida** — Quien está arriba cuando despega gana, y el cartel nombra a quien no lo logró. Si lo derriban, hay que volver al refugio a mano. Nadie mordido sube sin 2 antibióticos.
- **Quedarse y volver** — El Opt Out nunca funcionó en pantalla dividida, y quien extraía antes o era rescatado quedaba encerrado en el refugio hasta que terminara la raid. Ahora puede quedarse y puede volver a entrar.
- **Dónde está tu compañero** — Un renglón arriba de cada HUD dice a cuánto está el otro jugador y para qué lado ("J2: 120 m NE", con una flecha). Se oculta cuando están juntos.
- **Cada partida con sus reglas** — El refugio en el mapa, los bandidos, el helicóptero y el modo de incursión siguen a las opciones del mod, y cada partida puede elegir las suyas desde el refugio: menú contextual → Extraction Mode → Reglas de esta partida.
- **Una muerte ya no cierra el destino** — El original bloquea por un tiempo el pueblo donde murió alguien, y eso también bloqueaba salir sin destino. Ahora el otro jugador puede volver enseguida. Lo de antes quedó como una de las reglas.
- **Un refugio real, si querés** — Una partida se puede mudar del todo al depósito de Fallas Lake: el refugio pasa a ser el edificio, con su cocina, heladera, baño y estanterías, más dos camas y provisiones para empezar. Se entra y se sale caminando, se anda libre sin estar de incursión y nada es indestructible. Mejoras, combustible y misiones se mudan con vos; lo guardado y los autos del garage quedan en el de antes, y se puede volver. Menú contextual → Extraction Mode → Mudarse a un refugio real, o una opción del mod para partidas nuevas.
- **Lo pueden atacar** — Cada uno o dos días una horda, o un grupo de bandidos, viene por el refugio real desde un lado. Los zombis rompen puertas y ventanas como siempre, así que hay que tapiar. El refugio del original está fuera del mapa y ahí no llega nadie.
- **Civiles que piden ayuda** — Con el mod Bandits, cada tanto un civil se te acerca afuera y pide algo común. El que se lo da pasa a ser su líder. Se pueden poner puestos de guardia para los compañeros.
- **Arreglos** — Los premios de misión van a quien la entrega, el jugador 2 ya no queda fuera de la raid al cargar la partida, se devuelve la nafta si el vehículo no se puede preparar, ya no se borra el nombre que estás escribiendo, y la música y el helicóptero siguen sonando para quien todavía está en la raid.
- **Más liviano** — Con los jugadores separados se carga el doble de mapa, y por cada casilla el original volvía a averiguar dónde está el refugio: de ahí salía la mayor parte de los tirones. Ahora mira una vez y sigue. Los paneles, las marcas del mapa y las de la soga ya no se rehacen en cada cuadro, y la búsqueda de un claro para el helicóptero no se repite entera cada segundo.
- **No se redistribuye nada de Extraction Mode** — Sus archivos se leen de tu copia instalada y se parchean en memoria. Si una actualización cambia un fragmento, solo esa parte vuelve a ser la del original, con un aviso en pantalla y el detalle en console.txt.

### Controles

X abre el menú contextual con una sección Extraction Mode; cruceta derecha abre las mismas acciones en una ventana. La cruceta mueve, **A** activa o entra a una lista, **B** vuelve o cierra.

### Opciones

Menú principal → Opciones → MODS. **HUD compacto con mando** oculta los botones que un mando no puede apretar. **Volver a una raid en curso**, el **menú contextual**, los **bandidos en cada incursión**, la **pelea por el helicóptero**, el **refugio en el mapa**, **ganar con el helicóptero**, el **control de mordidas** y **dónde está tu compañero** se pueden apagar por separado. **Una muerte cierra ese destino** devuelve el bloqueo del original. **Modo de incursión** cambia entre incursiones normales y Free Roam. **Refugio real en partidas nuevas**, los **ataques** y los **civiles** tienen su propio interruptor. Las reglas también se pueden elegir para una sola partida, desde el refugio.

### Instalación

Copiá la carpeta a `Zomboid/mods/` (o suscribite en el Workshop) y activalo **después** de [Extraction Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3785397275). Probado contra Extraction Mode 0.9.86.

### Límites conocidos

Los editores del mundo (lugares de raid, misiones, trueques y contactos) necesitan ratón y teclado. La brújula, la columna y las luces de baliza solo existen en las vistas del mod Viewpoint y siguen al jugador 1. En un servidor, los arreglos de reglas solo valen si el servidor tiene este mod. El refugio real, sus ataques y los civiles son para un jugador y pantalla dividida; en el refugio real no hay garage virtual, los autos quedan estacionados afuera.

---

## Русский

Разделённый экран (splitscreen, локальный кооп) и геймпад для мода Extraction Mode (автор Zakreon) в Project Zomboid Build 42 (B42): два игрока, у каждого свой геймпад.

### Что делает

- **HUD для каждого игрока** — Оригинал рисует его только первому игроку. Теперь у каждого свой HUD на своей половине, со своим состоянием, сообщениями и метками.
- **Окна больше не конфликтуют** — Окна назначения, улучшений, контактов и гаража были общими на двоих. Теперь у каждого игрока своё окно на своей половине.
- **Всё работает с геймпада** — Гараж, Deploy, убежище, администрирование, отладка и диалоги не поддерживали геймпад. Крестовина перемещает, A нажимает, B закрывает.
- **Всё из контекстного меню** — X (или правый клик) открывает раздел Extraction Mode: место рейда, готовность, улучшения, генератор, задания, обмен, гараж и путь домой. Без окон.
- **Бандиты в каждом рейде** — С модом Bandits в каждом рейде есть враждебная группа, а у вертолёта появляются бандиты: одни хотят улететь, другие стреляют по нему и могут сбить.
- **Убежище на карте** — Склад стройфирмы в Фоллас-Лейк: выходите из его двери, добираетесь сами и возвращаетесь, войдя в здание. Работает в Free Roam и в обычных рейдах.
- **Вертолёт - это победа** — Побеждает тот, кто улетел. Если вертолёт сбит, возвращайтесь в убежище сами. Укушенных без 2 антибиотиков не берут.
- **Остаться и вернуться** — Отказ от рейда не работал на разделённом экране, а эвакуированный игрок был заперт в убежище до конца рейда. Теперь можно остаться и можно вернуться.
- **Где напарник** — Строка над каждым HUD показывает расстояние и направление до второго игрока («И2: 120 м СВ» и стрелка).
- **Свои правила в каждом сохранении** — Убежище на карте, бандиты, вертолёт и режим рейдов следуют настройкам мода, но в убежище можно выбрать правила только для этого сохранения.
- **Смерть больше не закрывает место** — Второй игрок может вернуться туда сразу. Прежнее поведение осталось одним из правил.
- **Настоящее убежище, по желанию** — Можно переехать в склад в Фоллас-Лейк: само здание становится убежищем, с кухней, холодильником, ванной, двумя кроватями и припасами. Входите и выходите пешком, ничего неразрушимого там нет. Улучшения, топливо и задания переезжают, вещи и машины из гаража остаются в прежнем, и можно вернуться.
- **Его могут атаковать** — Раз в один-два дня приходит орда или группа бандитов. Забивайте двери и окна.
- **Гражданские просят о помощи** — С модом Bandits к вам иногда подходит гражданский и просит что-то обычное. Кто даст, тот станет его лидером. Спутникам можно ставить посты охраны.
- **Исправления** — Награды получает тот, кто сдал задание; второй игрок не выпадает из рейда при загрузке; топливо возвращается, если машину не удалось подготовить.
- **Легче** — При загрузке карты оригинал для каждой клетки заново вычислял, где убежище: отсюда были рывки на разделённом экране. Теперь проверка одна. Панели и метки не перестраиваются каждый кадр.
- **Файлы Extraction Mode не распространяются** — Они читаются из вашей копии и изменяются в памяти.

### Управление

X открывает контекстное меню с разделом Extraction Mode, крестовина вправо - те же действия в окне. Крестовина перемещает, **A** нажимает, **B** закрывает.

### Настройки

Главное меню → Настройки → MODS: компактный HUD, возвращение в рейд, контекстное меню, бандиты в каждом рейде, борьба за вертолёт, убежище на карте, победа на вертолёте, проверка укусов, закрытие места после смерти, стрелка к напарнику и режим рейдов.

### Установка

Скопируйте папку в `Zomboid/mods/` и включите **после** [Extraction Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3785397275). Проверено с версией 0.9.86.

### Ограничения

Для редакторов мира нужны мышь и клавиатура. Компас и огни маяка есть только в видах мода Viewpoint и следуют за первым игроком.
