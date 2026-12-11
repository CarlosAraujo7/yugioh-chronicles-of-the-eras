# Yu-Gi-Oh! Crônicas das Eras

Olá! Antes de tudo, um enorme obrigado ao pixeltris e a toda a comunidade de mods do YgoMaster pelo trabalho. O YgoMaster tornou possível continuar aproveitando o Master Duel offline, e os mods do LE (#1, #377, #536) mostraram o quanto uma campanha solo de verdade pode ser divertida.

Cresci com os Tag Force e o Link Evolution, e o que mais me fazia falta no Master Duel era uma campanha longa de história: atravessar as eras, encontrar os personagens, duelar contra os decks deles em ordem, com diálogos entre os duelos e metas para cumprir. Então montei uma: **Yu-Gi-Oh! Crônicas das Eras**, uma campanha que vai do Duel Monsters ao VRAINS, em **português do Brasil** e **inglês**.

**Download:** https://github.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/releases/download/v1.0/YuGiOh_ChroniclesOfTheEras_v1.zip (1,1 GB)
**Repositório (prints, notas e código das alterações no YgoMaster):** https://github.com/CarlosAraujo7/yugioh-chronicles-of-the-eras

| | Versão usada |
|---|---|
| Yu-Gi-Oh! Master Duel (Steam) | 2.9.0 (Unity 6000.3.18f1) |
| YgoMaster | 1.81 (https://github.com/pixeltris/YgoMaster/releases/tag/v1.81) |
| Testado em | Windows 11 |

=========================================================================

## O que tem

### Modo Solo organizado por anime

![](https://raw.githubusercontent.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/main/prints/pt_1_solo.jpg)

O portal do Solo tem duas entradas: **Histórias** e **Desafios**, cada uma com capa nova feita com as artes "cut-in" do Duel Links dos protagonistas de cada era. O bloco "Próximos Capítulos" foi escondido para deixar a tela limpa (o espaço vazio à esquerda fica reservado para novidades), e o "Continuar de Onde Parou" fica à direita.

![](https://raw.githubusercontent.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/main/prints/pt_2_blocos.jpg)

Dentro de cada lista há **um bloco por série**: Duel Monsters, GX, 5D's, ZEXAL, ARC-V e VRAINS. Tocar no bloco abre os portões daquela série. Isso usa o agrupamento nativo do jogo (`parent_gate`, o mesmo que o Solo original usa em alguns grupos de portões), sem precisar de alteração no cliente.

![](https://raw.githubusercontent.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/main/prints/pt_3_portoes.jpg)

No total são **54 portões (11 blocos de série + 43 portões) e 679 capítulos**. Cada portão tem ilustração própria (cenário da era, personagem e logo da série).

### 19 sagas do anime, 183 duelos do anime

São **todos os duelos do anime que o Link Evolution traz**, na ordem da história e separados arco a arco:

- **Duel Monsters**: Reino dos Duelistas, Cidade de Batalha, Doma / Orichalcos, Duelo Cerimonial
- **GX**: Ano 1, Ano 2, Anos 3 e 4
- **5D's**: Fortune Cup, Signos Sombrios, WRGP, Arca Cradle
- **ZEXAL**: World Duel Carnival, Barianos
- **ARC-V**: Arc League Championship, Dimensão Sincro, Dimensões Xyz e Fusão, Zarc
- **VRAINS**: Cavaleiros de Hanói, Ignis, A Despedida

Você **assume o lugar de quem duelou no anime** (Yugi, Jaden, Yusei, Yuma, Yuya, Playmaker…) com **o deck do anime dele** (deck emprestado), e o oponente usa **o deck do anime, sem alterações**. A dificuldade sobe ao longo de cada série e cada arco libera o seguinte. Cada capítulo mostra o número do episódio e quem duela contra quem.

![](https://raw.githubusercontent.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/main/prints/en_5_chapter.jpg)

O VRAINS entrou como **era nova**, com cor, fundos, colegas e missões próprios. (Este print é da versão em inglês.)

### Histórias dos jogos (estilo Tag Force)

Além do anime, cada era tem uma história original mais curta: **Clássico (10 capítulos), GX Anos 1, 2 e 3 (baseados nos Tag Force 1 a 3), 5D's (10), ZEXAL (8) e ARC-V (8)**, cada uma com roteiro, rivais e evento final próprios (por exemplo, o fim do primeiro ano do GX tem um duelo especial contra a Dorothy vestida de Maga Negra).

### Desafios, Elite e Metas Lendárias

- **Desafios**: centenas de oponentes tirados do Tag Force 1 a 6, Tag Force Special, Millennium Duels e ZEXAL World Duel Carnival. Os decks foram convertidos para os ids do Master Duel, filtrados para as cartas que existem no jogo e completados para 40 cartas.
- **Elite**: os mesmos personagens com decks aprimorados e mais consistentes, pensados para o seu próprio deck.
- **Metas Lendárias**: você paga gemas por um duelo contra o deck mais forte de um personagem. Vencendo **com o seu próprio deck**, ganha esse deck exclusivo, cosméticos e mais gemas do que pagou.

### Rosto do oponente no mapa

![](https://raw.githubusercontent.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/main/prints/pt_4_mapa.jpg)

Cada nó do mapa de capítulos mostra o **rosto do oponente** no lugar do ícone padrão, todos no mesmo estilo: busto, fundo na cor da era e borda dourada. Capítulos bloqueados ficam escurecidos, então dá para ver de relance o que vem a seguir. São **269 personagens** no mapa. Cerca de 40 NPCs do Tag Force que só tinham arte de carta ganharam retrato de verdade (recortados de capturas do Tag Force e ampliados).

Os rostos foram localizados com um detector de rosto de anime (lbpcascade_animeface) e ampliados com Real-ESRGAN quando a imagem era pequena; os poucos que o detector não achou foram ajustados à mão.

### Uma cena de diálogo antes e depois de cada duelo

![](https://raw.githubusercontent.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/main/prints/pt_5_cena.jpg)

Usando o sistema de cenas do Link Evolution que o YgoMaster suporta, **todo duelo tem uma cena antes e outra depois**:

- O final depende do resultado: há cenas diferentes para **vitória**, **derrota** e **desistência** (uma pequena alteração no cliente escolhe a certa; não aparece no "tentar de novo").
- **29 personagens principais têm jeito próprio de falar** (o Joey fala como o Joey, o Jack é "o Rei", o Yuma grita "Kattobingu"…), com falas próprias para desafiar, vencer, perder e desistir.
- Um **colega de cada era** (em rodízio) dá uma dica sobre a carta-chave do oponente.
- O lugar descrito na narração combina com o fundo da cena.
- **Formas e figurinos** aparecem quando a história pede: Rei Supremo, Sociedade da Luz (uniformes brancos), Marik Ishtar, Yubel-Jaden, ZEXAL, Yuya furioso, Dorothy de Maga Negra.

### Missões: a tela de Missões do próprio jogo, preenchida

![](https://raw.githubusercontent.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/main/prints/pt_6_missoes.jpg)

O YgoMaster não implementa as Missões, então elas foram acrescentadas no servidor (`Mission.get_list`, `Mission.receive`, `Mission.bulk_receive`). São **277 metas em 12 grupos**: Duelos, Sequências, Estilo de Duelo, Mecânicas, Eras, Histórias e Metas, Coleção e Sagas do Anime, além das abas fixas **Diárias, Semanais, Presença e Rivais** (41 rivais: vença um personagem um certo número de vezes). Diárias e semanais reiniciam sozinhas, e a tela inicial mostra o aviso quando há algo para coletar.

### Ícones de perfil, loja e cosméticos

![](https://raw.githubusercontent.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/main/prints/pt_7_loja.jpg)

- **193 ícones de perfil de duelistas** como prêmio: você ganha o ícone de um personagem na primeira vitória contra ele (136 com arte alternativa do Duel Links).
- **Loja**: 26 boosters das eras, 5 boosters secretos e **199 Decks dos Duelistas** de compra única (os decks dos personagens), cada um com capa própria (cenário da era, personagem, carta-chave e logo da série).
- Capas de carta novas, notícias, papéis de parede, capas do Solo e menu inicial traduzido.
- Os oponentes ganham um parceiro 3D (mate) que combina com o deck deles.

### Dois idiomas, dois saves

O mod tem duas pastas de dados: `DataTF1` (português do Brasil) e `DataTF1_EN` (inglês), cada uma com o **seu save** e o seu atalho. Tudo o que o mod acrescenta está traduzido: nomes de capítulos e portões, cenas, missões, loja, notícias e os textos desenhados nas imagens.

=========================================================================

## Como foi feito

- **Duelos do anime**: os 183 duelos do anime, os dois decks de cada um e os retratos das cenas vêm dos dados do Link Evolution extraídos pela campanha **LE Remaster / LE Rebuild** (#377, stargust2). Os arcos, títulos, resumos e todas as cenas foram escritos para o mod (primeiro em português, depois traduzidos para o inglês).
- **Decks das histórias dos jogos e dos desafios**: decks do Tag Force 1 a 6, Tag Force Special, Millennium Duels e ZEXAL World Duel Carnival, convertidos para os ids do Master Duel.
- **Retratos**: retratos do Link Evolution; retratos do Tag Force (arquivos `-TFGX` da Yugipedia) para personagens do GX que só tinham o retrato de um homônimo; artes do Duel Links para os ícones de perfil e as capas do Solo (`-DULI-CutIn`); capturas do Tag Force para os NPCs.
- **Cartas**: dados e recortes de arte do ygoprodeck.
- Tudo (portões, cenas, missões, loja e imagens) é produzido por um gerador em Python. Ele ainda não está no zip, mas posso compartilhar.

### Alterações no YgoMaster (código completo em `src/`, licença MIT)

Servidor:
- `Act_Duel.cs`: o primeiro jogador é sempre sorteado; atualiza os objetivos no `Duel.end`.
- `Act_Objectives.cs`, `GameServer.cs`, `Act_User.cs`: Missões (`get_list` / `receive` / `bulk_receive`), reinício diário e semanal, contadores de rivais e de arcos e o aviso na tela inicial. Só funcionam quando existe `Objectives.json` na pasta de dados.

Cliente:
- `SoloVisualNovel.cs` / `DuelClientUtils.cs`: escolhe a cena de vitória, derrota ou desistência depois do duelo.
- `SoloVisualNovelChapterView.cs`: rosto do oponente nos nós do mapa (escurecido quando bloqueado).
- `MissionTabText.cs`: nomes próprios nas abas de Missões.
- `SoloPortalTweaks.cs`: capas do portal Solo; esconde o bloco "Próximos Capítulos".
- `ShopTweaks.cs`: esconde abas vazias da loja.
- `HomeViewTweaks.cs`, `UiTextTweaks.cs`: textos do menu inicial e o banner de Missões.

Nada disso muda o comportamento sem o arquivo de dados correspondente, então os exes modificados continuam funcionando com a pasta `Data` normal e com outros mods.

=========================================================================

## Ressalvas, limitações e soluções

- **Textos fixos do próprio jogo** (alguns botões e títulos, como "Detalhes do Portão") seguem o idioma escolhido na Steam, não o do mod.
- **Exes modificados**: o mod precisa dos seus próprios `YgoMaster.exe` e `YgoMasterClient.exe` (compilados do código da 1.81). Guarde uma cópia dos originais (a instalação por PowerShell faz isso sozinha). Quando o YgoMaster ou o Master Duel atualizarem, as mesmas alterações precisam ser aplicadas na versão nova (são pequenas e o código está incluído).
- **SEVENS e Go Rush!!** não estão incluídos: Duelos Rush não existem no Master Duel.
- **Arcos sem duelos no Link Evolution** (KC Grand Prix, Mundo da Memória, Noah) ainda não entraram.
- **Ícones de perfil**: não sobram ids de ícone livres, então os personagens novos das sagas do anime ainda não têm ícone como prêmio.
- **As cenas das sagas do anime foram escritas para o mod**; as cenas originais do Link Evolution ainda não foram traduzidas.
- Alguns antivírus acusam o `YgoMasterClient.exe` porque ele se injeta no jogo; é assim que o YgoMaster funciona.
- Não é compatível com outros mods de Solo na mesma pasta de dados. Como usa pastas próprias (`DataTF1`, `DataTF1_EN`), não mexe nas suas outras campanhas nem saves.

=========================================================================

## Instalação

### Opção 1: manual

1. Instale o **Master Duel** pela Steam e jogue uma vez até terminar o tutorial (para baixar os dados do jogo).
2. Baixe o **YgoMaster 1.81**: https://github.com/pixeltris/YgoMaster/releases/download/v1.81/YgoMaster-v1.81.zip
   Extraia de forma que a pasta `YgoMaster` fique dentro da pasta do jogo, por exemplo
   `C:\Program Files (x86)\Steam\steamapps\common\Yu-Gi-Oh!  Master Duel\YgoMaster\` (são dois espaços antes de "Master").
   Abra o `YgoMasterClient.exe` uma vez para ver se o YgoMaster funciona e feche.
   **Garanta que o YgoMaster funciona sozinho antes de instalar o mod.**
3. Baixe o mod: [YuGiOh_ChroniclesOfTheEras_v1.zip](https://github.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/releases/download/v1.0/YuGiOh_ChroniclesOfTheEras_v1.zip).
4. Guarde uma cópia do `YgoMaster.exe` e do `YgoMasterClient.exe` (por exemplo, renomeie para `YgoMaster.exe.original` e `YgoMasterClient.exe.original`).
5. Extraia o zip do mod **dentro da pasta `YgoMaster`** e aceite substituir os arquivos. Ficam lá `DataTF1`, `DataTF1_EN`, os dois exes, dois atalhos e `src/`.
6. Rode `Jogar - Yu-Gi-Oh! Crônicas das Eras.cmd` (ou `Play - Yu-Gi-Oh! Chronicles of the Eras (English).cmd` para inglês).
   O atalho fecha o Master Duel/YgoMaster que estiver aberto, escreve o `DataDir.txt` e abre o jogo.

### Opção 2: PowerShell

Abra o **PowerShell** (se der "acesso negado", abra como administrador) e cole as linhas abaixo. Elas acham a pasta do jogo pela Steam, instalam o YgoMaster 1.81 (pulam esse passo se o `YgoMasterClient.exe` já existir), guardam os exes originais como `*.original`, baixam e extraem o mod e abrem a versão em português.

```powershell
$ModUrl = "https://github.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/releases/download/v1.0/YuGiOh_ChroniclesOfTheEras_v1.zip"
$game = (Get-ItemProperty "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Steam App 1449850" -ErrorAction SilentlyContinue).InstallLocation
if (-not $game) { $game = "C:\Program Files (x86)\Steam\steamapps\common\Yu-Gi-Oh!  Master Duel" }
if (-not (Test-Path "$game\masterduel.exe")) { throw "Master Duel nao encontrado: ponha a pasta do jogo em `$game" }
$ym = Join-Path $game "YgoMaster"; $tmp = Join-Path $env:TEMP "ChroniclesSetup"; New-Item -ItemType Directory -Force $tmp, $ym | Out-Null
if (-not (Test-Path "$ym\YgoMasterClient.exe")) { Invoke-WebRequest "https://github.com/pixeltris/YgoMaster/releases/download/v1.81/YgoMaster-v1.81.zip" -OutFile "$tmp\YgoMaster.zip"; Expand-Archive "$tmp\YgoMaster.zip" "$tmp\ym" -Force; $src = (Get-ChildItem "$tmp\ym" -Recurse -Filter YgoMasterClient.exe | Select-Object -First 1).DirectoryName; Copy-Item "$src\*" $ym -Recurse -Force }
foreach ($e in "YgoMaster.exe", "YgoMasterClient.exe") { if (-not (Test-Path "$ym\$e.original")) { Copy-Item "$ym\$e" "$ym\$e.original" } }
Invoke-WebRequest $ModUrl -OutFile "$tmp\Chronicles.zip"; Expand-Archive "$tmp\Chronicles.zip" $ym -Force
Start-Process "$ym\Jogar - Yu-Gi-Oh! Crônicas das Eras.cmd" -WorkingDirectory $ym
```

## Atualizar

Extraia o zip novo por cima do antigo, do mesmo jeito. Os saves ficam em `DataTF1\Players` e `DataTF1_EN\Players` e não vêm no zip, então são mantidos; mesmo assim, **faça uma cópia das pastas `Players` por segurança**.

## Desinstalar / voltar ao YgoMaster normal

Apague `DataTF1`, `DataTF1_EN` e os dois atalhos, devolva o `YgoMaster.exe.original` e o `YgoMasterClient.exe.original` e escreva `Data` no `DataDir.txt`. (Os exes modificados também funcionam com a pasta `Data` normal, então devolvê-los é opcional.)

=========================================================================

## Planos para o futuro

- Botão de **"Saga do Dia"** / evento no espaço livre do portal Solo.
- **Linha do tempo das eras** e **conquistas por arco**.
- **Duelos com regras especiais**: LP inicial, mão inicial, campo.
- **Retratos animados** nas cenas.
- Os arcos que faltam: **KC Grand Prix, Mundo da Memória e Noah** (com decks do Millennium Duels / Tag Force) e os **filmes** (Pirâmide de Luz, Vínculos Além do Tempo, O Lado Negro das Dimensões).
- **Versão temática de SEVENS e Go Rush!!** com cartas normais.
- Tradução das **cenas originais do Link Evolution** para as sagas do anime.
- Mais formas (Jack e Akiza por fase, Zarc, os quatro Yu-boys).
- Corrigir qualquer erro que eu tenha deixado passar: fiquem à vontade para apontar!

=========================================================================

## Créditos

- **pixeltris**, pelo YgoMaster.
- **KawaiiTinaTenshi (LE Remaster) e stargust2 (LE Rebuild)**: os decks dos duelos do anime e os retratos das cenas vêm dos dados do Link Evolution que eles extraíram.
- **Yugipedia**: retratos do Duel Links e do Tag Force e artes "cut-in".
- **ygoprodeck**: dados das cartas e recortes de arte.
- **Real-ESRGAN** (ncnn) para ampliar imagens e **lbpcascade_animeface** (nagadomi) para achar rostos.
- Feito com a ajuda de um assistente de IA (Claude) no código, nos scripts e na tradução.
- Yu-Gi-Oh! e todos os personagens e artes de cartas pertencem à Konami / Kazuki Takahashi / Studio Dice. Projeto de fã, sem fins lucrativos.

Sugestões e relatos de erro são muito bem-vindos. Divirtam-se!
