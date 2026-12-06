# MadCatEQ

Equalizador paramétrico (PEQ) para DACs USB, que roda direto no navegador via **WebHID**. É um único arquivo HTML: não precisa instalar nada nem de servidor.

**Usar agora:** https://madcataudiolab.github.io/MadCatEQ/

*Parametric EQ for USB DACs that runs in the browser over WebHID. Single HTML file, no install.*

## Recursos

- Reconhece a DAC pelo VID/PID e usa os comandos próprios de cada uma.
- Edição das bandas em tempo real no gráfico. Filtros PK, LS/HS e LP/HP nas DACs que os suportam.
- Gravação permanente na DAC. Nas DACs com 4 slots, leitura e gravação por slot, e troca de slot pelo [widget do app Android](#widget-de-slots).
- Carregamento da FR do seu fone (.txt/.csv) e **Auto EQ** no próprio navegador, com o motor do squiglink.
- Presets por marca e presets gerados por Auto EQ a partir de curvas-alvo.
- Importação e exportação de PEQ em .txt (formato squiglink/Equalizer APO).

## DACs suportadas

### Com firmware MadCat

| DAC | Chip / protocolo | VID:PID |
|---|---|---|
| KZ AM02 MadCat ¹ | KT02F20B | 31B2:0313 |
| QKZ TC Max MadCat ¹ | KT02F20B | 31B2:0313 |
| JCALLY JM12 MadCat ¹ | KT02H20B | 31B2:2003 |
| 12 a.m. MadCat | CB1200au (Walkplay) | 3302:C226 |

¹ Firmware modificado, não distribuído aqui.

### Com firmware de fábrica

| DAC | Chip / protocolo | VID:PID |
|---|---|---|
| FiiO JadeAudio JA11 | KT02H20B | 2972:0102 |
| JCALLY PJ3 ² | KT0231H | 31B2:1132 |
| QKZ TC Max | KT02F20B | 31B2:0111 |
| JCALLY JM12 ³ | KT02H20B | 31B2:0111 |
| KZ AM02 ⁴ | KT02F20B | 31B2:0313 |
| Hi-MAX | CB1200au (Walkplay) | 3302:12CA |
| Tanchjim Bunny Gaming | CB1200au (Walkplay) | 3302:C226 |
| EPZ G20 Pro | CB1200au (Walkplay) | 3302:C217 |
| NiceHCK Tears | CB1200au (Walkplay) | 3302:129E |
| TRN Black Pearl | Walkplay | 3302:43E8 |
| Moondrop Position | Walkplay | 35D8:0123 |

² Preamp de −12 a 0 dB (ganho digital da própria DAC), gravado pelo Salvar junto com as bandas; filtros até ±10 dB.

³ Edita e grava as bandas; o ganho da DAC não é alterado.

⁴ **Ainda não testada com o firmware de fábrica.** Comportamento esperado: o app trata a DAC como um slot só, o vermelho. Ao conectar, se ela estiver em outro slot, o app a leva ao vermelho com os valores que ele já tem (o mesmo acontece se o botão trocar de slot com o app aberto). Edição em tempo real, ganho de −12 a 0 dB, filtros PK/LS/HS/LP/HP e Salvar gravam sempre no vermelho; os outros 3 slots ficam como estão. Sem troca de slot pelo app, sem escolha do slot de início e sem restaurar fábrica (essas funções exigem o firmware MadCat).

## MadCatEQ Seletor de Slots (Windows)

Programa para Windows que troca o slot ativo das DACs de 4 slots com firmware MadCat por atalhos de teclado, sem abrir o navegador. Baixe em [`seletor-de-slots`](seletor-de-slots/).

- Um atalho global por slot (lilás, azul, verde e vermelho), que funciona com qualquer janela em primeiro plano. Os padrões são Ctrl+Alt+9, 0, − e =, e podem ser trocados na engrenagem.
- A janela mostra os 4 slots, só com a cor e o atalho de cada um. Clicar num slot também o ativa.
- Acompanha o botão físico da DAC: a janela e o ícone da bandeja mostram sempre o slot ativo, na cor dele.
- Fica na bandeja do sistema. Ao fechar a janela, os atalhos continuam ativos. Com `--tray`, já abre minimizado na bandeja.
- Ao sair, pode gravar o slot ativo como slot de início da DAC (pergunta, sempre ou nunca). Os outros slots voltam ao que está gravado antes dessa gravação.
- Tema claro, escuro ou automático (segue o Windows).

Para editar o EQ, use o MadCatEQ no navegador. O atalho "Editar no app" do programa abre um editor embutido que reconhece só a KZ AM02 e a QKZ TC Max MadCat.

**Funciona com:** KZ AM02 MadCat, QKZ TC Max MadCat e JCALLY JM12 MadCat. O programa confere o firmware MadCat antes de enviar qualquer comando e ignora as DACs de fábrica.

**Requisitos:** Windows 10 ou 11. Usa o .NET Framework 4, que já vem no Windows: não precisa instalar nada. As configurações ficam em `%AppData%\MadCatEQ Seletor de Slots`. Para remover, basta apagar o exe e essa pasta.

## App para Android

> **Ainda não testado em aparelho.** O app compila e a parte em JavaScript foi testada no Chrome com uma DAC simulada, mas ainda não foi usado com uma DAC de verdade num celular. Use com cuidado e comece com volume baixo.

O Chrome do Android ainda não tem WebHID. O app MadCatEQ para Android é o mesmo `index.html` do site, dentro do próprio app, com a comunicação USB feita pelo Android. Não precisa de root e não mexe na DAC além do que o MadCatEQ já faz no computador.

**Requisitos:** Android 8.0 ou mais novo, com USB-C que funcione como host (OTG), o que vale para a grande maioria dos celulares atuais.

### Instalar

1. No celular, abra o link do APK: [MadCatEQ.apk](https://github.com/MadCatAudioLab/MadCatEQ/releases/latest/download/MadCatEQ.apk) (sempre a última versão). Todas as versões ficam em [Releases](https://github.com/MadCatAudioLab/MadCatEQ/releases).
2. Quando o download terminar, toque no arquivo. O Android avisa que o navegador (ou o gerenciador de arquivos) não tem permissão para instalar apps: toque em **Configurações**, ative **Permitir desta fonte** e volte.
3. Toque em **Instalar**. Se o Play Protect perguntar, escolha **Instalar mesmo assim**: o app não vem da Play Store, por isso o aviso.
4. O MadCatEQ aparece na lista de apps com o ícone do gato.

### Usar

1. Ligue a DAC no USB-C do celular e abra o MadCatEQ.
2. Toque em **Conectar**. O Android pergunta se o app pode acessar o dispositivo USB: toque em **OK**. Com mais de uma DAC ligada, o app mostra uma lista para escolher.
3. Daí em diante é igual ao computador: presets, edição no gráfico ou na tabela e **Salvar** para gravar na DAC.

- Quando a DAC reinicia depois de Salvar (ou é desligada e religada), o Android pede a permissão USB de novo: é só tocar em OK, e o app reconecta. Nas DACs de 4 slots, marcar **Sempre** no aviso do Android ao ligar a DAC deixa a permissão automática (veja [Widget de slots](#widget-de-slots)).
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
- **MadCatEQ Slots (gatinho)** (1×4): recolhido, mostra só o gatinho. Veja abaixo.

As bolinhas funcionam do mesmo jeito nas três, e elas podem ficar na tela ao mesmo tempo.

**Gatinho que estende:**

- **Primeiro toque no gatinho:** a barra estende para baixo e mostra as quatro bolinhas (o slot ativo com o anel) e uma seta no pé.
- **Toque numa bolinha:** troca o slot.
- **Com a barra estendida, outro toque no gatinho:** abre o app.
- **Para recolher:** toque na seta. A barra também recolhe sozinha depois de 4 segundos sem toques.
- **Abre para cima ou para baixo sozinho:** se o widget estiver na metade de baixo da tela, o gatinho fica no pé e a barra abre para cima (com o lilás junto do gatinho e a seta no alto); na metade de cima, o gatinho fica no topo e a barra abre para baixo. O widget descobre onde está no primeiro toque no gatinho (e de novo a cada toque, se você mudá-lo de lugar).
- O widget ocupa sempre 1×4 células: recolhido, a parte de baixo fica transparente (o Android não deixa o widget mudar de tamanho). Segurar o gatinho não abre o app: o toque longo é da tela inicial, para mover ou remover o widget. Para abrir o app direto, use o ícone do MadCatEQ.

**Funciona com as DACs de 4 slots com firmware MadCat:**

| DAC | Chip | VID:PID |
|---|---|---|
| KZ AM02 MadCat | KT02F20B | 31B2:0313 |
| QKZ TC Max MadCat | KT02F20B | 31B2:0313 |
| JCALLY JM12 MadCat | KT02H20B | 31B2:2003 |

Com as outras DACs, e com a KZ AM02 de firmware de fábrica, as bolinhas ficam apagadas.

**Como funciona:**

- **Tocar numa bolinha** troca o slot ativo da DAC, com o mesmo efeito do botão físico. A bolinha do slot ativo tem um anel em volta.
- **Tocar no gatinho** abre o MadCatEQ, com ou sem DAC conectada.
- O widget acompanha o slot ativo: quando o app está aberto, ele avisa o widget a cada troca, inclusive pelo botão físico da DAC. Com o app fechado, o widget lê o slot ao ligar a DAC e a cada toque.
- Sem DAC ligada, as bolinhas ficam apagadas e o toque mostra "Conecte a DAC".
- Antes de enviar o comando, o widget confere o firmware MadCat (como o app e o Seletor de Slots). Com o firmware de fábrica, não envia nada e avisa.
- Com o app aberto e conectado, quem troca o slot é o próprio app, e a tela dele acompanha. Edições não salvas ficam no slot em que foram feitas, como ao trocar pelas bolinhas do título.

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

## Aviso

Use por sua conta e risco. Gravar parâmetros na DAC altera a configuração do aparelho. Comece com volume baixo depois de mudar ganho ou filtros.

## Agradecimentos

- **DanDan Tech**, pela ajuda nos testes com as DACs. Canal no [YouTube](https://www.youtube.com/@dandantech) e grupo no [Telegram](https://t.me/dandantechdesconto).
- **[Audiocular Aura (AuraPEQ)](https://github.com/mandy321/Audiocular-Aura)**, de mandy321, pela ajuda e pela referência no desenvolvimento.
- **[devicePEQ](https://github.com/jeromeof/devicePEQ)**, de Jerome O'Flaherty (jeromeof), pela referência do protocolo Walkplay.
- **[KTLAB](https://github.com/eyad-elghareeb/kt0231h)**, de eyad-elghareeb, a partir do [kt02h20-control](https://github.com/gxcreator/kt02h20-control) de gxcreator, pela referência nas DACs KT.

## Licença

Código original sob a licença [MIT](LICENSE). Código, dados e marcas de terceiros estão em [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md), com seus créditos e licenças. O MadCatEQ não é afiliado a nenhum fabricante ou autor citado.

© 2026 MadCat Audio Lab
