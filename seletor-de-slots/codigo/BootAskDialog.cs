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
	internal class BootAskDialog : Form
	{
		private readonly CheckBox cb;

		public bool DontAsk => cb.Checked;

		public BootAskDialog(Theme th, float S, Icon ic, int m, string name)
		{
			Text = "MadCatEQ Seletor de Slots";
			base.Icon = ic;
			base.FormBorderStyle = FormBorderStyle.FixedDialog;
			base.MaximizeBox = false;
			base.MinimizeBox = false;
			base.StartPosition = FormStartPosition.CenterScreen;
			base.ShowInTaskbar = true;
			base.TopMost = true;
			BackColor = th.Bg;
			ForeColor = th.Fg;
			Font = new Font("Segoe UI", 9.5f);
			base.AutoScaleMode = AutoScaleMode.None;
			int num = (int)(400f * S);
			int num2 = (int)(16f * S);
			base.Controls.Add(new Label
			{
				Text = "Iniciar a DAC com o último perfil selecionado?",
				Font = new Font("Segoe UI", 10.5f, FontStyle.Bold),
				AutoSize = false,
				Bounds = new Rectangle((int)(16f * S), num2, num - (int)(32f * S), (int)(24f * S))
			});
			num2 += (int)(30f * S);
			Panel dot = new Panel
			{
				Bounds = new Rectangle((int)(16f * S), num2 + (int)(3f * S), (int)(16f * S), (int)(16f * S))
			};
			dot.Paint += delegate(object a, PaintEventArgs e)
			{
				e.Graphics.SmoothingMode = SmoothingMode.AntiAlias;
				using (SolidBrush brush = new SolidBrush(K.SC[m]))
				{
					e.Graphics.FillEllipse(brush, 0, 0, dot.Width - 1, dot.Height - 1);
				}
			};
			base.Controls.Add(dot);
			base.Controls.Add(new Label
			{
				Text = K.SK[m] + " · " + name,
				AutoSize = false,
				AutoEllipsis = true,
				Bounds = new Rectangle((int)(40f * S), num2, num - (int)(56f * S), (int)(22f * S))
			});
			num2 += (int)(26f * S);
			base.Controls.Add(new Label
			{
				Text = "A DAC grava só o slot de início e reinicia. Bandas e preamp ficam como estão gravados.",
				ForeColor = th.Mut,
				AutoSize = false,
				Bounds = new Rectangle((int)(16f * S), num2, num - (int)(32f * S), (int)(36f * S))
			});
			num2 += (int)(42f * S);
			cb = new CheckBox
			{
				Text = "Não perguntar novamente",
				AutoSize = false,
				Bounds = new Rectangle((int)(16f * S), num2, num - (int)(32f * S), (int)(22f * S)),
				ForeColor = th.Fg
			};
			base.Controls.Add(cb);
			num2 += (int)(34f * S);
			Func<string, Button> obj = (string t) => new Button
			{
				Text = t,
				FlatStyle = FlatStyle.Flat,
				BackColor = th.Bg,
				ForeColor = th.Fg,
				Height = (int)(30f * S),
				Width = (int)(90f * S)
			};
			Button button = obj("Sim");
			Button button2 = obj("Não");
			Button button3 = obj("Cancelar");
			Button[] array = new Button[3] { button, button2, button3 };
			for (int i = 0; i < array.Length; i++)
			{
				array[i].FlatAppearance.BorderColor = th.Bd;
			}
			button.BackColor = K.SC[m];
			button.ForeColor = Color.White;
			button.FlatAppearance.BorderColor = K.SC[m];
			button.DialogResult = DialogResult.Yes;
			button2.DialogResult = DialogResult.No;
			button3.DialogResult = DialogResult.Cancel;
			button.Location = new Point(num - (int)(16f * S) - button.Width, num2);
			button2.Location = new Point(button.Left - (int)(8f * S) - button2.Width, num2);
			button3.Location = new Point((int)(16f * S), num2);
			base.Controls.AddRange(new Control[3] { button, button2, button3 });
			base.AcceptButton = button;
			base.CancelButton = button3;
			base.ClientSize = new Size(num, num2 + button.Height + (int)(16f * S));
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
	}
}
