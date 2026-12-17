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
	internal class Config
	{
		public static readonly int[] DefMods = new int[4] { 3, 3, 3, 3 };

		public static readonly int[] DefVks = new int[4] { 57, 48, 189, 187 };

		public int[] Mods = (int[])DefMods.Clone();

		public int[] Vks = (int[])DefVks.Clone();

		public string Theme = "auto";

		public string BootOnExit = "ask";

		public int Boot = -1;

		public string[] Names = new string[4]
		{
			string.Empty,
			string.Empty,
			string.Empty,
			string.Empty
		};

		public int X = int.MinValue;

		public int Y = int.MinValue;

		private static string Dir => Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), "MadCatEQ Seletor de Slots");

		private static string FilePath => Path.Combine(Dir, "config.ini");

		public static Config Load()
		{
			Config config = new Config();
			try
			{
				string text = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), "MadCatEQ Presets", "config.ini");
				if (!File.Exists(FilePath) && File.Exists(text))
				{
					Directory.CreateDirectory(Dir);
					File.Copy(text, FilePath);
				}
			}
			catch
			{
			}
			try
			{
				if (!File.Exists(FilePath))
				{
					return config;
				}
				string[] array = File.ReadAllLines(FilePath, Encoding.UTF8);
				foreach (string text2 in array)
				{
					int num = text2.IndexOf('=');
					if (num < 1)
					{
						continue;
					}
					string text3 = text2.Substring(0, num).Trim();
					string text4 = text2.Substring(num + 1).Trim();
					if (text3.Length == 3 && text3.StartsWith("hk") && char.IsDigit(text3[2]))
					{
						int num2 = text3[2] - 48;
						string[] array2 = text4.Split(new char[1] { ',' });
						if (num2 < 4 && array2.Length == 2 && int.TryParse(array2[0], out var result) && int.TryParse(array2[1], out var result2))
						{
							config.Mods[num2] = result;
							config.Vks[num2] = result2;
						}
						continue;
					}
					if (text3.Length == 2 && text3[0] == 'n' && char.IsDigit(text3[1]) && text3[1] - 48 < 4)
					{
						config.Names[text3[1] - 48] = Uri.UnescapeDataString(text4);
						continue;
					}
					if (text3 == "theme")
					{
						config.Theme = text4;
						continue;
					}
					if (text3 == "boot" && int.TryParse(text4, out var result3) && result3 >= -1 && result3 < 4)
					{
						config.Boot = result3;
						continue;
					}
					if (text3 == "bootOnExit")
					{
						switch (text4)
						{
						case "ask":
						case "yes":
						case "no":
							config.BootOnExit = text4;
							continue;
						}
					}
					if (text3 == "x" && int.TryParse(text4, out result3))
					{
						config.X = result3;
					}
					else if (text3 == "y" && int.TryParse(text4, out result3))
					{
						config.Y = result3;
					}
				}
			}
			catch
			{
			}
			return config;
		}

		public void Save()
		{
			try
			{
				Directory.CreateDirectory(Dir);
				StringBuilder stringBuilder = new StringBuilder();
				for (int i = 0; i < 4; i++)
				{
					stringBuilder.AppendLine("hk" + i + "=" + Mods[i] + "," + Vks[i]);
				}
				for (int j = 0; j < 4; j++)
				{
					stringBuilder.AppendLine("n" + j + "=" + Uri.EscapeDataString(Names[j] ?? string.Empty));
				}
				stringBuilder.AppendLine("theme=" + Theme);
				stringBuilder.AppendLine("bootOnExit=" + BootOnExit);
				stringBuilder.AppendLine("boot=" + Boot);
				if (X != int.MinValue)
				{
					stringBuilder.AppendLine("x=" + X);
					stringBuilder.AppendLine("y=" + Y);
				}
				File.WriteAllText(FilePath, stringBuilder.ToString(), new UTF8Encoding(encoderShouldEmitUTF8Identifier: false));
			}
			catch
			{
			}
		}

		public static string KeyText(int mods, int vk)
		{
			if (vk == 0)
			{
				return "(nenhum)";
			}
			string text = string.Empty;
			if (((uint)mods & 2u) != 0)
			{
				text += "Ctrl+";
			}
			if (((uint)mods & (true ? 1u : 0u)) != 0)
			{
				text += "Alt+";
			}
			if (((uint)mods & 4u) != 0)
			{
				text += "Shift+";
			}
			return text + KeyName(vk);
		}

		private static string KeyName(int vk)
		{
			if (vk >= 48 && vk <= 57)
			{
				return ((char)vk).ToString();
			}
			if (vk >= 65 && vk <= 90)
			{
				return ((char)vk).ToString();
			}
			if (vk >= 96 && vk <= 105)
			{
				return "Num " + (vk - 96);
			}
			if (vk >= 112 && vk <= 135)
			{
				return "F" + (vk - 111);
			}
			switch (vk)
			{
			case 189:
				return "-";
			case 187:
				return "=";
			case 188:
				return ",";
			case 190:
				return ".";
			case 107:
				return "Num +";
			case 109:
				return "Num -";
			case 106:
				return "Num *";
			case 111:
				return "Num /";
			case 33:
				return "PgUp";
			case 34:
				return "PgDn";
			case 36:
				return "Home";
			case 35:
				return "End";
			case 45:
				return "Ins";
			case 46:
				return "Del";
			case 37:
				return "←";
			case 38:
				return "↑";
			case 39:
				return "→";
			case 40:
				return "↓";
			case 32:
				return "Espaço";
			default:
			{
				Keys keys = (Keys)vk;
				return keys.ToString();
			}
			}
		}
	}
}
