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
	internal static class Native
	{
		public struct SP_DEVICE_INTERFACE_DATA
		{
			public int cbSize;

			public Guid InterfaceClassGuid;

			public int Flags;

			public IntPtr Reserved;
		}

		public struct HIDP_CAPS
		{
			public ushort Usage;

			public ushort UsagePage;

			public ushort InputReportByteLength;

			public ushort OutputReportByteLength;

			public ushort FeatureReportByteLength;

			[MarshalAs(UnmanagedType.ByValArray, SizeConst = 17)]
			public ushort[] Reserved;

			public ushort NumberLinkCollectionNodes;

			public ushort NumberInputButtonCaps;

			public ushort NumberInputValueCaps;

			public ushort NumberInputDataIndices;

			public ushort NumberOutputButtonCaps;

			public ushort NumberOutputValueCaps;

			public ushort NumberOutputDataIndices;

			public ushort NumberFeatureButtonCaps;

			public ushort NumberFeatureValueCaps;

			public ushort NumberFeatureDataIndices;
		}

		[DllImport("hid.dll")]
		public static extern void HidD_GetHidGuid(out Guid g);

		[DllImport("hid.dll")]
		public static extern bool HidD_GetPreparsedData(SafeFileHandle h, out IntPtr p);

		[DllImport("hid.dll")]
		public static extern bool HidD_FreePreparsedData(IntPtr p);

		[DllImport("hid.dll")]
		public static extern int HidP_GetCaps(IntPtr p, out HIDP_CAPS c);

		[DllImport("hid.dll")]
		public static extern bool HidD_FlushQueue(SafeFileHandle h);

		[DllImport("hid.dll")]
		public static extern bool HidD_GetProductString(SafeFileHandle h, byte[] buf, int len);

		[DllImport("setupapi.dll", EntryPoint = "SetupDiGetClassDevsW", SetLastError = true)]
		public static extern IntPtr SetupDiGetClassDevs(ref Guid g, IntPtr enumerator, IntPtr hwnd, int flags);

		[DllImport("setupapi.dll", SetLastError = true)]
		public static extern bool SetupDiEnumDeviceInterfaces(IntPtr set, IntPtr info, ref Guid g, int idx, ref SP_DEVICE_INTERFACE_DATA d);

		[DllImport("setupapi.dll", EntryPoint = "SetupDiGetDeviceInterfaceDetailW", SetLastError = true)]
		public static extern bool SetupDiGetDeviceInterfaceDetail(IntPtr set, ref SP_DEVICE_INTERFACE_DATA d, IntPtr det, int size, out int need, IntPtr info);

		[DllImport("setupapi.dll")]
		public static extern bool SetupDiDestroyDeviceInfoList(IntPtr set);

		[DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
		public static extern SafeFileHandle CreateFile(string n, uint acc, uint share, IntPtr sa, uint disp, uint flags, IntPtr tmpl);

		[DllImport("kernel32.dll", SetLastError = true)]
		public static extern bool ReadFile(SafeFileHandle h, IntPtr buf, int n, IntPtr read, IntPtr ov);

		[DllImport("kernel32.dll", SetLastError = true)]
		public static extern bool WriteFile(SafeFileHandle h, IntPtr buf, int n, IntPtr written, IntPtr ov);

		[DllImport("kernel32.dll", SetLastError = true)]
		public static extern bool GetOverlappedResult(SafeFileHandle h, IntPtr ov, out int n, bool wait);

		[DllImport("kernel32.dll")]
		public static extern bool CancelIo(SafeFileHandle h);

		[DllImport("user32.dll")]
		public static extern bool RegisterHotKey(IntPtr h, int id, int mods, int vk);

		[DllImport("user32.dll")]
		public static extern bool UnregisterHotKey(IntPtr h, int id);

		[DllImport("user32.dll")]
		public static extern bool SetProcessDPIAware();

		[DllImport("user32.dll", CharSet = CharSet.Unicode)]
		public static extern int RegisterWindowMessage(string s);

		[DllImport("user32.dll")]
		public static extern bool PostMessage(IntPtr h, int msg, IntPtr w, IntPtr l);

		[DllImport("user32.dll")]
		public static extern bool SetForegroundWindow(IntPtr h);

		[DllImport("dwmapi.dll")]
		public static extern int DwmSetWindowAttribute(IntPtr h, int attr, ref int v, int size);

		[DllImport("gdi32.dll")]
		public static extern IntPtr CreateRoundRectRgn(int x1, int y1, int x2, int y2, int w, int h);

		[DllImport("user32.dll")]
		public static extern bool DestroyIcon(IntPtr h);
	}
}
