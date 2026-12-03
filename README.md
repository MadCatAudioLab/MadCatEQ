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
| JCALLY PJ3 | KT0231H | 31B2:1132 |
| QKZ TC Max | KT02F20B | 31B2:0111 |
| JCALLY JM12 ² | KT02H20B | 31B2:0111 |
| KZ AM02 ³ | KT02F20B | 31B2:0313 |
| Hi-MAX | CB1200au (Walkplay) | 3302:12CA |
| Tanchjim Bunny Gaming | CB1200au (Walkplay) | 3302:C226 |
| EPZ G20 Pro | CB1200au (Walkplay) | 3302:C217 |
| NiceHCK Tears | CB1200au (Walkplay) | 3302:129E |
| TRN Black Pearl | Walkplay | 3302:43E8 |
| Moondrop Position | Walkplay | 35D8:0123 |

² Edita e grava as bandas; o ganho da DAC não é alterado.

³ **Ainda não testada com o firmware de fábrica.** Comportamento esperado: o app trata a DAC como um slot só, o vermelho. Ao conectar, se ela estiver em outro slot, o app a leva ao vermelho com os valores que ele já tem (o mesmo acontece se o botão trocar de slot com o app aberto). Edição em tempo real, ganho de −12 a 0 dB, filtros PK/LS/HS/LP/HP e Salvar gravam sempre no vermelho; os outros 3 slots ficam como estão. Sem troca de slot pelo app, sem escolha do slot de início e sem restaurar fábrica (essas funções exigem o firmware MadCat).

## Como usar

1. Abra o link acima no **Chrome, Edge ou outro navegador baseado em Chromium**, no computador ou no Android. Firefox e Safari não têm WebHID.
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
