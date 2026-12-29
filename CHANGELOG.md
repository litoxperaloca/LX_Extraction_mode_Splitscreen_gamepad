# Changelog

## v1.3.0

- Real hideout (optional, per save): the Fallas Lake depot becomes the hideout itself, with its own kitchen, fridge and bathroom, two beds and starting supplies. You walk in and out and roam without a raid. Upgrades, fuel, deliveries and quests move with you; what you stored and the garage vehicles stay in the old hideout, and you can go back at any time. A mod option starts new saves there.
- In the real hideout there is no zombie clean-up and nothing is indestructible. It has the town's power and water while they last, and the hideout generator after that. The town refresh of the original never touches it.
- Attacks on the real hideout: every 20 to 44 hours a horde that grows with the days and the defenders, or a group of bandits (Bandits mod), with a warning that says from which side. It waits until someone is nearby.
- Civilians asking for help (Bandits mod): one comes up to a player outside and asks for something common. Whoever gives it becomes the leader and the civilian follows them. If nobody does, they leave.
- Guard posts for companions, from the context menu.

## v1.2.0

- Fixed: when a player died in a raid, the other one could not choose that destination, nor go out with no destination (it was treated as one more raid). Both stay open now, also in saves that already had the lock. "A death closes that destination" brings the original rule back.
- Fixed: most of the split-screen stutter. For every map tile that loads, five files of the original worked out again whose hideout it was and where; with two players apart, twice as much map loads. The position is now compared once. The search for a helicopter clearing also waits between attempts instead of checking 9,400 tiles every second, and plain zombies skip the checks meant for bandits.
- Rules per save: hideout on the map, bandits in every raid, fight for the helicopter, winning by helicopter, bite check, death lock and raid mode can be chosen for one save, from the hideout (context menu, Extraction Mode, Rules of this save). What is not chosen follows the mod options.
- Where your partner is: a line above each HUD with the distance, the direction and an arrow ("P2: 120 m NE").
- When going out for supplies or asking for a flare is refused, the player is told why.
- If an update of Extraction Mode changes a line, only that part goes back to the original, instead of a whole window or HUD. The largest group of patches that had to fit together went from 46 to 9, and a notice on screen says it.
- The garage, the helicopter sound and the extraction music no longer create objects on every tick.
- The core was split into one file per topic, and the texts have a single source.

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
