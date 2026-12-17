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
	internal class Osd : Form
	{
		private readonly System.Windows.Forms.Timer tm = new System.Windows.Forms.Timer();

		private string text = string.Empty;

		private Color dot;

		private Theme th;

		private long until;

		private readonly float S;

		protected override bool ShowWithoutActivation => true;

		protected override CreateParams CreateParams
		{
			get
			{
				CreateParams createParams = base.CreateParams;
				createParams.ExStyle |= 134217864;
				return createParams;
			}
		}

		public Osd(float s)
		{
			S = s;
			base.FormBorderStyle = FormBorderStyle.None;
			base.ShowInTaskbar = false;
			base.TopMost = true;
			base.StartPosition = FormStartPosition.Manual;
			DoubleBuffered = true;
			Font = new Font("Segoe UI", 10.5f, FontStyle.Bold);
			tm.Interval = 30;
			tm.Tick += delegate
			{
				if (K.Now >= until)
				{
					base.Opacity -= 0.08;
					if (base.Opacity <= 0.05)
					{
						tm.Stop();
						Hide();
					}
				}
			};
		}

		public void Flash(string t, Color c, Theme theme)
		{
			text = t;
			dot = c;
			th = theme;
			Size size = TextRenderer.MeasureText(t, Font);
			int num = Math.Min((int)(420f * S), size.Width + (int)(56f * S));
			int num2 = (int)(44f * S);
			Rectangle workingArea = Screen.PrimaryScreen.WorkingArea;
			base.Bounds = new Rectangle(workingArea.Right - num - (int)(16f * S), workingArea.Bottom - num2 - (int)(16f * S), num, num2);
			try
			{
				base.Region = Region.FromHrgn(Native.CreateRoundRectRgn(0, 0, num + 1, num2 + 1, (int)(22f * S), (int)(22f * S)));
			}
			catch
			{
			}
			BackColor = th.Bg;
			base.Opacity = 0.97;
			until = K.Now + 1300;
			if (!base.Visible)
			{
				Show();
			}
			Invalidate();
			tm.Start();
		}

		protected override void OnPaint(PaintEventArgs e)
		{
			Graphics graphics = e.Graphics;
			graphics.SmoothingMode = SmoothingMode.AntiAlias;
			using (Pen pen = new Pen(th.Bd, 1f))
			{
				using (GraphicsPath path = Art.Round(new RectangleF(0.5f, 0.5f, (float)base.Width - 1.5f, (float)base.Height - 1.5f), 11f * S))
				{
					graphics.DrawPath(pen, path);
				}
			}
			float num = 16f * S;
			using (SolidBrush brush = new SolidBrush(dot))
			{
				graphics.FillEllipse(brush, 16f * S, ((float)base.Height - num) / 2f, num, num);
			}
			TextRenderer.DrawText(bounds: new Rectangle((int)(42f * S), 0, base.Width - (int)(54f * S), base.Height), dc: graphics, text: text, font: Font, foreColor: th.Fg, flags: TextFormatFlags.VerticalCenter | TextFormatFlags.SingleLine | TextFormatFlags.NoPrefix | TextFormatFlags.EndEllipsis);
		}
	}
}
