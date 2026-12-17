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
	internal class HotkeyDialog : Form
	{
		private readonly KeyBox[] boxes = new KeyBox[4];

		private readonly Label msg;

		public int[] Mods = new int[4];

		public int[] Vks = new int[4];

		public string BootOnExit;

		private readonly ComboBox cbBoot;

		public HotkeyDialog(Config cfg, Theme th, float S, Icon ic)
		{
			Text = "Configurações";
			base.Icon = ic;
			base.FormBorderStyle = FormBorderStyle.FixedDialog;
			base.MaximizeBox = false;
			base.MinimizeBox = false;
			base.StartPosition = FormStartPosition.CenterParent;
			base.ShowInTaskbar = false;
			BackColor = th.Bg;
			ForeColor = th.Fg;
			Font = new Font("Segoe UI", 9.5f);
			base.AutoScaleMode = AutoScaleMode.None;
			int num = (int)(330f * S);
			int num2 = (int)(40f * S);
			int num3 = (int)(14f * S);
			Label value = new Label
			{
				Text = "Clique no campo e pressione a combinação.\nDel = sem atalho.",
				ForeColor = th.Mut,
				AutoSize = false,
				Bounds = new Rectangle((int)(16f * S), num3, num - (int)(32f * S), (int)(38f * S))
			};
			base.Controls.Add(value);
			num3 += (int)(44f * S);
			for (int j = 0; j < 4; j++)
			{
				int i = j;
				Panel dot = new Panel
				{
					Bounds = new Rectangle((int)(16f * S), num3 + (int)(8f * S), (int)(18f * S), (int)(18f * S))
				};
				dot.Paint += delegate(object a, PaintEventArgs e)
				{
					e.Graphics.SmoothingMode = SmoothingMode.AntiAlias;
					using (SolidBrush brush = new SolidBrush(K.SC[i]))
					{
						e.Graphics.FillEllipse(brush, 0, 0, dot.Width - 1, dot.Height - 1);
					}
				};
				base.Controls.Add(dot);
				base.Controls.Add(new Label
				{
					Text = K.SK[j] + " · " + K.SN[j],
					AutoSize = false,
					TextAlign = ContentAlignment.MiddleLeft,
					Bounds = new Rectangle((int)(42f * S), num3, (int)(110f * S), (int)(34f * S))
				});
				KeyBox keyBox = new KeyBox
				{
					Bounds = new Rectangle((int)(156f * S), num3 + (int)(4f * S), num - (int)(172f * S), (int)(26f * S)),
					BackColor = ((!th.Dark) ? Color.White : K.Hex("#1e1e1e")),
					ForeColor = th.Fg,
					BorderStyle = BorderStyle.FixedSingle
				};
				keyBox.Set(cfg.Mods[j], cfg.Vks[j]);
				keyBox.Changed = delegate
				{
					Check();
				};
				boxes[j] = keyBox;
				base.Controls.Add(keyBox);
				num3 += num2;
			}
			msg = new Label
			{
				AutoSize = false,
				ForeColor = K.Hex("#d6403a"),
				Bounds = new Rectangle((int)(16f * S), num3, num - (int)(32f * S), (int)(22f * S))
			};
			base.Controls.Add(msg);
			num3 += (int)(26f * S);
			base.Controls.Add(new Label
			{
				Text = "Ao sair: iniciar a DAC com o último perfil selecionado?",
				AutoSize = false,
				Bounds = new Rectangle((int)(16f * S), num3, num - (int)(32f * S), (int)(40f * S))
			});
			num3 += (int)(42f * S);
			cbBoot = new ComboBox
			{
				DropDownStyle = ComboBoxStyle.DropDownList,
				FlatStyle = FlatStyle.Flat,
				BackColor = ((!th.Dark) ? Color.White : K.Hex("#1e1e1e")),
				ForeColor = th.Fg,
				Bounds = new Rectangle((int)(16f * S), num3, num - (int)(32f * S), (int)(26f * S))
			};
			cbBoot.Items.AddRange(new object[3] { "Perguntar ao sair", "Sim, sempre (sem perguntar)", "Não, nunca (sem perguntar)" });
			cbBoot.SelectedIndex = ((cfg.BootOnExit == "yes") ? 1 : ((cfg.BootOnExit == "no") ? 2 : 0));
			base.Controls.Add(cbBoot);
			num3 += (int)(40f * S);
			Func<string, Button> obj = (string t) => new Button
			{
				Text = t,
				FlatStyle = FlatStyle.Flat,
				BackColor = th.Bg,
				ForeColor = th.Fg,
				Height = (int)(30f * S),
				Width = (int)(90f * S)
			};
			Button button = obj("Padrão");
			Button button2 = obj("Cancelar");
			Button button3 = obj("Salvar");
			Button[] array = new Button[3] { button, button2, button3 };
			for (int k = 0; k < array.Length; k++)
			{
				array[k].FlatAppearance.BorderColor = th.Bd;
			}
			button3.BackColor = th.Ac;
			button3.ForeColor = th.Acf;
			button3.FlatAppearance.BorderColor = th.Ac;
			button.Location = new Point((int)(16f * S), num3);
			button3.Location = new Point(num - (int)(16f * S) - button3.Width, num3);
			button2.Location = new Point(button3.Left - (int)(8f * S) - button2.Width, num3);
			button.Click += delegate
			{
				for (int m = 0; m < 4; m++)
				{
					boxes[m].Set(Config.DefMods[m], Config.DefVks[m]);
				}
				cbBoot.SelectedIndex = 0;
				Check();
			};
			button2.Click += delegate
			{
				DialogResult = DialogResult.Cancel;
			};
			button3.Click += delegate
			{
				if (Check())
				{
					for (int l = 0; l < 4; l++)
					{
						Mods[l] = boxes[l].Mods;
						Vks[l] = boxes[l].Vk;
					}
					BootOnExit = ((cbBoot.SelectedIndex == 1) ? "yes" : ((cbBoot.SelectedIndex != 2) ? "ask" : "no"));
					DialogResult = DialogResult.OK;
				}
			};
			base.Controls.AddRange(new Control[3] { button, button2, button3 });
			base.CancelButton = button2;
			base.ClientSize = new Size(num, num3 + button3.Height + (int)(16f * S));
			if (!th.Dark)
			{
				return;
			}
			base.Load += delegate
			{
				int v = 1;
				try
				{
					if (Native.DwmSetWindowAttribute(Handle, 20, ref v, 4) != 0)
					{
						Native.DwmSetWindowAttribute(Handle, 19, ref v, 4);
					}
				}
				catch
				{
				}
			};
		}

		private bool Check()
		{
			for (int i = 0; i < 4; i++)
			{
				for (int j = i + 1; j < 4; j++)
				{
					if (boxes[i].Vk != 0 && boxes[i].Vk == boxes[j].Vk && boxes[i].Mods == boxes[j].Mods)
					{
						msg.Text = "Atalho repetido em " + K.SK[i] + " e " + K.SK[j] + ".";
						return false;
					}
				}
			}
			msg.Text = string.Empty;
			return true;
		}
	}
}
