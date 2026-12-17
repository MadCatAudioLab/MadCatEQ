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
	internal class KeyBox : TextBox
	{
		public int Mods;

		public int Vk;

		public Action Changed;

		public KeyBox()
		{
			base.ReadOnly = true;
			ShortcutsEnabled = false;
			base.TextAlign = HorizontalAlignment.Center;
			Cursor = Cursors.Hand;
			base.TabStop = true;
		}

		public void Set(int m, int v)
		{
			Mods = m;
			Vk = v;
			Text = Config.KeyText(m, v);
		}

		protected override bool IsInputKey(Keys k)
		{
			return true;
		}

		protected override bool ProcessCmdKey(ref Message msg, Keys keyData)
		{
			Keys keys = keyData & Keys.KeyCode;
			if (keys == Keys.ShiftKey || keys == Keys.ControlKey || keys == Keys.Menu || keys == Keys.LWin || keys == Keys.RWin)
			{
				return true;
			}
			int num = 0;
			if ((keyData & Keys.Control) != 0)
			{
				num |= 2;
			}
			if ((keyData & Keys.Alt) != 0)
			{
				num |= 1;
			}
			if ((keyData & Keys.Shift) != 0)
			{
				num |= 4;
			}
			if (num == 0 && keys == Keys.Tab)
			{
				return base.ProcessCmdKey(ref msg, keyData);
			}
			if (num == 0 && (keys == Keys.Delete || keys == Keys.Back))
			{
				Set(0, 0);
				if (Changed != null)
				{
					Changed();
				}
				return true;
			}
			if ((num & 3) == 0 && (keys < Keys.F1 || keys > Keys.F24))
			{
				Text = "use Ctrl e/ou Alt";
				return true;
			}
			Set(num, (int)keys);
			if (Changed != null)
			{
				Changed();
			}
			return true;
		}

		protected override void OnGotFocus(EventArgs e)
		{
			base.OnGotFocus(e);
			BeginInvoke((Action)delegate
			{
				base.SelectionStart = Text.Length;
				SelectionLength = 0;
			});
		}

		protected override void OnLostFocus(EventArgs e)
		{
			base.OnLostFocus(e);
			Text = Config.KeyText(Mods, Vk);
		}
	}
}
