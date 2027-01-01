<p align="center"><a href="https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad"><img src=".github/img/portada.en.jpg" alt="Extraction Mode. Two go in. Two come out." width="100%"></a></p>

<p align="center">
  <a href="https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad/archive/refs/heads/main.zip"><img src=".github/img/b-zip.en.svg" alt="Download ZIP"></a>
  <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3785397275"><img src=".github/img/b-orig.en.svg" alt="Original mod"></a>
  <a href="#mods"><img src=".github/img/b-todos.en.svg" alt="All LX mods"></a>
</p>

<div align="center">

**English** · [Español](README.es.md) · [Русский](README.ru.md)

`Project Zomboid B42.21+` · `v1.3.0` · `CC0` · [What's new](CHANGELOG.md)

</div>

# LX Extraction Mode Split-Screen + Gamepad

Splitscreen / split screen / local couch co-op and gamepad support for the Extraction Mode mod (by Zakreon) in Project Zomboid Build 42 (B42), for two players with a controller each.

<table>
  <tr>
    <td width="33%" valign="top">One HUD per player, with their own state, messages and markers.</td>
    <td width="33%" valign="top">Destination, Upgrades, Contacts and Garage open on the half of whoever asked.</td>
    <td width="33%" valign="top">All of it on a gamepad: D-pad moves, A presses, B closes.</td>
  </tr>
</table>

<h3><img src=".github/img/t-hace.en.svg" alt="What it does" width="100%"></h3>

### Each on their own half

- **One HUD per player.** The original only draws player 1's. Each player now has their own, inside their half, with their own state, messages and minimap markers.
- **Windows that no longer fight.** Destination, Upgrades, Contacts and Garage were a single window shared by both players: opening one closed or took over the other's. Each player now has their own, inside their half.
- **Everything works with a gamepad.** Garage, Deploy, Hideout, administration, debug tools and the confirmation dialogs had no controller support. The D-pad moves, A presses, B closes. The D-pad right menu gains the actions only the mouse HUD had.
- **Everything from the context menu.** X (or right click) gains an Extraction Mode section for that player: destination, ready, upgrades, generator, quests, barters, garage and, during a raid, the way back to the hideout with distances. No windows needed.
- **Where your partner is.** A line above each HUD says how far the other player is and in which direction ("P2: 120 m NE", with an arrow). It hides when you are together.

### The raid

- **Bandits in every raid, and they want your helicopter.** With the Bandits mod, every raid gets at least one hostile group. When you call the helicopter, bandits come too: some try to leave on it, others shoot at it and can bring it down. Singleplayer and split-screen only.
- **The helicopter is the way out.** Whoever is aboard when it leaves wins, and the screen names who did not make it. If it is shot down, you go back to the hideout by hand. Nobody bitten gets on without 2 antibiotics.
- **Staying behind and coming back.** Opt Out never worked in split-screen, and a player who extracted early or was rescued stayed locked in the hideout until the raid ended. Now they can stay, and they can rejoin.
- **A death no longer closes the destination.** The original locks the town where someone died for a while, and that also locked going out with no destination. The other player can now go back right away. The old behaviour is one of the rules.

### The hideout

- **A hideout on the map.** The hideout is now a real building, the construction depot in Fallas Lake. You walk or drive out of its door, travel by hand and come back by getting into the building. Go out for supplies whenever you want. Works in Free Roam and in normal raids, and you can switch between them without starting another save.
- **A real hideout, if you want it.** A save can move to the Fallas Lake depot for good: the building itself becomes the hideout, with its kitchen, fridge, bathroom and shelves, plus two beds and starting supplies. You walk in and out, roam freely without a raid, and nothing in it is indestructible. Upgrades, fuel and quests move with you; what you stored and the garage vehicles stay in the old one, and you can go back. Context menu → Extraction Mode → Move to a real hideout, or a mod option for new saves.
- **It can be attacked.** Every one or two days a horde, or a group of bandits, comes for the real hideout from one side. Zombies break doors and windows as usual, so barricade. The original hideout is outside the map and nobody can reach it.
- **Civilians asking for help.** With the Bandits mod, now and then a civilian comes up to you outside and asks for something common. Whoever gives it becomes their leader. You can set guard posts for your companions.
- **Each save has its own rules.** The hideout on the map, the bandits, the helicopter and the raid mode follow the mod options, and each save can choose its own from the hideout: context menu → Extraction Mode → Rules of this save.

### Under the hood

- **Fixes.** Quest item rewards go to whoever turned the quest in, player 2 no longer drops out of the raid when a save is loaded, fuel is refunded if the vehicle cannot be staged, typing a vehicle name is no longer erased, and the extraction music and helicopter keep playing for whoever is still in the raid.
- **Lighter.** With two players apart, twice as much map is loaded, and for every tile of it the original worked out again where the hideout is: that was the main source of stutter. It now checks once and moves on. Panels, map overlays and rope markers no longer rebuild everything every frame, and the search for a helicopter clearing is not repeated in full every second.
- **Nothing of Extraction Mode is redistributed.** Its files are read from your installed copy and patched in memory. If an update changes a snippet, only that part goes back to the original, with a notice on screen and the detail in console.txt.

<h3><img src=".github/img/t-mando.en.svg" alt="On the gamepad" width="100%"></h3>

X opens the context menu with an Extraction Mode section; D-pad right opens the same actions as a window. D-pad moves, **A** presses or enters a list, **B** goes back or closes.

<h3><img src=".github/img/t-instalar.en.svg" alt="Installing" width="100%"></h3>

**Needs:** [Extraction Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3785397275).<br>
**Optional:** [Bandits](https://steamcommunity.com/sharedfiles/filedetails/?id=3268487204).

1. **Get the ZIP.** It is not on Steam yet: [download it here](https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad/archive/refs/heads/main.zip), unzip it and copy the folder to your mods, as explained below. On Steam, subscribe to [Extraction Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3785397275).
2. **Put LX below.** Under **Mods** in the main menu, enable them all and keep this one after Extraction Mode. `mod.info` already declares it. Enabling it once covers every player. Saves keep their own list: change it there too.

Tested against Extraction Mode 0.9.86.

<details>
<summary><b>Installing by hand</b></summary>

1. Download [the ZIP](https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad/archive/refs/heads/main.zip) and unzip it.
2. Rename the folder `LX_Extraction_mode_Splitscreen_gamepad-main` to `LX_Extraction_mode_Splitscreen_gamepad` and copy it into your mods folder:
   - Windows: `C:\Users\<you>\Zomboid\mods\`
   - Linux: `~/Zomboid/mods/`
   - macOS: `~/Library/Application Support/Zomboid/mods/`
3. The result must be `...\Zomboid\mods\LX_Extraction_mode_Splitscreen_gamepad\42\mod.info`. Start the game, open **Mods** and enable it.

</details>

<h3><img src=".github/img/t-opciones.en.svg" alt="Options" width="100%"></h3>

Main menu → Options → MODS. **Compact HUD with a gamepad** hides the HUD buttons a controller cannot press. **Rejoin a raid in progress**, the **context menu**, **bandits in every raid**, the **fight for the helicopter**, the **hideout on the map**, **winning by helicopter**, the **bite check** and **where your partner is** can each be turned off. **A death closes that destination** brings back the original lock. **Raid mode** switches between normal raids and Free Roam. **Real hideout in new saves**, the **attacks on it** and the **civilians** have their own switches. The rules can also be chosen for a single save, from the hideout.

### Known limits

The world editors (raid locations, quests, barters, contacts) need a mouse and keyboard. The compass, light column and beacon lights only exist in the Viewpoint mod's views and follow player 1. On multiplayer servers, the rule fixes only apply if the server runs this mod. The real hideout, its attacks and the civilians are for singleplayer and split-screen; in the real hideout there is no virtual garage, vehicles are parked outside.

<a name="mods"></a>

<h3><img src=".github/img/t-suite.en.svg" alt="More mods for two" width="100%"></h3>

**Mods ask for “the player”. Player 1 always answers.** Split-screen is the mode that carries the most bugs in stable B42, and the mods worth playing with are built for singleplayer or online. On a gamepad it is worse: the new aiming will not even let you shoot a zombie on the ground. The LX mods close that gap. Each one stands alone: install only what you need.

<p align="center">
<a href="https://github.com/litoxperaloca/LX_SplitAim"><img src=".github/img/m-split-aim.jpg" alt="Split Aim. Hit the one crawling at your feet again." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BanditsSplit"><img src=".github/img/m-bandits-split.jpg" alt="Bandits Split. Bandits finally know there are two of you." width="15%"></a>
<img src=".github/img/m-extraction-aca.jpg" alt="Extraction Mode. Two go in. Two come out." width="15%">
<a href="https://github.com/litoxperaloca/LX_TaxiDriver"><img src=".github/img/m-taxi-driver.jpg" alt="Taxi Driver. Call a cab in the middle of the apocalypse." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS"><img src=".github/img/m-juan-de-los-muertos.jpg" alt="Juan de los Muertos. We kill your loved ones. How may I help you?" width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_ALifeSplit"><img src=".github/img/m-a-life-split.jpg" alt="A-Life Split. NPCs see both of you. And act on it." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_CoopFixes"><img src=".github/img/m-coop-fixes.jpg" alt="Co-op Fixes. The one to install first." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HeliPackSplit"><img src=".github/img/m-heli-pack.jpg" alt="Heli Pack Split. Player 2 gets to fly too." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE"><img src=".github/img/m-joyride.jpg" alt="Joyride Split. One drives. The other shoots from the roof." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand"><img src=".github/img/m-companion-command.jpg" alt="Companion Command. A squad for each of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING"><img src=".github/img/m-quick-build.jpg" alt="Quick Build. Build without opening the giant window." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE"><img src=".github/img/m-starter-kit.jpg" alt="Starter Kit. Shotgun, machete and backpack from minute one." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE"><img src=".github/img/m-skills-boost.jpg" alt="Skills Boost. Start fighting, not grinding." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NextGenNPCSplit"><img src=".github/img/m-nextgen-npc.jpg" alt="NextGen NPC Split. Amy cooks for both of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC"><img src=".github/img/m-living-npc.jpg" alt="Living NPC Split. Two families. One screen." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend"><img src=".github/img/m-revive-friend.jpg" alt="Revive Friend Split. One button to get your friend back up." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo"><img src=".github/img/m-yo-te-llevo.jpg" alt="Yo Te Llevo Split. Leg wound? Get on my shoulder." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL"><img src=".github/img/m-last-hospital.jpg" alt="Last Hospital Split. One story, told to both of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me"><img src=".github/img/m-stay-with-me.jpg" alt="Stay With Me Split. She stays with both of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod"><img src=".github/img/m-girlfriend.jpg" alt="Girlfriend Mod Split. One partner each. Nobody shares." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_TheodoreSplit"><img src=".github/img/m-theodore.jpg" alt="Theodore Split. Your son finally sees both of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NPCBasesSplit"><img src=".github/img/m-npc-bases.jpg" alt="NPC Bases Split. The map keeps filling up as you travel." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HydeCoSplit"><img src=".github/img/m-underground.jpg" alt="Knox Underground Split. Go down together. One mask each." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER"><img src=".github/img/m-texture-optimizer.jpg" alt="Texture Optimizer. A car shows up and the screen doesn’t freeze." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_GunworksSplit"><img src=".github/img/m-gunworks.jpg" alt="Gunworks Split. The grenade lands where you aim." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_LifestyleSplit"><img src=".github/img/m-lifestyle.jpg" alt="Lifestyle Split. Dance together. The world already ended." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_RasBodySplit"><img src=".github/img/m-ras-body.jpg" alt="ra’s Body Split. Player 2 comes back just as you left them." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp"><img src=".github/img/m-bandits-vehicles.jpg" alt="Bandits Vehicles Split. They come by car. And now for both of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs"><img src=".github/img/m-low-pc.jpg" alt="Better Performance. Don’t let the body pile slow you down." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE"><img src=".github/img/m-split-performance.jpg" alt="Split-Screen Performance. The game paints everything twice. This mod spreads it out." width="15%"></a>
</p>

<details>
<summary><b>What each one does</b></summary>

- [LX Split Aim](https://github.com/litoxperaloca/LX_SplitAim). Hit the one crawling at your feet again.
- [LX Bandits Split-Screen Fix](https://github.com/litoxperaloca/LX_BanditsSplit). Bandits finally know there are two of you.
- [LX Taxi Driver](https://github.com/litoxperaloca/LX_TaxiDriver). Call a cab in the middle of the apocalypse.
- [LX Juan de los Muertos](https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS). We kill your loved ones. How may I help you?
- [LX A-Life Split-Screen Fix](https://github.com/litoxperaloca/LX_ALifeSplit). NPCs see both of you. And act on it.
- [LX Coop Fixes](https://github.com/litoxperaloca/LX_CoopFixes). The one to install first.
- [LX Heli Pack Split-Screen Fix](https://github.com/litoxperaloca/LX_HeliPackSplit). Player 2 gets to fly too.
- [LX Joyride Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE). One drives. The other shoots from the roof.
- [LX Companion Command Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand). A squad for each of you.
- [LX Split-Screen Quick Build](https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING). Build without opening the giant window.
- [LX Split-Screen Welcome Package](https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE). Shotgun, machete and backpack from minute one.
- [LX Split-Screen Skills Boost](https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE). Start fighting, not grinding.
- [LX NextGen NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_NextGenNPCSplit). Amy cooks for both of you.
- [LX Living NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC). Two families. One screen.
- [LX Revive Friend Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend). One button to get your friend back up.
- [LX Yo Te Llevo Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo). Leg wound? Get on my shoulder.
- [LX Last Hospital Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL). One story, told to both of you.
- [LX Stay With Me Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me). She stays with both of you.
- [LX Girlfriend Mod Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod). One partner each. Nobody shares.
- [LX Theodore Split-Screen Fix](https://github.com/litoxperaloca/LX_TheodoreSplit). Your son finally sees both of you.
- [LX NPC Bases Split-Screen Fix](https://github.com/litoxperaloca/LX_NPCBasesSplit). The map keeps filling up as you travel.
- [LX HydeCo Underground Split-Screen Fix](https://github.com/litoxperaloca/LX_HydeCoSplit). Go down together. One mask each.
- [LX Split-Screen Texture Optimizer](https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER). A car shows up and the screen doesn’t freeze.
- [LX Gunworks Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_GunworksSplit). The grenade lands where you aim.
- [LX Lifestyle Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_LifestyleSplit). Dance together. The world already ended.
- [LX ra's Body Mod Split-Screen Fix](https://github.com/litoxperaloca/LX_RasBodySplit). Player 2 comes back just as you left them.
- [LX Bandits Vehicles Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp). They come by car. And now for both of you.
- [LX Better Performance on Low PCs](https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs). Don’t let the body pile slow you down.
- [LX Split-Screen Performance](https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE). The game paints everything twice. This mod spreads it out.

</details>

Found a bug? [Tell me here](https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad/issues) and attach the end of your `console.txt` file.

If these mods made your co-op run work, you can buy me a coffee.

<a href="https://ko-fi.com/T2O829VMQJ"><img src=".github/img/b-cafe.en.svg" alt="Buy me a coffee"></a>

### License

**CC0 1.0 Universal**, public domain. Do whatever you want with it: copy it, change it, put it in a modpack, publish it, sell it. No permission needed, no credit required (though it is always welcome). See [`LICENSE`](LICENSE).

<p align="center"><sub>Mods made by <a href="https://github.com/litoxperaloca">litoxperaloca</a>, not affiliated with The Indie Stone. Project Zomboid is theirs, and each original mod belongs to its author.</sub></p>
