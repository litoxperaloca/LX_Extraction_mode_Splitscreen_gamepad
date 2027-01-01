<p align="center"><a href="https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad"><img src=".github/img/portada.es.jpg" alt="Extraction Mode. Entren los dos. Salgan los dos." width="100%"></a></p>

<p align="center">
  <a href="https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad/archive/refs/heads/main.zip"><img src=".github/img/b-zip.es.svg" alt="Descargar ZIP"></a>
  <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3785397275"><img src=".github/img/b-orig.es.svg" alt="Mod original"></a>
  <a href="#mods"><img src=".github/img/b-todos.es.svg" alt="Todos los mods LX"></a>
</p>

<div align="center">

[English](README.md) · **Español** · [Русский](README.ru.md)

`Project Zomboid B42.21+` · `CC0` · [Novedades](CHANGELOG.md)

</div>

# LX Extraction Mode Split-Screen + Gamepad

Pantalla dividida (splitscreen, split screen, coop local de sillón) y mando para el mod Extraction Mode (de Zakreon) en Project Zomboid Build 42 (B42), para dos jugadores con un mando cada uno.

<table>
  <tr>
    <td width="33%" valign="top">Un HUD por jugador, con su estado, sus mensajes y sus marcas.</td>
    <td width="33%" valign="top">Destino, Mejoras, Contactos y Garage se abren en la mitad de quien los pidió.</td>
    <td width="33%" valign="top">Todo con mando: la cruceta mueve, A activa, B cierra.</td>
  </tr>
</table>

<h3><img src=".github/img/t-hace.es.svg" alt="Qué hace" width="100%"></h3>

### Cada uno en su mitad

- **Un HUD por jugador.** El original solo dibuja el del jugador 1. Ahora cada uno tiene el suyo, en su mitad, con su estado, sus mensajes y sus marcas en el minimapa.
- **Ventanas que ya no se pelean.** Destino, Mejoras, Contactos y Garage eran una sola ventana para los dos: abrir una cerraba o se quedaba con la del otro. Ahora cada jugador tiene la suya, en su mitad.
- **Todo se maneja con mando.** Garage, Deploy, Refugio, administración, depuración y los diálogos de confirmación no tenían soporte de mando. La cruceta mueve, A activa, B cierra. El menú de cruceta derecha suma las acciones que solo tenía el HUD con ratón.
- **Todo desde el menú contextual.** X (o clic derecho) suma una sección Extraction Mode para ese jugador: destino, listo, mejoras, generador, misiones, trueques, garage y, en la incursión, cómo volver al refugio con las distancias. Sin abrir ventanas.
- **Dónde está tu compañero.** Un renglón arriba de cada HUD dice a cuánto está el otro jugador y para qué lado ("J2: 120 m NE", con una flecha). Se oculta cuando están juntos.

### La incursión

- **Bandidos en cada incursión, y quieren tu helicóptero.** Con el mod Bandits, cada incursión tiene al menos un grupo hostil. Cuando pedís el helicóptero también vienen ellos: unos intentan irse en él y otros le disparan y pueden derribarlo. Solo en un jugador y pantalla dividida.
- **El helicóptero es la salida.** Quien está arriba cuando despega gana, y el cartel nombra a quien no lo logró. Si lo derriban, hay que volver al refugio a mano. Nadie mordido sube sin 2 antibióticos.
- **Quedarse y volver.** El Opt Out nunca funcionó en pantalla dividida, y quien extraía antes o era rescatado quedaba encerrado en el refugio hasta que terminara la raid. Ahora puede quedarse y puede volver a entrar.
- **Una muerte ya no cierra el destino.** El original bloquea por un tiempo el pueblo donde murió alguien, y eso también bloqueaba salir sin destino. Ahora el otro jugador puede volver enseguida. Lo de antes quedó como una de las reglas.

### El refugio

- **Un refugio en el mapa.** El refugio ahora es un edificio de verdad, el depósito de la constructora de Fallas Lake. Se sale por su puerta a pie o en auto, se viaja a mano y se vuelve entrando al edificio. Se puede salir a abastecer cuando quieras. Anda en Free Roam y en incursiones normales, y se cambia de uno a otro sin empezar otra partida.
- **Un refugio real, si querés.** Una partida se puede mudar del todo al depósito de Fallas Lake: el refugio pasa a ser el edificio, con su cocina, heladera, baño y estanterías, más dos camas y provisiones para empezar. Se entra y se sale caminando, se anda libre sin estar de incursión y nada es indestructible. Mejoras, combustible y misiones se mudan con vos; lo guardado y los autos del garage quedan en el de antes, y se puede volver. Menú contextual → Extraction Mode → Mudarse a un refugio real, o una opción del mod para partidas nuevas.
- **Lo pueden atacar.** Cada uno o dos días una horda, o un grupo de bandidos, viene por el refugio real desde un lado. Los zombis rompen puertas y ventanas como siempre, así que hay que tapiar. El refugio del original está fuera del mapa y ahí no llega nadie.
- **Civiles que piden ayuda.** Con el mod Bandits, cada tanto un civil se te acerca afuera y pide algo común. El que se lo da pasa a ser su líder. Se pueden poner puestos de guardia para los compañeros.
- **Cada partida con sus reglas.** El refugio en el mapa, los bandidos, el helicóptero y el modo de incursión siguen a las opciones del mod, y cada partida puede elegir las suyas desde el refugio: menú contextual → Extraction Mode → Reglas de esta partida.

### Por dentro

- **Arreglos.** Los premios de misión van a quien la entrega, el jugador 2 ya no queda fuera de la raid al cargar la partida, se devuelve la nafta si el vehículo no se puede preparar, ya no se borra el nombre que estás escribiendo, y la música y el helicóptero siguen sonando para quien todavía está en la raid.
- **Más liviano.** Con los jugadores separados se carga el doble de mapa, y por cada casilla el original volvía a averiguar dónde está el refugio: de ahí salía la mayor parte de los tirones. Ahora mira una vez y sigue. Los paneles, las marcas del mapa y las de la soga ya no se rehacen en cada cuadro, y la búsqueda de un claro para el helicóptero no se repite entera cada segundo.
- **No se redistribuye nada de Extraction Mode.** Sus archivos se leen de tu copia instalada y se parchean en memoria. Si una actualización cambia un fragmento, solo esa parte vuelve a ser la del original, con un aviso en pantalla y el detalle en console.txt.

<h3><img src=".github/img/t-mando.es.svg" alt="Con el mando" width="100%"></h3>

X abre el menú contextual con una sección Extraction Mode; cruceta derecha abre las mismas acciones en una ventana. La cruceta mueve, **A** activa o entra a una lista, **B** vuelve o cierra.

<h3><img src=".github/img/t-instalar.es.svg" alt="Instalación" width="100%"></h3>

**Necesita:** [Extraction Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3785397275).<br>
**Opcional:** [Bandits](https://steamcommunity.com/sharedfiles/filedetails/?id=3268487204).

1. **Bajá el ZIP.** Todavía no está en Steam: [descargalo de acá](https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad/archive/refs/heads/main.zip), descomprimilo y copiá la carpeta a tus mods, como se explica más abajo. En Steam, suscribite a [Extraction Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3785397275).
2. **Poné el LX abajo.** En **Mods**, en el menú principal, activá todos y dejá este después de Extraction Mode. El `mod.info` ya lo declara. Con activarlo una vez alcanza para todos los jugadores. Las partidas guardadas tienen su propia lista: cambiala también ahí.

Probado contra Extraction Mode 0.9.86.

<details>
<summary><b>Instalar a mano</b></summary>

1. Descargá [el ZIP](https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad/archive/refs/heads/main.zip) y descomprimilo.
2. Cambiale el nombre a la carpeta `LX_Extraction_mode_Splitscreen_gamepad-main` por `LX_Extraction_mode_Splitscreen_gamepad` y copiala a tu carpeta de mods:
   - Windows: `C:\Users\<vos>\Zomboid\mods\`
   - Linux: `~/Zomboid/mods/`
   - macOS: `~/Library/Application Support/Zomboid/mods/`
3. Tiene que quedar `...\Zomboid\mods\LX_Extraction_mode_Splitscreen_gamepad\42\mod.info`. Abrí el juego, entrá a **Mods** y activalo.

</details>

<h3><img src=".github/img/t-opciones.es.svg" alt="Opciones" width="100%"></h3>

Menú principal → Opciones → MODS. **HUD compacto con mando** oculta los botones que un mando no puede apretar. **Volver a una raid en curso**, el **menú contextual**, los **bandidos en cada incursión**, la **pelea por el helicóptero**, el **refugio en el mapa**, **ganar con el helicóptero**, el **control de mordidas** y **dónde está tu compañero** se pueden apagar por separado. **Una muerte cierra ese destino** devuelve el bloqueo del original. **Modo de incursión** cambia entre incursiones normales y Free Roam. **Refugio real en partidas nuevas**, los **ataques** y los **civiles** tienen su propio interruptor. Las reglas también se pueden elegir para una sola partida, desde el refugio.

### Límites conocidos

Los editores del mundo (lugares de raid, misiones, trueques y contactos) necesitan ratón y teclado. La brújula, la columna y las luces de baliza solo existen en las vistas del mod Viewpoint y siguen al jugador 1. En un servidor, los arreglos de reglas solo valen si el servidor tiene este mod. El refugio real, sus ataques y los civiles son para un jugador y pantalla dividida; en el refugio real no hay garage virtual, los autos quedan estacionados afuera.

<a name="mods"></a>

<h3><img src=".github/img/t-suite.es.svg" alt="Más mods para dos" width="100%"></h3>

**Los mods preguntan por «el jugador». Siempre contesta el 1.** La pantalla dividida es la modalidad con más bugs de la B42 estable, y los mods que valen la pena están pensados para un jugador o para online. Con mando es peor: el apuntado nuevo ni siquiera deja dispararle a un zombi en el suelo. Los mods LX cierran esa brecha. Cada uno funciona por separado: instalá solo los que precises.

<p align="center">
<a href="https://github.com/litoxperaloca/LX_SplitAim"><img src=".github/img/m-split-aim.jpg" alt="Split Aim. Volvé a pegarle al que está en el piso." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BanditsSplit"><img src=".github/img/m-bandits-split.jpg" alt="Bandits Split. Los bandidos ya saben que son dos." width="15%"></a>
<img src=".github/img/m-extraction-aca.jpg" alt="Extraction Mode. Entren los dos. Salgan los dos." width="15%">
<a href="https://github.com/litoxperaloca/LX_TaxiDriver"><img src=".github/img/m-taxi-driver.jpg" alt="Taxi Driver. Pedí un taxi en pleno apocalipsis." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS"><img src=".github/img/m-juan-de-los-muertos.jpg" alt="Juan de los Muertos. Matamos a sus seres queridos. ¿En qué le puedo servir?" width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_ALifeSplit"><img src=".github/img/m-a-life-split.jpg" alt="A-Life Split. Los NPC ven a los dos. Y actúan en consecuencia." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_CoopFixes"><img src=".github/img/m-coop-fixes.jpg" alt="Co-op Fixes. El parche que hay que poner primero." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HeliPackSplit"><img src=".github/img/m-heli-pack.jpg" alt="Heli Pack Split. El jugador 2 también vuela." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE"><img src=".github/img/m-joyride.jpg" alt="Joyride Split. Uno maneja. El otro dispara desde el techo." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand"><img src=".github/img/m-companion-command.jpg" alt="Companion Command. Una cuadrilla para cada uno." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING"><img src=".github/img/m-quick-build.jpg" alt="Quick Build. Construí sin abrir la ventana gigante." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE"><img src=".github/img/m-starter-kit.jpg" alt="Starter Kit. Escopeta, machete y mochila desde el minuto uno." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE"><img src=".github/img/m-skills-boost.jpg" alt="Skills Boost. Arrancá peleando, no subiendo niveles." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NextGenNPCSplit"><img src=".github/img/m-nextgen-npc.jpg" alt="NextGen NPC Split. Amy cocina para los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC"><img src=".github/img/m-living-npc.jpg" alt="Living NPC Split. Dos familias. Una pantalla." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend"><img src=".github/img/m-revive-friend.jpg" alt="Revive Friend Split. Un botón para levantar a tu amigo." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo"><img src=".github/img/m-yo-te-llevo.jpg" alt="Yo Te Llevo Split. Herido en la pierna, al hombro del otro." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL"><img src=".github/img/m-last-hospital.jpg" alt="Last Hospital Split. La misma historia, contada a los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me"><img src=".github/img/m-stay-with-me.jpg" alt="Stay With Me Split. Ella se queda con los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod"><img src=".github/img/m-girlfriend.jpg" alt="Girlfriend Mod Split. Una pareja para cada uno." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_TheodoreSplit"><img src=".github/img/m-theodore.jpg" alt="Theodore Split. Tu hijo por fin los ve a los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NPCBasesSplit"><img src=".github/img/m-npc-bases.jpg" alt="NPC Bases Split. El mapa se sigue poblando mientras viajan." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HydeCoSplit"><img src=".github/img/m-underground.jpg" alt="Knox Underground Split. Bajen los dos. Cada uno con su máscara." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER"><img src=".github/img/m-texture-optimizer.jpg" alt="Texture Optimizer. Aparece un auto y la pantalla no se congela." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_GunworksSplit"><img src=".github/img/m-gunworks.jpg" alt="Gunworks Split. La granada cae donde apuntás." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_LifestyleSplit"><img src=".github/img/m-lifestyle.jpg" alt="Lifestyle Split. Bailen juntos. El mundo ya se terminó." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_RasBodySplit"><img src=".github/img/m-ras-body.jpg" alt="ra’s Body Split. El jugador 2 vuelve tal como lo dejaste." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp"><img src=".github/img/m-bandits-vehicles.jpg" alt="Bandits Vehicles Split. Vienen en auto. Y ahora van por los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs"><img src=".github/img/m-low-pc.jpg" alt="Better Performance. Que la pila de muertos no te frene el juego." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE"><img src=".github/img/m-split-performance.jpg" alt="Split-Screen Performance. El juego pinta todo dos veces. Este mod lo reparte." width="15%"></a>
</p>

<details>
<summary><b>Qué hace cada uno</b></summary>

- [LX Split Aim](https://github.com/litoxperaloca/LX_SplitAim). Volvé a pegarle al que está en el piso.
- [LX Bandits Split-Screen Fix](https://github.com/litoxperaloca/LX_BanditsSplit). Los bandidos ya saben que son dos.
- [LX Taxi Driver](https://github.com/litoxperaloca/LX_TaxiDriver). Pedí un taxi en pleno apocalipsis.
- [LX Juan de los Muertos](https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS). Matamos a sus seres queridos. ¿En qué le puedo servir?
- [LX A-Life Split-Screen Fix](https://github.com/litoxperaloca/LX_ALifeSplit). Los NPC ven a los dos. Y actúan en consecuencia.
- [LX Coop Fixes](https://github.com/litoxperaloca/LX_CoopFixes). El parche que hay que poner primero.
- [LX Heli Pack Split-Screen Fix](https://github.com/litoxperaloca/LX_HeliPackSplit). El jugador 2 también vuela.
- [LX Joyride Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE). Uno maneja. El otro dispara desde el techo.
- [LX Companion Command Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand). Una cuadrilla para cada uno.
- [LX Split-Screen Quick Build](https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING). Construí sin abrir la ventana gigante.
- [LX Split-Screen Welcome Package](https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE). Escopeta, machete y mochila desde el minuto uno.
- [LX Split-Screen Skills Boost](https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE). Arrancá peleando, no subiendo niveles.
- [LX NextGen NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_NextGenNPCSplit). Amy cocina para los dos.
- [LX Living NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC). Dos familias. Una pantalla.
- [LX Revive Friend Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend). Un botón para levantar a tu amigo.
- [LX Yo Te Llevo Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo). Herido en la pierna, al hombro del otro.
- [LX Last Hospital Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL). La misma historia, contada a los dos.
- [LX Stay With Me Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me). Ella se queda con los dos.
- [LX Girlfriend Mod Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod). Una pareja para cada uno.
- [LX Theodore Split-Screen Fix](https://github.com/litoxperaloca/LX_TheodoreSplit). Tu hijo por fin los ve a los dos.
- [LX NPC Bases Split-Screen Fix](https://github.com/litoxperaloca/LX_NPCBasesSplit). El mapa se sigue poblando mientras viajan.
- [LX HydeCo Underground Split-Screen Fix](https://github.com/litoxperaloca/LX_HydeCoSplit). Bajen los dos. Cada uno con su máscara.
- [LX Split-Screen Texture Optimizer](https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER). Aparece un auto y la pantalla no se congela.
- [LX Gunworks Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_GunworksSplit). La granada cae donde apuntás.
- [LX Lifestyle Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_LifestyleSplit). Bailen juntos. El mundo ya se terminó.
- [LX ra's Body Mod Split-Screen Fix](https://github.com/litoxperaloca/LX_RasBodySplit). El jugador 2 vuelve tal como lo dejaste.
- [LX Bandits Vehicles Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp). Vienen en auto. Y ahora van por los dos.
- [LX Better Performance on Low PCs](https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs). Que la pila de muertos no te frene el juego.
- [LX Split-Screen Performance](https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE). El juego pinta todo dos veces. Este mod lo reparte.

</details>

¿Encontraste un error? [Contalo acá](https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad/issues) y sumá el final de tu archivo `console.txt`.

Si estos mods te arreglaron el coop, podés invitarme un café.

<a href="https://ko-fi.com/T2O829VMQJ"><img src=".github/img/b-cafe.es.svg" alt="Invitame un café"></a>

### Licencia

**CC0 1.0 Universal**, dominio público. Hacé lo que quieras: copialo, modificalo, metelo en un modpack, publicalo, vendelo. No hace falta permiso ni crédito (aunque siempre se agradece). Ver [`LICENSE`](LICENSE).

<p align="center"><sub>Mods hechos por <a href="https://github.com/litoxperaloca">litoxperaloca</a>, sin relación con The Indie Stone. Project Zomboid es de ellos y cada mod original es de su autor.</sub></p>
