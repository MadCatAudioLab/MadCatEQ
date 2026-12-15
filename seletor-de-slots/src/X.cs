// MadCatEQ Seletor de Slots — código auxiliar (idioma e HTML do app).
// Compilado à parte e enxertado no IL do programa (MadCatEQ Seletor de Slots.il) pelo build.py.
// Regras para este arquivo: nada de switch em string nem inicializador de array de números
// (o compilador criaria <PrivateImplementationDetails>, que o enxerto não leva).
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Net;
using System.Reflection;
using System.Text;
using System.Windows.Forms;

namespace MadCat
{
    internal static class X
    {
        // ---------------- idioma ----------------
        static readonly Dictionary<string, string> EN = new Dictionary<string, string>();
        static readonly Dictionary<string, string> PT = new Dictionary<string, string>();
        public static string Lang = "pt";

        static void A(string pt, string en) { EN[pt] = en; if (!PT.ContainsKey(en)) PT[en] = pt; }

        static X()
        {
            A("Lilás", "Lilac"); A("Azul", "Blue"); A("Verde", "Green"); A("Vermelho", "Red");
            A("(nenhum)", "(none)"); A("Espaço", "Space");
            A("use Ctrl e/ou Alt", "use Ctrl and/or Alt");
            A("Configurações", "Settings");
            A("Clique no campo e pressione a combinação.\nDel = sem atalho.", "Click the field and press the key combination.\nDel = no shortcut.");
            A("Ao sair: iniciar a DAC com o último perfil selecionado?", "On exit: start the DAC with the last selected profile?");
            A("Perguntar ao sair", "Ask on exit");
            A("Sim, sempre (sem perguntar)", "Yes, always (don't ask)");
            A("Não, nunca (sem perguntar)", "No, never (don't ask)");
            A("Padrão", "Default"); A("Cancelar", "Cancel"); A("Salvar", "Save");
            A("Atalho repetido em ", "Shortcut repeated in "); A(" e ", " and ");
            A("Iniciar a DAC com o último perfil selecionado?", "Start the DAC with the last selected profile?");
            A("A DAC grava só o slot de início e reinicia. Bandas e preamp ficam como estão gravados.", "The DAC only saves the startup slot and restarts. Bands and preamp stay as they are saved.");
            A("Não perguntar novamente", "Don't ask again");
            A("Sim", "Yes"); A("Não", "No");
            A("Mostrar", "Show"); A("Abrir o app (editar)", "Open the app (edit)");
            A("Configurações…", "Settings…"); A("Abrir o registro (diagnóstico)", "Open the log (diagnostics)");
            A("Sair", "Exit");
            A("Em uso por outro programa: ", "In use by another program: ");
            A("MadCatEQ Seletor de Slots", "MadCatEQ Slot Selector");
            A("MadCatEQ Seletor de Slots — ", "MadCatEQ Slot Selector — ");
            A("MadCatEQ Seletor de Slots — DAC desconectada", "MadCatEQ Slot Selector — DAC disconnected");
            A("Não consegui abrir o navegador: ", "Couldn't open the browser: ");
            A("A porta ", "Port ");
            A(" está ocupada (outro MadCatEQ Seletor de Slots aberto?). Não dá para abrir o app pelo gatinho.", " is busy (another MadCatEQ Slot Selector open?). The app can't be opened from the cat.");
            A("Não deu para gravar o slot de início: ", "Couldn't save the startup slot: ");
            A("\n\nSair assim mesmo?", "\n\nExit anyway?");
            A("DAC não encontrada", "DAC not found"); A("modo inválido", "invalid mode");
            A("a DAC não ficou no slot certo; nada foi gravado", "the DAC didn't stay on the right slot; nothing was saved");
            A("a memória da DAC não bateu; nada foi gravado", "the DAC memory didn't match; nothing was saved");
            A("Continua na bandeja. Os atalhos seguem ativos.", "Still in the tray. Shortcuts remain active.");
            A("Ativar o slot ", "Activate slot "); A("\nAtalho: ", "\nShortcut: ");
            A("Modo claro", "Light mode"); A("Modo escuro", "Dark mode");
            A("Configurações (atalhos e ao sair)", "Settings (shortcuts and on exit)");
            A("Abrir o MadCatEQ para editar os presets", "Open MadCatEQ to edit the presets");
            A("Editar no app", "Edit in the app"); A("DAC desconectada", "DAC disconnected");
            A("Editando no app", "Editing in the app"); A("Porta ", "Port ");
            A(" ocupada: o gatinho não abre o app.", " busy: the cat can't open the app.");
            A("Erro: ", "Error: "); A("\n\nDetalhes em ", "\n\nDetails in ");
            A("HID falhou", "HID failed"); A("HID erro ", "HID error "); A("sem DAC", "no DAC");
            A("a DAC não aceitou o comando", "the DAC didn't accept the command");
            A("sem resposta da DAC", "no response from the DAC");
            Lang = LoadLang();
        }

        static string Dir()
        {
            return Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), "MadCatEQ Seletor de Slots");
        }

        // lang.txt na pasta de configurações; sem escolha guardada, segue o idioma do Windows (português ou inglês)
        static string LoadLang()
        {
            try
            {
                string f = Path.Combine(Dir(), "lang.txt");
                if (File.Exists(f))
                {
                    string s = File.ReadAllText(f).Trim().ToLowerInvariant();
                    if (s == "en" || s == "pt") return s;
                }
            }
            catch { }
            try { return CultureInfo.CurrentUICulture.TwoLetterISOLanguageName == "pt" ? "pt" : "en"; }
            catch { return "pt"; }
        }

        static void SaveLang()
        {
            try { Directory.CreateDirectory(Dir()); File.WriteAllText(Path.Combine(Dir(), "lang.txt"), Lang); } catch { }
        }

        public static string T(string s)
        {
            if (s == null || Lang != "en") return s;
            string r;
            return EN.TryGetValue(s, out r) ? r : s;
        }

        static string Back(string s)
        {
            string r;
            return s != null && PT.TryGetValue(s, out r) ? r : s;
        }

        // item "English" / "Português" no menu da bandeja
        public static ToolStripItem LangItem(Form f)
        {
            ToolStripMenuItem it = new ToolStripMenuItem(Lang == "en" ? "Português" : "English");
            it.Tag = "mcLang";
            it.Click += delegate { Toggle(f); };
            return it;
        }

        static void Toggle(Form f)
        {
            Lang = Lang == "en" ? "pt" : "en";
            SaveLang();
            try
            {
                FieldInfo fi = f.GetType().GetField("tray", BindingFlags.Instance | BindingFlags.NonPublic);
                NotifyIcon tray = fi != null ? fi.GetValue(f) as NotifyIcon : null;
                if (tray != null && tray.ContextMenuStrip != null) Retext(tray.ContextMenuStrip.Items);
                f.Text = T("MadCatEQ Seletor de Slots");
                FieldInfo lt = f.GetType().GetField("lastTrayMode", BindingFlags.Instance | BindingFlags.NonPublic);
                if (lt != null) lt.SetValue(f, -2);     // força o texto da bandeja a ser refeito
                MethodInfo ui = f.GetType().GetMethod("Ui", BindingFlags.Instance | BindingFlags.NonPublic);
                if (ui != null) ui.Invoke(f, null);
                f.Invalidate();
            }
            catch { }
        }

        static void Retext(ToolStripItemCollection items)
        {
            foreach (ToolStripItem i in items)
            {
                if (i is ToolStripSeparator) continue;
                if ((i.Tag as string) == "mcLang") { i.Text = Lang == "en" ? "Português" : "English"; continue; }
                string pt = Back(i.Text);
                // slots: "A · Lilás  ✓" — o texto é refeito ao abrir o menu
                i.Text = T(pt);
            }
        }

        // resposta de /mc/names: o app (HTML) abre no idioma do seletor
        public static string AddLang(string s)
        {
            return s + (s.Length > 0 ? "&" : "") + "lang=" + Lang;
        }

        public static int[] Arr4(int a, int b, int c, int d)
        {
            int[] r = new int[4]; r[0] = a; r[1] = b; r[2] = c; r[3] = d; return r;
        }

        // ---------------- cores dos slots por DAC ----------------
        // K.SC/K.SN são lidos na hora de desenhar: ao abrir uma DAC, o programa reescreve o conteúdo deles com a ordem
        // de cores dela (pal[m] = cor do modo m: 0 lilás, 1 azul, 2 verde, 3 vermelho). pal nulo = ordem padrão (AM02/JM12).
        // KZ M2 MadCat: modos 0..3 = lilás, verde, vermelho, azul.
        static System.Drawing.Color[] C0;
        static string[] N0;
        public static void Pal(int[] pal, System.Drawing.Color[] sc, string[] sn)
        {
            if (C0 == null) { C0 = (System.Drawing.Color[])sc.Clone(); N0 = (string[])sn.Clone(); }
            for (int m = 0; m < 4; m++)
            {
                int c = pal != null && m < pal.Length ? pal[m] : m;
                if (c < 0 || c > 3) c = m;
                sc[m] = C0[c]; sn[m] = N0[c];
            }
        }

        // ---------------- HTML do app ----------------
        // Ordem: MadCatEQ.html ao lado do exe (para testes) > versão mais recente do site (GitHub Pages,
        // guardada em cache) > cache > cópia embutida no exe (a do momento do build).
        const string URL = "https://madcataudiolab.github.io/MadCatEQ/index.html";

        static bool Ok(byte[] b)
        {
            if (b == null || b.Length < 100000) return false;
            string head = Encoding.UTF8.GetString(b, 0, 300);
            int k = 0;
            while (k < head.Length && (head[k] == '﻿' || char.IsWhiteSpace(head[k]))) k++;
            head = head.Substring(k);
            return head.StartsWith("<!DOCTYPE html", StringComparison.OrdinalIgnoreCase) && Encoding.UTF8.GetString(b).Contains("MadCatEQ");
        }

        public static byte[] Html()
        {
            try
            {
                string local = Path.Combine(Path.GetDirectoryName(Application.ExecutablePath), "MadCatEQ.html");
                if (File.Exists(local)) return File.ReadAllBytes(local);
            }
            catch { }
            string cache = Path.Combine(Dir(), "MadCatEQ.html"), etagF = Path.Combine(Dir(), "MadCatEQ.etag");
            try
            {
                try { ServicePointManager.SecurityProtocol |= (SecurityProtocolType)3072; } catch { }   // TLS 1.2
                HttpWebRequest rq = (HttpWebRequest)WebRequest.Create(URL);
                rq.Timeout = 5000; rq.ReadWriteTimeout = 8000;
                rq.UserAgent = "MadCatEQ-Seletor";
                rq.AutomaticDecompression = DecompressionMethods.GZip | DecompressionMethods.Deflate;
                if (File.Exists(cache) && File.Exists(etagF)) { string et = File.ReadAllText(etagF).Trim(); if (et.Length > 0) rq.Headers["If-None-Match"] = et; }
                using (HttpWebResponse rs = (HttpWebResponse)rq.GetResponse())
                using (Stream st = rs.GetResponseStream())
                using (MemoryStream ms = new MemoryStream())
                {
                    st.CopyTo(ms);
                    byte[] b = ms.ToArray();
                    if (Ok(b))
                    {
                        Directory.CreateDirectory(Dir());
                        File.WriteAllBytes(cache, b);
                        try { File.WriteAllText(etagF, rs.Headers["ETag"] ?? ""); } catch { }
                        Log.W("app: versão do site baixada (" + b.Length + " bytes)");
                        return b;
                    }
                }
            }
            catch (WebException e)
            {
                HttpWebResponse r = e.Response as HttpWebResponse;
                if (r == null || r.StatusCode != HttpStatusCode.NotModified) Log.W("app: site indisponível (" + e.Message + "), usando a cópia guardada");
            }
            catch (Exception e) { Log.W("app: falha ao baixar (" + e.Message + ")"); }
            try { if (File.Exists(cache)) { byte[] b = File.ReadAllBytes(cache); if (Ok(b)) return b; } } catch { }
            using (Stream s = Assembly.GetExecutingAssembly().GetManifestResourceStream("app.html"))
            using (MemoryStream m = new MemoryStream()) { s.CopyTo(m); return m.ToArray(); }
        }
    }

    // assinatura do Log do programa principal (só para compilar; o enxerto usa o Log original)
    internal static class Log { public static void W(string s) { } }
}
