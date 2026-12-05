# MadCatEQ

Equalizador paramétrico (PEQ) para DACs USB, que roda direto no navegador via **WebHID**. É um único arquivo HTML: não precisa instalar nada nem de servidor.

**Usar agora:** https://madcataudiolab.github.io/MadCatEQ/

*Parametric EQ for USB DACs that runs in the browser over WebHID. Single HTML file, no install.*

## Recursos

- Reconhece a DAC pelo VID/PID e usa os comandos próprios de cada uma.
- Edição das bandas em tempo real no gráfico. Filtros PK, LS/HS e LP/HP nas DACs que os suportam.
- Gravação permanente na DAC. Nas DACs com 4 slots, leitura e gravação por slot.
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

O Chrome do Android ainda não tem WebHID. O app MadCatEQ para Android é o mesmo `index.html` do site, dentro do próprio app, com a comunicação USB feita pelo Android. Não precisa de root e não mexe na DAC além do que o MadCatEQ já faz.

**Baixar:** [MadCatEQ.apk](https://github.com/MadCatAudioLab/MadCatEQ/releases/latest/download/MadCatEQ.apk) (última versão). No celular, permita instalar apps dessa origem quando o Android pedir.

- Ligue a DAC no USB-C e toque em Conectar. Na primeira vez (e quando a DAC reinicia depois de Salvar), o Android pergunta se o app pode acessar o dispositivo USB: toque em OK.
- O som continua tocando normalmente. Enquanto o app estiver conectado, botões físicos de controle da DAC, se houver, podem não responder.
- Customs, FR e presets calculados ficam guardados no app. As novas versões do APK se instalam por cima da anterior sem perdê-los.
- Na engrenagem, **Abrir HTML no app…** carrega outro `MadCatEQ.html` do celular (por exemplo, o HTML gerado para um fone). **Usar o HTML do app** volta à versão embutida.
- No gráfico, a pinça com dois dedos sobre um ponto muda o Q.
- O app não pede acesso à internet.

O APK é gerado pelo GitHub Actions a cada mudança no `index.html` ou na pasta [`android`](android/).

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
