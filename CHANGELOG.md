# Changelog

## v1.1.1

- Fixed: on the victory screen, a single A press threw both players out to the main menu. It now starts on "Keep playing this save", leaving asks first (starting on No), and B goes back.

## v1.1.0

- Context menu: an Extraction Mode section with everything the windows do, for the player who opened it. During a raid it also shows the distance and direction to each helicopter zone and to the raid edge.
- Bandits (needs the Bandits mod): at least one hostile group per raid, and a fight for the helicopter. Some bandits try to board it, others shoot at it; if it falls, no other one comes that day. Singleplayer and split-screen only, and both can be turned off.
- A hideout on the map: the construction depot in Fallas Lake (Lakehead Dr). You leave through its door, on foot or by car, and come back by getting into the building. Leaving the raid area no longer takes you home; dying still does. The map, the minimap, the HUD and an arrow per player show the way.
- Go out for supplies without a raid, or explore with no destination in Free Roam.
- Free Roam support, and an option to switch an existing save between both modes. In Free Roam there is no helicopter in Fallas Lake, right next to the hideout.
- Escaping by helicopter wins the game: it leaves when everyone is aboard or when time runs out. The save is kept and you can go on playing.
- The pilot refuses anyone bitten who does not carry at least 2 antibiotics.
- Fixed: playing alone with a gamepad, the HUD still showed mouse buttons and could only be closed with the mouse. It is now compact, and hiding it is remembered.
- Fixed: a window left without controller focus (opened while the game was still loading) could not be closed with the gamepad. It gets the focus back.
- When the screen splits or joins, open windows move to their player's half; the ones that no longer fit close.
- You can ask for another flare from the menu if yours is spent or lost.

## v1.0.0

First version, against Extraction Mode 0.9.86.

- One HUD per player: The original only draws player 1's. Each player now has their own, inside their half, with their own state, messages and minimap markers.
- Windows that no longer fight: Destination, Upgrades, Contacts and Garage were a single window shared by both players: opening one closed or took over the other's. Each player now has their own, inside their half.
- Everything works with a gamepad: Garage, Deploy, Hideout, administration, debug tools and the confirmation dialogs had no controller support. The D-pad moves, A presses, B closes. The D-pad right menu gains the actions only the mouse HUD had.
- Staying behind and coming back: Opt Out never worked in split-screen, and a player who extracted early or was rescued stayed locked in the hideout until the raid ended. Now they can stay, and they can rejoin.
- Fixes: Quest item rewards go to whoever turned the quest in, player 2 no longer drops out of the raid when a save is loaded, fuel is refunded if the vehicle cannot be staged, typing a vehicle name is no longer erased, and the extraction music and helicopter keep playing for whoever is still in the raid.
- Lighter: Panels, map overlays and rope markers no longer rebuild everything every frame, and quest kills no longer send two full states each.
- Nothing of Extraction Mode is redistributed: Its files are read from your installed copy and patched in memory. If an update changes a snippet, that patch is skipped with a note in console.txt.
