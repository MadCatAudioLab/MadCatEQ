# Código do MadCatEQ Seletor de Slots

Código-fonte em C# (Windows Forms, .NET Framework 4) do `MadCatEQ Seletor de Slots.exe`, que está na pasta acima.

O fonte original não foi guardado. Este foi recuperado em 17/12/2026 do próprio exe (SHA-256 `6bcbb4f131a90318d8b4734c07962150d2dbee50ea92e6aa270a968eb9ad3c2a`) com o ILSpy 8.2. Por isso quase não há comentários, e algumas variáveis locais têm nomes genéricos (`num`, `text2`). Recompilado e comparado com o exe, o código é equivalente.

## Compilar

Com o [SDK do .NET](https://dotnet.microsoft.com/download) 8 ou mais novo, nesta pasta:

```
dotnet build -c Release
```

O exe sai em `bin/Release/net40/`.

## Arquivos

| Arquivo | Conteúdo |
|---|---|
| `Constantes.cs` | registradores, endereços, cores e nomes dos slots |
| `DevProfile.cs` | DACs aceitas: VID:PID, hash do firmware e endereços |
| `Native.cs`, `Dac.cs`, `Worker.cs` | comunicação HID com a DAC |
| `MainForm.cs` | janela, bandeja, atalhos, servidor local do editor e slot de início |
| `HotkeyDialog.cs`, `KeyBox.cs`, `BootAskDialog.cs`, `Osd.cs` | configuração, pergunta ao sair e aviso na tela |
| `Config.cs`, `Theme.cs`, `Log.cs`, `Art.cs` | configurações, temas, registro e desenhos |
| `app.html`, `cat.png`, `app.ico` | editor embutido, imagem e ícone |

Para aceitar outra DAC com firmware MadCat, o ponto de partida é o `DevProfile.cs`. O 0x53 grava na flash da DAC: teste primeiro com uma cópia do firmware de fábrica guardada.

Licença: a mesma do repositório (MIT).

---

**English:** C# source of the Windows slot selector, recovered from the released exe with ILSpy because the original source was not kept. Build with `dotnet build -c Release`.
