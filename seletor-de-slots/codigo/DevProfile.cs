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
	internal sealed class DevProfile
	{
		public string Id;

		public string Match;

		public string DefName;

		public uint FwHash;

		public uint RamMode;

		public uint RamGt;

		public uint RamPre;

		public uint FlGt;

		public uint FlPre;

		public bool RedQuirk;

		// slot da DAC (modo do firmware) -> cor na tela (0 lilás, 1 azul, 2 verde, 3 vermelho); nulo = mesma ordem
		public int[] ColorOfMode;

		// bits do modo na RAM (KZ M2: um byte; o seguinte é um flag)
		public uint ModeMask = 0xFFFFu;

		// assinatura do patch MadCat (0 = não confere); a KZ M2 de fábrica tem o mesmo hash da MadCat
		public uint SigAddr;

		public uint Sig;

		public int Color(int mode)
		{
			return (ColorOfMode == null || mode < 0 || mode > 3) ? mode : ColorOfMode[mode];
		}

		public int Mode(int color)
		{
			if (ColorOfMode == null || color < 0 || color > 3)
			{
				return color;
			}
			return Array.IndexOf(ColorOfMode, color);
		}

		public static readonly DevProfile[] All = new DevProfile[3]
		{
			new DevProfile
			{
				Id = "kzc04",
				Match = "vid_31b2&pid_0313",
				DefName = "KZ AM02 MadCat",
				FwHash = 0x65663837u,
				RamMode = 0x41504u,
				RamGt = 0x41450u,
				RamPre = 0x41454u,
				FlGt = 0x8E810u,
				FlPre = 0x8E814u,
				RedQuirk = true
			},
			new DevProfile
			{
				Id = "jm12",
				Match = "vid_31b2&pid_0111",
				DefName = "JCALLY JM12 MadCat",
				FwHash = 0x32373734u,
				RamMode = 0x4FBA4u,
				RamGt = 0x4FB00u,
				RamPre = 0x4FB04u,
				FlGt = 0x8F794u,
				FlPre = 0x8F798u,
				RedQuirk = false
			},
			new DevProfile
			{
				Id = "kzm2",
				Match = "vid_31b2&pid_0331",
				DefName = "KZ M2 MadCat",
				FwHash = 0x36363538u,
				RamMode = 0x41508u,
				RamGt = 0x41450u,
				RamPre = 0x41454u,
				FlGt = 0x8E840u,
				FlPre = 0x8E844u,
				RedQuirk = true,
				ColorOfMode = new int[4] { 0, 2, 3, 1 },
				ModeMask = 0xFFu,
				SigAddr = 0x8F9C4u,
				Sig = 0x324D5A4Bu
			}
		};

		public static DevProfile ForPath(string path)
		{
			string text = (path ?? string.Empty).ToLowerInvariant();
			DevProfile[] all = All;
			foreach (DevProfile devProfile in all)
			{
				if (text.Contains(devProfile.Match))
				{
					return devProfile;
				}
			}
			return null;
		}
	}
}
