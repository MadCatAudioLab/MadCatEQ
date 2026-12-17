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
	internal static class Art
	{
		private static PointF Bz(PointF a, PointF b, PointF c, PointF d, float t)
		{
			float num = 1f - t;
			return new PointF(num * num * num * a.X + 3f * num * num * t * b.X + 3f * num * t * t * c.X + t * t * t * d.X, num * num * num * a.Y + 3f * num * num * t * b.Y + 3f * num * t * t * c.Y + t * t * t * d.Y);
		}

		public static void Cat(Graphics g, RectangleF r, Color c, float w)
		{
			float i = Math.Min(r.Width, r.Height) / 24f;
			Func<float, float, PointF> func = (float x, float y) => new PointF(r.X + x * i, r.Y + y * i);
			List<PointF> list = new List<PointF>
			{
				func(4.5f, 9.5f),
				func(5f, 3f),
				func(9.5f, 6.8f),
				func(14.5f, 6.8f),
				func(19f, 3f),
				func(19.5f, 9.5f)
			};
			for (int j = 1; j <= 16; j++)
			{
				list.Add(Bz(func(19.5f, 9.5f), func(21f, 14f), func(18f, 20.5f), func(12f, 20.5f), (float)j / 16f));
			}
			for (int k = 1; k < 16; k++)
			{
				list.Add(Bz(func(12f, 20.5f), func(6f, 20.5f), func(3f, 14f), func(4.5f, 9.5f), (float)k / 16f));
			}
			using (Pen pen = new Pen(c, w)
			{
				LineJoin = LineJoin.Round
			})
			{
				g.DrawPolygon(pen, list.ToArray());
			}
			using (SolidBrush brush = new SolidBrush(c))
			{
				float num = 1.25f * i;
				g.FillEllipse(brush, r.X + 9f * i - num, r.Y + 12.5f * i - num, 2f * num, 2f * num);
				g.FillEllipse(brush, r.X + 15f * i - num, r.Y + 12.5f * i - num, 2f * num, 2f * num);
				g.FillPolygon(brush, new PointF[3]
				{
					func(11f, 15.2f),
					func(13f, 15.2f),
					func(12f, 16.4f)
				});
			}
		}

		public static void Sun(Graphics g, RectangleF r, Color c, float w)
		{
			float num = r.Width / 24f;
			float num2 = r.X + 12f * num;
			float num3 = r.Y + 12f * num;
			using (Pen pen = new Pen(c, w)
			{
				StartCap = LineCap.Round,
				EndCap = LineCap.Round
			})
			{
				g.DrawEllipse(pen, num2 - 4f * num, num3 - 4f * num, 8f * num, 8f * num);
				for (int i = 0; i < 8; i++)
				{
					double num4 = (double)i * Math.PI / 4.0;
					g.DrawLine(pen, num2 + (float)Math.Cos(num4) * 8f * num, num3 + (float)Math.Sin(num4) * 8f * num, num2 + (float)Math.Cos(num4) * 10f * num, num3 + (float)Math.Sin(num4) * 10f * num);
				}
			}
		}

		public static void Moon(Graphics g, RectangleF r, Color c, float w)
		{
			float num = r.Width / 24f;
			using (GraphicsPath graphicsPath = new GraphicsPath())
			{
				using (Pen pen = new Pen(c, w)
				{
					LineJoin = LineJoin.Round
				})
				{
					graphicsPath.AddArc(r.X + 3f * num, r.Y + 3f * num, 18f * num, 18f * num, 5.08f, 259.84f);
					graphicsPath.AddArc(r.X + 9.8f * num, r.Y + 0.2f * num, 14f * num, 14f * num, 216.9f, -163.8f);
					graphicsPath.CloseFigure();
					g.DrawPath(pen, graphicsPath);
				}
			}
		}

		public static void Gear(Graphics g, RectangleF r, Color c, float w)
		{
			float num = r.Width / 24f;
			float num2 = r.X + 12f * num;
			float num3 = r.Y + 12f * num;
			List<PointF> list = new List<PointF>();
			int num4 = 8;
			for (int i = 0; i < num4 * 4; i++)
			{
				double num5 = (double)i / (double)(num4 * 4) * 2.0 * Math.PI - Math.PI / 2.0;
				float num6 = ((i % 4 != 0 && i % 4 != 1) ? 7.2f : 9.6f);
				list.Add(new PointF(num2 + (float)Math.Cos(num5) * num6 * num, num3 + (float)Math.Sin(num5) * num6 * num));
			}
			using (Pen pen = new Pen(c, w)
			{
				LineJoin = LineJoin.Round
			})
			{
				g.DrawPolygon(pen, list.ToArray());
				g.DrawEllipse(pen, num2 - 3f * num, num3 - 3f * num, 6f * num, 6f * num);
			}
		}

		public static GraphicsPath Round(RectangleF r, float rad)
		{
			GraphicsPath graphicsPath = new GraphicsPath();
			float num = rad * 2f;
			graphicsPath.AddArc(r.X, r.Y, num, num, 180f, 90f);
			graphicsPath.AddArc(r.Right - num, r.Y, num, num, 270f, 90f);
			graphicsPath.AddArc(r.Right - num, r.Bottom - num, num, num, 0f, 90f);
			graphicsPath.AddArc(r.X, r.Bottom - num, num, num, 90f, 90f);
			graphicsPath.CloseFigure();
			return graphicsPath;
		}

		public static Icon Dot(Color c, bool on, int sz)
		{
			using (Bitmap bitmap = new Bitmap(sz, sz))
			{
				using (Graphics graphics = Graphics.FromImage(bitmap))
				{
					graphics.SmoothingMode = SmoothingMode.AntiAlias;
					graphics.Clear(Color.Transparent);
					float num = (float)sz / 8f;
					if (on)
					{
						using (SolidBrush brush = new SolidBrush(c))
						{
							graphics.FillEllipse(brush, num, num, (float)sz - 2f * num, (float)sz - 2f * num);
						}
					}
					else
					{
						using (Pen pen = new Pen(c, (float)sz / 8f))
						{
							graphics.DrawEllipse(pen, num * 1.4f, num * 1.4f, (float)sz - 2.8f * num, (float)sz - 2.8f * num);
						}
					}
				}
				IntPtr hicon = bitmap.GetHicon();
				Icon result = (Icon)Icon.FromHandle(hicon).Clone();
				Native.DestroyIcon(hicon);
				return result;
			}
		}
	}
}
