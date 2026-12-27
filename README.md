# LX Extraction Mode Split-Screen + Gamepad [B42]

![LX Extraction Mode Split-Screen + Gamepad [B42]](42/poster.png)

`Project Zomboid B42.21+` · `v1.0.0` · `CC0`

[English](#english) · [Español](#español) · [Русский](#русский)

---

## English

Splitscreen / split screen / local couch co-op and gamepad support for the Extraction Mode mod (by Zakreon) in Project Zomboid Build 42 (B42), for two players with a controller each.

### What it does

- **One HUD per player** — The original only draws player 1's. Each player now has their own, inside their half, with their own state, messages and minimap markers.
- **Windows that no longer fight** — Destination, Upgrades, Contacts and Garage were a single window shared by both players: opening one closed or took over the other's. Each player now has their own, inside their half.
- **Everything works with a gamepad** — Garage, Deploy, Hideout, administration, debug tools and the confirmation dialogs had no controller support. The D-pad moves, A presses, B closes. The D-pad right menu gains the actions only the mouse HUD had.
- **Staying behind and coming back** — Opt Out never worked in split-screen, and a player who extracted early or was rescued stayed locked in the hideout until the raid ended. Now they can stay, and they can rejoin.
- **Fixes** — Quest item rewards go to whoever turned the quest in, player 2 no longer drops out of the raid when a save is loaded, fuel is refunded if the vehicle cannot be staged, typing a vehicle name is no longer erased, and the extraction music and helicopter keep playing for whoever is still in the raid.
- **Lighter** — Panels, map overlays and rope markers no longer rebuild everything every frame, and quest kills no longer send two full states each.
- **Nothing of Extraction Mode is redistributed** — Its files are read from your installed copy and patched in memory. If an update changes a snippet, that patch is skipped with a note in console.txt.

### Controls

D-pad right opens the Extraction Mode menu. D-pad moves, **A** presses or enters a list, **B** goes back or closes.

### Options

Main menu → Options → MODS. **Compact HUD with a gamepad** hides the HUD buttons a controller cannot press. **Rejoin a raid in progress** can be turned off to keep the original rule.

### Installing

Copy the folder to `Zomboid/mods/` (or subscribe on the Workshop) and enable it **after** [Extraction Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3785397275). Tested against Extraction Mode 0.9.86.

### Known limits

The world editors (raid locations, quests, barters, contacts) need a mouse and keyboard. The compass, light column and beacon lights only exist in the Viewpoint mod's views and follow player 1. On multiplayer servers, the rule fixes only apply if the server runs this mod.

---

## Español

Pantalla dividida (splitscreen, split screen, coop local de sillón) y mando para el mod Extraction Mode (de Zakreon) en Project Zomboid Build 42 (B42), para dos jugadores con un mando cada uno.

### Qué hace

- **Un HUD por jugador** — El original solo dibuja el del jugador 1. Ahora cada uno tiene el suyo, en su mitad, con su estado, sus mensajes y sus marcas en el minimapa.
- **Ventanas que ya no se pelean** — Destino, Mejoras, Contactos y Garage eran una sola ventana para los dos: abrir una cerraba o se quedaba con la del otro. Ahora cada jugador tiene la suya, en su mitad.
- **Todo se maneja con mando** — Garage, Deploy, Refugio, administración, depuración y los diálogos de confirmación no tenían soporte de mando. La cruceta mueve, A activa, B cierra. El menú de cruceta derecha suma las acciones que solo tenía el HUD con ratón.
- **Quedarse y volver** — El Opt Out nunca funcionó en pantalla dividida, y quien extraía antes o era rescatado quedaba encerrado en el refugio hasta que terminara la raid. Ahora puede quedarse y puede volver a entrar.
- **Arreglos** — Los premios de misión van a quien la entrega, el jugador 2 ya no queda fuera de la raid al cargar la partida, se devuelve la nafta si el vehículo no se puede preparar ya no se borra el nombre que estás escribiendo, y la música y el helicóptero siguen sonando para quien todavía está en la raid.
- **Más liviano** — Los paneles, las marcas del mapa y las de la soga ya no se rehacen en cada cuadro, y cada muerte de misión ya no envía dos estados completos.
- **No se redistribuye nada de Extraction Mode** — Sus archivos se leen de tu copia instalada y se parchean en memoria. Si una actualización cambia un fragmento, ese parche se omite y se avisa en console.txt.

### Controles

Cruceta derecha abre el menú de Extraction Mode. La cruceta mueve, **A** activa o entra a una lista, **B** vuelve o cierra.

### Opciones

Menú principal → Opciones → MODS. **HUD compacto con mando** oculta los botones que un mando no puede apretar. **Volver a una raid en curso** se puede apagar para dejar la regla original.

### Instalación

Copiá la carpeta a `Zomboid/mods/` (o suscribite en el Workshop) y activalo **después** de [Extraction Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3785397275). Probado contra Extraction Mode 0.9.86.

### Límites conocidos

Los editores del mundo (lugares de raid, misiones, trueques y contactos) necesitan ratón y teclado. La brújula, la columna y las luces de baliza solo existen en las vistas del mod Viewpoint y siguen al jugador 1. En un servidor, los arreglos de reglas solo valen si el servidor tiene este mod.

---

## Русский

Разделённый экран (splitscreen, локальный кооп) и геймпад для мода Extraction Mode (автор Zakreon) в Project Zomboid Build 42 (B42): два игрока, у каждого свой геймпад.

### Что делает

- **HUD для каждого игрока** — Оригинал рисует его только первому игроку. Теперь у каждого свой HUD на своей половине, со своим состоянием, сообщениями и метками.
- **Окна больше не конфликтуют** — Окна назначения, улучшений, контактов и гаража были общими на двоих. Теперь у каждого игрока своё окно на своей половине.
- **Всё работает с геймпада** — Гараж, Deploy, убежище, администрирование, отладка и диалоги не поддерживали геймпад. Крестовина перемещает, A нажимает, B закрывает.
- **Остаться и вернуться** — Отказ от рейда не работал на разделённом экране, а эвакуированный игрок был заперт в убежище до конца рейда. Теперь можно остаться и можно вернуться.
- **Исправления** — Награды получает тот, кто сдал задание; второй игрок не выпадает из рейда при загрузке; топливо возвращается, если машину не удалось подготовить.
- **Легче** — Панели и метки больше не перестраиваются каждый кадр.
- **Файлы Extraction Mode не распространяются** — Они читаются из вашей копии и изменяются в памяти.

### Управление

Крестовина вправо открывает меню Extraction Mode. Крестовина перемещает, **A** нажимает, **B** закрывает.

### Настройки

Главное меню → Настройки → MODS: компактный HUD и возвращение в рейд.

### Установка

Скопируйте папку в `Zomboid/mods/` и включите **после** [Extraction Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3785397275). Проверено с версией 0.9.86.

### Ограничения

Для редакторов мира нужны мышь и клавиатура. Компас и огни маяка есть только в видах мода Viewpoint и следуют за первым игроком.
