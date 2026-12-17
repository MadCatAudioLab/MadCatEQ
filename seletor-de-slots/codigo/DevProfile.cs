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

		public static readonly DevProfile[] All = new DevProfile[2]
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
