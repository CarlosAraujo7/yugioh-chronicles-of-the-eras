# Mod: Yu-Gi-Oh! Crônicas das Eras — campanha do Duel Monsters ao VRAINS (português do Brasil + inglês)

Mod de dados para o **YgoMaster** que troca o modo Solo por uma campanha por todas as eras do anime: Clássico (Duel Monsters),
GX, 5D's, ZEXAL, ARC-V e VRAINS. Vem com pequenas alterações no cliente e no servidor do YgoMaster; o código-fonte completo
dessas alterações está incluído.

**Download:** *(link)*

## Versões usadas
| | Versão |
|---|---|
| Yu-Gi-Oh! Master Duel (Steam) | 2.9.0 (Unity 6000.3.18f1) |
| YgoMaster | 1.81 (https://github.com/pixeltris/YgoMaster/releases/tag/v1.81) |
| Sistema testado | Windows 11 |

Os `YgoMaster.exe` / `YgoMasterClient.exe` modificados foram compilados a partir do código da 1.81. Se o Master Duel ou o
YgoMaster atualizarem, use a versão correspondente do YgoMaster e recompile a partir de `src/` (as alterações são pequenas e
estão listadas abaixo).

## Prints
<!-- arraste as imagens de release/prints para a caixa da issue aqui, nesta ordem -->
| Portal do Solo | Um bloco por anime |
|---|---|
| `pt_1_solo.jpg` | `pt_2_blocos.jpg` |
| **Portões de uma série** | **Mapa com os rostos dos oponentes** |
| `pt_3_portoes.jpg` | `pt_4_mapa.jpg` |
| **Cena de diálogo** | **Missões** |
| `pt_5_cena.jpg` | `pt_6_missoes.jpg` |
| **Loja** | **Versão em inglês (capítulo)** |
| `pt_7_loja.jpg` | `en_5_chapter.jpg` |

## O que tem
- **Solo com um bloco por anime.** As listas "Histórias" e "Desafios" mostram um bloco por série (Duel Monsters, GX, 5D's,
  ZEXAL, ARC-V, VRAINS). Tocar no bloco abre os portões daquela série. Usa o agrupamento nativo do jogo (`parent_gate`).
- **54 portões (11 blocos de série + 43 portões) e 679 capítulos**:
  - **Histórias dos jogos**: Clássico (10 capítulos), GX Anos 1 a 3 (Tag Force 1 a 3), 5D's (10), ZEXAL (8) e ARC-V (8), cada uma
    com roteiro próprio.
  - **19 sagas do anime, 183 duelos**: todos os duelos do anime que o Link Evolution traz, em ordem e arco a arco — do Reino dos
    Duelistas até "A Despedida", do VRAINS (Reino dos Duelistas, Cidade de Batalha, Doma, GX Anos 1 a 4, Fortune Cup, Signos
    Sombrios, WRGP, Arca Cradle, World Duel Carnival, Barianos, Arc League, dimensões Sincro / Xyz / Fusão, Zarc, Cavaleiros de
    Hanói, Ignis, A Despedida).
    - Você assume o lugar de quem duelou no anime (Yugi, Jaden, Yusei, Yuma, Yuya, Playmaker…) com o deck do anime dele.
    - O oponente usa o deck do anime, sem alterações. A dificuldade sobe ao longo de cada série.
    - Cada arco libera o seguinte. O VRAINS é uma era nova, com cores, fundos e colegas próprios.
  - **Desafios / Elite**: centenas de oponentes do Tag Force 1 a 6, Tag Force Special, Millennium Duels e ZEXAL World Duel
    Carnival, com decks rebalanceados para 40 cartas; os portões Elite usam decks aprimorados.
  - **Metas Lendárias**: pague gemas por um duelo contra o deck mais forte de um personagem. Vencendo com o seu próprio deck,
    você ganha esse deck exclusivo, cosméticos e mais gemas do que pagou.
- **Uma cena de diálogo antes e depois de cada duelo** (o sistema de cenas do Link Evolution), com finais diferentes para vitória,
  derrota e desistência.
  - 29 personagens principais têm voz própria (o Joey fala como o Joey, o Jack é "o Rei", o Yuma grita Kattobingu…).
  - Um colega de cada era dá dicas sobre a carta-chave do oponente.
  - Formas e figurinos aparecem quando a história pede: Rei Supremo, Sociedade da Luz, Marik Ishtar, Yubel-Jaden, ZEXAL,
    Yuya furioso, Dorothy de Maga Negra.
- **Rosto do oponente nos nós do mapa**, todos no mesmo padrão (busto, cor da era, borda dourada). Os nós bloqueados ficam escurecidos.
  - 269 personagens; 40 NPCs do Tag Force que só tinham arte de carta ganharam retrato.
- **A tela de Missões do próprio jogo, preenchida**: 277 metas em 12 grupos — Duelos, Sequências, Estilo de Duelo, Mecânicas,
  Eras, Histórias e Metas, Coleção, Sagas do Anime, além das abas Diárias, Semanais, Presença e Rivais (41 rivais). Diárias e
  semanais reiniciam sozinhas.
- **193 ícones de perfil de duelistas** como prêmio: você ganha o ícone de um personagem na primeira vitória contra ele (136 com arte alternativa).
- **Loja**: 26 boosters das eras, 5 boosters secretos e 199 Decks dos Duelistas (compra única), cada um com capa própria
  (cenário da era, personagem, carta-chave e logo da série).
- Capas de carta novas, capas do portal Solo (artes "cut-in" do Duel Links), notícias, papéis de parede e menu traduzido.
- **Dois idiomas**: português do Brasil (`DataTF1`) e inglês (`DataTF1_EN`), cada um com o seu save.

## Como foi feito (fontes)
- **História e duelos do anime**: os 183 duelos do anime, os dois decks de cada um e os retratos das cenas vêm dos dados do Link
  Evolution extraídos pela campanha **LE Remaster / LE Rebuild** (stargust2, issue #377). Os arcos, títulos, resumos e todas as
  cenas foram escritos para o mod (primeiro em português, depois traduzidos para o inglês).
- **Decks das histórias dos jogos e dos desafios**: decks do Tag Force 1 a 6, Tag Force Special, Millennium Duels e ZEXAL World Duel
  Carnival, convertidos para os ids de carta do Master Duel, filtrados para as cartas que existem no Master Duel e completados para 40.
- **Retratos**: retratos do Link Evolution; retratos do Tag Force (arquivos `-TFGX` da Yugipedia) para personagens do GX que só
  tinham o retrato de um homônimo; artes do Duel Links para os ícones de perfil e as capas do Solo (`-DULI-CutIn`); capturas do
  Tag Force para os NPCs.
  - Os rostos foram localizados com um detector de rosto de anime (lbpcascade_animeface) e ampliados com Real-ESRGAN quando pequenos.
- **Cartas**: dados e recortes de arte do ygoprodeck.
- Tudo (portões, cenas, missões, loja, imagens) é produzido por um gerador em Python; o código do gerador não está no zip, mas
  posso compartilhar.

## Alterações no YgoMaster (código em `src/`, licença MIT)
Servidor:
- `Act_Duel.cs`: o primeiro jogador é sempre sorteado; atualiza os objetivos no `Duel.end`.
- `Act_Objectives.cs`, `GameServer.cs`, `Act_User.cs`: `Mission.get_list` / `receive` / `bulk_receive`, reinício diário e
  semanal, contadores de rivais e de arcos e o aviso na tela inicial. Só funcionam quando existe `Objectives.json` na pasta de dados.

Cliente:
- `SoloVisualNovel.cs` / `DuelClientUtils.cs`: escolhe a cena de vitória, derrota ou desistência depois do duelo.
- `SoloVisualNovelChapterView.cs`: rosto do oponente nos nós do mapa (escurecido quando bloqueado).
- `MissionTabText.cs`: nomes próprios nas abas de Missões.
- `SoloPortalTweaks.cs`: capas do portal Solo e esconde o bloco "Próximos Capítulos".
- `ShopTweaks.cs`: esconde abas vazias da loja.
- `HomeViewTweaks.cs`, `UiTextTweaks.cs`: textos do menu inicial e o banner de Missões.

Nada disso muda o comportamento sem o arquivo de dados correspondente, então os exes modificados continuam funcionando com outras
pastas de dados.

## Instalar — opção 1: manual
1. Tenha o **Master Duel** instalado pela Steam e jogue uma vez até terminar o tutorial (para baixar os dados do jogo).
2. Baixe o **YgoMaster 1.81**: https://github.com/pixeltris/YgoMaster/releases/download/v1.81/YgoMaster-v1.81.zip
   e extraia de forma que a pasta `YgoMaster` fique dentro da pasta do jogo, por exemplo
   `C:\Program Files (x86)\Steam\steamapps\common\Yu-Gi-Oh!  Master Duel\YgoMaster\` (são dois espaços antes de "Master").
   Abra o `YgoMasterClient.exe` uma vez e feche.
3. Baixe o zip do mod (link acima).
4. Guarde uma cópia do `YgoMaster.exe` e do `YgoMasterClient.exe` (por exemplo, renomeie para `*.original`).
5. Extraia o zip do mod **dentro da pasta `YgoMaster`** e aceite substituir os arquivos. Ficam lá `DataTF1`, `DataTF1_EN`, os
   dois exes, dois atalhos e `src/`.
6. Rode `Jogar - Yu-Gi-Oh! Crônicas das Eras.cmd` (ou `Play - Yu-Gi-Oh! Chronicles of the Eras (English).cmd` para inglês).
   O atalho fecha o Master Duel/YgoMaster que estiver aberto, escreve o `DataDir.txt` e abre o cliente.

Para voltar ao YgoMaster normal, devolva os exes `*.original` (ou mantenha os modificados) e escreva `Data` no `DataDir.txt`.

## Instalar — opção 2: PowerShell
Abra o **PowerShell** (se der "acesso negado", abra como administrador) e rode as linhas abaixo em sequência.
Antes, coloque o link do zip do mod em `$ModUrl`. Os comandos acham a pasta do jogo pela Steam, instalam o YgoMaster 1.81
(pulam esse passo se o `YgoMasterClient.exe` já existir), guardam os exes originais, instalam o mod e abrem a versão em português.

```powershell
$ModUrl = "COLOQUE-AQUI-O-LINK-DO-ZIP-DO-MOD"
$game = (Get-ItemProperty "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Steam App 1449850" -ErrorAction SilentlyContinue).InstallLocation
if (-not $game) { $game = "C:\Program Files (x86)\Steam\steamapps\common\Yu-Gi-Oh!  Master Duel" }
if (-not (Test-Path "$game\masterduel.exe")) { throw "Master Duel nao encontrado: ponha a pasta do jogo em `$game" }
$ym = Join-Path $game "YgoMaster"; $tmp = Join-Path $env:TEMP "ChroniclesSetup"; New-Item -ItemType Directory -Force $tmp, $ym | Out-Null
if (-not (Test-Path "$ym\YgoMasterClient.exe")) { Invoke-WebRequest "https://github.com/pixeltris/YgoMaster/releases/download/v1.81/YgoMaster-v1.81.zip" -OutFile "$tmp\YgoMaster.zip"; Expand-Archive "$tmp\YgoMaster.zip" "$tmp\ym" -Force; $src = (Get-ChildItem "$tmp\ym" -Recurse -Filter YgoMasterClient.exe | Select-Object -First 1).DirectoryName; Copy-Item "$src\*" $ym -Recurse -Force }
foreach ($e in "YgoMaster.exe", "YgoMasterClient.exe") { if (-not (Test-Path "$ym\$e.original")) { Copy-Item "$ym\$e" "$ym\$e.original" } }
Invoke-WebRequest $ModUrl -OutFile "$tmp\Chronicles.zip"; Expand-Archive "$tmp\Chronicles.zip" $ym -Force
Start-Process "$ym\Jogar - Yu-Gi-Oh! Crônicas das Eras.cmd" -WorkingDirectory $ym
```

Alguns antivírus acusam o `YgoMasterClient.exe` porque ele se injeta no jogo; é assim que o YgoMaster funciona.

## Limitações conhecidas
- Textos fixos do próprio jogo (alguns botões e títulos, como "Detalhes do Portão") seguem o idioma escolhido na Steam.
- SEVENS e Go Rush!! não estão incluídos: Duelos Rush não existem no Master Duel.
- Os arcos do anime sem duelos no Link Evolution (KC Grand Prix, Mundo da Memória, Noah) ainda não entraram.
- Personagens novos das sagas do anime ainda não têm ícone de perfil como prêmio (não sobram ids de ícone livres).
- As cenas das sagas do anime foram escritas para o mod; as cenas originais do Link Evolution ainda não foram traduzidas.

## Próximos passos
- "Saga do Dia" / botão de evento no espaço livre do portal Solo.
- Linha do tempo das eras e conquistas por arco.
- Duelos com regras especiais (LP inicial, mão inicial, campo).
- Retratos animados nas cenas.
- Arcos KC Grand Prix, Mundo da Memória e Noah (decks do Millennium Duels / Tag Force) e os filmes.
- Versão temática (com cartas normais) de SEVENS e Go Rush!!.
- Tradução das cenas originais do Link Evolution.

Sugestões e relatos de erro são bem-vindos.

## Créditos
- **pixeltris**, pelo YgoMaster.
- **LE Remaster / LE Rebuild (stargust2, issue #377)**: os decks dos duelos do anime e os retratos das cenas vêm dos dados do
  Link Evolution que eles extraíram.
- **Yugipedia**: retratos do Duel Links e do Tag Force e artes "cut-in".
- **ygoprodeck**: dados das cartas e recortes de arte.
- **Real-ESRGAN** (ncnn) para ampliar imagens e **lbpcascade_animeface** (nagadomi) para achar rostos.
- Feito com a ajuda de um assistente de IA (Claude) no código, nos scripts e na tradução.
- Yu-Gi-Oh! e todos os personagens e artes de cartas pertencem à Konami / Kazuki Takahashi / Studio Dice. Projeto de fã, sem fins lucrativos.
