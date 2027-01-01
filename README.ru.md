<p align="center"><a href="https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad"><img src=".github/img/portada.ru.jpg" alt="Extraction Mode. Вошли вдвоём. Вышли вдвоём." width="100%"></a></p>

<p align="center">
  <a href="https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad/archive/refs/heads/main.zip"><img src=".github/img/b-zip.ru.svg" alt="Скачать ZIP"></a>
  <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3785397275"><img src=".github/img/b-orig.ru.svg" alt="Оригинальный мод"></a>
  <a href="#mods"><img src=".github/img/b-todos.ru.svg" alt="Все моды LX"></a>
</p>

<div align="center">

[English](README.md) · [Español](README.es.md) · **Русский**

`Project Zomboid B42.21+` · `CC0` · [Что нового](CHANGELOG.md)

</div>

# LX Extraction Mode Split-Screen + Gamepad

Разделённый экран (splitscreen, локальный кооп) и геймпад для мода Extraction Mode (автор Zakreon) в Project Zomboid Build 42 (B42): два игрока, у каждого свой геймпад.

<table>
  <tr>
    <td width="33%" valign="top">Свой HUD у каждого игрока: состояние, сообщения и метки.</td>
    <td width="33%" valign="top">Место рейда, улучшения, контакты и гараж открываются на половине того, кто их вызвал.</td>
    <td width="33%" valign="top">Всё с геймпада: крестовина перемещает, A нажимает, B закрывает.</td>
  </tr>
</table>

<h3><img src=".github/img/t-hace.ru.svg" alt="Что делает" width="100%"></h3>

### Каждому своя половина

- **HUD для каждого игрока.** Оригинал рисует его только первому игроку. Теперь у каждого свой HUD на своей половине, со своим состоянием, сообщениями и метками.
- **Окна больше не конфликтуют.** Окна назначения, улучшений, контактов и гаража были общими на двоих. Теперь у каждого игрока своё окно на своей половине.
- **Всё работает с геймпада.** Гараж, Deploy, убежище, администрирование, отладка и диалоги не поддерживали геймпад. Крестовина перемещает, A нажимает, B закрывает.
- **Всё из контекстного меню.** X (или правый клик) открывает раздел Extraction Mode: место рейда, готовность, улучшения, генератор, задания, обмен, гараж и путь домой. Без окон.
- **Где напарник.** Строка над каждым HUD показывает расстояние и направление до второго игрока («И2: 120 м СВ» и стрелка).

### Рейд

- **Бандиты в каждом рейде.** С модом Bandits в каждом рейде есть враждебная группа, а у вертолёта появляются бандиты: одни хотят улететь, другие стреляют по нему и могут сбить.
- **Вертолёт - это победа.** Побеждает тот, кто улетел. Если вертолёт сбит, возвращайтесь в убежище сами. Укушенных без 2 антибиотиков не берут.
- **Остаться и вернуться.** Отказ от рейда не работал на разделённом экране, а эвакуированный игрок был заперт в убежище до конца рейда. Теперь можно остаться и можно вернуться.
- **Смерть больше не закрывает место.** Второй игрок может вернуться туда сразу. Прежнее поведение осталось одним из правил.

### Убежище

- **Убежище на карте.** Склад стройфирмы в Фоллас-Лейк: выходите из его двери, добираетесь сами и возвращаетесь, войдя в здание. Работает в Free Roam и в обычных рейдах.
- **Настоящее убежище, по желанию.** Можно переехать в склад в Фоллас-Лейк: само здание становится убежищем, с кухней, холодильником, ванной, двумя кроватями и припасами. Входите и выходите пешком, ничего неразрушимого там нет. Улучшения, топливо и задания переезжают, вещи и машины из гаража остаются в прежнем, и можно вернуться.
- **Его могут атаковать.** Раз в один-два дня приходит орда или группа бандитов. Забивайте двери и окна.
- **Гражданские просят о помощи.** С модом Bandits к вам иногда подходит гражданский и просит что-то обычное. Кто даст, тот станет его лидером. Спутникам можно ставить посты охраны.
- **Свои правила в каждом сохранении.** Убежище на карте, бандиты, вертолёт и режим рейдов следуют настройкам мода, но в убежище можно выбрать правила только для этого сохранения.

### Внутри

- **Исправления.** Награды получает тот, кто сдал задание; второй игрок не выпадает из рейда при загрузке; топливо возвращается, если машину не удалось подготовить.
- **Легче.** При загрузке карты оригинал для каждой клетки заново вычислял, где убежище: отсюда были рывки на разделённом экране. Теперь проверка одна. Панели и метки не перестраиваются каждый кадр.
- **Файлы Extraction Mode не распространяются.** Они читаются из вашей копии и изменяются в памяти.

<h3><img src=".github/img/t-mando.ru.svg" alt="С геймпада" width="100%"></h3>

X открывает контекстное меню с разделом Extraction Mode, крестовина вправо - те же действия в окне. Крестовина перемещает, **A** нажимает, **B** закрывает.

<h3><img src=".github/img/t-instalar.ru.svg" alt="Установка" width="100%"></h3>

**Требует:** [Extraction Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3785397275).<br>
**По желанию:** [Bandits](https://steamcommunity.com/sharedfiles/filedetails/?id=3268487204).

1. **Скачайте ZIP.** В Steam мода пока нет: [скачайте его здесь](https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad/archive/refs/heads/main.zip), распакуйте и скопируйте папку к своим модам, как описано ниже. В Steam подпишитесь на [Extraction Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3785397275).
2. **LX ставьте ниже.** В разделе **Mods** главного меню включите все, этот после Extraction Mode. В `mod.info` это уже указано. Достаточно включить один раз для всех игроков. У сохранений свой список модов: измените его и там.

Проверено с Extraction Mode 0.9.86.

<details>
<summary><b>Установка вручную</b></summary>

1. Скачайте [ZIP](https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad/archive/refs/heads/main.zip) и распакуйте его.
2. Переименуйте папку `LX_Extraction_mode_Splitscreen_gamepad-main` в `LX_Extraction_mode_Splitscreen_gamepad` и скопируйте её в папку модов:
   - Windows: `C:\Users\<вы>\Zomboid\mods\`
   - Linux: `~/Zomboid/mods/`
   - macOS: `~/Library/Application Support/Zomboid/mods/`
3. Должно получиться `...\Zomboid\mods\LX_Extraction_mode_Splitscreen_gamepad\42\mod.info`. Запустите игру, откройте **Mods** и включите мод.

</details>

<h3><img src=".github/img/t-opciones.ru.svg" alt="Настройки" width="100%"></h3>

Главное меню → Настройки → MODS: компактный HUD, возвращение в рейд, контекстное меню, бандиты в каждом рейде, борьба за вертолёт, убежище на карте, победа на вертолёте, проверка укусов, закрытие места после смерти, стрелка к напарнику и режим рейдов.

### Ограничения

Для редакторов мира нужны мышь и клавиатура. Компас и огни маяка есть только в видах мода Viewpoint и следуют за первым игроком.

<a name="mods"></a>

<h3><img src=".github/img/t-suite.ru.svg" alt="Ещё моды для двоих" width="100%"></h3>

**Моды спрашивают, кто «игрок». Всегда отвечает первый.** Разделённый экран — режим с наибольшим числом ошибок в стабильной B42, а лучшие моды рассчитаны на одного игрока или на онлайн. С геймпадом ещё хуже: новое прицеливание не даёт даже выстрелить в лежащего зомби. Моды LX закрывают этот разрыв. Каждый работает отдельно: ставьте только то, что нужно.

<p align="center">
<a href="https://github.com/litoxperaloca/LX_SplitAim"><img src=".github/img/m-split-aim.jpg" alt="Split Aim. Снова попадайте по тому, кто ползёт у ваших ног." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BanditsSplit"><img src=".github/img/m-bandits-split.jpg" alt="Bandits Split. Бандиты наконец знают, что вас двое." width="15%"></a>
<img src=".github/img/m-extraction-aca.jpg" alt="Extraction Mode. Вошли вдвоём. Вышли вдвоём." width="15%">
<a href="https://github.com/litoxperaloca/LX_TaxiDriver"><img src=".github/img/m-taxi-driver.jpg" alt="Taxi Driver. Такси посреди апокалипсиса." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS"><img src=".github/img/m-juan-de-los-muertos.jpg" alt="Juan de los Muertos. Убиваем ваших близких. Чем могу помочь?" width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_ALifeSplit"><img src=".github/img/m-a-life-split.jpg" alt="A-Life Split. NPC видят вас обоих. И действуют соответственно." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_CoopFixes"><img src=".github/img/m-coop-fixes.jpg" alt="Co-op Fixes. Этот мод ставьте первым." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HeliPackSplit"><img src=".github/img/m-heli-pack.jpg" alt="Heli Pack Split. Второй игрок тоже летает." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE"><img src=".github/img/m-joyride.jpg" alt="Joyride Split. Один ведёт. Другой стреляет с крыши." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand"><img src=".github/img/m-companion-command.jpg" alt="Companion Command. По отряду на каждого." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING"><img src=".github/img/m-quick-build.jpg" alt="Quick Build. Стройте без гигантского окна." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE"><img src=".github/img/m-starter-kit.jpg" alt="Starter Kit. Дробовик, мачете и рюкзак с первой минуты." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE"><img src=".github/img/m-skills-boost.jpg" alt="Skills Boost. Начните с боя, а не с прокачки." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NextGenNPCSplit"><img src=".github/img/m-nextgen-npc.jpg" alt="NextGen NPC Split. Эми готовит на вас обоих." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC"><img src=".github/img/m-living-npc.jpg" alt="Living NPC Split. Две семьи. Один экран." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend"><img src=".github/img/m-revive-friend.jpg" alt="Revive Friend Split. Одна кнопка, чтобы поднять друга." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo"><img src=".github/img/m-yo-te-llevo.jpg" alt="Yo Te Llevo Split. Рана в ноге? Забирайся на плечо." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL"><img src=".github/img/m-last-hospital.jpg" alt="Last Hospital Split. Одна история на двоих." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me"><img src=".github/img/m-stay-with-me.jpg" alt="Stay With Me Split. Она остаётся с вами обоими." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod"><img src=".github/img/m-girlfriend.jpg" alt="Girlfriend Mod Split. Каждому своя пара." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_TheodoreSplit"><img src=".github/img/m-theodore.jpg" alt="Theodore Split. Ваш сын наконец видит вас обоих." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NPCBasesSplit"><img src=".github/img/m-npc-bases.jpg" alt="NPC Bases Split. Карта заселяется, пока вы путешествуете." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HydeCoSplit"><img src=".github/img/m-underground.jpg" alt="Knox Underground Split. Спускайтесь вдвоём. У каждого своя маска." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER"><img src=".github/img/m-texture-optimizer.jpg" alt="Texture Optimizer. Появилась машина, а экран не замер." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_GunworksSplit"><img src=".github/img/m-gunworks.jpg" alt="Gunworks Split. Граната падает туда, куда вы целитесь." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_LifestyleSplit"><img src=".github/img/m-lifestyle.jpg" alt="Lifestyle Split. Танцуйте вместе. Мир уже кончился." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_RasBodySplit"><img src=".github/img/m-ras-body.jpg" alt="ra’s Body Split. Второй игрок вернётся таким, каким вы его оставили." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp"><img src=".github/img/m-bandits-vehicles.jpg" alt="Bandits Vehicles Split. Они едут на машинах. И теперь за вами обоими." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs"><img src=".github/img/m-low-pc.jpg" alt="Better Performance. Пусть гора трупов не тормозит игру." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE"><img src=".github/img/m-split-performance.jpg" alt="Split-Screen Performance. Игра рисует всё дважды. Мод распределяет эту работу." width="15%"></a>
</p>

<details>
<summary><b>Что делает каждый</b></summary>

- [LX Split Aim](https://github.com/litoxperaloca/LX_SplitAim). Снова попадайте по тому, кто ползёт у ваших ног.
- [LX Bandits Split-Screen Fix](https://github.com/litoxperaloca/LX_BanditsSplit). Бандиты наконец знают, что вас двое.
- [LX Taxi Driver](https://github.com/litoxperaloca/LX_TaxiDriver). Такси посреди апокалипсиса.
- [LX Juan de los Muertos](https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS). Убиваем ваших близких. Чем могу помочь?
- [LX A-Life Split-Screen Fix](https://github.com/litoxperaloca/LX_ALifeSplit). NPC видят вас обоих. И действуют соответственно.
- [LX Coop Fixes](https://github.com/litoxperaloca/LX_CoopFixes). Этот мод ставьте первым.
- [LX Heli Pack Split-Screen Fix](https://github.com/litoxperaloca/LX_HeliPackSplit). Второй игрок тоже летает.
- [LX Joyride Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE). Один ведёт. Другой стреляет с крыши.
- [LX Companion Command Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand). По отряду на каждого.
- [LX Split-Screen Quick Build](https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING). Стройте без гигантского окна.
- [LX Split-Screen Welcome Package](https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE). Дробовик, мачете и рюкзак с первой минуты.
- [LX Split-Screen Skills Boost](https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE). Начните с боя, а не с прокачки.
- [LX NextGen NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_NextGenNPCSplit). Эми готовит на вас обоих.
- [LX Living NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC). Две семьи. Один экран.
- [LX Revive Friend Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend). Одна кнопка, чтобы поднять друга.
- [LX Yo Te Llevo Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo). Рана в ноге? Забирайся на плечо.
- [LX Last Hospital Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL). Одна история на двоих.
- [LX Stay With Me Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me). Она остаётся с вами обоими.
- [LX Girlfriend Mod Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod). Каждому своя пара.
- [LX Theodore Split-Screen Fix](https://github.com/litoxperaloca/LX_TheodoreSplit). Ваш сын наконец видит вас обоих.
- [LX NPC Bases Split-Screen Fix](https://github.com/litoxperaloca/LX_NPCBasesSplit). Карта заселяется, пока вы путешествуете.
- [LX HydeCo Underground Split-Screen Fix](https://github.com/litoxperaloca/LX_HydeCoSplit). Спускайтесь вдвоём. У каждого своя маска.
- [LX Split-Screen Texture Optimizer](https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER). Появилась машина, а экран не замер.
- [LX Gunworks Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_GunworksSplit). Граната падает туда, куда вы целитесь.
- [LX Lifestyle Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_LifestyleSplit). Танцуйте вместе. Мир уже кончился.
- [LX ra's Body Mod Split-Screen Fix](https://github.com/litoxperaloca/LX_RasBodySplit). Второй игрок вернётся таким, каким вы его оставили.
- [LX Bandits Vehicles Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp). Они едут на машинах. И теперь за вами обоими.
- [LX Better Performance on Low PCs](https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs). Пусть гора трупов не тормозит игру.
- [LX Split-Screen Performance](https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE). Игра рисует всё дважды. Мод распределяет эту работу.

</details>

Нашли ошибку? [Напишите здесь](https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad/issues) и приложите конец файла `console.txt`.

Если эти моды починили ваш кооп, можете угостить меня кофе.

<a href="https://ko-fi.com/T2O829VMQJ"><img src=".github/img/b-cafe.ru.svg" alt="Угостить кофе"></a>

### Лицензия

**CC0 1.0 Universal**, общественное достояние. Делайте что угодно: копируйте, меняйте, добавляйте в сборки, публикуйте, продавайте. Разрешение и указание автора не нужны, но всегда приятны. См. [`LICENSE`](LICENSE).

<p align="center"><sub>Моды сделал <a href="https://github.com/litoxperaloca">litoxperaloca</a>, без связи с The Indie Stone. Project Zomboid принадлежит им, а каждый оригинальный мод — его автору.</sub></p>
