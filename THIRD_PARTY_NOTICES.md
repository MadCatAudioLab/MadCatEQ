# Avisos de terceiros / Third-party notices

O código original do MadCatEQ está sob a licença MIT (ver `LICENSE`). Este arquivo lista o que vem de terceiros ou foi usado como referência, com a licença e os créditos de cada origem.

*The original MadCatEQ code is MIT-licensed (see `LICENSE`). This file lists third-party code, data and references, with their licenses and credits.*

---

## 1. Código incluído / Included code

### squiglink/lab: motor do Auto EQ (`equalizer.js`)

- Origem: https://github.com/squiglink/lab (branch `pink-eq`, commit `766acc5`)
- Uso: `equalizer.js` incluído na íntegra no bloco `<script id="eng">` do `index.html`, junto com a normalização por loudness (ISO 226) e a leitura de FR adaptadas do `graphtool.js`/`config.js`.
- Licença: **BSD Zero Clause License (0BSD)**

```
BSD Zero Clause License

Permission to use, copy, modify, and/or distribute this software for any
purpose with or without fee is hereby granted.

THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR
ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN
ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF
OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
```

### Algoritmos de biquad / Biquad algorithms

O motor do squiglink declara que seus algoritmos de biquad vêm das fontes abaixo. Os avisos são reproduzidos aqui por cautela.

*The squiglink engine states that its biquad algorithms are taken from the sources below; their notices are reproduced here as a precaution.*

**AutoEq**, de Jaakko Pasanen: https://github.com/jaakkopasanen/AutoEq (`biquad.py`). Licença **MIT**.

```
MIT License

Copyright (c) 2018-2022 Jaakko Pasanen

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

**biquad-coeffs-cookbook**, de Nao Yonamine (mohayonao): https://github.com/mohayonao/biquad-coeffs/tree/master/packages/biquad-coeffs-cookbook. Licença **MIT**, conforme o `package.json` do pacote. Ele implementa as fórmulas do *Audio EQ Cookbook* de Robert Bristow-Johnson (RBJ), que o MadCatEQ também usa para desenhar as curvas.

---

## 2. Dados de terceiros / Third-party data

O `index.html` traz embutidos os dados abaixo. Eles são distribuídos só para permitir a interoperabilidade e a comparação, e os direitos sobre eles continuam com os respectivos titulares. Para remover algum dado de sua autoria, abra uma *issue* ou escreva para madcataudiolab@gmail.com, e ele será retirado.

*The data below is embedded in `index.html` solely for interoperability and comparison; all rights remain with their respective owners. Owners who want their data removed can open an issue or write to madcataudiolab@gmail.com.*

| Dado | Origem / crédito |
|---|---|
| Curvas-alvo dos presets **Crinacle 5128** | Crinacle (crinacle.com), medições no padrão B&K 5128 |
| Curvas-alvo dos presets **Crinacle 711** | Crinacle (crinacle.com), medições no padrão IEC 711 |
| Curvas-alvo dos presets **EPZ** (Music, Game) | EPZ Audio |
| Curvas-alvo dos presets **Practiphile** | Practiphile, medições no padrão IEC 711 |
| Curvas-alvo dos presets **Super Review** | Super Review, medições no padrão IEC 711 |
| Curvas-alvo dos presets **EarphoneArchive 5128** | EarphoneArchive, medições no padrão B&K 5128 |
| Curvas-alvo dos presets **Jaytiss 711** (Targets e IEMs) | Jaytiss (jaytiss.squig.link), medições no padrão IEC 711 |
| Curvas-alvo dos presets **HBB 711** (Targets e IEMs) | HBB (hbb.squig.link), medições no padrão IEC 711 |
| Curvas-alvo dos presets **Ankramutt** | AnkraMutt (ankramutt.squig.link), medições no padrão IEC 711 |
| Ideia e tabela do **EasyEQ** (região, estilo, target e faixa) | EasyEQ do squig.link do AnkraMutt (ankramutt.squig.link); o cálculo do MadCatEQ foi escrito do zero sobre o motor de Auto EQ do squiglink |
| Curvas-alvo dos presets **Tanchjim** (Device, Game EQ) | Derivadas dos presets de EQ do aplicativo/firmware da Tanchjim, aplicados a medições no squiglink |
| Curvas dos presets **Moondrop** | Moondrop (curvas de referência do aplicativo) e HuiHiFi |
| Presets fixos **Knowledge Zenith (KZ)**, **Tanchjim** e **FiiO** | Parâmetros de EQ publicados ou distribuídos pelos fabricantes |

---

## 3. Protocolos e interoperabilidade / Protocols and interoperability

O MadCatEQ conversa com as DACs por WebHID. Os comandos foram levantados pela observação do tráfego das ferramentas oficiais (site da FiiO, site Walkplay, site da Moondrop e ferramentas da KT Micro), pela análise de dumps de firmware lidos de aparelhos próprios, pela consulta às referências abaixo e por testes em aparelhos próprios, para fins de interoperabilidade.

**Firmware incluído.** O `index.html` traz embutidas, para a função **Go Mad**, cópias do firmware de fábrica da KZ M2 e da JCALLY JM12 (lidas de aparelhos próprios) e as versões modificadas "MadCat" das duas. A cópia de fábrica serve para conferir a DAC antes da gravação e para o usuário guardar e restaurar o original. Os direitos sobre o firmware original continuam com os respectivos titulares (KZ, JCALLY, KT Micro e seus licenciadores); ele **não** está coberto pela licença MIT deste projeto. A gravação é opcional, por conta e risco do usuário, e pode afetar a garantia ou deixar a DAC sem funcionar. Para pedir a remoção, abra uma *issue* ou escreva para madcataudiolab@gmail.com. Nenhum outro firmware de fabricante está incluído neste repositório.

Os demais firmwares modificados "MadCat" citados no app (KZ AM02 MadCat, QKZ TC Max MadCat e 12 a.m. MadCat) **não** são distribuídos aqui.

*MadCatEQ talks to the DACs over WebHID. Commands were identified by observing traffic from the official tools, analyzing firmware dumps read from owned devices, consulting the references below and testing on owned devices, for interoperability.*

*Included firmware. For the Go Mad feature, `index.html` embeds copies of the factory firmware of the KZ M2 and JCALLY JM12 (read from owned devices) and the modified "MadCat" versions of both. The factory copy is used to verify the DAC before flashing and to let the user keep and restore the original. All rights to the original firmware remain with their respective owners (KZ, JCALLY, KT Micro and their licensors); it is not covered by this project's MIT license. Flashing is optional, at the user's own risk, and may affect the warranty or leave the DAC not working. To request removal, open an issue or write to madcataudiolab@gmail.com. No other manufacturer firmware is included in this repository, and the other "MadCat" firmwares mentioned in the app (KZ AM02, QKZ TC Max and 12 a.m. MadCat) are not distributed here.*

### Referências / References

Usadas como referência; nenhum arquivo destes projetos está incluído neste repositório.

*Used as references; no file from these projects is included in this repository.*

| Projeto / Project | Autor / Author | Licença / License |
|---|---|---|
| [devicePEQ](https://github.com/jeromeof/devicePEQ): protocolo das DACs Walkplay / *Walkplay DAC protocol* | Jerome O'Flaherty (jeromeof) | Permissiva, ver `LICENSE.txt` no projeto / *Permissive, see the project's `LICENSE.txt`* |
| [KTLAB, KTMicro DSP Console](https://github.com/eyad-elghareeb/kt0231h): leitura de registradores e logs das DACs KT / *KT DAC register reads and logs* | eyad-elghareeb; derivado de / *forked from* [kt02h20-control](https://github.com/gxcreator/kt02h20-control), de / *by* gxcreator | Nenhum arquivo de licença encontrado / *No license file found* |

---

## 4. Marcas / Trademarks

Knowledge Zenith®, KZ, Tanchjim®, FiiO®, JadeAudio, Crinacle®, EPZ®, Practiphile®, Super Review®, Ankramutt®, EarphoneArchive®, Jaytiss®, HBB®, TRN, QKZ, JCALLY, NiceHCK, Moondrop, Walkplay, KT Micro, squig.link e demais nomes e marcas citados pertencem aos seus respectivos titulares. Eles aparecem só para identificar compatibilidade e origem. O MadCatEQ **não** é afiliado, patrocinado nem endossado por nenhum deles.

*All product names, brands and trademarks mentioned belong to their respective owners and are used only to identify compatibility and origin. MadCatEQ is not affiliated with, sponsored by or endorsed by any of them.*
