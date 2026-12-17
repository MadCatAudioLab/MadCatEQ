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
	internal static class K
	{
		public const string APP = "MadCatEQ Seletor de Slots";

		public const string HTML_FILE = "MadCatEQ_KZ_AM02.html";

		public const int PORT = 47123;

		public const byte RID = 0x4B;   // report HID

		public const byte C_RD = 0x52;   // ler registrador

		public const byte C_WR = 0x57;   // escrever registrador

		public const byte C_MEM = 0x08;   // ler memória (só leitura)

		public const uint R_HASH = 0x10;   // hash do firmware

		public const uint R_MODE = 0xF0;   // slot ativo (0..3), só no firmware MadCat

		public const uint RAM_MODE = 0x41504;

		public const uint FW_HASH = 0x65663837;

		public const byte C_SAVE = 0x53;   // gravar na flash; a DAC reinicia

		public const uint R_EN = 0x24;   // liga o EQ

		public const uint R_BAND = 0x26;   // 1ª palavra das bandas (5 bandas, 2 palavras cada)

		public const uint R_GAIN = 0x66;   // preamp

		public const uint RAM_GT = 0x41450;

		public const uint RAM_PRE = 0x41454;

		public const uint FL_REG = 0x82000;   // bloco REG salvo

		public const uint FL_MCQ = 0x82400;   // bloco "MCQ1" (ganhos e presets dos 4 slots)

		public const uint FL_GT = 0x8E810;

		public const uint FL_PRE = 0x8E814;

		public const uint MAG_MCQ = 0x3151434D;   // "MCQ1"

		public const uint MAG_REG = 0x3A474552;   // "REG:"

		public static readonly Color[] SC = new Color[4]
		{
			Hex("#9466d4"),
			Hex("#2f6fdb"),
			Hex("#2e9d5b"),
			Hex("#d6403a")
		};

		public static readonly string[] SN = new string[4] { "Lilás", "Azul", "Verde", "Vermelho" };

		public static readonly string[] SK = new string[4] { "A", "B", "C", "D" };

		private static readonly Stopwatch clock = Stopwatch.StartNew();

		public static long Now => clock.ElapsedMilliseconds;

		public static Color Hex(string h)
		{
			return ColorTranslator.FromHtml(h);
		}
	}
}
