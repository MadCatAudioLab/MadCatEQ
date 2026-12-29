# MadCatEQ Slots (Chrome / Edge)

[English](#english)

Troca o slot das DACs de 4 slots com firmware MadCat por atalho, com qualquer programa na frente. Clicar no gatinho abre o MadCatEQ em janela própria.

| Atalho | Slot |
|---|---|
| Ctrl+Shift+1 | lilás |
| Ctrl+Shift+2 | azul |
| Ctrl+Shift+3 | verde |
| Ctrl+Shift+4 | vermelho |

Na **JCALLY JM98 Max MadCat** (3 slots): 1 = amarelo, 2 = ciano, 3 = rosa. Com o firmware de fábrica ela não troca de slot por atalho.

**O MadCatEQ precisa estar aberto** com a DAC conectada; pode ficar atrás das outras janelas.

> Ainda não testada com DAC de verdade no Windows.

### Instalar

1. [Baixe o MadCatEQ-Slots.zip](https://github.com/MadCatAudioLab/MadCatEQ/raw/main/extensao/MadCatEQ-Slots.zip) e extraia numa pasta que você não vá apagar.
2. Abra `chrome://extensions` (no Edge, `edge://extensions`) e ligue o **Modo do desenvolvedor**.
3. Clique em **Carregar sem compactação** e escolha a pasta `madcateq-slots`.
4. Se o MadCatEQ já estava aberto, recarregue a página.
5. Para deixar o gatinho sempre à vista, clique no ícone de quebra-cabeça (Extensões), ao lado da barra de endereço, e **fixe** o MadCatEQ Slots.

### O que o gatinho mostra

- **Número de 1 a 4, na cor do slot:** o MadCatEQ aceitou a troca.
- **"!":** a troca não foi feita. O MadCatEQ está fechado ou não há DAC que troca de slot conectada nele. Passe o mouse no gatinho para ver o motivo.

Conferir ou mudar os atalhos: `chrome://extensions/shortcuts` (no Edge, `edge://extensions/shortcuts`). Para funcionar com outro programa na frente, o atalho precisa estar como **Global**; o Chrome só aceita Ctrl+Shift+0 a 9 nesse modo.

A extensão só tem acesso à página do MadCatEQ e não coleta nada.

## English

Switches the slot of 4-slot DACs with MadCat firmware using a shortcut, with any program in front. Clicking the cat opens MadCatEQ in its own window.

Ctrl+Shift+1 lilac · 2 blue · 3 green · 4 red. On the **JCALLY JM98 Max MadCat** (3 slots): 1 yellow · 2 cyan · 3 pink (not with its factory firmware). **MadCatEQ must be open** with the DAC connected; it can stay behind other windows.

> Not yet tested with a real DAC on Windows.

### Install

1. [Download MadCatEQ-Slots.zip](https://github.com/MadCatAudioLab/MadCatEQ/raw/main/extensao/MadCatEQ-Slots.zip) and extract it to a folder you will keep.
2. Open `chrome://extensions` (Edge: `edge://extensions`) and turn on **Developer mode**.
3. Click **Load unpacked** and choose the `madcateq-slots` folder.
4. If MadCatEQ was already open, reload the page.
5. To keep the cat always visible, click the puzzle icon (Extensions) next to the address bar and **pin** MadCatEQ Slots.

### What the cat shows

- **A number from 1 to 4, in the slot's color:** MadCatEQ accepted the switch.
- **"!":** the slot was not switched. MadCatEQ is closed or has no DAC with switchable slots connected. Hover over the cat to see the reason.

Check or change the shortcuts at `chrome://extensions/shortcuts` (Edge: `edge://extensions/shortcuts`). To work with another program in front, the shortcut must be set to **Global**; Chrome only accepts Ctrl+Shift+0 to 9 in that mode.

The extension can only access the MadCatEQ page and collects nothing.
