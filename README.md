# Yu-Gi-Oh! Chronicles of the Eras

*Português: [LEIA-ME_pt.md](LEIA-ME_pt.md)*

Hello! First of all, a big thank you to pixeltris and to everyone in the YgoMaster modding community for all the hard work. YgoMaster made it possible to keep enjoying Master Duel offline, and the LE mods (#1, #377, #536) showed how much fun a proper single-player campaign can be.

I grew up with the Tag Force games and Link Evolution, and what I missed most in Master Duel was a long story campaign: going through the eras, meeting the characters, dueling their decks in order, with some dialogue between duels and goals to chase. So I built one: **Yu-Gi-Oh! Chronicles of the Eras**, a campaign that goes from Duel Monsters to VRAINS, available in **English** and **Brazilian Portuguese**.

**Download:** https://github.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/releases/download/v1.0/YuGiOh_ChroniclesOfTheEras_v1.zip (1.1 GB)
**Repository (screenshots, notes, source of the YgoMaster changes):** https://github.com/CarlosAraujo7/yugioh-chronicles-of-the-eras

| | Version used |
|---|---|
| Yu-Gi-Oh! Master Duel (Steam) | 2.9.0 (Unity 6000.3.18f1) |
| YgoMaster | 1.81 (https://github.com/pixeltris/YgoMaster/releases/tag/v1.81) |
| Tested on | Windows 11 |

=========================================================================

## Features

### A Solo mode organised by anime

![](https://raw.githubusercontent.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/main/prints/en_1_solo.jpg)

The Solo portal has two entries: **Stories** and **Challenges**, each with a new cover made from the Duel Links cut-in art of the main characters of every era. The "Recommended chapters" block was hidden to keep the screen clean (the empty space on the left is reserved for future features), and "Continue where you left off" stays on the right.

![](https://raw.githubusercontent.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/main/prints/en_2_blocks.jpg)

Inside each list there is **one block per series**: Duel Monsters, GX, 5D's, ZEXAL, ARC-V and VRAINS. Tapping a block opens the gates of that series. This uses the game's own `parent_gate` grouping (the same thing the original Solo uses for some gate groups), so no client hack is needed for it.

![](https://raw.githubusercontent.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/main/prints/en_3_gates.jpg)

In total there are **54 gates (11 series blocks + 43 gates) and 679 chapters**. Every gate has its own illustration (era scenery, character and series logo).

### 19 anime sagas, 183 anime duels

These are **all the anime duels that Link Evolution includes**, put in story order and split arc by arc:

- **Duel Monsters**: Duelist Kingdom, Battle City, Doma / Orichalcos, Ceremonial Battle
- **GX**: Year 1, Year 2, Years 3 and 4
- **5D's**: Fortune Cup, Dark Signers, WRGP, Ark Cradle
- **ZEXAL**: World Duel Carnival, Barians
- **ARC-V**: Arc League Championship, Synchro Dimension, Xyz / Fusion Dimensions, Zarc
- **VRAINS**: Knights of Hanoi, Ignis, The Farewell

You **take the place of whoever dueled in the anime** (Yugi, Jaden, Yusei, Yuma, Yuya, Playmaker...) using **their anime deck** as a loaner deck, and the opponent uses **their anime deck, unchanged**. Difficulty rises along each series, and each arc unlocks the next one. Each chapter shows the episode number and who is dueling whom.

![](https://raw.githubusercontent.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/main/prints/en_5_chapter.jpg)

VRAINS was added as a **new era**, with its own colour, backgrounds, companions and missions.

### Game stories (Tag Force style)

Besides the anime, each era has a shorter original story: **Classic (10 chapters), GX Years 1, 2 and 3 (based on Tag Force 1–3), 5D's (10), ZEXAL (8) and ARC-V (8)**, each with its own script, rivals and a final event (for example, the end of the first GX year has a special duel against Dorothy dressed as Dark Magician Girl).

### Challenges, Elite and Legendary Goals

- **Challenges**: hundreds of opponents taken from Tag Force 1–6, Tag Force Special, Millennium Duels and ZEXAL World Duel Carnival. The decks were converted to Master Duel card IDs, filtered to cards that exist in Master Duel and completed to 40 cards.
- **Elite**: the same characters with upgraded, more consistent decks, meant for your own deck.
- **Legendary Goals**: you pay gems for a duel against a character's strongest deck. If you win **with your own deck**, you earn that exclusive deck, cosmetics and more gems than you paid.

### The opponent's face on the map

![](https://raw.githubusercontent.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/main/prints/en_4_map.jpg)

Every node of the chapter map shows the **face of the opponent** instead of the default icon, all in the same style: bust portrait, background in the era's colour and a gold frame. Locked chapters are darkened, so you can see at a glance what's next. There are **269 characters** on the map. About 40 Tag Force NPCs that only had card art got real portraits (cut from Tag Force screenshots and upscaled).

Faces were located with an anime face detector (lbpcascade_animeface) and upscaled with Real-ESRGAN when the source was small; the few faces the detector couldn't find were adjusted by hand.

### A dialogue scene before and after every duel

![](https://raw.githubusercontent.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/main/prints/pt_5_cena.jpg)

Using the Link Evolution scene engine that YgoMaster supports, **every duel has a scene before and after it**:

- The ending depends on the result: there are separate scenes for **win**, **loss** and **surrender** (a small client change picks the right one; it is not shown on "retry").
- **29 main characters have their own way of talking** (Joey talks like Joey, Jack is "the King", Yuma shouts "Kattobingu"...), with their own lines for daring you, winning, losing and quitting.
- A **companion from each era** (in rotation) gives you a tip about the opponent's key card.
- The place described in the narration matches the background image.
- **Forms and costumes** show up when the story calls for them: Supreme King, Society of Light (white uniforms), Marik Ishtar, Yubel-Jaden, ZEXAL, Berserk Yuya, Dorothy as Dark Magician Girl.

(The screenshot is from the Portuguese version; in English the scenes are translated too.)

### Missions: the game's own Missions screen, filled in

![](https://raw.githubusercontent.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/main/prints/pt_6_missoes.jpg)

YgoMaster doesn't implement Missions, so I added them to the server (`Mission.get_list`, `Mission.receive`, `Mission.bulk_receive`). There are **277 goals in 12 groups**: Duels, Streaks, Dueling Style, Mechanics, Eras, Stories and Goals, Collection and Anime Sagas, plus the fixed tabs **Daily, Weekly, Attendance and Rivals** (41 rivals: beat a character a number of times). Daily and weekly missions reset on their own, and the home screen shows the badge when there is something to collect.

### Profile icons, shop and cosmetics

![](https://raw.githubusercontent.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/main/prints/pt_7_loja.jpg)

- **193 duelist profile icons** as rewards: you get a character's icon the first time you beat them (136 of them with alternate Duel Links art).
- **Shop**: 26 era boosters, 5 secret boosters and **199 one-time Duelist Decks** (the decks of the characters), each with its own cover (era scenery, character, key card and series logo).
- New card sleeves, news topics, wallpapers, the Solo covers and a translated home menu.
- Opponents get a 3D partner (mate) that matches their deck.

### Two languages, two saves

The mod has two data folders: `DataTF1_EN` (English) and `DataTF1` (Brazilian Portuguese), each with its **own save** and its own launcher. Everything the mod adds is translated: chapter and gate names, scenes, missions, shop, news and the texts drawn on the images.

=========================================================================

## How it was made

- **Anime duels**: the 183 anime duels, both decks of each duel and the dialogue portraits come from the Link Evolution data extracted by the **LE Remaster / LE Rebuild** campaign (#377, stargust2). The arcs, chapter titles, summaries and all the scenes were written for this mod (first in Portuguese, then translated to English).
- **Game-story and challenge decks**: Tag Force 1–6, Tag Force Special, Millennium Duels and ZEXAL World Duel Carnival decks, converted to Master Duel IDs.
- **Portraits**: Link Evolution portraits; Tag Force portraits (`-TFGX` files on Yugipedia) for GX characters that only had a namesake's portrait; Duel Links art for the profile icons and Solo covers (`-DULI-CutIn`); Tag Force screenshots for NPCs.
- **Cards**: card data and art crops from ygoprodeck.
- Everything (gates, scenes, missions, shop and images) is produced by a Python generator. It isn't in the zip yet, but I'm happy to share it.

### Changes to YgoMaster (full source included in `src/`, MIT)

Server:
- `Act_Duel.cs`: the first player is always random; updates the objectives at `Duel.end`.
- `Act_Objectives.cs`, `GameServer.cs`, `Act_User.cs`: Missions (`get_list` / `receive` / `bulk_receive`), daily/weekly resets, rival and arc counters, and the badge on the home screen. Only active when `Objectives.json` exists in the data folder.

Client:
- `SoloVisualNovel.cs` / `DuelClientUtils.cs`: picks the win, loss or surrender scene after a duel.
- `SoloVisualNovelChapterView.cs`: the opponent's face on the map nodes (darkened when locked).
- `MissionTabText.cs`: custom mission tab labels.
- `SoloPortalTweaks.cs`: Solo portal covers; hides the "Recommended" block.
- `ShopTweaks.cs`: hides empty shop tabs.
- `HomeViewTweaks.cs`, `UiTextTweaks.cs`: home menu texts and the Missions banner.

None of this changes anything unless the matching data file is present, so the modified exes still work with the normal `Data` folder and with other mods.

=========================================================================

## Caveats, restrictions and workarounds

- **Texts hard-coded in the game** (some buttons and headers, like "Gate Details") follow the language set in Steam, not the mod's language. To play fully in English, set Master Duel to English in Steam.
- **Modified exes**: the mod needs its own `YgoMaster.exe` and `YgoMasterClient.exe` (built from the 1.81 source). Keep a backup of the originals (the PowerShell install below does this for you). When YgoMaster or Master Duel update, the mod needs the same changes applied to the new version (they are small and the source is included).
- **SEVENS and Go Rush!!** are not included: Rush Duels don't exist in Master Duel.
- **Arcs with no duels in Link Evolution** (KC Grand Prix, Memory World, Noah) aren't in yet.
- **Profile icons**: there are no free icon IDs left, so the characters added in the anime sagas don't have an icon reward yet.
- **The anime saga scenes were written for the mod**; the original Link Evolution scenes haven't been translated yet.
- Some antivirus tools flag `YgoMasterClient.exe` because it injects into the game; that's how YgoMaster works.
- Not compatible with other Solo mods in the same data folder. Since it uses its own folders (`DataTF1`, `DataTF1_EN`), it doesn't touch your other campaigns or saves.

=========================================================================

## Installation

### Option 1: by hand

1. Install **Master Duel** through Steam and play it once until the tutorial is done (so the game data is downloaded).
2. Download **YgoMaster 1.81**: https://github.com/pixeltris/YgoMaster/releases/download/v1.81/YgoMaster-v1.81.zip
   Extract it so that the `YgoMaster` folder sits inside the game folder, for example
   `C:\Program Files (x86)\Steam\steamapps\common\Yu-Gi-Oh!  Master Duel\YgoMaster\` (note the two spaces before "Master").
   Run `YgoMasterClient.exe` once to make sure YgoMaster works, then close it.
   **Make sure YgoMaster works on its own before installing the mod.**
3. Download the mod: [YuGiOh_ChroniclesOfTheEras_v1.zip](https://github.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/releases/download/v1.0/YuGiOh_ChroniclesOfTheEras_v1.zip).
4. Back up `YgoMaster.exe` and `YgoMasterClient.exe` (for example, rename them to `YgoMaster.exe.original` and `YgoMasterClient.exe.original`).
5. Extract the mod zip **into the `YgoMaster` folder** and accept replacing files. You'll get `DataTF1_EN`, `DataTF1`, the two exes, two launchers and `src/`.
6. Run `Play - Yu-Gi-Oh! Chronicles of the Eras (English).cmd` (or `Jogar - Yu-Gi-Oh! Crônicas das Eras.cmd` for Portuguese).
   The launcher closes any running Master Duel/YgoMaster, writes `DataDir.txt` and starts the game.

### Option 2: PowerShell

Open **PowerShell** (if you get "access denied", open it as administrator) and paste the lines below. They find the game folder through Steam, install YgoMaster 1.81 (skipped if `YgoMasterClient.exe` is already there), back up the original exes as `*.original`, download and extract the mod and start the English version.

```powershell
$ModUrl = "https://github.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/releases/download/v1.0/YuGiOh_ChroniclesOfTheEras_v1.zip"
$game = (Get-ItemProperty "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Steam App 1449850" -ErrorAction SilentlyContinue).InstallLocation
if (-not $game) { $game = "C:\Program Files (x86)\Steam\steamapps\common\Yu-Gi-Oh!  Master Duel" }
if (-not (Test-Path "$game\masterduel.exe")) { throw "Master Duel not found: set `$game to the game folder" }
$ym = Join-Path $game "YgoMaster"; $tmp = Join-Path $env:TEMP "ChroniclesSetup"; New-Item -ItemType Directory -Force $tmp, $ym | Out-Null
if (-not (Test-Path "$ym\YgoMasterClient.exe")) { Invoke-WebRequest "https://github.com/pixeltris/YgoMaster/releases/download/v1.81/YgoMaster-v1.81.zip" -OutFile "$tmp\YgoMaster.zip"; Expand-Archive "$tmp\YgoMaster.zip" "$tmp\ym" -Force; $src = (Get-ChildItem "$tmp\ym" -Recurse -Filter YgoMasterClient.exe | Select-Object -First 1).DirectoryName; Copy-Item "$src\*" $ym -Recurse -Force }
foreach ($e in "YgoMaster.exe", "YgoMasterClient.exe") { if (-not (Test-Path "$ym\$e.original")) { Copy-Item "$ym\$e" "$ym\$e.original" } }
Invoke-WebRequest $ModUrl -OutFile "$tmp\Chronicles.zip"; Expand-Archive "$tmp\Chronicles.zip" $ym -Force
Start-Process "$ym\Play - Yu-Gi-Oh! Chronicles of the Eras (English).cmd" -WorkingDirectory $ym
```

## Updating

Extract the new zip over the old one, the same way. Your saves are in `DataTF1_EN\Players` and `DataTF1\Players` and are not in the zip, so they are kept; still, **back up the `Players` folders just in case**.

## Uninstalling / going back to vanilla YgoMaster

Delete `DataTF1_EN`, `DataTF1` and the two launchers, restore `YgoMaster.exe.original` and `YgoMasterClient.exe.original`, and write `Data` in `DataDir.txt`. (The modified exes also work with the normal `Data` folder, so restoring them is optional.)

=========================================================================

## Possible future plans

- A **"Saga of the Day"** / event button in the empty space of the Solo portal.
- An **era timeline** and **achievements per arc**.
- **Duels with special rules**: starting LP, starting hand, field spells.
- **Animated portraits** in the scenes.
- The missing arcs: **KC Grand Prix, Memory World and Noah** (with Millennium Duels / Tag Force decks), and the **movies** (Pyramid of Light, Bonds Beyond Time, The Dark Side of Dimensions).
- A **themed version of SEVENS and Go Rush!!** using normal cards.
- Translating the **original Link Evolution scenes** for the anime sagas.
- More forms (Jack and Akiza by phase, Zarc, the four Yu-boys).
- Fixing any mistakes I made: feel free to point out anything you notice!

=========================================================================

## Credits

- **pixeltris**, for YgoMaster.
- **KawaiiTinaTenshi (LE Remaster) and stargust2 (LE Rebuild)**: the anime duel decks and dialogue portraits come from the Link Evolution data they extracted.
- **Yugipedia**: Duel Links and Tag Force portraits and cut-in art.
- **ygoprodeck**: card data and art crops.
- **Real-ESRGAN** (ncnn) for upscaling and **lbpcascade_animeface** (nagadomi) for face detection.
- Made with the help of an AI assistant (Claude) for code, scripts and translation.
- Yu-Gi-Oh! and all characters and card art belong to Konami / Kazuki Takahashi / Studio Dice. This is a non-commercial fan project.

Feedback and bug reports are very welcome. Have fun!
