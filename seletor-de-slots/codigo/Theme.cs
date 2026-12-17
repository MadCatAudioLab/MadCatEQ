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
	internal class Theme
	{
		public bool Dark;

		public Color Bg;

		public Color Fg;

		public Color Mut;

		public Color Bd;

		public Color Ac;

		public Color Acf;

		public Color Gr;

		public static Theme Make(bool dark)
		{
			Theme theme = new Theme
			{
				Dark = dark
			};
			if (dark)
			{
				theme.Bg = K.Hex("#121212");
				theme.Fg = K.Hex("#ececec");
				theme.Mut = K.Hex("#9a9a9a");
				theme.Bd = K.Hex("#3c3c3c");
				theme.Ac = K.Hex("#d6d6d6");
				theme.Acf = K.Hex("#111111");
				theme.Gr = Color.FromArgb(26, 255, 255, 255);
			}
			else
			{
				theme.Bg = K.Hex("#ececec");
				theme.Fg = K.Hex("#151515");
				theme.Mut = K.Hex("#6a6a6a");
				theme.Bd = K.Hex("#b8b8b8");
				theme.Ac = K.Hex("#2b2b2b");
				theme.Acf = Color.White;
				theme.Gr = Color.FromArgb(24, 0, 0, 0);
			}
			return theme;
		}

		public static bool SystemDark()
		{
			try
			{
				using (RegistryKey registryKey = Registry.CurrentUser.OpenSubKey("Software\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize"))
				{
					object obj = registryKey?.GetValue("AppsUseLightTheme");
					return obj is int && (int)obj == 0;
				}
			}
			catch
			{
				return false;
			}
		}
	}
}
