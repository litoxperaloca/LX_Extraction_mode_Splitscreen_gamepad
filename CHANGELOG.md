# Changelog

## v1.0.0

First version, against Extraction Mode 0.9.86.

- One HUD per player: The original only draws player 1's. Each player now has their own, inside their half, with their own state, messages and minimap markers.
- Windows that no longer fight: Destination, Upgrades, Contacts and Garage were a single window shared by both players: opening one closed or took over the other's. Each player now has their own, inside their half.
- Everything works with a gamepad: Garage, Deploy, Hideout, administration, debug tools and the confirmation dialogs had no controller support. The D-pad moves, A presses, B closes. The D-pad right menu gains the actions only the mouse HUD had.
- Staying behind and coming back: Opt Out never worked in split-screen, and a player who extracted early or was rescued stayed locked in the hideout until the raid ended. Now they can stay, and they can rejoin.
- Fixes: Quest item rewards go to whoever turned the quest in, player 2 no longer drops out of the raid when a save is loaded, fuel is refunded if the vehicle cannot be staged, typing a vehicle name is no longer erased, and the extraction music and helicopter keep playing for whoever is still in the raid.
- Lighter: Panels, map overlays and rope markers no longer rebuild everything every frame, and quest kills no longer send two full states each.
- Nothing of Extraction Mode is redistributed: Its files are read from your installed copy and patched in memory. If an update changes a snippet, that patch is skipped with a note in console.txt.
