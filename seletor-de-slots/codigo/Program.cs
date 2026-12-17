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
	internal static class Program
	{
		[STAThread]
		private static void Main(string[] args)
		{
			bool createdNew;
			using (new Mutex(initiallyOwned: true, "MadCatEQSeletor.SingleInstance", out createdNew))
			{
				if (!createdNew)
				{
					try
					{
						Native.PostMessage(new IntPtr(65535), Native.RegisterWindowMessage("MadCatEQSeletor.Show"), IntPtr.Zero, IntPtr.Zero);
						return;
					}
					catch
					{
						return;
					}
				}
				Log.W(string.Concat("início, ", Environment.OSVersion, ", .NET ", Environment.Version, (!Environment.Is64BitProcess) ? ", 32 bits" : ", 64 bits"));
				Application.SetUnhandledExceptionMode(UnhandledExceptionMode.CatchException);
				Application.ThreadException += delegate(object a, ThreadExceptionEventArgs e)
				{
					Log.W("ERRO: " + e.Exception);
					MessageBox.Show("Erro: " + e.Exception.Message + "\n\nDetalhes em " + Log.FilePath, "MadCatEQ Seletor de Slots", MessageBoxButtons.OK, MessageBoxIcon.Error);
				};
				AppDomain.CurrentDomain.UnhandledException += delegate(object a, UnhandledExceptionEventArgs e)
				{
					Log.W("ERRO FATAL: " + e.ExceptionObject);
					try
					{
						MessageBox.Show(string.Concat("Erro: ", e.ExceptionObject, "\n\nDetalhes em ", Log.FilePath), "MadCatEQ Seletor de Slots");
					}
					catch
					{
					}
				};
				try
				{
					Native.SetProcessDPIAware();
				}
				catch
				{
				}
				Application.EnableVisualStyles();
				Application.SetCompatibleTextRenderingDefault(defaultValue: false);
				Application.Run(new MainForm(Array.Exists(args, (string a) => a.Equals("--tray", StringComparison.OrdinalIgnoreCase))));
			}
		}
	}
}
