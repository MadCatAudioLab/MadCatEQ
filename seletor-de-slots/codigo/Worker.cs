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
	internal class Worker
	{
		private readonly Queue<Action> q = new Queue<Action>();

		public int Count
		{
			get
			{
				lock (q)
				{
					return q.Count;
				}
			}
		}

		public Worker()
		{
			Thread thread = new Thread(Loop);
			thread.IsBackground = true;
			thread.Name = "hid";
			thread.Start();
		}

		public void Post(Action a)
		{
			lock (q)
			{
				q.Enqueue(a);
				Monitor.Pulse(q);
			}
		}

		private void Loop()
		{
			while (true)
			{
				Action action;
				lock (q)
				{
					while (q.Count == 0)
					{
						Monitor.Wait(q);
					}
					action = q.Dequeue();
				}
				try
				{
					action();
				}
				catch
				{
				}
			}
		}
	}
}
