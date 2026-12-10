# Código do MadCatEQ Seletor de Slots

- `MadCatEQ Seletor de Slots.il`: o programa em IL (.NET Framework 4, Windows Forms). O código C# original se perdeu;
  este IL foi tirado do exe e é a fonte de verdade: mudanças pequenas são feitas direto nele.
- `X.cs`: código novo em C# (idioma português/inglês, item de idioma no menu da bandeja, HTML do app vindo do site).
  O `build.py` compila e enxerta no IL. Textos de tela passam por `X.T(...)`; para traduzir um texto novo, inclua o par em `X.cs`.
- `cat.png`, `app.ico`: recursos do programa. `win32res.bin`: ícone e versão do exe (seção .rsrc).
- O `index.html` da raiz entra no exe como `app.html` (cópia de reserva para quando não há internet).

Montar: `python3 seletor-de-slots/src/build.py` (precisa de `mono-devel` e `mono-utils`). O GitHub Actions
(`.github/workflows/seletor.yml`) faz isso sozinho a cada mudança no `index.html` ou nesta pasta.

Ordem do HTML aberto por "Editar no app": `MadCatEQ.html` ao lado do exe (testes) → versão do site
(https://madcataudiolab.github.io/MadCatEQ/, guardada em `%AppData%\MadCatEQ Seletor de Slots\MadCatEQ.html`) →
essa cópia guardada → a cópia de dentro do exe.
