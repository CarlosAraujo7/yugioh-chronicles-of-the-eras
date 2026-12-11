# Yu-Gi-Oh! Chronicles of the Eras — a story campaign from Duel Monsters to VRAINS (English + Brazilian Portuguese)

A data mod for **YgoMaster** that replaces the Solo mode with a campaign through every era of the anime:
Classic (Duel Monsters), GX, 5D's, ZEXAL, ARC-V and VRAINS. It ships with small changes to the YgoMaster client and server;
the full source of those changes is included.

**Download:** see [Releases](../../releases/latest) — file `YuGiOh_ChroniclesOfTheEras_v1.zip`.

Portuguese description: see the Portuguese section of the release notes.

## Versions used
| | Version |
|---|---|
| Yu-Gi-Oh! Master Duel (Steam) | 2.9.0 (Unity 6000.3.18f1) |
| YgoMaster | 1.81 (https://github.com/pixeltris/YgoMaster/releases/tag/v1.81) |
| OS tested | Windows 11 |

The modified `YgoMaster.exe` / `YgoMasterClient.exe` are built from the 1.81 source. If Master Duel or YgoMaster update, use the
matching YgoMaster release and rebuild from `src/` (the changes are small and listed below).

## Screenshots

| Solo portal | One block per anime |
|---|---|
| ![](prints/en_1_solo.jpg) | ![](prints/en_2_blocks.jpg) |
| **Gates of a series** | **Map with opponent faces** |
| ![](prints/en_3_gates.jpg) | ![](prints/en_4_map.jpg) |
| **Chapter (anime episode, anime decks)** | **Dialogue scene** |
| ![](prints/en_5_chapter.jpg) | ![](prints/pt_5_cena.jpg) |
| **Missions** | **Shop** |
| ![](prints/pt_6_missoes.jpg) | ![](prints/pt_7_loja.jpg) |

(The scene, Missions and Shop shots are from the Portuguese version; in English those texts are translated too.)

## What's inside
- **Solo split into one block per anime.** "Stories" and "Challenges" each show one block per series (Duel Monsters, GX, 5D's,
  ZEXAL, ARC-V, VRAINS). Tapping a block opens that series' gates. This uses the game's own `parent_gate` grouping.
- **54 gates (11 series blocks + 43 gates) and 679 chapters**:
  - **Game stories**: Classic (10 chapters), GX Years 1–3 (Tag Force 1–3), 5D's (10), ZEXAL (8) and ARC-V (8), each with its own script.
  - **19 anime sagas, 183 duels**: every anime duel that Link Evolution includes, in order and arc by arc — from Duelist Kingdom
    to VRAINS' "The Farewell" (Duelist Kingdom, Battle City, Doma, GX Years 1–4, Fortune Cup, Dark Signers, WRGP, Ark Cradle,
    World Duel Carnival, Barians, Arc League, Synchro / Xyz / Fusion dimensions, Zarc, Knights of Hanoi, Ignis, The Farewell).
    - You take the place of whoever dueled in the anime (Yugi, Jaden, Yusei, Yuma, Yuya, Playmaker…) with their anime deck.
    - The opponent uses their anime deck, unchanged. Difficulty rises along each series.
    - Each arc unlocks the next one. VRAINS is a new era with its own colours, backgrounds and companions.
  - **Challenges / Elite**: hundreds of opponents from Tag Force 1–6, Tag Force Special, Millennium Duels and ZEXAL World Duel
    Carnival, rebalanced to 40-card decks; Elite gates use upgraded decks.
  - **Legendary Goals**: pay gems for a duel against a character's strongest deck. Win with your own deck to earn that
    exclusive deck, cosmetics and more gems than you paid.
- **A dialogue scene before and after every duel** (Link Evolution scene engine), with separate endings for win, loss and surrender.
  - 29 main characters have their own voice (Joey talks like Joey, Jack is "the King", Yuma yells Kattobingu…).
  - A companion from each era gives tips about the opponent's key card.
  - Forms and costumes appear where the story calls for them: Supreme King, Society of Light whites, Marik Ishtar,
    Yubel-Jaden, ZEXAL, Berserk Yuya, Dorothy as Dark Magician Girl.
- **Opponent faces on the map nodes** in one shared style (bust, era colour, gold frame). Locked nodes are darkened.
  - 269 characters; 40 Tag Force NPCs that only had card art now have portraits.
- **The game's own Missions screen, filled in**: 277 goals in 12 groups — Duels, Streaks, Dueling Style, Mechanics, Eras,
  Stories and Goals, Collection, Anime Sagas, plus Daily, Weekly, Attendance and Rivals tabs (41 rivals). Daily/weekly reset.
- **193 duelist profile icons** as rewards: you get a character's icon the first time you beat them (136 with alternate art).
- **Shop**: 26 era boosters, 5 secret boosters and 199 one-time Duelist Decks, each with its own cover (era scenery, character,
  key card and series logo).
- New card sleeves, Solo portal covers (Duel Links cut-in art), news topics, wallpapers and a translated home menu.
- **Two languages**: English (`DataTF1_EN`) and Brazilian Portuguese (`DataTF1`), each with its own save.

## How it was made (sources)
- **Story and anime duels**: the 183 anime duels, both decks of each one and the dialogue portraits come from the Link Evolution
  data extracted by the **LE Remaster / LE Rebuild** campaign (stargust2, issue #377). Arcs, chapter titles, summaries and all
  scenes were written for this mod (Portuguese first, then translated to English).
- **Game-story and challenge decks**: decks from Tag Force 1–6, Tag Force Special, Millennium Duels and ZEXAL World Duel Carnival,
  converted to Master Duel card IDs, filtered to cards that exist in Master Duel and completed to 40 cards.
- **Portraits**: Link Evolution portraits; Tag Force portraits (Yugipedia `-TFGX` files) for GX characters that only had a namesake's
  portrait; Duel Links art for profile icons and the Solo covers (`-DULI-CutIn`); Tag Force screenshots for NPCs.
  - Faces were located with an anime face detector (lbpcascade_animeface) and upscaled with Real-ESRGAN when small.
- **Cards**: card data and art crops from ygoprodeck.
- Everything (gates, scenes, missions, shop, images) is produced by a Python generator; the source of the generator is not in the
  zip, but I'm happy to share it.

## Changes to YgoMaster (source included in `src/`, MIT)
Server:
- `Act_Duel.cs`: the first player is always random; calls the objectives update at `Duel.end`.
- `Act_Objectives.cs`, `GameServer.cs`, `Act_User.cs`: `Mission.get_list` / `receive` / `bulk_receive`, daily and weekly
  resets, rival/arc counters and the badge on the home screen. Only active when `Objectives.json` exists in the data folder.

Client:
- `SoloVisualNovel.cs` / `DuelClientUtils.cs`: picks the win, loss or surrender scene after a duel.
- `SoloVisualNovelChapterView.cs`: the opponent's face on the map nodes (darkened when locked).
- `MissionTabText.cs`: custom mission tab labels.
- `SoloPortalTweaks.cs`: Solo portal covers, hides the "Recommended" block.
- `ShopTweaks.cs`: hides empty shop tabs.
- `HomeViewTweaks.cs`, `UiTextTweaks.cs`: home menu texts and the Missions banner.

None of this changes behaviour unless the matching data file is present, so the modified exes still work with other data folders.

## Install — option 1: by hand
1. Have **Master Duel** installed through Steam and play it once until the tutorial is done (so the game data is downloaded).
2. Download **YgoMaster 1.81**: https://github.com/pixeltris/YgoMaster/releases/download/v1.81/YgoMaster-v1.81.zip
   and extract it so that the `YgoMaster` folder sits inside the game folder, e.g.
   `C:\Program Files (x86)\Steam\steamapps\common\Yu-Gi-Oh!  Master Duel\YgoMaster\` (note the two spaces before "Master").
   Run `YgoMasterClient.exe` once and close it.
3. Download the mod zip (link above).
4. Back up your `YgoMaster.exe` and `YgoMasterClient.exe` (e.g. rename them to `*.original`).
5. Extract the mod zip **into the `YgoMaster` folder** and accept replacing files. You get `DataTF1_EN`, `DataTF1`, the two exes,
   two launchers and `src/`.
6. Run `Play - Yu-Gi-Oh! Chronicles of the Eras (English).cmd` (or `Jogar - Yu-Gi-Oh! Crônicas das Eras.cmd` for Portuguese).
   The launcher closes any running Master Duel/YgoMaster, writes `DataDir.txt` and starts the client.

To go back to normal YgoMaster, restore the `*.original` exes (or keep the modified ones) and write `Data` into `DataDir.txt`.

## Install — option 2: PowerShell
Open **PowerShell** (if you get "access denied", open it as administrator) and run the lines below in order.
Put the mod download link in `$ModUrl` first. It finds the game folder through Steam, installs YgoMaster 1.81 (skips it if
`YgoMasterClient.exe` is already there), backs up the original exes, installs the mod and starts the English version.

```powershell
$ModUrl = "PUT-THE-MOD-ZIP-LINK-HERE"
$game = (Get-ItemProperty "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Steam App 1449850" -ErrorAction SilentlyContinue).InstallLocation
if (-not $game) { $game = "C:\Program Files (x86)\Steam\steamapps\common\Yu-Gi-Oh!  Master Duel" }
if (-not (Test-Path "$game\masterduel.exe")) { throw "Master Duel not found: set `$game to the game folder" }
$ym = Join-Path $game "YgoMaster"; $tmp = Join-Path $env:TEMP "ChroniclesSetup"; New-Item -ItemType Directory -Force $tmp, $ym | Out-Null
if (-not (Test-Path "$ym\YgoMasterClient.exe")) { Invoke-WebRequest "https://github.com/pixeltris/YgoMaster/releases/download/v1.81/YgoMaster-v1.81.zip" -OutFile "$tmp\YgoMaster.zip"; Expand-Archive "$tmp\YgoMaster.zip" "$tmp\ym" -Force; $src = (Get-ChildItem "$tmp\ym" -Recurse -Filter YgoMasterClient.exe | Select-Object -First 1).DirectoryName; Copy-Item "$src\*" $ym -Recurse -Force }
foreach ($e in "YgoMaster.exe", "YgoMasterClient.exe") { if (-not (Test-Path "$ym\$e.original")) { Copy-Item "$ym\$e" "$ym\$e.original" } }
Invoke-WebRequest $ModUrl -OutFile "$tmp\Chronicles.zip"; Expand-Archive "$tmp\Chronicles.zip" $ym -Force
Start-Process "$ym\Play - Yu-Gi-Oh! Chronicles of the Eras (English).cmd" -WorkingDirectory $ym
```

Antivirus tools sometimes flag `YgoMasterClient.exe` because it injects into the game; that is how YgoMaster works.

## Known limitations
- Texts that are hard-coded in the game (some buttons and headers, e.g. "Gate Details") follow the language set in Steam.
- SEVENS and Go Rush!! are not included: Rush Duels don't exist in Master Duel.
- The anime arcs with no duels in Link Evolution (KC Grand Prix, Memory World, Noah) aren't in yet.
- Characters added in the anime sagas don't have a profile-icon reward yet (no free icon IDs left).
- The anime saga scenes are written for the mod; the original Link Evolution scenes are not translated yet.

## Planned
- Saga of the Day / event button in the empty space of the Solo portal.
- Era timeline, achievements per arc.
- Duels with special rules (starting LP, starting hand, field spells).
- Animated portraits in scenes.
- KC Grand Prix, Memory World and Noah arcs (Millennium Duels / Tag Force decks); the movies.
- A themed (normal-card) version of SEVENS and Go Rush!!.
- Translating the original Link Evolution scenes.

Feedback and bug reports are welcome.

## Credits
- **pixeltris**, for YgoMaster.
- **LE Remaster / LE Rebuild (stargust2, issue #377)**: the anime duel decks and dialogue portraits come from the Link Evolution
  data they extracted.
- **Yugipedia**: Duel Links and Tag Force portraits and cut-in art.
- **ygoprodeck**: card data and art crops.
- **Real-ESRGAN** (ncnn) for upscaling, and **lbpcascade_animeface** (nagadomi) for face detection.
- Made with the help of an AI assistant (Claude) for code, scripts and translation.
- Yu-Gi-Oh! and all characters and card art belong to Konami / Kazuki Takahashi / Studio Dice. This is a non-commercial fan project.
