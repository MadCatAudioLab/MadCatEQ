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
	internal class Dac
	{
		private SafeFileHandle h;

		private int inLen;

		private int outLen;

		private readonly ManualResetEvent ev = new ManualResetEvent(initialState: false);

		public string Name = string.Empty;

		public DevProfile P = DevProfile.All[0];

		private bool quiet;

		public bool IsOpen => h != null;

		public bool TryOpen()
		{
			Close();
			List<string> list;
			try
			{
				list = Paths();
			}
			catch (Exception ex)
			{
				Log.W("enumerar HID falhou: " + ex.Message);
				return false;
			}
			if (list.Count == 0 && !quiet)
			{
				Log.W("nenhuma interface HID de DAC suportada (vid_31b2&pid_0313, vid_31b2&pid_0111 ou vid_31b2&pid_0331) encontrada");
				quiet = true;
			}
			foreach (string item in list)
			{
				SafeFileHandle safeFileHandle = null;
				try
				{
					safeFileHandle = Native.CreateFile(item, 0xC0000000u, 3u, IntPtr.Zero, 3u, 0x40000000u, IntPtr.Zero);
					if (safeFileHandle.IsInvalid)
					{
						Log.W("abrir " + item + " falhou, erro " + Marshal.GetLastWin32Error());
						safeFileHandle.Dispose();
						continue;
					}
					if (!Native.HidD_GetPreparsedData(safeFileHandle, out var p))
					{
						Log.W("sem dados HID em " + item);
						safeFileHandle.Dispose();
						continue;
					}
					Native.HidP_GetCaps(p, out var c);
					Native.HidD_FreePreparsedData(p);
					Log.W("interface " + item + "  in=" + c.InputReportByteLength + " out=" + c.OutputReportByteLength + " usage=" + c.UsagePage.ToString("X4") + ":" + c.Usage.ToString("X4"));
					if (c.OutputReportByteLength < 11 || c.InputReportByteLength < 11)
					{
						safeFileHandle.Dispose();
						continue;
					}
					DevProfile devProfile = DevProfile.ForPath(item);
					if (devProfile == null)
					{
						safeFileHandle.Dispose();
						continue;
					}
					h = safeFileHandle;
					inLen = c.InputReportByteLength;
					outLen = c.OutputReportByteLength;
					uint num = Xfer(K.R_HASH, K.C_RD, 0u);
					Log.W("  r 0x10 = 0x" + num.ToString("X8") + " (" + devProfile.Id + ")");
					DevProfile byHash = DevProfile.ForHash(devProfile, num);
					if (byHash != null)
					{
						devProfile = byHash;
					}
					if (num != devProfile.FwHash)
					{
						Log.W("  firmware não reconhecido para " + devProfile.DefName);
						Close();
						continue;
					}
					if (devProfile.SigAddr != 0 && Xfer(devProfile.SigAddr, K.C_MEM, 0u) != devProfile.Sig)
					{
						Log.W("  sem o patch MadCat (firmware de fábrica?): " + devProfile.DefName);
						Close();
						continue;
					}
					P = devProfile;
					byte[] array = new byte[256];
					Name = ((!Native.HidD_GetProductString(h, array, array.Length)) ? devProfile.DefName : Encoding.Unicode.GetString(array).TrimEnd(new char[1]));
					int num2 = Name.IndexOf('\0');
					if (num2 >= 0)
					{
						Name = Name.Substring(0, num2);
					}
					Log.W("  conectado: " + Name);
					quiet = false;
					return true;
				}
				catch (Exception ex2)
				{
					Log.W("  erro: " + ex2.Message);
					if (h == safeFileHandle)
					{
						h = null;
					}
					safeFileHandle?.Dispose();
				}
			}
			return false;
		}

		private static List<string> Paths()
		{
			List<string> list = new List<string>();
			Native.HidD_GetHidGuid(out var g);
			IntPtr intPtr = Native.SetupDiGetClassDevs(ref g, IntPtr.Zero, IntPtr.Zero, 18);
			if (intPtr == IntPtr.Zero || intPtr == new IntPtr(-1))
			{
				return list;
			}
			try
			{
				Native.SP_DEVICE_INTERFACE_DATA d = default(Native.SP_DEVICE_INTERFACE_DATA);
				d.cbSize = Marshal.SizeOf((object)d);
				for (int i = 0; Native.SetupDiEnumDeviceInterfaces(intPtr, IntPtr.Zero, ref g, i, ref d); i++)
				{
					Native.SetupDiGetDeviceInterfaceDetail(intPtr, ref d, IntPtr.Zero, 0, out var need, IntPtr.Zero);
					if (need <= 0)
					{
						continue;
					}
					IntPtr intPtr2 = Marshal.AllocHGlobal(need);
					try
					{
						Marshal.WriteInt32(intPtr2, (IntPtr.Size != 8) ? 6 : 8);
						if (Native.SetupDiGetDeviceInterfaceDetail(intPtr, ref d, intPtr2, need, out need, IntPtr.Zero))
						{
							string text = Marshal.PtrToStringUni(new IntPtr(intPtr2.ToInt64() + 4));
							if (text != null && DevProfile.ForPath(text) != null)
							{
								list.Add(text);
							}
						}
					}
					finally
					{
						Marshal.FreeHGlobal(intPtr2);
					}
				}
				return list;
			}
			finally
			{
				Native.SetupDiDestroyDeviceInfoList(intPtr);
			}
		}

		public void Close()
		{
			if (h != null)
			{
				try
				{
					h.Dispose();
				}
				catch
				{
				}
				h = null;
			}
		}

		private bool Io(bool write, byte[] data, int len, int ms)
		{
			int cb = Marshal.SizeOf(typeof(NativeOverlapped));
			IntPtr intPtr = Marshal.AllocHGlobal(len);
			IntPtr intPtr2 = Marshal.AllocHGlobal(cb);
			try
			{
				if (write)
				{
					Marshal.Copy(data, 0, intPtr, len);
				}
				ev.Reset();
				NativeOverlapped nativeOverlapped = default(NativeOverlapped);
				nativeOverlapped.EventHandle = ev.SafeWaitHandle.DangerousGetHandle();
				Marshal.StructureToPtr((object)nativeOverlapped, intPtr2, fDeleteOld: false);
				if (!((!write) ? Native.ReadFile(h, intPtr, len, IntPtr.Zero, intPtr2) : Native.WriteFile(h, intPtr, len, IntPtr.Zero, intPtr2)))
				{
					int lastWin32Error = Marshal.GetLastWin32Error();
					if (lastWin32Error != 997)
					{
						throw new IOException("HID erro " + lastWin32Error);
					}
				}
				int n;
				if (!ev.WaitOne(ms))
				{
					Native.CancelIo(h);
					Native.GetOverlappedResult(h, intPtr2, out n, wait: true);
					return false;
				}
				if (!Native.GetOverlappedResult(h, intPtr2, out n, wait: false))
				{
					throw new IOException("HID falhou");
				}
				if (!write)
				{
					Marshal.Copy(intPtr, data, 0, len);
				}
				return true;
			}
			finally
			{
				Marshal.FreeHGlobal(intPtr);
				Marshal.FreeHGlobal(intPtr2);
			}
		}

		private static uint LE(byte[] b, int i)
		{
			return (uint)(b[i] | (b[i + 1] << 8) | (b[i + 2] << 16) | (b[i + 3] << 24));
		}

		public uint Xfer(uint addr, byte cmd, uint val)
		{
			if (h == null)
			{
				throw new IOException("sem DAC");
			}
			Native.HidD_FlushQueue(h);
			byte[] array = new byte[outLen];
			array[0] = K.RID;
			array[1] = (byte)addr;
			array[2] = (byte)(addr >> 8);
			array[3] = (byte)(addr >> 16);
			array[4] = (byte)(addr >> 24);
			array[5] = cmd;
			array[6] = 0;
			array[7] = (byte)val;
			array[8] = (byte)(val >> 8);
			array[9] = (byte)(val >> 16);
			array[10] = (byte)(val >> 24);
			if (!Io(write: true, array, outLen, 1000))
			{
				throw new IOException("a DAC não aceitou o comando");
			}
			byte[] array2 = new byte[inLen];
			long now = K.Now;
			while (true)
			{
				int num = 1500 - (int)(K.Now - now);
				if (num <= 0 || !Io(write: false, array2, inLen, num))
				{
					throw new IOException("sem resposta da DAC");
				}
				if (array2[0] == K.RID)
				{
					if (cmd == K.C_MEM)
					{
						return LE(array2, 1);
					}
					if (array2[5] == cmd && LE(array2, 1) == addr)
					{
						break;
					}
				}
			}
			return LE(array2, 7);
		}
	}
}
