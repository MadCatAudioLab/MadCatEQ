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
	internal static class Log
	{
		private static readonly object lk = new object();

		public static string FilePath => Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), "MadCatEQ Seletor de Slots", "log.txt");

		public static void W(string s)
		{
			try
			{
				lock (lk)
				{
					Directory.CreateDirectory(Path.GetDirectoryName(FilePath));
					FileInfo fileInfo = new FileInfo(FilePath);
					if (fileInfo.Exists && fileInfo.Length > 524288)
					{
						fileInfo.Delete();
					}
					File.AppendAllText(FilePath, DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss.fff") + "  " + s + "\r\n", Encoding.UTF8);
				}
			}
			catch
			{
			}
		}
	}
}
