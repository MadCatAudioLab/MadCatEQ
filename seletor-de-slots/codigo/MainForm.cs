using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;
using System.IO;
using System.Net;
using System.Net.Sockets;
using System.Reflection;
using System.Runtime.CompilerServices;
using System.Runtime.InteropServices;
using System.Text;
using System.Threading;
using System.Windows.Forms;
using Microsoft.Win32;
using Microsoft.Win32.SafeHandles;

namespace MadCat
{
	internal class MainForm : Form
	{
		private readonly float S;

		private Config cfg = Config.Load();

		private Theme th;

		private readonly Dac dac = new Dac();

		private readonly Worker work = new Worker();

		private readonly NotifyIcon tray = new NotifyIcon();

		private readonly ToolTip tip = new ToolTip
		{
			InitialDelay = 450,
			ReshowDelay = 200
		};

		private readonly Osd osd;

		private readonly Icon appIcon;

		private readonly Image catImg;

		private readonly System.Windows.Forms.Timer tick = new System.Windows.Forms.Timer();

		private readonly int showMsg;

		private bool exiting;

		private bool hideNoticeShown;

		private Font fTitle;

		private Font fName;

		private Font fSmall;

		private readonly object lk = new object();

		private volatile int mode = -1;

		private volatile bool connected;

		private string devName = string.Empty;

		private string hkErr = string.Empty;

		private string httpErr = string.Empty;

		private long lastSync = -100000L;

		private long lastOpenTry = -100000L;

		private long pendAt;

		private bool pageDev;

		private bool pageReady;

		private bool pageBye = true;

		private int pendSel = -1;

		private RectangleF rSun;

		private RectangleF rMoon;

		private RectangleF rGear;

		private RectangleF rCat;

		private readonly RectangleF[] rRow = new RectangleF[4];

		private int hover = -99;

		private int lastTrayMode = -2;

		private bool lastTrayConn;

		private bool PageOpen
		{
			get
			{
				lock (lk)
				{
					return !pageBye && K.Now - lastSync < 90000;
				}
			}
		}

		private bool PageOwns
		{
			get
			{
				lock (lk)
				{
					return !pageBye && pageDev && K.Now - lastSync < 90000;
				}
			}
		}

		private bool PageFresh
		{
			get
			{
				lock (lk)
				{
					return !pageBye && pageDev && pageReady && K.Now - lastSync < 800;
				}
			}
		}

		public MainForm(bool startHidden)
		{
			using (Graphics graphics = Graphics.FromHwnd(IntPtr.Zero))
			{
				S = graphics.DpiX / 96f;
			}
			fTitle = new Font("Segoe UI", 12f, FontStyle.Bold);
			fName = new Font("Segoe UI", 10f, FontStyle.Bold);
			fSmall = new Font("Segoe UI", 8.5f);
			Font = new Font("Segoe UI", 9f);
			base.AutoScaleMode = AutoScaleMode.None;
			Assembly executingAssembly = Assembly.GetExecutingAssembly();
			try
			{
				using (Stream stream = executingAssembly.GetManifestResourceStream("app.ico"))
				{
					appIcon = new Icon(stream);
				}
			}
			catch
			{
				appIcon = SystemIcons.Application;
			}
			try
			{
				using (Stream stream2 = executingAssembly.GetManifestResourceStream("cat.png"))
				{
					catImg = Image.FromStream(stream2);
				}
			}
			catch
			{
				catImg = null;
			}
			base.Icon = appIcon;
			Text = "MadCatEQ Seletor de Slots";
			base.FormBorderStyle = FormBorderStyle.FixedSingle;
			base.MaximizeBox = false;
			DoubleBuffered = true;
			SetStyle(ControlStyles.UserPaint | ControlStyles.ResizeRedraw | ControlStyles.AllPaintingInWmPaint | ControlStyles.OptimizedDoubleBuffer, value: true);
			Layout0();
			base.StartPosition = FormStartPosition.Manual;
			Rectangle workingArea = Screen.PrimaryScreen.WorkingArea;
			Point point = new Point(cfg.X, cfg.Y);
			bool flag = false;
			Screen[] allScreens = Screen.AllScreens;
			for (int j = 0; j < allScreens.Length; j++)
			{
				if (allScreens[j].WorkingArea.Contains(new Point(point.X + 40, point.Y + 20)))
				{
					flag = true;
				}
			}
			base.Location = ((!flag) ? new Point(workingArea.Right - base.Width - 24, workingArea.Bottom - base.Height - 24) : point);
			osd = new Osd(S);
			try
			{
				showMsg = Native.RegisterWindowMessage("MadCatEQSeletor.Show");
			}
			catch
			{
				showMsg = -1;
			}
			ApplyTheme();
			tray.Text = "MadCatEQ Seletor de Slots";
			try
			{
				tray.Icon = Art.Dot(Color.Gray, on: false, 32);
			}
			catch
			{
				tray.Icon = appIcon;
			}
			tray.Visible = true;
			ContextMenuStrip menu = new ContextMenuStrip();
			menu.Items.Add("Mostrar", null, delegate
			{
				ShowMain();
			});
			menu.Items.Add("Abrir o app (editar)", null, delegate
			{
				OpenApp();
			});
			menu.Items.Add("Configurações…", null, delegate
			{
				ShowMain();
				EditHotkeys();
			});
			menu.Items.Add(new ToolStripSeparator());
			for (int k = 0; k < 4; k++)
			{
				int i = k;
				menu.Items.Add(K.SK[k] + " · " + K.SN[k], null, delegate
				{
					Select(i, fromKey: false);
				});
			}
			menu.Items.Add(new ToolStripSeparator());
			menu.Items.Add("Abrir o registro (diagnóstico)", null, delegate
			{
				try
				{
					Process.Start("notepad.exe", "\"" + Log.FilePath + "\"");
				}
				catch
				{
				}
			});
			menu.Items.Add("Sair", null, delegate
			{
				ExitApp();
			});
			menu.Opening += delegate
			{
				for (int l = 0; l < 4; l++)
				{
					menu.Items[4 + l].Text = K.SK[l] + " · " + SlotName(l) + ((mode != l) ? string.Empty : "  ✓");
				}
			};
			tray.ContextMenuStrip = menu;
			tray.MouseClick += delegate(object a, MouseEventArgs e)
			{
				if (e.Button == MouseButtons.Left)
				{
					if (Visible && WindowState != FormWindowState.Minimized)
					{
						Hide();
					}
					else
					{
						ShowMain();
					}
				}
			};
			Thread thread = new Thread(Serve);
			thread.IsBackground = true;
			thread.Name = "http";
			thread.Start();
			tick.Interval = 1500;
			tick.Tick += delegate
			{
				Tick();
			};
			tick.Start();
			work.Post(delegate
			{
				OpenFresh();
				Ui();
			});
			if (startHidden)
			{
				base.WindowState = FormWindowState.Minimized;
				base.ShowInTaskbar = false;
				base.Load += delegate
				{
					Hide();
					WindowState = FormWindowState.Normal;
					ShowInTaskbar = true;
				};
			}
		}

		private string SlotName(int m)
		{
			return K.SN[m];
		}

		private void Layout0()
		{
			float num = 300f * S;
			float num2 = 16f * S;
			float num3 = 28f * S;
			float y = 14f * S;
			rGear = new RectangleF(num - num2 - num3, y, num3, num3);
			rMoon = new RectangleF(rGear.X - 6f * S - num3, y, num3, num3);
			rSun = new RectangleF(rMoon.X - 6f * S - num3, y, num3, num3);
			float num4 = 58f * S;
			float num5 = 42f * S;
			for (int i = 0; i < 4; i++)
			{
				ref RectangleF reference = ref rRow[i];
				reference = new RectangleF(8f * S, num4, num - 16f * S, num5);
				num4 += num5;
			}
			rCat = new RectangleF(8f * S, num4 + 4f * S, num - 16f * S, 40f * S);
			base.ClientSize = new Size((int)num, (int)(rCat.Bottom + 36f * S));
		}

		protected override void OnHandleCreated(EventArgs e)
		{
			base.OnHandleCreated(e);
			RegisterAll();
			ApplyTitleBar();
		}

		private void ApplyTheme()
		{
			bool dark = cfg.Theme == "dark" || (cfg.Theme != "light" && Theme.SystemDark());
			th = Theme.Make(dark);
			BackColor = th.Bg;
			if (base.IsHandleCreated)
			{
				ApplyTitleBar();
			}
			Invalidate();
		}

		private void ApplyTitleBar()
		{
			if (th == null)
			{
				return;
			}
			int v = (th.Dark ? 1 : 0);
			try
			{
				if (Native.DwmSetWindowAttribute(base.Handle, 20, ref v, 4) != 0)
				{
					Native.DwmSetWindowAttribute(base.Handle, 19, ref v, 4);
				}
			}
			catch
			{
			}
		}

		private void RegisterAll()
		{
			List<string> list = new List<string>();
			for (int i = 0; i < 4; i++)
			{
				try
				{
					Native.UnregisterHotKey(base.Handle, 1 + i);
				}
				catch
				{
				}
				if (cfg.Vks[i] != 0)
				{
					bool flag = false;
					try
					{
						flag = Native.RegisterHotKey(base.Handle, 1 + i, cfg.Mods[i] | 0x4000, cfg.Vks[i]);
					}
					catch
					{
						flag = true;
					}
					if (!flag)
					{
						list.Add(Config.KeyText(cfg.Mods[i], cfg.Vks[i]));
						Log.W("atalho em uso: " + Config.KeyText(cfg.Mods[i], cfg.Vks[i]));
					}
				}
			}
			hkErr = ((list.Count != 0) ? ("Em uso por outro programa: " + string.Join(", ", list.ToArray())) : string.Empty);
			Invalidate();
		}

		private void UnregisterAll()
		{
			for (int i = 0; i < 4; i++)
			{
				try
				{
					Native.UnregisterHotKey(base.Handle, 1 + i);
				}
				catch
				{
				}
			}
		}

		private void EditHotkeys()
		{
			UnregisterAll();
			using (HotkeyDialog hotkeyDialog = new HotkeyDialog(cfg, th, S, appIcon))
			{
				if (hotkeyDialog.ShowDialog(this) == DialogResult.OK)
				{
					cfg.Mods = hotkeyDialog.Mods;
					cfg.Vks = hotkeyDialog.Vks;
					cfg.BootOnExit = hotkeyDialog.BootOnExit;
					cfg.Save();
				}
			}
			RegisterAll();
		}

		protected override void WndProc(ref Message m)
		{
			if (m.Msg == 786)
			{
				int num = m.WParam.ToInt32() - 1;
				Log.W("atalho do slot " + num);
				if (num >= 0 && num < 4)
				{
					Select(num, fromKey: true);
				}
			}
			else if (showMsg > 0 && m.Msg == showMsg)
			{
				ShowMain();
			}
			else
			{
				base.WndProc(ref m);
			}
		}

		private void Select(int m, bool fromKey)
		{
			if (PageFresh)
			{
				lock (lk)
				{
					pendSel = m;
					pendAt = K.Now;
				}
				mode = m;
				Ui();
			}
			else
			{
				work.Post(delegate
				{
					DoSelect(m);
				});
			}
			if (fromKey)
			{
				osd.Flash(K.SK[m] + " · " + SlotName(m), K.SC[m], th);
			}
		}

		private void DoSelect(int m)
		{
			for (int i = 0; i < 2; i++)
			{
				if (!dac.IsOpen && !OpenFresh())
				{
					connected = false;
					Ui();
					return;
				}
				try
				{
					dac.Xfer(K.R_MODE, K.C_WR, (uint)dac.P.Mode(m));
					connected = true;
					devName = dac.Name;
					mode = m;
					Ui();
					return;
				}
				catch (Exception ex)
				{
					Log.W("trocar para o slot " + m + ": " + ex.Message);
					dac.Close();
				}
			}
			connected = false;
			Ui();
		}

		private bool OpenFresh()
		{
			if (!dac.TryOpen())
			{
				return false;
			}
			devName = dac.Name;
			connected = true;
			try
			{
				uint num = dac.Xfer(dac.P.RamMode, K.C_MEM, 0u) & dac.P.ModeMask;
				if (num < 4)
				{
					mode = dac.P.Color((int)num);
					if (cfg.Boot != mode)
					{
						cfg.Boot = mode;
						cfg.Save();
					}
				}
			}
			catch
			{
			}
			return true;
		}

		private void PollMode()
		{
			if (!dac.IsOpen)
			{
				return;
			}
			try
			{
				uint num = dac.Xfer(dac.P.RamMode, K.C_MEM, 0u) & dac.P.ModeMask;
				if (num < 4)
				{
					mode = dac.P.Color((int)num);
				}
				connected = true;
			}
			catch
			{
				dac.Close();
				connected = false;
			}
		}

		private void Tick()
		{
			int late = -1;
			lock (lk)
			{
				if (pendSel >= 0 && K.Now - pendAt > 1000)
				{
					late = pendSel;
					pendSel = -1;
				}
			}
			if (late >= 0)
			{
				work.Post(delegate
				{
					DoSelect(late);
				});
			}
			if (work.Count > 0)
			{
				return;
			}
			if (PageOwns)
			{
				Ui();
				return;
			}
			work.Post(delegate
			{
				if (!dac.IsOpen && K.Now - lastOpenTry > 2500)
				{
					lastOpenTry = K.Now;
					if (!OpenFresh())
					{
						connected = false;
					}
				}
				PollMode();
				Ui();
			});
		}

		private void Ui()
		{
			if (base.IsDisposed)
			{
				return;
			}
			try
			{
				BeginInvoke((Action)delegate
				{
					UpdateTray();
					Invalidate();
				});
			}
			catch
			{
			}
		}

		private void UpdateTray()
		{
			bool flag = connected || PageOwns;
			int num = mode;
			if (num == lastTrayMode && flag == lastTrayConn)
			{
				return;
			}
			lastTrayMode = num;
			lastTrayConn = flag;
			try
			{
				Icon icon = tray.Icon;
				tray.Icon = ((!flag || num < 0) ? Art.Dot(Color.Gray, on: false, 32) : Art.Dot(K.SC[num], on: true, 32));
				if (icon != null && icon != appIcon)
				{
					icon.Dispose();
				}
			}
			catch
			{
			}
			string text = ((!flag || num < 0) ? "MadCatEQ Seletor de Slots — DAC desconectada" : ("MadCatEQ Seletor de Slots — " + K.SK[num] + " · " + SlotName(num)));
			tray.Text = ((text.Length <= 63) ? text : (text.Substring(0, 62) + "…"));
		}

		private void OpenApp()
		{
			if (httpErr != string.Empty)
			{
				MessageBox.Show(this, httpErr, "MadCatEQ Seletor de Slots", MessageBoxButtons.OK, MessageBoxIcon.Exclamation);
				return;
			}
			string text = "http://127.0.0.1:" + 47123 + "/";
			string[] array = new string[2] { "chrome.exe", "msedge.exe" };
			for (int i = 0; i < array.Length; i++)
			{
				string text2 = AppPath(array[i]);
				if (text2 != null && File.Exists(text2))
				{
					try
					{
						Process.Start(new ProcessStartInfo(text2, "--app=" + text)
						{
							UseShellExecute = false
						});
						return;
					}
					catch
					{
					}
				}
			}
			try
			{
				Process.Start(text);
			}
			catch (Exception ex)
			{
				MessageBox.Show(this, "Não consegui abrir o navegador: " + ex.Message, "MadCatEQ Seletor de Slots");
			}
		}

		private static string AppPath(string exe)
		{
			RegistryKey[] array = new RegistryKey[2]
			{
				Registry.CurrentUser,
				Registry.LocalMachine
			};
			foreach (RegistryKey registryKey in array)
			{
				try
				{
					using (RegistryKey registryKey2 = registryKey.OpenSubKey("SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\App Paths\\" + exe))
					{
						string text = ((registryKey2 != null) ? (registryKey2.GetValue(string.Empty) as string) : null);
						if (!string.IsNullOrEmpty(text))
						{
							return text.Trim(new char[1] { '"' });
						}
					}
				}
				catch
				{
				}
			}
			return null;
		}

		private void Serve()
		{
			TcpListener tcpListener;
			try
			{
				tcpListener = new TcpListener(IPAddress.Loopback, 47123);
				tcpListener.Start();
			}
			catch (Exception ex)
			{
				Log.W("porta " + 47123 + ": " + ex.Message);
				httpErr = "A porta " + 47123 + " está ocupada (outro MadCatEQ Seletor de Slots aberto?). Não dá para abrir o app pelo gatinho.";
				Ui();
				return;
			}
			while (true)
			{
				try
				{
					TcpClient c = tcpListener.AcceptTcpClient();
					ThreadPool.QueueUserWorkItem(delegate
					{
						HandleHttp(c);
					});
				}
				catch
				{
					Thread.Sleep(200);
				}
			}
		}

		private static Dictionary<string, string> ParseForm(string s)
		{
			Dictionary<string, string> dictionary = new Dictionary<string, string>();
			string[] array = (s ?? string.Empty).Split(new char[1] { '&' });
			foreach (string text in array)
			{
				if (text.Length != 0)
				{
					int num = text.IndexOf('=');
					string text2 = ((num >= 0) ? text.Substring(0, num) : text);
					string text3 = ((num >= 0) ? text.Substring(num + 1) : string.Empty);
					try
					{
						dictionary[Uri.UnescapeDataString(text2.Replace('+', ' '))] = Uri.UnescapeDataString(text3.Replace('+', ' '));
					}
					catch
					{
					}
				}
			}
			return dictionary;
		}

		private void HandleHttp(TcpClient c)
		{
			try
			{
				using (c)
				{
					c.ReceiveTimeout = 3000;
					c.SendTimeout = 3000;
					NetworkStream stream = c.GetStream();
					List<byte> list = new List<byte>();
					int num;
					while ((num = stream.ReadByte()) >= 0)
					{
						list.Add((byte)num);
						int count = list.Count;
						if (count >= 4 && list[count - 4] == 13 && list[count - 3] == 10 && list[count - 2] == 13 && list[count - 1] == 10)
						{
							break;
						}
						if (count > 16384)
						{
							return;
						}
					}
					string[] array = Encoding.ASCII.GetString(list.ToArray()).Split(new string[1] { "\r\n" }, StringSplitOptions.None);
					string[] array2 = array[0].Split(new char[1] { ' ' });
					if (array2.Length < 2)
					{
						return;
					}
					string text = array2[0];
					string text2 = array2[1];
					int num2 = text2.IndexOf('?');
					if (num2 >= 0)
					{
						text2 = text2.Substring(0, num2);
					}
					Dictionary<string, string> dictionary = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
					for (int i = 1; i < array.Length; i++)
					{
						int num3 = array[i].IndexOf(':');
						if (num3 > 0)
						{
							dictionary[array[i].Substring(0, num3).Trim()] = array[i].Substring(num3 + 1).Trim();
						}
					}
					string text3 = "127.0.0.1:" + 47123;
					if (!dictionary.TryGetValue("Host", out var value) || value != text3)
					{
						Send(stream, 403, "text/plain", "host");
						return;
					}
					if (dictionary.TryGetValue("Origin", out var value2) && value2 != "http://" + text3)
					{
						Send(stream, 403, "text/plain", "origin");
						return;
					}
					int result = 0;
					if (dictionary.TryGetValue("Content-Length", out var value3))
					{
						int.TryParse(value3, out result);
					}
					if (result > 65536)
					{
						return;
					}
					byte[] array3 = new byte[result];
					int j;
					int num4;
					for (j = 0; j < result; j += num4)
					{
						num4 = stream.Read(array3, j, result - j);
						if (num4 <= 0)
						{
							break;
						}
					}
					string @string = Encoding.UTF8.GetString(array3, 0, j);
					if (text == "GET" && (text2 == "/" || text2 == "/index.html"))
					{
						Send(stream, 200, "text/html; charset=utf-8", Html());
						return;
					}
					if (text == "GET" && text2 == "/favicon.ico")
					{
						using (MemoryStream memoryStream = new MemoryStream())
						{
							appIcon.Save(memoryStream);
							SendBytes(stream, 200, "image/x-icon", memoryStream.ToArray());
							return;
						}
					}
					if (text == "GET" && text2 == "/mc/names")
					{
						StringBuilder stringBuilder = new StringBuilder();
						for (int k = 0; k < 4; k++)
						{
							stringBuilder.Append(((k <= 0) ? string.Empty : "&") + "n" + k + "=" + Uri.EscapeDataString(cfg.Names[k] ?? string.Empty));
						}
						if (cfg.Boot >= 0)
						{
							stringBuilder.Append("&boot=" + dac.P.Mode(cfg.Boot));
						}
						Send(stream, 200, "text/plain; charset=utf-8", stringBuilder.ToString());
					}
					else if (text == "POST" && text2 == "/mc/sync")
					{
						Send(stream, 200, "text/plain", Sync(ParseForm(@string)));
					}
					else if (text == "POST" && text2 == "/mc/bye")
					{
						lock (lk)
						{
							pageBye = true;
						}
						Ui();
						Send(stream, 200, "text/plain", "ok");
					}
					else
					{
						Send(stream, 404, "text/plain", "não encontrado");
					}
				}
			}
			catch
			{
			}
		}

		private string Sync(Dictionary<string, string> f)
		{
			int result = -1;
			string value;
			bool flag = f.TryGetValue("dev", out value) && value == "1";
			bool flag2 = f.TryGetValue("ready", out value) && value == "1";
			// o app fala em slots da DAC (modo do firmware); o Seletor guarda a cor
			if (f.TryGetValue("mode", out value) && int.TryParse(value, out result))
			{
				result = dac.P.Color(result);
			}
			if (f.TryGetValue("boot", out value) && int.TryParse(value, out var result2) && result2 >= 0 && result2 < 4 && (result2 = dac.P.Color(result2)) != cfg.Boot)
			{
				cfg.Boot = result2;
				cfg.Save();
			}
			int num = -1;
			lock (lk)
			{
				lastSync = K.Now;
				pageBye = false;
				pageDev = flag;
				pageReady = flag2;
				if (pendSel >= 0 && flag2)
				{
					num = pendSel;
					pendSel = -1;
				}
			}
			if (flag)
			{
				connected = true;
			}
			if (flag2 && result >= 0 && result < 4 && num < 0)
			{
				mode = result;
			}
			string[] array = new string[4];
			bool flag3 = false;
			for (int i = 0; i < 4; i++)
			{
				array[i] = ((!f.TryGetValue("n" + i, out value)) ? string.Empty : value);
				if (array[i] != (cfg.Names[i] ?? string.Empty))
				{
					flag3 = true;
				}
			}
			if (flag3)
			{
				cfg.Names = array;
				cfg.Save();
				lastTrayMode = -2;
			}
			Ui();
			return "sel=" + ((num < 0) ? num : dac.P.Mode(num));
		}

		private static byte[] Html()
		{
			try
			{
				string path = Path.Combine(Path.GetDirectoryName(Application.ExecutablePath), "MadCatEQ_KZ_AM02.html");
				if (File.Exists(path))
				{
					return File.ReadAllBytes(path);
				}
			}
			catch
			{
			}
			using (Stream stream = Assembly.GetExecutingAssembly().GetManifestResourceStream("app.html"))
			{
				using (MemoryStream memoryStream = new MemoryStream())
				{
					stream.CopyTo(memoryStream);
					return memoryStream.ToArray();
				}
			}
		}

		private static void Send(Stream s, int code, string type, string text)
		{
			SendBytes(s, code, type, Encoding.UTF8.GetBytes(text));
		}

		private static void Send(Stream s, int code, string type, byte[] data)
		{
			SendBytes(s, code, type, data);
		}

		private static void SendBytes(Stream s, int code, string type, byte[] data)
		{
			string text;
			switch (code)
			{
			case 200:
				text = "OK";
				break;
			case 403:
				text = "Forbidden";
				break;
			default:
				text = "Not Found";
				break;
			}
			string text2 = text;
			string s2 = "HTTP/1.1 " + code + " " + text2 + "\r\nContent-Type: " + type + "\r\nContent-Length: " + data.Length + "\r\nCache-Control: no-store\r\nConnection: close\r\n\r\n";
			byte[] bytes = Encoding.ASCII.GetBytes(s2);
			s.Write(bytes, 0, bytes.Length);
			s.Write(data, 0, data.Length);
			s.Flush();
		}

		private void ShowMain()
		{
			Show();
			if (base.WindowState == FormWindowState.Minimized)
			{
				base.WindowState = FormWindowState.Normal;
			}
			Activate();
			try
			{
				Native.SetForegroundWindow(base.Handle);
			}
			catch
			{
			}
		}

		private void ExitApp()
		{
			int num = mode;
			if ((connected || PageOwns) && num >= 0 && num < 4 && cfg.BootOnExit != "no")
			{
				bool flag = cfg.BootOnExit == "yes";
				if (!flag)
				{
					using (BootAskDialog bootAskDialog = new BootAskDialog(th, S, appIcon, num, SlotName(num)))
					{
						DialogResult dialogResult = bootAskDialog.ShowDialog((!base.Visible) ? null : this);
						if (dialogResult == DialogResult.Cancel)
						{
							return;
						}
						flag = dialogResult == DialogResult.Yes;
						if (bootAskDialog.DontAsk)
						{
							cfg.BootOnExit = ((!flag) ? "no" : "yes");
							cfg.Save();
						}
					}
				}
				if (flag)
				{
					string err = null;
					ManualResetEvent done = new ManualResetEvent(initialState: false);
					Cursor = Cursors.WaitCursor;
					work.Post(delegate
					{
						try
						{
							err = SetBoot();
						}
						catch (Exception ex)
						{
							err = ex.Message;
						}
						finally
						{
							done.Set();
						}
					});
					while (!done.WaitOne(50))
					{
						Application.DoEvents();
					}
					Cursor = Cursors.Default;
					if (err != null && MessageBox.Show((!base.Visible) ? null : this, "Não deu para gravar o slot de início: " + err + "\n\nSair assim mesmo?", "MadCatEQ Seletor de Slots", MessageBoxButtons.YesNo, MessageBoxIcon.Exclamation) != DialogResult.Yes)
					{
						return;
					}
				}
			}
			exiting = true;
			Close();
		}

		private string SetBoot()
		{
			if (!dac.IsOpen && !dac.TryOpen())
			{
				return "DAC não encontrada";
			}
			DevProfile p = dac.P;
			Func<uint, uint> func = (uint a) => dac.Xfer(a, K.C_MEM, 0u);
			Func<uint, uint> rd = (uint r) => dac.Xfer(r, K.C_RD, 0u);
			Action<uint, uint> wr = delegate(uint r, uint v)
			{
				dac.Xfer(r, K.C_WR, v);
			};
			int num = (int)(func(p.RamMode) & p.ModeMask);
			if (num > 3)
			{
				return "modo inválido";
			}
			uint[] sw = new uint[40];
			uint sgt;
			if (func(p.FlMcq) == 827409229)
			{
				sgt = func(p.FlMcq + 4);
				for (uint num2 = 0u; num2 < 40; num2++)
				{
					sw[num2] = func(p.FlMcq + 8 + 4 * num2);
				}
			}
			else
			{
				sgt = func(p.FlGt);
				for (uint num3 = 0u; num3 < 40; num3++)
				{
					sw[num3] = func(p.FlPre + 4 * num3);
				}
				if (p.RedQuirk && func(0x82000u) == 977749330)
				{
					for (uint num4 = 0u; num4 < 10; num4++)
					{
						sw[30 + num4] = func(532632 + 4 * num4);
					}
				}
			}
			uint gt = func(p.RamGt);
			uint[] rw = new uint[40];
			for (uint num5 = 0u; num5 < 40; num5++)
			{
				rw[num5] = func(p.RamPre + 4 * num5);
			}
			Func<int, bool> func2 = delegate(int o)
			{
				if (((gt >> 8 * o) & 0xFF) != ((sgt >> 8 * o) & 0xFF))
				{
					return false;
				}
				for (int l = 0; l < 10; l++)
				{
					if (rw[10 * o + l] != sw[10 * o + l])
					{
						return false;
					}
				}
				return true;
			};
			bool enOk = false;
			Action<int> action = delegate(int o)
			{
				for (int k = 0; k < 10; k++)
				{
					if (rw[10 * o + k] != sw[10 * o + k])
					{
						if (!enOk)
						{
							uint num9 = rd(36u);
							if ((num9 & 1) == 0)
							{
								wr(36u, num9 | 1u);
							}
							enOk = true;
						}
						wr((uint)(38 + k), sw[10 * o + k]);
						rw[10 * o + k] = sw[10 * o + k];
					}
				}
				uint num10 = (sgt >> 8 * o) & 0xFFu;
				if (((gt >> 8 * o) & 0xFF) != num10)
				{
					uint num11 = rd(102u);
					wr(102u, (num11 & 0xFFFF0000u) | 0x200u | num10);
					gt = (gt & (uint)(~(255 << 8 * o))) | (num10 << 8 * o);
				}
			};
			int num6 = num;
			for (int i = 0; i < 4; i++)
			{
				if (i != num && !func2(i))
				{
					wr(240u, (uint)i);
					num6 = i;
					Thread.Sleep(400);
					action(i);
				}
			}
			if (num6 != num)
			{
				wr(240u, (uint)num);
				Thread.Sleep(400);
			}
			if (!func2(num))
			{
				action(num);
			}
			if ((func(p.RamMode) & p.ModeMask) != num)
			{
				return "a DAC não ficou no slot certo; nada foi gravado";
			}
			uint num7 = func(p.RamGt);
			for (int j = 0; j < 4; j++)
			{
				if (((num7 >> 8 * j) & 0xFF) != ((sgt >> 8 * j) & 0xFF))
				{
					return "a memória da DAC não bateu; nada foi gravado";
				}
			}
			for (uint num8 = 0u; num8 < 40; num8++)
			{
				if (func(p.RamPre + 4 * num8) != sw[num8])
				{
					return "a memória da DAC não bateu; nada foi gravado";
				}
			}
			try
			{
				dac.Xfer(0u, K.C_SAVE, 0u);
			}
			catch
			{
			}
			cfg.Boot = p.Color(num);
			cfg.Save();
			dac.Close();
			return null;
		}

		protected override void OnFormClosing(FormClosingEventArgs e)
		{
			if (!exiting && e.CloseReason == CloseReason.UserClosing)
			{
				e.Cancel = true;
				Hide();
				if (!hideNoticeShown)
				{
					hideNoticeShown = true;
					tray.ShowBalloonTip(2500, "MadCatEQ Seletor de Slots", "Continua na bandeja. Os atalhos seguem ativos.", ToolTipIcon.Info);
				}
				return;
			}
			if (base.WindowState == FormWindowState.Normal)
			{
				cfg.X = base.Location.X;
				cfg.Y = base.Location.Y;
			}
			cfg.Save();
			UnregisterAll();
			tray.Visible = false;
			dac.Close();
			base.OnFormClosing(e);
		}

		protected override void OnLocationChanged(EventArgs e)
		{
			base.OnLocationChanged(e);
			if (base.Visible && base.WindowState == FormWindowState.Normal)
			{
				cfg.X = base.Location.X;
				cfg.Y = base.Location.Y;
			}
		}

		private int HitTest(Point p)
		{
			for (int i = 0; i < 4; i++)
			{
				if (rRow[i].Contains(p))
				{
					return i;
				}
			}
			if (rSun.Contains(p))
			{
				return 10;
			}
			if (rMoon.Contains(p))
			{
				return 11;
			}
			if (rGear.Contains(p))
			{
				return 12;
			}
			if (new RectangleF(rCat.X, rCat.Y, 170f * S, rCat.Height).Contains(p))
			{
				return 13;
			}
			return -99;
		}

		protected override void OnMouseMove(MouseEventArgs e)
		{
			int num = HitTest(e.Location);
			if (num == hover)
			{
				return;
			}
			hover = num;
			Cursor = ((num != -99) ? Cursors.Hand : Cursors.Default);
			Invalidate();
			string caption = null;
			if (num >= 0 && num < 4)
			{
				caption = "Ativar o slot " + K.SK[num] + " (" + K.SN[num] + ")" + ((cfg.Vks[num] == 0) ? string.Empty : ("\nAtalho: " + Config.KeyText(cfg.Mods[num], cfg.Vks[num])));
			}
			else
			{
				switch (num)
				{
				case 10:
					caption = "Modo claro";
					break;
				case 11:
					caption = "Modo escuro";
					break;
				case 12:
					caption = "Configurações (atalhos e ao sair)";
					break;
				case 13:
					caption = "Abrir o MadCatEQ para editar os presets";
					break;
				}
			}
			tip.SetToolTip(this, caption);
		}

		protected override void OnMouseLeave(EventArgs e)
		{
			base.OnMouseLeave(e);
			hover = -99;
			Cursor = Cursors.Default;
			tip.SetToolTip(this, null);
			Invalidate();
		}

		protected override void OnMouseClick(MouseEventArgs e)
		{
			if (e.Button != MouseButtons.Left)
			{
				return;
			}
			int num = HitTest(e.Location);
			if (num >= 0 && num < 4)
			{
				Select(num, fromKey: false);
				return;
			}
			switch (num)
			{
			case 10:
				cfg.Theme = "light";
				cfg.Save();
				ApplyTheme();
				break;
			case 11:
				cfg.Theme = "dark";
				cfg.Save();
				ApplyTheme();
				break;
			case 12:
				EditHotkeys();
				break;
			case 13:
				OpenApp();
				break;
			}
		}

		protected override void OnPaint(PaintEventArgs e)
		{
			Graphics graphics = e.Graphics;
			graphics.SmoothingMode = SmoothingMode.AntiAlias;
			graphics.PixelOffsetMode = PixelOffsetMode.HighQuality;
			graphics.Clear(th.Bg);
			if (catImg != null)
			{
				float num = (float)base.ClientSize.Width * 0.86f;
				float num2 = num * (float)catImg.Height / (float)catImg.Width;
				if (num2 > (float)base.ClientSize.Height * 0.8f)
				{
					num2 = (float)base.ClientSize.Height * 0.8f;
					num = num2 * (float)catImg.Width / (float)catImg.Height;
				}
				Rectangle destRect = new Rectangle((int)(((float)base.ClientSize.Width - num) / 2f), (int)(((float)base.ClientSize.Height - num2) / 2f + 14f * S), (int)num, (int)num2);
				float num3 = ((!th.Dark) ? 0f : 1f);
				float num4 = ((!th.Dark) ? 0.11f : 0.1f);
				ColorMatrix colorMatrix = new ColorMatrix(new float[5][]
				{
					new float[5],
					new float[5],
					new float[5],
					new float[5] { 0f, 0f, 0f, num4, 0f },
					new float[5] { num3, num3, num3, 0f, 1f }
				});
				using (ImageAttributes imageAttributes = new ImageAttributes())
				{
					imageAttributes.SetColorMatrix(colorMatrix);
					graphics.DrawImage(catImg, destRect, 0, 0, catImg.Width, catImg.Height, GraphicsUnit.Pixel, imageAttributes);
				}
			}
			TextRenderer.DrawText(graphics, "MadCatEQ", fTitle, new Point((int)(16f * S), (int)(16f * S)), th.Fg, TextFormatFlags.NoPrefix);
			bool dark = th.Dark;
			DrawRoundBtn(graphics, rSun, !dark, hover == 10);
			Art.Sun(graphics, Inset(rSun, 6f * S), dark ? th.Fg : th.Acf, 1.8f * S);
			DrawRoundBtn(graphics, rMoon, dark, hover == 11);
			Art.Moon(graphics, Inset(rMoon, 6f * S), (!dark) ? th.Fg : th.Acf, 1.8f * S);
			DrawRoundBtn(graphics, rGear, on: false, hover == 12);
			Art.Gear(graphics, Inset(rGear, 5.5f * S), th.Fg, 1.6f * S);
			bool flag = connected || PageOwns;
			for (int i = 0; i < 4; i++)
			{
				RectangleF r = rRow[i];
				if (hover == i)
				{
					using (SolidBrush brush = new SolidBrush(th.Gr))
					{
						using (GraphicsPath path = Art.Round(r, 10f * S))
						{
							graphics.FillPath(brush, path);
						}
					}
				}
				float num5 = 26f * S;
				float num6 = r.X + 8f * S + num5 / 2f;
				float num7 = r.Y + r.Height / 2f;
				bool flag2 = flag && mode == i;
				if (flag2)
				{
					using (SolidBrush brush2 = new SolidBrush(Color.FromArgb(60, K.SC[i])))
					{
						graphics.FillEllipse(brush2, num6 - num5 / 2f - 4f * S, num7 - num5 / 2f - 4f * S, num5 + 8f * S, num5 + 8f * S);
					}
					using (SolidBrush brush3 = new SolidBrush(K.SC[i]))
					{
						graphics.FillEllipse(brush3, num6 - num5 / 2f, num7 - num5 / 2f, num5, num5);
					}
				}
				else
				{
					using (Pen pen = new Pen(K.SC[i], 2.4f * S))
					{
						graphics.DrawEllipse(pen, num6 - num5 / 2f + 1.2f * S, num7 - num5 / 2f + 1.2f * S, num5 - 2.4f * S, num5 - 2.4f * S);
					}
				}
				string text = Config.KeyText(cfg.Mods[i], cfg.Vks[i]);
				TextRenderer.DrawText(graphics, text, flag2 ? fName : Font, new Rectangle((int)(r.X + 46f * S), (int)r.Y, (int)(r.Right - 8f * S) - (int)(r.X + 46f * S), (int)r.Height), flag2 ? K.SC[i] : th.Mut, TextFormatFlags.VerticalCenter | TextFormatFlags.SingleLine | TextFormatFlags.NoPrefix | TextFormatFlags.EndEllipsis);
			}
			RectangleF rectangleF = rCat;
			float num8 = 30f * S;
			float num9 = rectangleF.X + 8f * S + 13f * S;
			float num10 = rectangleF.Y + rectangleF.Height / 2f;
			if (hover == 13)
			{
				using (SolidBrush brush4 = new SolidBrush(th.Gr))
				{
					using (GraphicsPath path2 = Art.Round(new RectangleF(rectangleF.X, rectangleF.Y, 170f * S, rectangleF.Height), 10f * S))
					{
						graphics.FillPath(brush4, path2);
					}
				}
			}
			Art.Cat(graphics, new RectangleF(num9 - num8 / 2f, num10 - num8 / 2f, num8, num8), (hover != 13) ? th.Mut : th.Fg, 1.7f * S);
			TextRenderer.DrawText(graphics, "Editar no app", Font, new Rectangle((int)(rectangleF.X + 46f * S), (int)rectangleF.Y, (int)(130f * S), (int)rectangleF.Height), (hover != 13) ? th.Mut : th.Fg, TextFormatFlags.VerticalCenter | TextFormatFlags.NoPrefix);
			string text2 = ((httpErr != string.Empty) ? ("Porta " + 47123 + " ocupada: o gatinho não abre o app.") : ((hkErr != string.Empty) ? hkErr : (PageOwns ? ("Editando no app" + ((!(devName != string.Empty)) ? string.Empty : (" · " + devName))) : ((!connected) ? "DAC desconectada" : devName))));
			bool flag3 = httpErr != string.Empty || hkErr != string.Empty;
			TextRenderer.DrawText(graphics, text2, fSmall, new Rectangle((int)(16f * S), (int)(rCat.Bottom + 4f * S), base.ClientSize.Width - (int)(32f * S), (int)(26f * S)), (!flag3) ? th.Mut : K.SC[3], TextFormatFlags.VerticalCenter | TextFormatFlags.SingleLine | TextFormatFlags.NoPrefix | TextFormatFlags.EndEllipsis);
		}

		private static RectangleF Inset(RectangleF r, float d)
		{
			return new RectangleF(r.X + d, r.Y + d, r.Width - 2f * d, r.Height - 2f * d);
		}

		private void DrawRoundBtn(Graphics g, RectangleF r, bool on, bool hov)
		{
			RectangleF rect = Inset(r, 0.5f * S);
			if (on)
			{
				using (SolidBrush brush = new SolidBrush(th.Ac))
				{
					g.FillEllipse(brush, rect);
					return;
				}
			}
			if (hov)
			{
				using (SolidBrush brush2 = new SolidBrush(th.Gr))
				{
					g.FillEllipse(brush2, rect);
				}
			}
			using (Pen pen = new Pen(th.Bd, 1f * S))
			{
				g.DrawEllipse(pen, rect);
			}
		}
	}
}
