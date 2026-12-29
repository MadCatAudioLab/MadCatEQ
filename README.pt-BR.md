# MadCatEQ

🌐 [English](README.md) | **Português**

**MadCatEQ = Ears and Quirks.** Equalizador paramétrico (PEQ) para DACs USB, que roda direto no navegador via **WebHID**. É um único arquivo HTML: não precisa instalar nada nem de servidor.

**Usar agora:** https://madcataudiolab.github.io/MadCatEQ/

## Recursos

- Reconhece a DAC pelo VID/PID e usa os comandos próprios de cada uma.
- Edição das bandas em tempo real no gráfico. Filtros PK, LS/HS e LP/HP nas DACs que os suportam.
- Gravação permanente na DAC. Nas DACs com 4 slots, leitura e gravação por slot, e troca de slot pelo [widget do app Android](#widget-de-slots).
- Carregamento da FR do seu fone (.txt/.csv) e **Auto EQ** no próprio navegador, com o motor do squiglink.
- Presets por marca e presets gerados por Auto EQ a partir de curvas-alvo.
- **EasyEQ** (ideia do squig.link do AnkraMutt): escolha uma região (subgrave, grave, médios, vozes) e um estilo, e o Auto EQ corrige só aquela região, com targets para medições 711 ou 5128.
- Importação e exportação de PEQ em .txt (formato squiglink/Equalizer APO).
- HTML do fone (engrenagem): **Baixar HTML do fone** guarda a FR, a imagem, os presets calculados e os Customs num arquivo; **Carregar HTML do fone** traz tudo de volta (em outro computador ou depois do Resetar). O **Resetar** pergunta antes se você quer baixá-lo.

## DACs suportadas

### Com firmware MadCat

| DAC | Chip / protocolo | VID:PID |
|---|---|---|
| KZ AM02 MadCat ¹ | KT02F20B | 31B2:0313 |
| QKZ TC Max MadCat ¹ | KT02F20B | 31B2:0313 |
| JCALLY JM12 MadCat ¹ | KT02H20B | 31B2:0111 |
| KZ M2 MadCat ¹ ⁹ | KT02F20B | 31B2:0331 |
| TRN MT5 MadCat ¹ ¹² | KT02F20B | 31B2:0111 |
| 12 a.m. MadCat | CB1200au (Walkplay) | 3302:C226 |

¹ Firmware modificado. A KZ M2 MadCat, a KZ AM02 MadCat e a JCALLY JM12 MadCat podem ser instaladas pelo próprio app com o **Go Mad** (abaixo); as outras não são distribuídas aqui.

### Com firmware de fábrica

| DAC | Chip / protocolo | VID:PID |
|---|---|---|
| FiiO JadeAudio JA11 | KT02H20B | 2972:0102 |
| JCALLY PJ3 ² | KT0231H | 31B2:1132 |
| QKZ TC Max | KT02F20B | 31B2:0111 |
| TRN MT5 (Tipo C) ¹¹ | KT02F20B | 31B2:0111 |
| JCALLY JM12 ³ | KT02H20B | 31B2:0111 |
| KZ AM02 ("Acoustics C04", V01.03) ⁴ | KT02F20B | 31B2:0313 |
| KZ AM02 ("KZ Acoustics C04", V01.0) ¹⁰ | KT02F20B | 31B2:0313 |
| Hi-MAX | CB1200au (Walkplay) | 3302:12CA |
| Tanchjim Bunny Gaming | CB1200au (Walkplay) | 3302:C226 |
| Tanchjim Bunny DSP ¹³ | KT Micro | 31B2:1112 |
| EPZ G20 Pro | CB1200au (Walkplay) | 3302:C217 |
| NiceHCK Tears | CB1200au (Walkplay) | 3302:129E |
| TRN Black Pearl ⁶ | Walkplay | 3302:43E8 |
| Moondrop Position | Walkplay | 35D8:0123 |
| JCALLY JM98 Max ⁵ | Walkplay (3 slots) | 0666:0881 |
| HE Long Zhong Dui ⁷ | KT02F20B | 31B2:0111 |
| KZ Acoustics M2 ⁸ | KT02F20B | 31B2:0331 |

² Preamp de −12 a 0 dB (ganho digital da própria DAC), gravado pelo Salvar junto com as bandas; filtros até ±10 dB.

³ Edita e grava as bandas e o ganho. Ganho de −18 a 0 dB, em passos de 1,5, pelo volume analógico da DAC (DAC_L&R do KT Tool), depois do EQ: não evita a distorção de bandas com muito reforço.

⁴ **Ainda não testada com o firmware de fábrica.** Comportamento esperado: o app trata a DAC como um slot só, o vermelho. Ao conectar, se ela estiver em outro slot, o app a leva ao vermelho com os valores que ele já tem (o mesmo acontece se o botão trocar de slot com o app aberto). Edição em tempo real, ganho de −12 a 0 dB, filtros PK/LS/HS/LP/HP e Salvar gravam sempre no vermelho; os outros 3 slots ficam como estão. Sem troca de slot pelo app, sem escolha do slot de início e sem restaurar fábrica (essas funções exigem o firmware MadCat).

⁵ **Testada com o app (10/12/2026).** A DAC tem 3 slots no botão de EQ (amarelo, ciano e rosa). O app acompanha o botão: lê, edita e salva o slot em uso (10 bandas PK). Clicar numa bolinha edita outro slot e o som passa a ser o dele, mas o LED continua onde o botão está; o próximo toque no botão volta ao slot dele. Como o Salvar grava todos os slots de uma vez, os outros dois voltam antes ao que está gravado (o círculo colorido do Salvar grava os 3 como estão). Se algum slot estiver vazio, o app pergunta e o preenche com Flat. Preamp de −16 a +6 dB por slot (gravado junto com as bandas; o ganho global da DAC fica fixo em −5 dB por segurança). Sem filtros LS/HS/LP/HP por enquanto. O app não troca o slot do botão nem escolhe o slot de início.

⁶ Preamp de −16 a +6 dB gravado junto com as bandas (byte [34] do registro, como na JCALLY JM98 Max); o ganho global da DAC fica fixo em −5 dB por segurança.

⁷ **Ainda não testada com o app.** Um slot só, 5 bandas (PK/LS/HS/LP/HP), edição em tempo real e Salvar. Ganho de −12 a 0 dB (ganho digital da própria DAC, aplicado antes do EQ), gravado pelo Salvar junto com as bandas.

⁸ **Testada com o app (15/12/2026).** Funciona como a KZ AM02 de fábrica (nota ⁴): um slot só, o azul. O Restaurar fábrica (engrenagem) volta o slot azul ao preset de fábrica do firmware. Ao conectar, o app leva a DAC a ele, edita em tempo real (PK/LS/HS/LP/HP) e o Salvar grava esse slot; a DAC passa a ligar nele. Ganho de −12 a 0 dB (preamp digital da própria DAC, aplicado antes do EQ) vale na hora. **O ganho não é gravado:** o firmware de fábrica o devolve ao valor de fábrica do slot (−6 dB no azul) ao ligar e a cada troca de slot.

⁹ **Testada com o app (16/12/2026).** 4 slots (lilás, verde, vermelho e azul, na ordem do botão da DAC), como a KZ AM02 MadCat: lê, edita e grava o slot ativo, troca de slot pelo app e pelo widget do Android, slot de início, restaurar fábrica dos 4 slots. Ganho de −12 a 0 dB por slot, gravado pelo Salvar, em tempo real. Usa o mesmo VID:PID da KZ M2 de fábrica: o app as diferencia pelo patch MadCat.

¹⁰ **Testada com o app (17/12/2026).** Mesma DAC com outro firmware de fábrica; o app a reconhece pelo nome USB. Edita em tempo real o slot em uso (5 bandas, PK/LS/HS/LP/HP). Ganho de −12 a 0 dB, em tempo real. **Este firmware não guarda o EQ:** ao religar, ou ao apertar o botão da DAC, voltam os valores de fábrica; para guardar o EQ no app, salve como Custom pelo disquete do gráfico. De fábrica, ela só aparece no computador com um fone conectado.

¹¹ **Ainda não testada com o app.** No USB ela se identifica exatamente como a QKZ TC Max de fábrica ("CDS.KT USB Audio", mesma versão de firmware), então o app usa o mesmo driver para as duas. Um slot só, 5 bandas (PK/LS/HS/LP/HP) e Salvar. Ganho de −18 a 0 dB, em passos de 1,5, em tempo real e gravado pelo Salvar. É o volume analógico da DAC, depois do EQ: não evita a distorção de bandas com muito reforço.

¹² Feita sobre o firmware de fábrica da própria MT5. **Ainda não testada na DAC.** 4 slots (presets de fábrica da KZ M2) trocados pelo app, pelo widget do Android e pelo Seletor de Slots (a DAC não tem botão de EQ), preamp de −12 a 0 dB por slot antes do EQ, EQ de voz no microfone e saída a −12 dB.

¹³ **Ainda não testada com o app.** Um slot só, 5 bandas (PK/LS/HS/LP/HP), edição em tempo real, Salvar e Restaurar fábrica. Ganho de −18 a −3 dB em passos de 1,5, a mesma faixa do app oficial, gravado pelo Salvar junto com as bandas. O microfone não é alterado.

## Go Mad: upgrade para o firmware MadCat (Windows/macOS/Linux, Chrome ou Edge)

A engrenagem mostra o item **Go Mad** (pata de gato) quando uma DAC suportada com o **firmware de fábrica** está conectada: KZ M2 (→ KZ M2 MadCat), KZ AM02 V01.0 (→ KZ AM02 MadCat) ou JCALLY JM12 (→ JCALLY JM12 MadCat v13). Os firmwares MadCat vêm dentro do app.

- Antes de gravar qualquer coisa, o app lê o firmware de fábrica da própria DAC (uns 6 minutos, com a página visível) e baixa o arquivo (`<nome da DAC>_stock.bin`), para voltar com o gravador oficial da KT. Só libera a gravação se ele for um firmware de fábrica conhecido daquele modelo.
- Sem cross-flash: cada DAC só recebe o MadCat dela, e o chip informado pelo gravador da DAC tem de bater.
- Depois, só uma barra de progresso. O navegador pede uma vez para escolher a porta serial da DAC. Não desconecte a DAC nem feche a página até aparecer que terminou.
- Gravação testada na KZ M2 e na JCALLY JM12 (16/12/2026) e na KZ AM02 V01.0 (17/12/2026), esta já com a leitura do firmware pela própria DAC. Não disponível no app Android.

## MadCatEQ Seletor de Slots (Windows)

Programa para Windows que troca o slot ativo das DACs de 4 slots com firmware MadCat por atalhos de teclado, sem abrir o navegador. Baixe em [`seletor-de-slots`](seletor-de-slots/).

- Um atalho global por slot (lilás, azul, verde e vermelho), que funciona com qualquer janela em primeiro plano. Os padrões são Ctrl+Alt+9, 0, − e =, e podem ser trocados na engrenagem.
- A janela mostra os 4 slots, só com a cor e o atalho de cada um. Clicar num slot também o ativa.
- Acompanha o botão físico da DAC: a janela e o ícone da bandeja mostram sempre o slot ativo, na cor dele.
- Fica na bandeja do sistema. Ao fechar a janela, os atalhos continuam ativos. Com `--tray`, já abre minimizado na bandeja.
- Ao sair, pode gravar o slot ativo como slot de início da DAC (pergunta, sempre ou nunca). Os outros slots voltam ao que está gravado antes dessa gravação.
- Tema claro, escuro ou automático (segue o Windows).

Para editar o EQ, use o MadCatEQ no navegador. O atalho "Editar no app" do programa abre um editor embutido que reconhece só a KZ AM02 e a QKZ TC Max MadCat.

**Funciona com:** KZ AM02 MadCat, QKZ TC Max MadCat, KZ M2 MadCat, TRN MT5 MadCat e JCALLY JM12 MadCat v13 (31B2:0111; a v12 e anteriores, em 31B2:2003, deixaram de ser reconhecidas). O programa confere o firmware MadCat antes de enviar qualquer comando e ignora as DACs de fábrica.

**Requisitos:** Windows 10 ou 11. Usa o .NET Framework 4, que já vem no Windows: não precisa instalar nada. As configurações ficam em `%AppData%\MadCatEQ Seletor de Slots`. Para remover, basta apagar o exe e essa pasta. O código-fonte está em [`seletor-de-slots/codigo`](seletor-de-slots/codigo/).

## App para Android

> **Testado e funcionando** com DAC de verdade num celular (Samsung Galaxy S24).

O Chrome do Android ainda não tem WebHID. O app MadCatEQ para Android é o mesmo `index.html` do site, dentro do próprio app, com a comunicação USB feita pelo Android. Não precisa de root e não mexe na DAC além do que o MadCatEQ já faz no computador.

**Requisitos:** Android 8.0 ou mais novo, com USB-C que funcione como host (OTG), o que vale para a grande maioria dos celulares atuais.

### Instalar

1. No celular, abra o link do APK: [MadCatEQ.apk](https://github.com/MadCatAudioLab/MadCatEQ/releases/latest/download/MadCatEQ.apk) (sempre a última versão). Em [Releases](https://github.com/MadCatAudioLab/MadCatEQ/releases) fica só a versão mais recente.
2. Quando o download terminar, toque no arquivo. O Android avisa que o navegador (ou o gerenciador de arquivos) não tem permissão para instalar apps: toque em **Configurações**, ative **Permitir desta fonte** e volte.
3. Toque em **Instalar**. Se o Play Protect perguntar, escolha **Instalar mesmo assim**: o app não vem da Play Store, por isso o aviso.
4. O MadCatEQ aparece na lista de apps com o ícone do gato.

### Usar

1. Ligue a DAC no USB-C do celular e abra o MadCatEQ.
2. Toque em **Conectar** (só na primeira vez: depois, ao abrir, o app conecta sozinho na DAC ligada; se o Android ainda não deu a permissão USB, ele já mostra o pedido, é só tocar em OK). O Android pergunta se o app pode acessar o dispositivo USB: toque em **OK**. Com mais de uma DAC ligada, o app mostra uma lista para escolher.
3. Daí em diante é igual ao computador: presets, edição no gráfico ou na tabela e **Salvar** para gravar na DAC.

- Quando a DAC reinicia depois de Salvar (ou é desligada e religada), o Android pede a permissão USB de novo: é só tocar em OK, e o app reconecta. Nas DACs de 4 slots, marcar **Sempre** no aviso do Android ao ligar a DAC deixa a permissão automática (veja [Widget de slots](#widget-de-slots)).
- Nas DACs que reiniciam ao gravar, o player (Spotify etc.) pausa quando a DAC some por um instante. Se havia música tocando ao Salvar, o app manda **play** quando a DAC volta, e a música continua sozinha. Na engrenagem, **Retomar a música após Salvar** liga ou desliga isso (ligado por padrão).
- O som continua tocando normalmente. Enquanto o app estiver conectado, botões físicos de controle da DAC, se houver, podem não responder.
- No gráfico, arraste um ponto para mudar frequência e ganho; a **pinça com dois dedos** muda o Q da banda selecionada. Toque longo num botão mostra a ajuda dele.
- **Carregar FR**, **Importar** e as imagens abrem o seletor de arquivos do Android. **Exportar** e os downloads da engrenagem perguntam onde salvar.
- Customs, FR e presets calculados ficam guardados no próprio app (o HTML do fone continua disponível na engrenagem, como cópia).
- Na engrenagem, **Abrir HTML no app…** carrega outro `MadCatEQ.html` do celular (por exemplo, o HTML gerado para um fone no computador). **Usar o HTML do app** volta à versão embutida.
- O app usa a internet só para verificar e baixar atualizações dele mesmo (releases deste repositório no GitHub). A DAC continua sendo controlada só pelo USB.

### Widget de slots

Widget para a tela inicial que troca o slot da DAC sem abrir o app. Tem o formato de pílula da barra do Google, com as pontas totalmente redondas, e vem em três opções:

- **MadCatEQ Slots** (horizontal, 4×1): o gatinho do MadCatEQ à esquerda e, ao lado, quatro bolinhas com as cores dos slots (lilás, azul, verde e vermelho).
- **MadCatEQ Slots (vertical)** (1×4): o gatinho no topo e as quatro bolinhas embaixo dele.
- **MadCatEQ Slots (gatinho)** (1×1): só o gatinho; o toque abre a bandeja dos slots. Veja abaixo.

As bolinhas funcionam do mesmo jeito nas três, e elas podem ficar na tela ao mesmo tempo.

**Gatinho (1×1):**

- Ocupa uma célula só, como o ícone de um app, e não empurra nada ao ser movido.
- **Toque no gatinho:** a bandeja dos slots abre por cima da tela, saindo do lado do gatinho. Os ícones embaixo dela não se mexem.
- **Sem DAC de 4 slots com firmware MadCat** (nenhuma ligada, firmware de fábrica ou uma DAC sem slots), a bandeja não abre: o toque no gatinho abre o app.
- **Direção:** a bandeja abre para longe da borda. Com o gatinho na coluna da direita, abre para a esquerda; na da esquerda, para a direita; no terço de baixo da tela, para cima; no terço de cima, para baixo.
- **Nos cantos** (quando duas direções servem), aparecem duas setinhas ao lado do gatinho para você escolher. A escolha fica guardada: das próximas vezes a bandeja já abre direto. Para escolher de novo, segure o gatinho com a bandeja aberta.
- **Na bandeja:** toque numa bolinha para trocar o slot (o lilás fica junto do gatinho; o anel marca o slot ativo). Toque no gatinho para abrir o app. A seta, ou um toque fora da bandeja, fecha. Ela também fecha sozinha depois de 4 segundos sem toques.
- Segurar o gatinho do widget (fora da bandeja) é da tela inicial: serve para mover ou remover o widget.

**Para adicionar:** toque e segure num espaço vazio da tela inicial, escolha **Widgets**, procure o **MadCatEQ** e arraste o **MadCatEQ Slots** (horizontal), o **MadCatEQ Slots (vertical)** ou o **MadCatEQ Slots (gatinho)** para a tela.

**Permissão USB automática:** ao ligar uma dessas DACs, o Android pergunta se deve abrir o MadCatEQ quando ela for conectada. Marque **Sempre** e toque em **OK**: a permissão USB passa a ser dada sozinha, e o widget funciona direto ao ligar a DAC (nada se abre na tela). Sem isso, o primeiro toque numa bolinha pede a permissão, e depois de tocar em OK o slot é trocado.

### Verificação de atualizações

- **Por padrão, o app verifica a cada 7 dias**: ao abrir, se já passou uma semana desde a última verificação, ele consulta o GitHub uma única vez. Não roda em segundo plano. Se o app ficar mais tempo sem ser aberto, a verificação acontece na próxima vez que você abri-lo.
- Se houver versão nova, aparece o aviso **Nova versão disponível**. **Atualizar** baixa o APK e abre o instalador do Android: toque em **Instalar**. Na primeira vez, o Android pede para permitir que o MadCatEQ instale apps; isso só acontece uma vez. **Agora não** adia o aviso para a próxima semana. Customs, FR e presets continuam guardados.
- **Para desativar a verificação automática:** toque na engrenagem e, em **Atualizações do app**, escolha **Só manual**. Assim o app nunca consulta o GitHub sozinho. Para voltar à verificação semanal, escolha **A cada 7 dias**.
- **Verificar atualização**, na engrenagem, confere na hora, em qualquer um dos dois modos.

### Atualizar e remover

- **Atualizar:** pelo aviso do próprio app (veja acima) ou baixando o APK novo pelo mesmo link e instalando por cima. Customs, FR e presets continuam.
- **Remover:** desinstale como qualquer app. Isso apaga os Customs e a FR guardados nele; se quiser, antes salve pela engrenagem o HTML do fone (que leva os Customs).

O APK é gerado pelo GitHub Actions a cada mudança no `index.html` ou na pasta [`android`](android/), então as correções do site chegam ao app automaticamente.

## Como usar

1. Abra o link acima no **Chrome, Edge ou outro navegador baseado em Chromium**, no computador. Firefox e Safari não têm WebHID. No Android, use o app acima.
2. Conecte a DAC e clique em conectar no app.
3. Ajuste o EQ e use **Salvar** para gravar na DAC.

Também dá para baixar o `index.html` e abrir localmente.

### Instalar no computador (opcional)

No Chrome ou no Edge, abra o site e clique no ícone de **instalar** na barra de endereço. O MadCatEQ ganha janela própria e atalho, e abre também sem internet. É o mesmo site: com internet, abre sempre na versão mais recente, e os Customs e a FR guardados no navegador continuam lá.

## Idioma

O app abre em português. Para mudar para inglês, toque na **engrenagem** (canto superior direito) e escolha **English** (ícone do globo), no fim do menu. A escolha fica guardada; o mesmo botão (agora **Português**) volta ao português. Vale para o site, o app Android e o HTML do fone.

## Aviso

Use por sua conta e risco. Gravar parâmetros na DAC altera a configuração do aparelho. Comece com volume baixo depois de mudar ganho ou filtros.

## Agradecimentos

- **DanDan Tech**, pela ajuda nos testes com as DACs. Canal no [YouTube](https://www.youtube.com/@dandantech) e grupo no [Telegram](https://t.me/dandantechdesconto).
- **Moroccan Man Mectonsa**, pela ajuda nos testes com a JCALLY JM98 Max e pela sugestão de tornar o MadCatEQ instalável no computador.
- **Lorenzo Javier**, uma inspiração e um amigo, pela ajuda nos testes com as DACs e pelas sugestões de melhoria no app.
- **[Audiocular Aura (AuraPEQ)](https://github.com/mandy321/Audiocular-Aura)**, de mandy321, pela ajuda e pela referência no desenvolvimento.
- **[devicePEQ](https://github.com/jeromeof/devicePEQ)**, de Jerome O'Flaherty (jeromeof), pela referência do protocolo Walkplay.
- **[KTLAB](https://github.com/eyad-elghareeb/kt0231h)**, de eyad-elghareeb, a partir do [kt02h20-control](https://github.com/gxcreator/kt02h20-control) de gxcreator, pela referência nas DACs KT.

## Licença

Código original sob a licença [MIT](LICENSE). Código, dados e marcas de terceiros estão em [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md), com seus créditos e licenças. O MadCatEQ não é afiliado a nenhum fabricante ou autor citado.

© 2026 MadCat Audio Lab
