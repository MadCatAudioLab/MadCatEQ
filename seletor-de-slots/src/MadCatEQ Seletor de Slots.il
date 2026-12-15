.assembly extern mscorlib
{
  .ver 4:0:0:0
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 ) // .z\V.4..
}
.assembly extern System.Drawing
{
  .ver 4:0:0:0
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A ) // .?_....:
}
.assembly extern System
{
  .ver 4:0:0:0
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 ) // .z\V.4..
}
.assembly extern System.Windows.Forms
{
  .ver 4:0:0:0
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 ) // .z\V.4..
}
.assembly 'MadCatEQ Seletor de Slots'
{
  .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilationRelaxationsAttribute::'.ctor'(int32) =  (01 00 08 00 00 00 00 00 ) // ........

  .custom instance void class [mscorlib]System.Diagnostics.DebuggableAttribute::'.ctor'(valuetype [mscorlib]System.Diagnostics.DebuggableAttribute/DebuggingModes) =  (01 00 02 00 00 00 00 00 ) // ........

  .custom instance void class [mscorlib]System.Reflection.AssemblyTitleAttribute::'.ctor'(string) =  (
		01 00 19 4D 61 64 43 61 74 45 51 20 53 65 6C 65   // ...MadCatEQ Sele
		74 6F 72 20 64 65 20 53 6C 6F 74 73 00 00       ) // tor de Slots..

  .custom instance void class [mscorlib]System.Reflection.AssemblyProductAttribute::'.ctor'(string) =  (
		01 00 19 4D 61 64 43 61 74 45 51 20 53 65 6C 65   // ...MadCatEQ Sele
		74 6F 72 20 64 65 20 53 6C 6F 74 73 00 00       ) // tor de Slots..

  .custom instance void class [mscorlib]System.Reflection.AssemblyDescriptionAttribute::'.ctor'(string) =  (
		01 00 39 54 72 6F 63 61 20 6F 20 73 6C 6F 74 20   // ..9Troca o slot 
		61 74 69 76 6F 20 64 61 73 20 44 41 43 73 20 4D   // ativo das DACs M
		61 64 43 61 74 20 70 6F 72 20 61 74 61 6C 68 6F   // adCat por atalho
		73 20 64 65 20 74 65 63 6C 61 64 6F 00 00       ) // s de teclado..

  .custom instance void class [mscorlib]System.Reflection.AssemblyFileVersionAttribute::'.ctor'(string) =  (01 00 07 31 2E 30 2E 30 2E 30 00 00 ) // ...1.0.0.0..

  .custom instance void class [mscorlib]System.Runtime.CompilerServices.RuntimeCompatibilityAttribute::'.ctor'() =  (
		01 00 01 00 54 02 16 57 72 61 70 4E 6F 6E 45 78   // ....T..WrapNonEx
		63 65 70 74 69 6F 6E 54 68 72 6F 77 73 01       ) // ceptionThrows.

  .hash algorithm 0x00008004
  .ver  1:0:0:0
}
.mresource public 'app.html'
{
}
.mresource public 'cat.png'
{
}
.mresource public 'app.ico'
{
}
.subsystem 0x0002
.module 'MadCatEQ Seletor de Slots.exe' // GUID = {9AAEFD3C-CBC3-49AE-87D3-59933DFF60E4}

.custom instance void class System.Runtime.CompilerServices.RefSafetyRulesAttribute::'.ctor'(int32) =  (01 00 0B 00 00 00 00 00 ) // ........

.module extern 'hid.dll'
.module extern 'setupapi.dll'
.module extern 'kernel32.dll'
.module extern 'user32.dll'
.module extern 'dwmapi.dll'
.module extern 'gdi32.dll'

.namespace Microsoft.CodeAnalysis
{
  .class private auto ansi sealed beforefieldinit EmbeddedAttribute
  	extends [mscorlib]System.Attribute
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .custom instance void class Microsoft.CodeAnalysis.EmbeddedAttribute::'.ctor'() =  (01 00 00 00 ) // ....


    // method line 1
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class [mscorlib]System.Attribute::'.ctor'()
	IL_0006:  ret 
    } // end of method EmbeddedAttribute::.ctor

  } // end of class Microsoft.CodeAnalysis.EmbeddedAttribute
}

.namespace System.Runtime.CompilerServices
{
  .class private auto ansi sealed beforefieldinit RefSafetyRulesAttribute
  	extends [mscorlib]System.Attribute
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .custom instance void class Microsoft.CodeAnalysis.EmbeddedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .custom instance void class [mscorlib]System.AttributeUsageAttribute::'.ctor'(valuetype [mscorlib]System.AttributeTargets) =  (
		01 00 02 00 00 00 02 00 54 02 0D 41 6C 6C 6F 77   // ........T..Allow
		4D 75 6C 74 69 70 6C 65 00 54 02 09 49 6E 68 65   // Multiple.T..Inhe
		72 69 74 65 64 00                               ) // rited.

    .field  public initonly  int32 Version

    // method line 2
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (int32 A_1)  cil managed 
    {
        	// Code size 14 (0xe)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class [mscorlib]System.Attribute::'.ctor'()
	IL_0006:  ldarg.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld int32 System.Runtime.CompilerServices.RefSafetyRulesAttribute::Version
	IL_000d:  ret 
    } // end of method RefSafetyRulesAttribute::.ctor

  } // end of class System.Runtime.CompilerServices.RefSafetyRulesAttribute
}

.namespace MadCat
{
  .class private auto ansi abstract sealed beforefieldinit K
  	extends [mscorlib]System.Object
  {
    .field public static literal  string APP = "MadCatEQ Seletor de Slots"
    .field public static literal  string HTML_FILE = "MadCatEQ.html"
    .field public static literal  int32 PORT = int32(0x0000b813)
    .field public static literal  unsigned int8 RID = int8(0x4b)
    .field public static literal  unsigned int8 C_RD = int8(0x52)
    .field public static literal  unsigned int8 C_WR = int8(0x57)
    .field public static literal  unsigned int8 C_MEM = int8(0x08)
    .field public static literal  unsigned int32 R_HASH = int32(0x00000010)
    .field public static literal  unsigned int32 R_MODE = int32(0x000000f0)
    .field public static literal  unsigned int32 RAM_MODE = int32(0x00041504)
    .field public static literal  unsigned int32 FW_HASH = int32(0x65663837)
    .field public static literal  unsigned int8 C_SAVE = int8(0x53)
    .field public static literal  unsigned int32 R_EN = int32(0x00000024)
    .field public static literal  unsigned int32 R_BAND = int32(0x00000026)
    .field public static literal  unsigned int32 R_GAIN = int32(0x00000066)
    .field public static literal  unsigned int32 RAM_GT = int32(0x00041450)
    .field public static literal  unsigned int32 RAM_PRE = int32(0x00041454)
    .field public static literal  unsigned int32 FL_REG = int32(0x00082000)
    .field public static literal  unsigned int32 FL_MCQ = int32(0x00082400)
    .field public static literal  unsigned int32 FL_GT = int32(0x0008e810)
    .field public static literal  unsigned int32 FL_PRE = int32(0x0008e814)
    .field public static literal  unsigned int32 MAG_MCQ = int32(0x3151434d)
    .field public static literal  unsigned int32 MAG_REG = int32(0x3a474552)
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color[] SC
    .field  public static initonly  string[] SN
    .field  public static initonly  string[] SK
    .field  private static initonly  class [System]System.Diagnostics.Stopwatch clock

    // method line 3
    .method public static hidebysig specialname 
           default int64 get_Now ()  cil managed 
    {
        	// Code size 11 (0xb)
	.maxstack 8
	IL_0000:  ldsfld class [System]System.Diagnostics.Stopwatch MadCat.K::clock
	IL_0005:  callvirt instance int64 class [System]System.Diagnostics.Stopwatch::get_ElapsedMilliseconds()
	IL_000a:  ret 
    } // end of method K::get_Now

    // method line 4
    .method public static hidebysig 
           default valuetype [System.Drawing]System.Drawing.Color Hex (string h)  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call valuetype [System.Drawing]System.Drawing.Color class [System.Drawing]System.Drawing.ColorTranslator::FromHtml(string)
	IL_0006:  ret 
    } // end of method K::Hex

    // method line 5
    .method private static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        	// Code size 176 (0xb0)
	.maxstack 4
	IL_0000:  ldc.i4.4 
	IL_0001:  newarr [System.Drawing]System.Drawing.Color
	IL_0006:  dup 
	IL_0007:  ldc.i4.0 
	IL_0008:  ldstr "#9466d4"
	IL_000d:  call valuetype [System.Drawing]System.Drawing.Color class MadCat.K::Hex(string)
	IL_0012:  stelem [System.Drawing]System.Drawing.Color
	IL_0017:  dup 
	IL_0018:  ldc.i4.1 
	IL_0019:  ldstr "#2f6fdb"
	IL_001e:  call valuetype [System.Drawing]System.Drawing.Color class MadCat.K::Hex(string)
	IL_0023:  stelem [System.Drawing]System.Drawing.Color
	IL_0028:  dup 
	IL_0029:  ldc.i4.2 
	IL_002a:  ldstr "#2e9d5b"
	IL_002f:  call valuetype [System.Drawing]System.Drawing.Color class MadCat.K::Hex(string)
	IL_0034:  stelem [System.Drawing]System.Drawing.Color
	IL_0039:  dup 
	IL_003a:  ldc.i4.3 
	IL_003b:  ldstr "#d6403a"
	IL_0040:  call valuetype [System.Drawing]System.Drawing.Color class MadCat.K::Hex(string)
	IL_0045:  stelem [System.Drawing]System.Drawing.Color
	IL_004a:  stsfld valuetype [System.Drawing]System.Drawing.Color[] MadCat.K::SC
	IL_004f:  ldc.i4.4 
	IL_0050:  newarr [mscorlib]System.String
	IL_0055:  dup 
	IL_0056:  ldc.i4.0 
	IL_0057:  ldstr bytearray (
	4c 00 69 00 6c 00 e1 00 73 00 01 )               // L.i.l...s..
	
	IL_005c:  stelem.ref 
	IL_005d:  dup 
	IL_005e:  ldc.i4.1 
	IL_005f:  ldstr "Azul"
	IL_0064:  stelem.ref 
	IL_0065:  dup 
	IL_0066:  ldc.i4.2 
	IL_0067:  ldstr "Verde"
	IL_006c:  stelem.ref 
	IL_006d:  dup 
	IL_006e:  ldc.i4.3 
	IL_006f:  ldstr "Vermelho"
	IL_0074:  stelem.ref 
	IL_0075:  stsfld string[] MadCat.K::SN
	IL_007a:  ldc.i4.4 
	IL_007b:  newarr [mscorlib]System.String
	IL_0080:  dup 
	IL_0081:  ldc.i4.0 
	IL_0082:  ldstr "A"
	IL_0087:  stelem.ref 
	IL_0088:  dup 
	IL_0089:  ldc.i4.1 
	IL_008a:  ldstr "B"
	IL_008f:  stelem.ref 
	IL_0090:  dup 
	IL_0091:  ldc.i4.2 
	IL_0092:  ldstr "C"
	IL_0097:  stelem.ref 
	IL_0098:  dup 
	IL_0099:  ldc.i4.3 
	IL_009a:  ldstr "D"
	IL_009f:  stelem.ref 
	IL_00a0:  stsfld string[] MadCat.K::SK
	IL_00a5:  call class [System]System.Diagnostics.Stopwatch class [System]System.Diagnostics.Stopwatch::StartNew()
	IL_00aa:  stsfld class [System]System.Diagnostics.Stopwatch MadCat.K::clock
	IL_00af:  ret 
    } // end of method K::.cctor

	.property int64 Now ()
	{
		.get default int64 MadCat.K::get_Now () 
	}
  } // end of class MadCat.K
}

.namespace MadCat
{
  .class private auto ansi sealed beforefieldinit DevProfile
  	extends [mscorlib]System.Object
  {
    .field  public  string Id
    .field  public  string Match
    .field  public  string DefName
    .field  public  unsigned int32 FwHash
    .field  public  unsigned int32 RamMode
    .field  public  unsigned int32 RamGt
    .field  public  unsigned int32 RamPre
    .field  public  unsigned int32 FlGt
    .field  public  unsigned int32 FlPre
    .field  public  bool RedQuirk
    .field  public  unsigned int32 SigAddr
    .field  public  unsigned int32 Sig
    .field  public  int32[] Pal
    .field  public static initonly  class MadCat.DevProfile[] All

    // method line 6
    .method public static hidebysig 
           default class MadCat.DevProfile ForPath (string path)  cil managed 
    {
        	// Code size 58 (0x3a)
	.maxstack 2
	.locals init (
		string	V_0,
		class MadCat.DevProfile[]	V_1,
		int32	V_2,
		class MadCat.DevProfile	V_3)
	IL_0000:  ldarg.0 
	IL_0001:  dup 
	IL_0002:  brtrue.s IL_000a

	IL_0004:  pop 
	IL_0005:  ldsfld string [mscorlib]System.String::Empty
	IL_000a:  callvirt instance string string::ToLowerInvariant()
	IL_000f:  stloc.0 
	IL_0010:  ldsfld class MadCat.DevProfile[] MadCat.DevProfile::All
	IL_0015:  stloc.1 
	IL_0016:  ldc.i4.0 
	IL_0017:  stloc.2 
	IL_0018:  br.s IL_0032

	IL_001a:  ldloc.1 
	IL_001b:  ldloc.2 
	IL_001c:  ldelem.ref 
	IL_001d:  stloc.3 
	IL_001e:  ldloc.0 
	IL_001f:  ldloc.3 
	IL_0020:  ldfld string MadCat.DevProfile::Match
	IL_0025:  callvirt instance bool string::Contains(string)
	IL_002a:  brfalse.s IL_002e

	IL_002c:  ldloc.3 
	IL_002d:  ret 
	IL_002e:  ldloc.2 
	IL_002f:  ldc.i4.1 
	IL_0030:  add 
	IL_0031:  stloc.2 
	IL_0032:  ldloc.2 
	IL_0033:  ldloc.1 
	IL_0034:  ldlen 
	IL_0035:  conv.i4 
	IL_0036:  blt.s IL_001a

	IL_0038:  ldnull 
	IL_0039:  ret 
    } // end of method DevProfile::ForPath

    // method line 7
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method DevProfile::.ctor

    // method line 8
    .method private static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
	.maxstack 10
	IL_0000:  ldc.i4.3 
	IL_0001:  newarr MadCat.DevProfile
	IL_0006:  dup 
	IL_0007:  ldc.i4.0 
	IL_0008:  newobj instance void class MadCat.DevProfile::'.ctor'()
	IL_000d:  dup 
	IL_000e:  ldstr "kzc04"
	IL_0013:  stfld string MadCat.DevProfile::Id
	IL_0018:  dup 
	IL_0019:  ldstr "vid_31b2&pid_0313"
	IL_001e:  stfld string MadCat.DevProfile::Match
	IL_0023:  dup 
	IL_0024:  ldstr "KZ AM02 MadCat"
	IL_0029:  stfld string MadCat.DevProfile::DefName
	IL_002e:  dup 
	IL_002f:  ldc.i4 1701197879
	IL_0034:  stfld unsigned int32 MadCat.DevProfile::FwHash
	IL_0039:  dup 
	IL_003a:  ldc.i4 267524
	IL_003f:  stfld unsigned int32 MadCat.DevProfile::RamMode
	IL_0044:  dup 
	IL_0045:  ldc.i4 267344
	IL_004a:  stfld unsigned int32 MadCat.DevProfile::RamGt
	IL_004f:  dup 
	IL_0050:  ldc.i4 267348
	IL_0055:  stfld unsigned int32 MadCat.DevProfile::RamPre
	IL_005a:  dup 
	IL_005b:  ldc.i4 583696
	IL_0060:  stfld unsigned int32 MadCat.DevProfile::FlGt
	IL_0065:  dup 
	IL_0066:  ldc.i4 583700
	IL_006b:  stfld unsigned int32 MadCat.DevProfile::FlPre
	IL_0070:  dup 
	IL_0071:  ldc.i4.1 
	IL_0072:  stfld bool MadCat.DevProfile::RedQuirk
	IL_0077:  stelem.ref 
	IL_0078:  dup 
	IL_0079:  ldc.i4.1 
	IL_007a:  newobj instance void class MadCat.DevProfile::'.ctor'()
	IL_007f:  dup 
	IL_0080:  ldstr "jm12"
	IL_0085:  stfld string MadCat.DevProfile::Id
	IL_008a:  dup 
	IL_008b:  ldstr "vid_31b2&pid_2003"
	IL_0090:  stfld string MadCat.DevProfile::Match
	IL_0095:  dup 
	IL_0096:  ldstr "JCALLY JM12 MadCat"
	IL_009b:  stfld string MadCat.DevProfile::DefName
	IL_00a0:  dup 
	IL_00a1:  ldc.i4 842479412
	IL_00a6:  stfld unsigned int32 MadCat.DevProfile::FwHash
	IL_00ab:  dup 
	IL_00ac:  ldc.i4 326564
	IL_00b1:  stfld unsigned int32 MadCat.DevProfile::RamMode
	IL_00b6:  dup 
	IL_00b7:  ldc.i4 326400
	IL_00bc:  stfld unsigned int32 MadCat.DevProfile::RamGt
	IL_00c1:  dup 
	IL_00c2:  ldc.i4 326404
	IL_00c7:  stfld unsigned int32 MadCat.DevProfile::RamPre
	IL_00cc:  dup 
	IL_00cd:  ldc.i4 587668
	IL_00d2:  stfld unsigned int32 MadCat.DevProfile::FlGt
	IL_00d7:  dup 
	IL_00d8:  ldc.i4 587672
	IL_00dd:  stfld unsigned int32 MadCat.DevProfile::FlPre
	IL_00e2:  dup 
	IL_00e3:  ldc.i4.0 
	IL_00e4:  stfld bool MadCat.DevProfile::RedQuirk
	IL_00e9:  stelem.ref 
	// KZ M2 MadCat (firmware KZM2MadCatv2): mesmo VID:PID da M2 de fábrica, por isso confere a assinatura "KZM2" em 0x8F9C4;
	// modo em u8 (0x41508); cores dos modos 0..3 = lilás, verde, vermelho, azul (Pal = índice em K.SC/K.SN)
	          dup 
	          ldc.i4.2 
	          newobj instance void class MadCat.DevProfile::'.ctor'()
	          dup 
	          ldstr "kzm2"
	          stfld string MadCat.DevProfile::Id
	          dup 
	          ldstr "vid_31b2&pid_0331"
	          stfld string MadCat.DevProfile::Match
	          dup 
	          ldstr "KZ M2 MadCat"
	          stfld string MadCat.DevProfile::DefName
	          dup 
	          ldc.i4 909522232
	          stfld unsigned int32 MadCat.DevProfile::FwHash
	          dup 
	          ldc.i4 267528
	          stfld unsigned int32 MadCat.DevProfile::RamMode
	          dup 
	          ldc.i4 267344
	          stfld unsigned int32 MadCat.DevProfile::RamGt
	          dup 
	          ldc.i4 267348
	          stfld unsigned int32 MadCat.DevProfile::RamPre
	          dup 
	          ldc.i4 583744
	          stfld unsigned int32 MadCat.DevProfile::FlGt
	          dup 
	          ldc.i4 583748
	          stfld unsigned int32 MadCat.DevProfile::FlPre
	          dup 
	          ldc.i4.1 
	          stfld bool MadCat.DevProfile::RedQuirk
	          dup 
	          ldc.i4 588228
	          stfld unsigned int32 MadCat.DevProfile::SigAddr
	          dup 
	          ldc.i4 843930187
	          stfld unsigned int32 MadCat.DevProfile::Sig
	          dup 
	          ldc.i4.4 
	          newarr [mscorlib]System.Int32
	          dup 
	          ldc.i4.0 
	          ldc.i4.0 
	          stelem.i4 
	          dup 
	          ldc.i4.1 
	          ldc.i4.2 
	          stelem.i4 
	          dup 
	          ldc.i4.2 
	          ldc.i4.3 
	          stelem.i4 
	          dup 
	          ldc.i4.3 
	          ldc.i4.1 
	          stelem.i4 
	          stfld int32[] MadCat.DevProfile::Pal
	          stelem.ref 
	IL_00ea:  stsfld class MadCat.DevProfile[] MadCat.DevProfile::All
	IL_00ef:  ret 
    } // end of method DevProfile::.cctor

  } // end of class MadCat.DevProfile
}

.namespace MadCat
{
  .class private auto ansi abstract sealed beforefieldinit Log
  	extends [mscorlib]System.Object
  {
    .field  private static initonly  object lk

    // method line 9
    .method public static hidebysig specialname 
           default string get_FilePath ()  cil managed 
    {
        	// Code size 23 (0x17)
	.maxstack 8
	IL_0000:  ldc.i4.s 0x1a
	IL_0002:  call string class [mscorlib]System.Environment::GetFolderPath(valuetype [mscorlib]System.Environment/SpecialFolder)
	IL_0007:  ldstr "MadCatEQ Seletor de Slots"
	IL_000c:  ldstr "log.txt"
	IL_0011:  call string class [mscorlib]System.IO.Path::Combine(string, string, string)
	IL_0016:  ret 
    } // end of method Log::get_FilePath

    // method line 10
    .method public static hidebysig 
           default void W (string s)  cil managed 
    {
        	// Code size 138 (0x8a)
	.maxstack 5
	.locals init (
		object	V_0,
		bool	V_1,
		class [mscorlib]System.IO.FileInfo	V_2,
		valuetype [mscorlib]System.DateTime	V_3)
	.try { // 1
	  IL_0000:  ldsfld object MadCat.Log::lk
	  IL_0005:  stloc.0 
	  IL_0006:  ldc.i4.0 
	  IL_0007:  stloc.1 
	  .try { // 0
	    IL_0008:  ldloc.0 
	    IL_0009:  ldloca.s 1
	    IL_000b:  call void class [mscorlib]System.Threading.Monitor::Enter(object, [out] bool&)
	    IL_0010:  call string class MadCat.Log::get_FilePath()
	    IL_0015:  call string class [mscorlib]System.IO.Path::GetDirectoryName(string)
	    IL_001a:  call class [mscorlib]System.IO.DirectoryInfo class [mscorlib]System.IO.Directory::CreateDirectory(string)
	    IL_001f:  pop 
	    IL_0020:  call string class MadCat.Log::get_FilePath()
	    IL_0025:  newobj instance void class [mscorlib]System.IO.FileInfo::'.ctor'(string)
	    IL_002a:  stloc.2 
	    IL_002b:  ldloc.2 
	    IL_002c:  callvirt instance bool class [mscorlib]System.IO.FileSystemInfo::get_Exists()
	    IL_0031:  brfalse.s IL_0047

	    IL_0033:  ldloc.2 
	    IL_0034:  callvirt instance int64 class [mscorlib]System.IO.FileInfo::get_Length()
	    IL_0039:  ldc.i4 524288
	    IL_003e:  conv.i8 
	    IL_003f:  ble.s IL_0047

	    IL_0041:  ldloc.2 
	    IL_0042:  callvirt instance void class [mscorlib]System.IO.FileSystemInfo::Delete()
	    IL_0047:  call string class MadCat.Log::get_FilePath()
	    IL_004c:  call valuetype [mscorlib]System.DateTime valuetype [mscorlib]System.DateTime::get_Now()
	    IL_0051:  stloc.3 
	    IL_0052:  ldloca.s 3
	    IL_0054:  ldstr "yyyy-MM-dd HH:mm:ss.fff"
	    IL_0059:  call instance string valuetype [mscorlib]System.DateTime::ToString(string)
	    IL_005e:  ldstr "  "
	    IL_0063:  ldarg.0 
	    IL_0064:  ldstr "\r\n"
	    IL_0069:  call string string::Concat(string, string, string, string)
	    IL_006e:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_UTF8()
	    IL_0073:  call void class [mscorlib]System.IO.File::AppendAllText(string, string, class [mscorlib]System.Text.Encoding)
	    IL_0078:  leave.s IL_0084

	  } // end .try 0
	  finally  { // 0
	    IL_007a:  ldloc.1 
	    IL_007b:  brfalse.s IL_0083

	    IL_007d:  ldloc.0 
	    IL_007e:  call void class [mscorlib]System.Threading.Monitor::Exit(object)
	    IL_0083:  endfinally 
	  } // end handler 0
	  IL_0084:  leave.s IL_0089

	} // end .try 1
	catch class [mscorlib]System.Object { // 1
	  IL_0086:  pop 
	  IL_0087:  leave.s IL_0089

	} // end handler 1
	IL_0089:  ret 
    } // end of method Log::W

    // method line 11
    .method private static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        	// Code size 11 (0xb)
	.maxstack 8
	IL_0000:  newobj instance void object::'.ctor'()
	IL_0005:  stsfld object MadCat.Log::lk
	IL_000a:  ret 
    } // end of method Log::.cctor

	.property string FilePath ()
	{
		.get default string MadCat.Log::get_FilePath () 
	}
  } // end of class MadCat.Log
}

.namespace MadCat
{
  .class private auto ansi beforefieldinit Theme
  	extends [mscorlib]System.Object
  {
    .field  public  bool Dark
    .field  public  valuetype [System.Drawing]System.Drawing.Color Bg
    .field  public  valuetype [System.Drawing]System.Drawing.Color Fg
    .field  public  valuetype [System.Drawing]System.Drawing.Color Mut
    .field  public  valuetype [System.Drawing]System.Drawing.Color Bd
    .field  public  valuetype [System.Drawing]System.Drawing.Color Ac
    .field  public  valuetype [System.Drawing]System.Drawing.Color Acf
    .field  public  valuetype [System.Drawing]System.Drawing.Color Gr

    // method line 12
    .method public static hidebysig 
           default class MadCat.Theme Make (bool dark)  cil managed 
    {
        	// Code size 251 (0xfb)
	.maxstack 5
	.locals init (
		class MadCat.Theme	V_0)
	IL_0000:  newobj instance void class MadCat.Theme::'.ctor'()
	IL_0005:  dup 
	IL_0006:  ldarg.0 
	IL_0007:  stfld bool MadCat.Theme::Dark
	IL_000c:  stloc.0 
	IL_000d:  ldarg.0 
	IL_000e:  brfalse.s IL_008e

	IL_0010:  ldloc.0 
	IL_0011:  ldstr "#121212"
	IL_0016:  call valuetype [System.Drawing]System.Drawing.Color class MadCat.K::Hex(string)
	IL_001b:  stfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Bg
	IL_0020:  ldloc.0 
	IL_0021:  ldstr "#ececec"
	IL_0026:  call valuetype [System.Drawing]System.Drawing.Color class MadCat.K::Hex(string)
	IL_002b:  stfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Fg
	IL_0030:  ldloc.0 
	IL_0031:  ldstr "#9a9a9a"
	IL_0036:  call valuetype [System.Drawing]System.Drawing.Color class MadCat.K::Hex(string)
	IL_003b:  stfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Mut
	IL_0040:  ldloc.0 
	IL_0041:  ldstr "#3c3c3c"
	IL_0046:  call valuetype [System.Drawing]System.Drawing.Color class MadCat.K::Hex(string)
	IL_004b:  stfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Bd
	IL_0050:  ldloc.0 
	IL_0051:  ldstr "#d6d6d6"
	IL_0056:  call valuetype [System.Drawing]System.Drawing.Color class MadCat.K::Hex(string)
	IL_005b:  stfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Ac
	IL_0060:  ldloc.0 
	IL_0061:  ldstr "#111111"
	IL_0066:  call valuetype [System.Drawing]System.Drawing.Color class MadCat.K::Hex(string)
	IL_006b:  stfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Acf
	IL_0070:  ldloc.0 
	IL_0071:  ldc.i4.s 0x1a
	IL_0073:  ldc.i4 255
	IL_0078:  ldc.i4 255
	IL_007d:  ldc.i4 255
	IL_0082:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32, int32)
	IL_0087:  stfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Gr
	IL_008c:  br.s IL_00f9

	IL_008e:  ldloc.0 
	IL_008f:  ldstr "#ececec"
	IL_0094:  call valuetype [System.Drawing]System.Drawing.Color class MadCat.K::Hex(string)
	IL_0099:  stfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Bg
	IL_009e:  ldloc.0 
	IL_009f:  ldstr "#151515"
	IL_00a4:  call valuetype [System.Drawing]System.Drawing.Color class MadCat.K::Hex(string)
	IL_00a9:  stfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Fg
	IL_00ae:  ldloc.0 
	IL_00af:  ldstr "#6a6a6a"
	IL_00b4:  call valuetype [System.Drawing]System.Drawing.Color class MadCat.K::Hex(string)
	IL_00b9:  stfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Mut
	IL_00be:  ldloc.0 
	IL_00bf:  ldstr "#b8b8b8"
	IL_00c4:  call valuetype [System.Drawing]System.Drawing.Color class MadCat.K::Hex(string)
	IL_00c9:  stfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Bd
	IL_00ce:  ldloc.0 
	IL_00cf:  ldstr "#2b2b2b"
	IL_00d4:  call valuetype [System.Drawing]System.Drawing.Color class MadCat.K::Hex(string)
	IL_00d9:  stfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Ac
	IL_00de:  ldloc.0 
	IL_00df:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	IL_00e4:  stfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Acf
	IL_00e9:  ldloc.0 
	IL_00ea:  ldc.i4.s 0x18
	IL_00ec:  ldc.i4.0 
	IL_00ed:  ldc.i4.0 
	IL_00ee:  ldc.i4.0 
	IL_00ef:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32, int32)
	IL_00f4:  stfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Gr
	IL_00f9:  ldloc.0 
	IL_00fa:  ret 
    } // end of method Theme::Make

    // method line 13
    .method public static hidebysig 
           default bool SystemDark ()  cil managed 
    {
        	// Code size 74 (0x4a)
	.maxstack 2
	.locals init (
		class [mscorlib]Microsoft.Win32.RegistryKey	V_0,
		object	V_1,
		bool	V_2)
	.try { // 1
	  IL_0000:  ldsfld class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.Registry::CurrentUser
	  IL_0005:  ldstr "Software\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize"
	  IL_000a:  callvirt instance class [mscorlib]Microsoft.Win32.RegistryKey class [mscorlib]Microsoft.Win32.RegistryKey::OpenSubKey(string)
	  IL_000f:  stloc.0 
	  .try { // 0
	    IL_0010:  ldloc.0 
	    IL_0011:  brtrue.s IL_0016

	    IL_0013:  ldnull 
	    IL_0014:  br.s IL_0021

	    IL_0016:  ldloc.0 
	    IL_0017:  ldstr "AppsUseLightTheme"
	    IL_001c:  call instance object class [mscorlib]Microsoft.Win32.RegistryKey::GetValue(string)
	    IL_0021:  stloc.1 
	    IL_0022:  ldloc.1 
	    IL_0023:  isinst [mscorlib]System.Int32
	    IL_0028:  brfalse.s IL_0035

	    IL_002a:  ldloc.1 
	    IL_002b:  unbox.any [mscorlib]System.Int32
	    IL_0030:  ldc.i4.0 
	    IL_0031:  ceq 
	    IL_0033:  br.s IL_0036

	    IL_0035:  ldc.i4.0 
	    IL_0036:  stloc.2 
	    IL_0037:  leave.s IL_0048

	  } // end .try 0
	  finally  { // 0
	    IL_0039:  ldloc.0 
	    IL_003a:  brfalse.s IL_0042

	    IL_003c:  ldloc.0 
	    IL_003d:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0042:  endfinally 
	  } // end handler 0
	} // end .try 1
	catch class [mscorlib]System.Object { // 1
	  IL_0043:  pop 
	  IL_0044:  ldc.i4.0 
	  IL_0045:  stloc.2 
	  IL_0046:  leave.s IL_0048

	} // end handler 1
	IL_0048:  ldloc.2 
	IL_0049:  ret 
    } // end of method Theme::SystemDark

    // method line 14
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method Theme::.ctor

  } // end of class MadCat.Theme
}

.namespace MadCat
{
  .class private auto ansi beforefieldinit Config
  	extends [mscorlib]System.Object
  {
    .field  public static initonly  int32[] DefMods
    .field  public static initonly  int32[] DefVks
    .field  public  int32[] Mods
    .field  public  int32[] Vks
    .field  public  string Theme
    .field  public  string BootOnExit
    .field  public  int32 Boot
    .field  public  string[] Names
    .field  public  int32 X
    .field  public  int32 Y

    // method line 15
    .method private static hidebysig specialname 
           default string get_Dir ()  cil managed 
    {
        	// Code size 18 (0x12)
	.maxstack 8
	IL_0000:  ldc.i4.s 0x1a
	IL_0002:  call string class [mscorlib]System.Environment::GetFolderPath(valuetype [mscorlib]System.Environment/SpecialFolder)
	IL_0007:  ldstr "MadCatEQ Seletor de Slots"
	IL_000c:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	IL_0011:  ret 
    } // end of method Config::get_Dir

    // method line 16
    .method private static hidebysig specialname 
           default string get_FilePath ()  cil managed 
    {
        	// Code size 16 (0x10)
	.maxstack 8
	IL_0000:  call string class MadCat.Config::get_Dir()
	IL_0005:  ldstr "config.ini"
	IL_000a:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	IL_000f:  ret 
    } // end of method Config::get_FilePath

    // method line 17
    .method public static hidebysig 
           default class MadCat.Config Load ()  cil managed 
    {
        	// Code size 647 (0x287)
	.maxstack 5
	.locals init (
		class MadCat.Config	V_0,
		string	V_1,
		class MadCat.Config	V_2,
		string[]	V_3,
		int32	V_4,
		string	V_5,
		int32	V_6,
		string	V_7,
		string	V_8,
		int32	V_9,
		int32	V_10,
		string[]	V_11,
		int32	V_12,
		int32	V_13)
	IL_0000:  newobj instance void class MadCat.Config::'.ctor'()
	IL_0005:  stloc.0 
	.try { // 0
	  IL_0006:  ldc.i4.s 0x1a
	  IL_0008:  call string class [mscorlib]System.Environment::GetFolderPath(valuetype [mscorlib]System.Environment/SpecialFolder)
	  IL_000d:  ldstr "MadCatEQ Presets"
	  IL_0012:  ldstr "config.ini"
	  IL_0017:  call string class [mscorlib]System.IO.Path::Combine(string, string, string)
	  IL_001c:  stloc.1 
	  IL_001d:  call string class MadCat.Config::get_FilePath()
	  IL_0022:  call bool class [mscorlib]System.IO.File::Exists(string)
	  IL_0027:  brtrue.s IL_0047

	  IL_0029:  ldloc.1 
	  IL_002a:  call bool class [mscorlib]System.IO.File::Exists(string)
	  IL_002f:  brfalse.s IL_0047

	  IL_0031:  call string class MadCat.Config::get_Dir()
	  IL_0036:  call class [mscorlib]System.IO.DirectoryInfo class [mscorlib]System.IO.Directory::CreateDirectory(string)
	  IL_003b:  pop 
	  IL_003c:  ldloc.1 
	  IL_003d:  call string class MadCat.Config::get_FilePath()
	  IL_0042:  call void class [mscorlib]System.IO.File::Copy(string, string)
	  IL_0047:  leave.s IL_004c

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_0049:  pop 
	  IL_004a:  leave.s IL_004c

	} // end handler 0
	IL_004c:  nop 
	.try { // 1
	  IL_004d:  call string class MadCat.Config::get_FilePath()
	  IL_0052:  call bool class [mscorlib]System.IO.File::Exists(string)
	  IL_0057:  brtrue.s IL_0060

	  IL_0059:  ldloc.0 
	  IL_005a:  stloc.2 
	  IL_005b:  leave IL_0285

	  IL_0060:  call string class MadCat.Config::get_FilePath()
	  IL_0065:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_UTF8()
	  IL_006a:  call string[] class [mscorlib]System.IO.File::ReadAllLines(string, class [mscorlib]System.Text.Encoding)
	  IL_006f:  stloc.3 
	  IL_0070:  ldc.i4.0 
	  IL_0071:  stloc.s 4
	  IL_0073:  br IL_0274

	  IL_0078:  ldloc.3 
	  IL_0079:  ldloc.s 4
	  IL_007b:  ldelem.ref 
	  IL_007c:  stloc.s 5
	  IL_007e:  ldloc.s 5
	  IL_0080:  ldc.i4.s 0x3d
	  IL_0082:  callvirt instance int32 string::IndexOf(char)
	  IL_0087:  stloc.s 6
	  IL_0089:  ldloc.s 6
	  IL_008b:  ldc.i4.1 
	  IL_008c:  blt IL_026e

	  IL_0091:  ldloc.s 5
	  IL_0093:  ldc.i4.0 
	  IL_0094:  ldloc.s 6
	  IL_0096:  callvirt instance string string::Substring(int32, int32)
	  IL_009b:  callvirt instance string string::Trim()
	  IL_00a0:  stloc.s 7
	  IL_00a2:  ldloc.s 5
	  IL_00a4:  ldloc.s 6
	  IL_00a6:  ldc.i4.1 
	  IL_00a7:  add 
	  IL_00a8:  callvirt instance string string::Substring(int32)
	  IL_00ad:  callvirt instance string string::Trim()
	  IL_00b2:  stloc.s 8
	  IL_00b4:  ldloc.s 7
	  IL_00b6:  callvirt instance int32 string::get_Length()
	  IL_00bb:  ldc.i4.3 
	  IL_00bc:  bne.un IL_014c

	  IL_00c1:  ldloc.s 7
	  IL_00c3:  ldstr "hk"
	  IL_00c8:  callvirt instance bool string::StartsWith(string)
	  IL_00cd:  brfalse.s IL_014c

	  IL_00cf:  ldloc.s 7
	  IL_00d1:  ldc.i4.2 
	  IL_00d2:  callvirt instance char string::get_Chars(int32)
	  IL_00d7:  call bool char::IsDigit(char)
	  IL_00dc:  brfalse.s IL_014c

	  IL_00de:  ldloc.s 7
	  IL_00e0:  ldc.i4.2 
	  IL_00e1:  callvirt instance char string::get_Chars(int32)
	  IL_00e6:  ldc.i4.s 0x30
	  IL_00e8:  sub 
	  IL_00e9:  stloc.s 10
	  IL_00eb:  ldloc.s 8
	  IL_00ed:  ldc.i4.1 
	  IL_00ee:  newarr [mscorlib]System.Char
	  IL_00f3:  dup 
	  IL_00f4:  ldc.i4.0 
	  IL_00f5:  ldc.i4.s 0x2c
	  IL_00f7:  stelem.i2 
	  IL_00f8:  callvirt instance string[] string::Split(char[])
	  IL_00fd:  stloc.s 11
	  IL_00ff:  ldloc.s 10
	  IL_0101:  ldc.i4.4 
	  IL_0102:  bge IL_026e

	  IL_0107:  ldloc.s 11
	  IL_0109:  ldlen 
	  IL_010a:  conv.i4 
	  IL_010b:  ldc.i4.2 
	  IL_010c:  bne.un IL_026e

	  IL_0111:  ldloc.s 11
	  IL_0113:  ldc.i4.0 
	  IL_0114:  ldelem.ref 
	  IL_0115:  ldloca.s 12
	  IL_0117:  call bool int32::TryParse(string, [out] int32&)
	  IL_011c:  brfalse IL_026e

	  IL_0121:  ldloc.s 11
	  IL_0123:  ldc.i4.1 
	  IL_0124:  ldelem.ref 
	  IL_0125:  ldloca.s 13
	  IL_0127:  call bool int32::TryParse(string, [out] int32&)
	  IL_012c:  brfalse IL_026e

	  IL_0131:  ldloc.0 
	  IL_0132:  ldfld int32[] MadCat.Config::Mods
	  IL_0137:  ldloc.s 10
	  IL_0139:  ldloc.s 12
	  IL_013b:  stelem.i4 
	  IL_013c:  ldloc.0 
	  IL_013d:  ldfld int32[] MadCat.Config::Vks
	  IL_0142:  ldloc.s 10
	  IL_0144:  ldloc.s 13
	  IL_0146:  stelem.i4 
	  IL_0147:  br IL_026e

	  IL_014c:  ldloc.s 7
	  IL_014e:  callvirt instance int32 string::get_Length()
	  IL_0153:  ldc.i4.2 
	  IL_0154:  bne.un.s IL_019d

	  IL_0156:  ldloc.s 7
	  IL_0158:  ldc.i4.0 
	  IL_0159:  callvirt instance char string::get_Chars(int32)
	  IL_015e:  ldc.i4.s 0x6e
	  IL_0160:  bne.un.s IL_019d

	  IL_0162:  ldloc.s 7
	  IL_0164:  ldc.i4.1 
	  IL_0165:  callvirt instance char string::get_Chars(int32)
	  IL_016a:  call bool char::IsDigit(char)
	  IL_016f:  brfalse.s IL_019d

	  IL_0171:  ldloc.s 7
	  IL_0173:  ldc.i4.1 
	  IL_0174:  callvirt instance char string::get_Chars(int32)
	  IL_0179:  ldc.i4.s 0x30
	  IL_017b:  sub 
	  IL_017c:  ldc.i4.4 
	  IL_017d:  bge.s IL_019d

	  IL_017f:  ldloc.0 
	  IL_0180:  ldfld string[] MadCat.Config::Names
	  IL_0185:  ldloc.s 7
	  IL_0187:  ldc.i4.1 
	  IL_0188:  callvirt instance char string::get_Chars(int32)
	  IL_018d:  ldc.i4.s 0x30
	  IL_018f:  sub 
	  IL_0190:  ldloc.s 8
	  IL_0192:  call string class [System]System.Uri::UnescapeDataString(string)
	  IL_0197:  stelem.ref 
	  IL_0198:  br IL_026e

	  IL_019d:  ldloc.s 7
	  IL_019f:  ldstr "theme"
	  IL_01a4:  call bool string::op_Equality(string, string)
	  IL_01a9:  brfalse.s IL_01b8

	  IL_01ab:  ldloc.0 
	  IL_01ac:  ldloc.s 8
	  IL_01ae:  stfld string MadCat.Config::Theme
	  IL_01b3:  br IL_026e

	  IL_01b8:  ldloc.s 7
	  IL_01ba:  ldstr "boot"
	  IL_01bf:  call bool string::op_Equality(string, string)
	  IL_01c4:  brfalse.s IL_01e8

	  IL_01c6:  ldloc.s 8
	  IL_01c8:  ldloca.s 9
	  IL_01ca:  call bool int32::TryParse(string, [out] int32&)
	  IL_01cf:  brfalse.s IL_01e8

	  IL_01d1:  ldloc.s 9
	  IL_01d3:  ldc.i4.m1 
	  IL_01d4:  blt.s IL_01e8

	  IL_01d6:  ldloc.s 9
	  IL_01d8:  ldc.i4.4 
	  IL_01d9:  bge.s IL_01e8

	  IL_01db:  ldloc.0 
	  IL_01dc:  ldloc.s 9
	  IL_01de:  stfld int32 MadCat.Config::Boot
	  IL_01e3:  br IL_026e

	  IL_01e8:  ldloc.s 7
	  IL_01ea:  ldstr "bootOnExit"
	  IL_01ef:  call bool string::op_Equality(string, string)
	  IL_01f4:  brfalse.s IL_022a

	  IL_01f6:  ldloc.s 8
	  IL_01f8:  ldstr "ask"
	  IL_01fd:  call bool string::op_Equality(string, string)
	  IL_0202:  brtrue.s IL_0220

	  IL_0204:  ldloc.s 8
	  IL_0206:  ldstr "yes"
	  IL_020b:  call bool string::op_Equality(string, string)
	  IL_0210:  brtrue.s IL_0220

	  IL_0212:  ldloc.s 8
	  IL_0214:  ldstr "no"
	  IL_0219:  call bool string::op_Equality(string, string)
	  IL_021e:  brfalse.s IL_022a

	  IL_0220:  ldloc.0 
	  IL_0221:  ldloc.s 8
	  IL_0223:  stfld string MadCat.Config::BootOnExit
	  IL_0228:  br.s IL_026e

	  IL_022a:  ldloc.s 7
	  IL_022c:  ldstr "x"
	  IL_0231:  call bool string::op_Equality(string, string)
	  IL_0236:  brfalse.s IL_024d

	  IL_0238:  ldloc.s 8
	  IL_023a:  ldloca.s 9
	  IL_023c:  call bool int32::TryParse(string, [out] int32&)
	  IL_0241:  brfalse.s IL_024d

	  IL_0243:  ldloc.0 
	  IL_0244:  ldloc.s 9
	  IL_0246:  stfld int32 MadCat.Config::X
	  IL_024b:  br.s IL_026e

	  IL_024d:  ldloc.s 7
	  IL_024f:  ldstr "y"
	  IL_0254:  call bool string::op_Equality(string, string)
	  IL_0259:  brfalse.s IL_026e

	  IL_025b:  ldloc.s 8
	  IL_025d:  ldloca.s 9
	  IL_025f:  call bool int32::TryParse(string, [out] int32&)
	  IL_0264:  brfalse.s IL_026e

	  IL_0266:  ldloc.0 
	  IL_0267:  ldloc.s 9
	  IL_0269:  stfld int32 MadCat.Config::Y
	  IL_026e:  ldloc.s 4
	  IL_0270:  ldc.i4.1 
	  IL_0271:  add 
	  IL_0272:  stloc.s 4
	  IL_0274:  ldloc.s 4
	  IL_0276:  ldloc.3 
	  IL_0277:  ldlen 
	  IL_0278:  conv.i4 
	  IL_0279:  blt IL_0078

	  IL_027e:  leave.s IL_0283

	} // end .try 1
	catch class [mscorlib]System.Object { // 1
	  IL_0280:  pop 
	  IL_0281:  leave.s IL_0283

	} // end handler 1
	IL_0283:  ldloc.0 
	IL_0284:  ret 
	IL_0285:  ldloc.2 
	IL_0286:  ret 
    } // end of method Config::Load

    // method line 18
    .method public hidebysig 
           instance default void Save ()  cil managed 
    {
        	// Code size 355 (0x163)
	.maxstack 6
	.locals init (
		class [mscorlib]System.Text.StringBuilder	V_0,
		int32	V_1,
		int32	V_2)
	.try { // 0
	  IL_0000:  call string class MadCat.Config::get_Dir()
	  IL_0005:  call class [mscorlib]System.IO.DirectoryInfo class [mscorlib]System.IO.Directory::CreateDirectory(string)
	  IL_000a:  pop 
	  IL_000b:  newobj instance void class [mscorlib]System.Text.StringBuilder::'.ctor'()
	  IL_0010:  stloc.0 
	  IL_0011:  ldc.i4.0 
	  IL_0012:  stloc.1 
	  IL_0013:  br.s IL_0075

	  IL_0015:  ldloc.0 
	  IL_0016:  ldc.i4.6 
	  IL_0017:  newarr [mscorlib]System.String
	  IL_001c:  dup 
	  IL_001d:  ldc.i4.0 
	  IL_001e:  ldstr "hk"
	  IL_0023:  stelem.ref 
	  IL_0024:  dup 
	  IL_0025:  ldc.i4.1 
	  IL_0026:  ldloca.s 1
	  IL_0028:  call instance string int32::ToString()
	  IL_002d:  stelem.ref 
	  IL_002e:  dup 
	  IL_002f:  ldc.i4.2 
	  IL_0030:  ldstr "="
	  IL_0035:  stelem.ref 
	  IL_0036:  dup 
	  IL_0037:  ldc.i4.3 
	  IL_0038:  ldarg.0 
	  IL_0039:  ldfld int32[] MadCat.Config::Mods
	  IL_003e:  ldloc.1 
	  IL_003f:  ldelema [mscorlib]System.Int32
	  IL_0044:  call instance string int32::ToString()
	  IL_0049:  stelem.ref 
	  IL_004a:  dup 
	  IL_004b:  ldc.i4.4 
	  IL_004c:  ldstr ","
	  IL_0051:  stelem.ref 
	  IL_0052:  dup 
	  IL_0053:  ldc.i4.5 
	  IL_0054:  ldarg.0 
	  IL_0055:  ldfld int32[] MadCat.Config::Vks
	  IL_005a:  ldloc.1 
	  IL_005b:  ldelema [mscorlib]System.Int32
	  IL_0060:  call instance string int32::ToString()
	  IL_0065:  stelem.ref 
	  IL_0066:  call string string::Concat(string[])
	  IL_006b:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::AppendLine(string)
	  IL_0070:  pop 
	  IL_0071:  ldloc.1 
	  IL_0072:  ldc.i4.1 
	  IL_0073:  add 
	  IL_0074:  stloc.1 
	  IL_0075:  ldloc.1 
	  IL_0076:  ldc.i4.4 
	  IL_0077:  blt.s IL_0015

	  IL_0079:  ldc.i4.0 
	  IL_007a:  stloc.2 
	  IL_007b:  br.s IL_00b4

	  IL_007d:  ldloc.0 
	  IL_007e:  ldstr "n"
	  IL_0083:  ldloca.s 2
	  IL_0085:  call instance string int32::ToString()
	  IL_008a:  ldstr "="
	  IL_008f:  ldarg.0 
	  IL_0090:  ldfld string[] MadCat.Config::Names
	  IL_0095:  ldloc.2 
	  IL_0096:  ldelem.ref 
	  IL_0097:  dup 
	  IL_0098:  brtrue.s IL_00a0

	  IL_009a:  pop 
	  IL_009b:  ldsfld string [mscorlib]System.String::Empty
	  IL_00a0:  call string class [System]System.Uri::EscapeDataString(string)
	  IL_00a5:  call string string::Concat(string, string, string, string)
	  IL_00aa:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::AppendLine(string)
	  IL_00af:  pop 
	  IL_00b0:  ldloc.2 
	  IL_00b1:  ldc.i4.1 
	  IL_00b2:  add 
	  IL_00b3:  stloc.2 
	  IL_00b4:  ldloc.2 
	  IL_00b5:  ldc.i4.4 
	  IL_00b6:  blt.s IL_007d

	  IL_00b8:  ldloc.0 
	  IL_00b9:  ldstr "theme="
	  IL_00be:  ldarg.0 
	  IL_00bf:  ldfld string MadCat.Config::Theme
	  IL_00c4:  call string string::Concat(string, string)
	  IL_00c9:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::AppendLine(string)
	  IL_00ce:  pop 
	  IL_00cf:  ldloc.0 
	  IL_00d0:  ldstr "bootOnExit="
	  IL_00d5:  ldarg.0 
	  IL_00d6:  ldfld string MadCat.Config::BootOnExit
	  IL_00db:  call string string::Concat(string, string)
	  IL_00e0:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::AppendLine(string)
	  IL_00e5:  pop 
	  IL_00e6:  ldloc.0 
	  IL_00e7:  ldstr "boot="
	  IL_00ec:  ldarg.0 
	  IL_00ed:  ldflda int32 MadCat.Config::Boot
	  IL_00f2:  call instance string int32::ToString()
	  IL_00f7:  call string string::Concat(string, string)
	  IL_00fc:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::AppendLine(string)
	  IL_0101:  pop 
	  IL_0102:  ldarg.0 
	  IL_0103:  ldfld int32 MadCat.Config::X
	  IL_0108:  ldc.i4 -2147483648
	  IL_010d:  beq.s IL_0147

	  IL_010f:  ldloc.0 
	  IL_0110:  ldstr "x="
	  IL_0115:  ldarg.0 
	  IL_0116:  ldflda int32 MadCat.Config::X
	  IL_011b:  call instance string int32::ToString()
	  IL_0120:  call string string::Concat(string, string)
	  IL_0125:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::AppendLine(string)
	  IL_012a:  pop 
	  IL_012b:  ldloc.0 
	  IL_012c:  ldstr "y="
	  IL_0131:  ldarg.0 
	  IL_0132:  ldflda int32 MadCat.Config::Y
	  IL_0137:  call instance string int32::ToString()
	  IL_013c:  call string string::Concat(string, string)
	  IL_0141:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::AppendLine(string)
	  IL_0146:  pop 
	  IL_0147:  call string class MadCat.Config::get_FilePath()
	  IL_014c:  ldloc.0 
	  IL_014d:  callvirt instance string object::ToString()
	  IL_0152:  ldc.i4.0 
	  IL_0153:  newobj instance void class [mscorlib]System.Text.UTF8Encoding::'.ctor'(bool)
	  IL_0158:  call void class [mscorlib]System.IO.File::WriteAllText(string, string, class [mscorlib]System.Text.Encoding)
	  IL_015d:  leave.s IL_0162

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_015f:  pop 
	  IL_0160:  leave.s IL_0162

	} // end handler 0
	IL_0162:  ret 
    } // end of method Config::Save

    // method line 19
    .method public static hidebysig 
           default string KeyText (int32 mods, int32 vk)  cil managed 
    {
        	// Code size 79 (0x4f)
	.maxstack 2
	.locals init (
		string	V_0)
	IL_0000:  ldarg.1 
	IL_0001:  brtrue.s IL_0009

	IL_0003:  ldstr "(nenhum)"
		  call string class MadCat.X::T(string)
	IL_0008:  ret 
	IL_0009:  ldsfld string [mscorlib]System.String::Empty
	IL_000e:  stloc.0 
	IL_000f:  ldarg.0 
	IL_0010:  ldc.i4.2 
	IL_0011:  and 
	IL_0012:  brfalse.s IL_0020

	IL_0014:  ldloc.0 
	IL_0015:  ldstr "Ctrl+"
	IL_001a:  call string string::Concat(string, string)
	IL_001f:  stloc.0 
	IL_0020:  ldarg.0 
	IL_0021:  ldc.i4.1 
	IL_0022:  and 
	IL_0023:  brfalse.s IL_0031

	IL_0025:  ldloc.0 
	IL_0026:  ldstr "Alt+"
	IL_002b:  call string string::Concat(string, string)
	IL_0030:  stloc.0 
	IL_0031:  ldarg.0 
	IL_0032:  ldc.i4.4 
	IL_0033:  and 
	IL_0034:  brfalse.s IL_0042

	IL_0036:  ldloc.0 
	IL_0037:  ldstr "Shift+"
	IL_003c:  call string string::Concat(string, string)
	IL_0041:  stloc.0 
	IL_0042:  ldloc.0 
	IL_0043:  ldarg.1 
	IL_0044:  call string class MadCat.Config::KeyName(int32)
	IL_0049:  call string string::Concat(string, string)
	IL_004e:  ret 
    } // end of method Config::KeyText

    // method line 20
    .method private static hidebysig 
           default string KeyName (int32 vk)  cil managed 
    {
        	// Code size 373 (0x175)
	.maxstack 3
	.locals init (
		char	V_0,
		int32	V_1,
		valuetype [System.Windows.Forms]System.Windows.Forms.Keys	V_2)
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.s 0x30
	IL_0003:  blt.s IL_0015

	IL_0005:  ldarg.0 
	IL_0006:  ldc.i4.s 0x39
	IL_0008:  bgt.s IL_0015

	IL_000a:  ldarg.0 
	IL_000b:  conv.u2 
	IL_000c:  stloc.0 
	IL_000d:  ldloca.s 0
	IL_000f:  call instance string char::ToString()
	IL_0014:  ret 
	IL_0015:  ldarg.0 
	IL_0016:  ldc.i4.s 0x41
	IL_0018:  blt.s IL_002a

	IL_001a:  ldarg.0 
	IL_001b:  ldc.i4.s 0x5a
	IL_001d:  bgt.s IL_002a

	IL_001f:  ldarg.0 
	IL_0020:  conv.u2 
	IL_0021:  stloc.0 
	IL_0022:  ldloca.s 0
	IL_0024:  call instance string char::ToString()
	IL_0029:  ret 
	IL_002a:  ldarg.0 
	IL_002b:  ldc.i4.s 0x60
	IL_002d:  blt.s IL_004b

	IL_002f:  ldarg.0 
	IL_0030:  ldc.i4.s 0x69
	IL_0032:  bgt.s IL_004b

	IL_0034:  ldstr "Num "
	IL_0039:  ldarg.0 
	IL_003a:  ldc.i4.s 0x60
	IL_003c:  sub 
	IL_003d:  stloc.1 
	IL_003e:  ldloca.s 1
	IL_0040:  call instance string int32::ToString()
	IL_0045:  call string string::Concat(string, string)
	IL_004a:  ret 
	IL_004b:  ldarg.0 
	IL_004c:  ldc.i4.s 0x70
	IL_004e:  blt.s IL_006f

	IL_0050:  ldarg.0 
	IL_0051:  ldc.i4 135
	IL_0056:  bgt.s IL_006f

	IL_0058:  ldstr "F"
	IL_005d:  ldarg.0 
	IL_005e:  ldc.i4.s 0x6f
	IL_0060:  sub 
	IL_0061:  stloc.1 
	IL_0062:  ldloca.s 1
	IL_0064:  call instance string int32::ToString()
	IL_0069:  call string string::Concat(string, string)
	IL_006e:  ret 
	IL_006f:  ldarg.0 
	IL_0070:  ldc.i4.s 0x20
	IL_0072:  sub 
	IL_0073:  switch (
	  IL_015f,
	  IL_0123,
	  IL_0129,
	  IL_0135,
	  IL_012f,
	  IL_0147,
	  IL_014d,
	  IL_0153,
	  IL_0159,
	  IL_0165,
	  IL_0165,
	  IL_0165,
	  IL_0165,
	  IL_013b,
	  IL_0141)
	IL_00b4:  ldarg.0 
	IL_00b5:  ldc.i4.s 0x6a
	IL_00b7:  sub 
	IL_00b8:  switch (
	  IL_0117,
	  IL_010b,
	  IL_0165,
	  IL_0111,
	  IL_0165,
	  IL_011d)
	IL_00d5:  ldarg.0 
	IL_00d6:  ldc.i4 187
	IL_00db:  sub 
	IL_00dc:  switch (
	  IL_00f9,
	  IL_00ff,
	  IL_00f3,
	  IL_0105)
	IL_00f1:  br.s IL_0165

	IL_00f3:  ldstr "-"
	IL_00f8:  ret 
	IL_00f9:  ldstr "="
	IL_00fe:  ret 
	IL_00ff:  ldstr ","
	IL_0104:  ret 
	IL_0105:  ldstr "."
	IL_010a:  ret 
	IL_010b:  ldstr "Num +"
	IL_0110:  ret 
	IL_0111:  ldstr "Num -"
	IL_0116:  ret 
	IL_0117:  ldstr "Num *"
	IL_011c:  ret 
	IL_011d:  ldstr "Num /"
	IL_0122:  ret 
	IL_0123:  ldstr "PgUp"
	IL_0128:  ret 
	IL_0129:  ldstr "PgDn"
	IL_012e:  ret 
	IL_012f:  ldstr "Home"
	IL_0134:  ret 
	IL_0135:  ldstr "End"
	IL_013a:  ret 
	IL_013b:  ldstr "Ins"
	IL_0140:  ret 
	IL_0141:  ldstr "Del"
	IL_0146:  ret 
	IL_0147:  ldstr bytearray (
	90 21 01 )                                       // .!.
	
	IL_014c:  ret 
	IL_014d:  ldstr bytearray (
	91 21 01 )                                       // .!.
	
	IL_0152:  ret 
	IL_0153:  ldstr bytearray (
	92 21 01 )                                       // .!.
	
	IL_0158:  ret 
	IL_0159:  ldstr bytearray (
	93 21 01 )                                       // .!.
	
	IL_015e:  ret 
	IL_015f:  ldstr bytearray (
	45 00 73 00 70 00 61 00 e7 00 6f 00 01 )         // E.s.p.a...o..
		  call string class MadCat.X::T(string)
	
	IL_0164:  ret 
	IL_0165:  ldarg.0 
	IL_0166:  stloc.2 
	IL_0167:  ldloca.s 2
	IL_0169:  constrained. [System.Windows.Forms]System.Windows.Forms.Keys
	IL_016f:  callvirt instance string object::ToString()
	IL_0174:  ret 
    } // end of method Config::KeyName

    // method line 21
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 144 (0x90)
	.maxstack 5
	IL_0000:  ldarg.0 
	IL_0001:  ldsfld int32[] MadCat.Config::DefMods
	IL_0006:  callvirt instance object class [mscorlib]System.Array::Clone()
	IL_000b:  castclass int32[]
	IL_0010:  stfld int32[] MadCat.Config::Mods
	IL_0015:  ldarg.0 
	IL_0016:  ldsfld int32[] MadCat.Config::DefVks
	IL_001b:  callvirt instance object class [mscorlib]System.Array::Clone()
	IL_0020:  castclass int32[]
	IL_0025:  stfld int32[] MadCat.Config::Vks
	IL_002a:  ldarg.0 
	IL_002b:  ldstr "auto"
	IL_0030:  stfld string MadCat.Config::Theme
	IL_0035:  ldarg.0 
	IL_0036:  ldstr "ask"
	IL_003b:  stfld string MadCat.Config::BootOnExit
	IL_0040:  ldarg.0 
	IL_0041:  ldc.i4.m1 
	IL_0042:  stfld int32 MadCat.Config::Boot
	IL_0047:  ldarg.0 
	IL_0048:  ldc.i4.4 
	IL_0049:  newarr [mscorlib]System.String
	IL_004e:  dup 
	IL_004f:  ldc.i4.0 
	IL_0050:  ldsfld string [mscorlib]System.String::Empty
	IL_0055:  stelem.ref 
	IL_0056:  dup 
	IL_0057:  ldc.i4.1 
	IL_0058:  ldsfld string [mscorlib]System.String::Empty
	IL_005d:  stelem.ref 
	IL_005e:  dup 
	IL_005f:  ldc.i4.2 
	IL_0060:  ldsfld string [mscorlib]System.String::Empty
	IL_0065:  stelem.ref 
	IL_0066:  dup 
	IL_0067:  ldc.i4.3 
	IL_0068:  ldsfld string [mscorlib]System.String::Empty
	IL_006d:  stelem.ref 
	IL_006e:  stfld string[] MadCat.Config::Names
	IL_0073:  ldarg.0 
	IL_0074:  ldc.i4 -2147483648
	IL_0079:  stfld int32 MadCat.Config::X
	IL_007e:  ldarg.0 
	IL_007f:  ldc.i4 -2147483648
	IL_0084:  stfld int32 MadCat.Config::Y
	IL_0089:  ldarg.0 
	IL_008a:  call instance void object::'.ctor'()
	IL_008f:  ret 
    } // end of method Config::.ctor

    // method line 22
    .method private static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        	// Code size 45 (0x2d)
	.maxstack 8
		  ldc.i4 3
		  ldc.i4 3
		  ldc.i4 3
		  ldc.i4 3
		  call int32[] class MadCat.X::Arr4(int32, int32, int32, int32)
	IL_0011:  stsfld int32[] MadCat.Config::DefMods
		  ldc.i4 57
		  ldc.i4 48
		  ldc.i4 189
		  ldc.i4 187
		  call int32[] class MadCat.X::Arr4(int32, int32, int32, int32)
	IL_0027:  stsfld int32[] MadCat.Config::DefVks
	IL_002c:  ret 
    } // end of method Config::.cctor

	.property string Dir ()
	{
		.get default string MadCat.Config::get_Dir () 
	}
	.property string FilePath ()
	{
		.get default string MadCat.Config::get_FilePath () 
	}
  } // end of class MadCat.Config
}

.namespace MadCat
{
  .class private auto ansi abstract sealed beforefieldinit Native
  	extends [mscorlib]System.Object
  {

    // method line 23
    .method public static hidebysig pinvokeimpl ("hid.dll" as "HidD_GetHidGuid" winapi )
           default void HidD_GetHidGuid ([out] valuetype [mscorlib]System.Guid& g)  cil managed preservesig 
    {
            } // end of method Native::HidD_GetHidGuid

    // method line 24
    .method public static hidebysig pinvokeimpl ("hid.dll" as "HidD_GetPreparsedData" winapi )
           default bool HidD_GetPreparsedData (class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle h, [out] native int& p)  cil managed preservesig 
    {
            } // end of method Native::HidD_GetPreparsedData

    // method line 25
    .method public static hidebysig pinvokeimpl ("hid.dll" as "HidD_FreePreparsedData" winapi )
           default bool HidD_FreePreparsedData (native int p)  cil managed preservesig 
    {
            } // end of method Native::HidD_FreePreparsedData

    // method line 26
    .method public static hidebysig pinvokeimpl ("hid.dll" as "HidP_GetCaps" winapi )
           default int32 HidP_GetCaps (native int p, [out] valuetype MadCat.Native/HIDP_CAPS& c)  cil managed preservesig 
    {
            } // end of method Native::HidP_GetCaps

    // method line 27
    .method public static hidebysig pinvokeimpl ("hid.dll" as "HidD_FlushQueue" winapi )
           default bool HidD_FlushQueue (class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle h)  cil managed preservesig 
    {
            } // end of method Native::HidD_FlushQueue

    // method line 28
    .method public static hidebysig pinvokeimpl ("hid.dll" as "HidD_GetProductString" winapi )
           default bool HidD_GetProductString (class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle h, unsigned int8[] buf, int32 len)  cil managed preservesig 
    {
            } // end of method Native::HidD_GetProductString

    // method line 29
    .method public static hidebysig pinvokeimpl ("setupapi.dll" as "SetupDiGetClassDevsW" winapi lasterr )
           default native int SetupDiGetClassDevs (valuetype [mscorlib]System.Guid& g, native int enumerator, native int hwnd, int32 'flags')  cil managed preservesig 
    {
            } // end of method Native::SetupDiGetClassDevs

    // method line 30
    .method public static hidebysig pinvokeimpl ("setupapi.dll" as "SetupDiEnumDeviceInterfaces" winapi lasterr )
           default bool SetupDiEnumDeviceInterfaces (native int set, native int info, valuetype [mscorlib]System.Guid& g, int32 idx, valuetype MadCat.Native/SP_DEVICE_INTERFACE_DATA& d)  cil managed preservesig 
    {
            } // end of method Native::SetupDiEnumDeviceInterfaces

    // method line 31
    .method public static hidebysig pinvokeimpl ("setupapi.dll" as "SetupDiGetDeviceInterfaceDetailW" winapi lasterr )
           default bool SetupDiGetDeviceInterfaceDetail (native int set, valuetype MadCat.Native/SP_DEVICE_INTERFACE_DATA& d, native int det, int32 size, [out] int32& need, native int info)  cil managed preservesig 
    {
            } // end of method Native::SetupDiGetDeviceInterfaceDetail

    // method line 32
    .method public static hidebysig pinvokeimpl ("setupapi.dll" as "SetupDiDestroyDeviceInfoList" winapi )
           default bool SetupDiDestroyDeviceInfoList (native int set)  cil managed preservesig 
    {
            } // end of method Native::SetupDiDestroyDeviceInfoList

    // method line 33
    .method public static hidebysig pinvokeimpl ("kernel32.dll" as "CreateFile" unicode winapi lasterr )
           default class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle CreateFile (string n, unsigned int32 acc, unsigned int32 share, native int sa, unsigned int32 disp, unsigned int32 'flags', native int tmpl)  cil managed preservesig 
    {
            } // end of method Native::CreateFile

    // method line 34
    .method public static hidebysig pinvokeimpl ("kernel32.dll" as "ReadFile" winapi lasterr )
           default bool ReadFile (class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle h, native int buf, int32 n, native int read, native int ov)  cil managed preservesig 
    {
            } // end of method Native::ReadFile

    // method line 35
    .method public static hidebysig pinvokeimpl ("kernel32.dll" as "WriteFile" winapi lasterr )
           default bool WriteFile (class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle h, native int buf, int32 n, native int written, native int ov)  cil managed preservesig 
    {
            } // end of method Native::WriteFile

    // method line 36
    .method public static hidebysig pinvokeimpl ("kernel32.dll" as "GetOverlappedResult" winapi lasterr )
           default bool GetOverlappedResult (class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle h, native int ov, [out] int32& n, bool wait)  cil managed preservesig 
    {
            } // end of method Native::GetOverlappedResult

    // method line 37
    .method public static hidebysig pinvokeimpl ("kernel32.dll" as "CancelIo" winapi )
           default bool CancelIo (class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle h)  cil managed preservesig 
    {
            } // end of method Native::CancelIo

    // method line 38
    .method public static hidebysig pinvokeimpl ("user32.dll" as "RegisterHotKey" winapi )
           default bool RegisterHotKey (native int h, int32 id, int32 mods, int32 vk)  cil managed preservesig 
    {
            } // end of method Native::RegisterHotKey

    // method line 39
    .method public static hidebysig pinvokeimpl ("user32.dll" as "UnregisterHotKey" winapi )
           default bool UnregisterHotKey (native int h, int32 id)  cil managed preservesig 
    {
            } // end of method Native::UnregisterHotKey

    // method line 40
    .method public static hidebysig pinvokeimpl ("user32.dll" as "SetProcessDPIAware" winapi )
           default bool SetProcessDPIAware ()  cil managed preservesig 
    {
            } // end of method Native::SetProcessDPIAware

    // method line 41
    .method public static hidebysig pinvokeimpl ("user32.dll" as "RegisterWindowMessage" unicode winapi )
           default int32 RegisterWindowMessage (string s)  cil managed preservesig 
    {
            } // end of method Native::RegisterWindowMessage

    // method line 42
    .method public static hidebysig pinvokeimpl ("user32.dll" as "PostMessage" winapi )
           default bool PostMessage (native int h, int32 msg, native int w, native int l)  cil managed preservesig 
    {
            } // end of method Native::PostMessage

    // method line 43
    .method public static hidebysig pinvokeimpl ("user32.dll" as "SetForegroundWindow" winapi )
           default bool SetForegroundWindow (native int h)  cil managed preservesig 
    {
            } // end of method Native::SetForegroundWindow

    // method line 44
    .method public static hidebysig pinvokeimpl ("dwmapi.dll" as "DwmSetWindowAttribute" winapi )
           default int32 DwmSetWindowAttribute (native int h, int32 attr, int32& v, int32 size)  cil managed preservesig 
    {
            } // end of method Native::DwmSetWindowAttribute

    // method line 45
    .method public static hidebysig pinvokeimpl ("gdi32.dll" as "CreateRoundRectRgn" winapi )
           default native int CreateRoundRectRgn (int32 x1, int32 y1, int32 x2, int32 y2, int32 w, int32 h)  cil managed preservesig 
    {
            } // end of method Native::CreateRoundRectRgn

    // method line 46
    .method public static hidebysig pinvokeimpl ("user32.dll" as "DestroyIcon" winapi )
           default bool DestroyIcon (native int h)  cil managed preservesig 
    {
            } // end of method Native::DestroyIcon

  .class nested public sequential ansi sealed beforefieldinit SP_DEVICE_INTERFACE_DATA
  	extends [mscorlib]System.ValueType
  {
    .field  public  int32 cbSize
    .field  public  valuetype [mscorlib]System.Guid InterfaceClassGuid
    .field  public  int32 Flags
    .field  public  native int Reserved

  } // end of class SP_DEVICE_INTERFACE_DATA

  .class nested public sequential ansi sealed beforefieldinit HIDP_CAPS
  	extends [mscorlib]System.ValueType
  {
    .field  public  unsigned int16 Usage
    .field  public  unsigned int16 UsagePage
    .field  public  unsigned int16 InputReportByteLength
    .field  public  unsigned int16 OutputReportByteLength
    .field  public  unsigned int16 FeatureReportByteLength
    .field  public  marshal (fixed array [17])unsigned int16[] Reserved
    .field  public  unsigned int16 NumberLinkCollectionNodes
    .field  public  unsigned int16 NumberInputButtonCaps
    .field  public  unsigned int16 NumberInputValueCaps
    .field  public  unsigned int16 NumberInputDataIndices
    .field  public  unsigned int16 NumberOutputButtonCaps
    .field  public  unsigned int16 NumberOutputValueCaps
    .field  public  unsigned int16 NumberOutputDataIndices
    .field  public  unsigned int16 NumberFeatureButtonCaps
    .field  public  unsigned int16 NumberFeatureValueCaps
    .field  public  unsigned int16 NumberFeatureDataIndices

  } // end of class HIDP_CAPS

  } // end of class MadCat.Native
}

.namespace MadCat
{
  .class private auto ansi beforefieldinit Dac
  	extends [mscorlib]System.Object
  {
    .field  private  class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle h
    .field  private  int32 inLen
    .field  private  int32 outLen
    .field  private initonly  class [mscorlib]System.Threading.ManualResetEvent ev
    .field  public  string Name
    .field  public  class MadCat.DevProfile P
    .field  private  bool quiet

    // method line 47
    .method public hidebysig specialname 
           instance default bool get_IsOpen ()  cil managed 
    {
        	// Code size 10 (0xa)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle MadCat.Dac::h
	IL_0006:  ldnull 
	IL_0007:  cgt.un 
	IL_0009:  ret 
    } // end of method Dac::get_IsOpen

    // method line 48
    .method public hidebysig 
           instance default bool TryOpen ()  cil managed 
    {
        	// Code size 828 (0x33c)
	.maxstack 7
	.locals init (
		class [mscorlib]System.Collections.Generic.List`1<string>	V_0,
		class [mscorlib]System.Exception	V_1,
		bool	V_2,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>	V_3,
		string	V_4,
		class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle	V_5,
		native int	V_6,
		valuetype MadCat.Native/HIDP_CAPS	V_7,
		class MadCat.DevProfile	V_8,
		unsigned int32	V_9,
		unsigned int8[]	V_10,
		int32	V_11,
		int32	V_12,
		class [mscorlib]System.Exception	V_13)
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class MadCat.Dac::Close()
	.try { // 0
	  IL_0006:  call class [mscorlib]System.Collections.Generic.List`1<string> class MadCat.Dac::Paths()
	  IL_000b:  stloc.0 
	  IL_000c:  leave.s IL_002b

	} // end .try 0
	catch class [mscorlib]System.Exception { // 0
	  IL_000e:  stloc.1 
	  IL_000f:  ldstr "enumerar HID falhou: "
	  IL_0014:  ldloc.1 
	  IL_0015:  callvirt instance string class [mscorlib]System.Exception::get_Message()
	  IL_001a:  call string string::Concat(string, string)
	  IL_001f:  call void class MadCat.Log::W(string)
	  IL_0024:  ldc.i4.0 
	  IL_0025:  stloc.2 
	  IL_0026:  leave IL_033a

	} // end handler 0
	IL_002b:  ldloc.0 
	IL_002c:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_0031:  brtrue.s IL_004c

	IL_0033:  ldarg.0 
	IL_0034:  ldfld bool MadCat.Dac::quiet
	IL_0039:  brtrue.s IL_004c

	IL_003b:  ldstr "nenhuma interface HID de DAC suportada (vid_31b2&pid_0313 ou vid_31b2&pid_2003) encontrada"
	IL_0040:  call void class MadCat.Log::W(string)
	IL_0045:  ldarg.0 
	IL_0046:  ldc.i4.1 
	IL_0047:  stfld bool MadCat.Dac::quiet
	IL_004c:  ldloc.0 
	IL_004d:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<string>::GetEnumerator()
	IL_0052:  stloc.3 
	.try { // 2
	  IL_0053:  br IL_031c

	  IL_0058:  ldloca.s 3
	  IL_005a:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
	  IL_005f:  stloc.s 4
	  IL_0061:  ldnull 
	  IL_0062:  stloc.s 5
	  .try { // 1
	    IL_0064:  ldloc.s 4
	    IL_0066:  ldc.i4 -1073741824
	    IL_006b:  ldc.i4.3 
	    IL_006c:  ldsfld native int [mscorlib]System.IntPtr::Zero
	    IL_0071:  ldc.i4.3 
	    IL_0072:  ldc.i4 1073741824
	    IL_0077:  ldsfld native int [mscorlib]System.IntPtr::Zero
	    IL_007c:  call class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle class MadCat.Native::CreateFile(string, unsigned int32, unsigned int32, native int, unsigned int32, unsigned int32, native int)
	    IL_0081:  stloc.s 5
	    IL_0083:  ldloc.s 5
	    IL_0085:  callvirt instance bool class [mscorlib]System.Runtime.InteropServices.SafeHandle::get_IsInvalid()
	    IL_008a:  brfalse.s IL_00bc

	    IL_008c:  ldstr "abrir "
	    IL_0091:  ldloc.s 4
	    IL_0093:  ldstr " falhou, erro "
	    IL_0098:  call int32 class [mscorlib]System.Runtime.InteropServices.Marshal::GetLastWin32Error()
	    IL_009d:  stloc.s 12
	    IL_009f:  ldloca.s 12
	    IL_00a1:  call instance string int32::ToString()
	    IL_00a6:  call string string::Concat(string, string, string, string)
	    IL_00ab:  call void class MadCat.Log::W(string)
	    IL_00b0:  ldloc.s 5
	    IL_00b2:  callvirt instance void class [mscorlib]System.Runtime.InteropServices.SafeHandle::Dispose()
	    IL_00b7:  leave IL_031c

	    IL_00bc:  ldloc.s 5
	    IL_00be:  ldloca.s 6
	    IL_00c0:  call bool class MadCat.Native::HidD_GetPreparsedData(class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle, [out] native int&)
	    IL_00c5:  brtrue.s IL_00e4

	    IL_00c7:  ldstr "sem dados HID em "
	    IL_00cc:  ldloc.s 4
	    IL_00ce:  call string string::Concat(string, string)
	    IL_00d3:  call void class MadCat.Log::W(string)
	    IL_00d8:  ldloc.s 5
	    IL_00da:  callvirt instance void class [mscorlib]System.Runtime.InteropServices.SafeHandle::Dispose()
	    IL_00df:  leave IL_031c

	    IL_00e4:  ldloc.s 6
	    IL_00e6:  ldloca.s 7
	    IL_00e8:  call int32 class MadCat.Native::HidP_GetCaps(native int, [out] valuetype MadCat.Native/HIDP_CAPS&)
	    IL_00ed:  pop 
	    IL_00ee:  ldloc.s 6
	    IL_00f0:  call bool class MadCat.Native::HidD_FreePreparsedData(native int)
	    IL_00f5:  pop 
	    IL_00f6:  ldc.i4.s 0x0a
	    IL_00f8:  newarr [mscorlib]System.String
	    IL_00fd:  dup 
	    IL_00fe:  ldc.i4.0 
	    IL_00ff:  ldstr "interface "
	    IL_0104:  stelem.ref 
	    IL_0105:  dup 
	    IL_0106:  ldc.i4.1 
	    IL_0107:  ldloc.s 4
	    IL_0109:  stelem.ref 
	    IL_010a:  dup 
	    IL_010b:  ldc.i4.2 
	    IL_010c:  ldstr "  in="
	    IL_0111:  stelem.ref 
	    IL_0112:  dup 
	    IL_0113:  ldc.i4.3 
	    IL_0114:  ldloca.s 7
	    IL_0116:  ldflda unsigned int16 MadCat.Native/HIDP_CAPS::InputReportByteLength
	    IL_011b:  call instance string unsigned int16::ToString()
	    IL_0120:  stelem.ref 
	    IL_0121:  dup 
	    IL_0122:  ldc.i4.4 
	    IL_0123:  ldstr " out="
	    IL_0128:  stelem.ref 
	    IL_0129:  dup 
	    IL_012a:  ldc.i4.5 
	    IL_012b:  ldloca.s 7
	    IL_012d:  ldflda unsigned int16 MadCat.Native/HIDP_CAPS::OutputReportByteLength
	    IL_0132:  call instance string unsigned int16::ToString()
	    IL_0137:  stelem.ref 
	    IL_0138:  dup 
	    IL_0139:  ldc.i4.6 
	    IL_013a:  ldstr " usage="
	    IL_013f:  stelem.ref 
	    IL_0140:  dup 
	    IL_0141:  ldc.i4.7 
	    IL_0142:  ldloca.s 7
	    IL_0144:  ldflda unsigned int16 MadCat.Native/HIDP_CAPS::UsagePage
	    IL_0149:  ldstr "X4"
	    IL_014e:  call instance string unsigned int16::ToString(string)
	    IL_0153:  stelem.ref 
	    IL_0154:  dup 
	    IL_0155:  ldc.i4.8 
	    IL_0156:  ldstr ":"
	    IL_015b:  stelem.ref 
	    IL_015c:  dup 
	    IL_015d:  ldc.i4.s 0x09
	    IL_015f:  ldloca.s 7
	    IL_0161:  ldflda unsigned int16 MadCat.Native/HIDP_CAPS::Usage
	    IL_0166:  ldstr "X4"
	    IL_016b:  call instance string unsigned int16::ToString(string)
	    IL_0170:  stelem.ref 
	    IL_0171:  call string string::Concat(string[])
	    IL_0176:  call void class MadCat.Log::W(string)
	    IL_017b:  ldloc.s 7
	    IL_017d:  ldfld unsigned int16 MadCat.Native/HIDP_CAPS::OutputReportByteLength
	    IL_0182:  ldc.i4.s 0x0b
	    IL_0184:  blt.s IL_0191

	    IL_0186:  ldloc.s 7
	    IL_0188:  ldfld unsigned int16 MadCat.Native/HIDP_CAPS::InputReportByteLength
	    IL_018d:  ldc.i4.s 0x0b
	    IL_018f:  bge.s IL_019d

	    IL_0191:  ldloc.s 5
	    IL_0193:  callvirt instance void class [mscorlib]System.Runtime.InteropServices.SafeHandle::Dispose()
	    IL_0198:  leave IL_031c

	    IL_019d:  ldloc.s 4
	    IL_019f:  call class MadCat.DevProfile class MadCat.DevProfile::ForPath(string)
	    IL_01a4:  stloc.s 8
	    IL_01a6:  ldloc.s 8
	    IL_01a8:  brtrue.s IL_01b6

	    IL_01aa:  ldloc.s 5
	    IL_01ac:  callvirt instance void class [mscorlib]System.Runtime.InteropServices.SafeHandle::Dispose()
	    IL_01b1:  leave IL_031c

	    IL_01b6:  ldarg.0 
	    IL_01b7:  ldloc.s 5
	    IL_01b9:  stfld class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle MadCat.Dac::h
	    IL_01be:  ldarg.0 
	    IL_01bf:  ldloc.s 7
	    IL_01c1:  ldfld unsigned int16 MadCat.Native/HIDP_CAPS::InputReportByteLength
	    IL_01c6:  stfld int32 MadCat.Dac::inLen
	    IL_01cb:  ldarg.0 
	    IL_01cc:  ldloc.s 7
	    IL_01ce:  ldfld unsigned int16 MadCat.Native/HIDP_CAPS::OutputReportByteLength
	    IL_01d3:  stfld int32 MadCat.Dac::outLen
	    IL_01d8:  ldarg.0 
	    IL_01d9:  ldc.i4.s 0x10
	    IL_01db:  ldc.i4.s 0x52
	    IL_01dd:  ldc.i4.0 
	    IL_01de:  call instance unsigned int32 class MadCat.Dac::Xfer(unsigned int32, unsigned int8, unsigned int32)
	    IL_01e3:  stloc.s 9
	    IL_01e5:  ldc.i4.5 
	    IL_01e6:  newarr [mscorlib]System.String
	    IL_01eb:  dup 
	    IL_01ec:  ldc.i4.0 
	    IL_01ed:  ldstr "  r 0x10 = 0x"
	    IL_01f2:  stelem.ref 
	    IL_01f3:  dup 
	    IL_01f4:  ldc.i4.1 
	    IL_01f5:  ldloca.s 9
	    IL_01f7:  ldstr "X8"
	    IL_01fc:  call instance string unsigned int32::ToString(string)
	    IL_0201:  stelem.ref 
	    IL_0202:  dup 
	    IL_0203:  ldc.i4.2 
	    IL_0204:  ldstr " ("
	    IL_0209:  stelem.ref 
	    IL_020a:  dup 
	    IL_020b:  ldc.i4.3 
	    IL_020c:  ldloc.s 8
	    IL_020e:  ldfld string MadCat.DevProfile::Id
	    IL_0213:  stelem.ref 
	    IL_0214:  dup 
	    IL_0215:  ldc.i4.4 
	    IL_0216:  ldstr ")"
	    IL_021b:  stelem.ref 
	    IL_021c:  call string string::Concat(string[])
	    IL_0221:  call void class MadCat.Log::W(string)
	    IL_0226:  ldloc.s 9
	    IL_0228:  ldloc.s 8
	    IL_022a:  ldfld unsigned int32 MadCat.DevProfile::FwHash
	    IL_022f:  beq.s IL_0252

	    IL_0231:  ldstr bytearray (
	20 00 20 00 66 00 69 00 72 00 6d 00 77 00 61 00  //  . .f.i.r.m.w.a.
	72 00 65 00 20 00 6e 00 e3 00 6f 00 20 00 72 00  // r.e. .n...o. .r.
	65 00 63 00 6f 00 6e 00 68 00 65 00 63 00 69 00  // e.c.o.n.h.e.c.i.
	64 00 6f 00 20 00 70 00 61 00 72 00 61 00 20 00  // d.o. .p.a.r.a. .
	01 )                                             // .
	
	    IL_0236:  ldloc.s 8
	    IL_0238:  ldfld string MadCat.DevProfile::DefName
	    IL_023d:  call string string::Concat(string, string)
	    IL_0242:  call void class MadCat.Log::W(string)
	    IL_0247:  ldarg.0 
	    IL_0248:  call instance void class MadCat.Dac::Close()
	    IL_024d:  leave IL_031c

	    IL_0252:  ldloc.s 8
	              ldfld unsigned int32 MadCat.DevProfile::Sig
	              brfalse MC_SIGOK
	              ldarg.0 
	              ldloc.s 8
	              ldfld unsigned int32 MadCat.DevProfile::SigAddr
	              ldc.i4.8 
	              ldc.i4.0 
	              call instance unsigned int32 class MadCat.Dac::Xfer(unsigned int32, unsigned int8, unsigned int32)
	              ldloc.s 8
	              ldfld unsigned int32 MadCat.DevProfile::Sig
	              beq MC_SIGOK
	              ldstr "  sem o patch MadCat (firmware de fabrica): "
	              ldloc.s 8
	              ldfld string MadCat.DevProfile::DefName
	              call string string::Concat(string, string)
	              call void class MadCat.Log::W(string)
	              ldarg.0 
	              call instance void class MadCat.Dac::Close()
	              leave IL_031c
	    MC_SIGOK: ldloc.s 8
	              ldfld int32[] MadCat.DevProfile::Pal
	              ldsfld valuetype [System.Drawing]System.Drawing.Color[] MadCat.K::SC
	              ldsfld string[] MadCat.K::SN
	              call void class MadCat.X::Pal(int32[], valuetype [System.Drawing]System.Drawing.Color[], string[])
	              ldarg.0 
	              ldloc.s 8
	              stfld class MadCat.DevProfile MadCat.Dac::P
	    IL_025a:  ldc.i4 256
	    IL_025f:  newarr [mscorlib]System.Byte
	    IL_0264:  stloc.s 10
	    IL_0266:  ldarg.0 
	    IL_0267:  ldarg.0 
	    IL_0268:  ldfld class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle MadCat.Dac::h
	    IL_026d:  ldloc.s 10
	    IL_026f:  ldloc.s 10
	    IL_0271:  ldlen 
	    IL_0272:  conv.i4 
	    IL_0273:  call bool class MadCat.Native::HidD_GetProductString(class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle, unsigned int8[], int32)
	    IL_0278:  brfalse.s IL_0293

	    IL_027a:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_Unicode()
	    IL_027f:  ldloc.s 10
	    IL_0281:  callvirt instance string class [mscorlib]System.Text.Encoding::GetString(unsigned int8[])
	    IL_0286:  ldc.i4.1 
	    IL_0287:  newarr [mscorlib]System.Char
	    IL_028c:  callvirt instance string string::TrimEnd(char[])
	    IL_0291:  br.s IL_029a

	    IL_0293:  ldloc.s 8
	    IL_0295:  ldfld string MadCat.DevProfile::DefName
	    IL_029a:  stfld string MadCat.Dac::Name
	    IL_029f:  ldarg.0 
	    IL_02a0:  ldfld string MadCat.Dac::Name
	    IL_02a5:  ldc.i4.0 
	    IL_02a6:  callvirt instance int32 string::IndexOf(char)
	    IL_02ab:  stloc.s 11
	    IL_02ad:  ldloc.s 11
	    IL_02af:  ldc.i4.0 
	    IL_02b0:  blt.s IL_02c6

	    IL_02b2:  ldarg.0 
	    IL_02b3:  ldarg.0 
	    IL_02b4:  ldfld string MadCat.Dac::Name
	    IL_02b9:  ldc.i4.0 
	    IL_02ba:  ldloc.s 11
	    IL_02bc:  callvirt instance string string::Substring(int32, int32)
	    IL_02c1:  stfld string MadCat.Dac::Name
	    IL_02c6:  ldstr "  conectado: "
	    IL_02cb:  ldarg.0 
	    IL_02cc:  ldfld string MadCat.Dac::Name
	    IL_02d1:  call string string::Concat(string, string)
	    IL_02d6:  call void class MadCat.Log::W(string)
	    IL_02db:  ldarg.0 
	    IL_02dc:  ldc.i4.0 
	    IL_02dd:  stfld bool MadCat.Dac::quiet
	    IL_02e2:  ldc.i4.1 
	    IL_02e3:  stloc.2 
	    IL_02e4:  leave.s IL_033a

	  } // end .try 1
	  catch class [mscorlib]System.Exception { // 1
	    IL_02e6:  stloc.s 13
	    IL_02e8:  ldstr "  erro: "
	    IL_02ed:  ldloc.s 13
	    IL_02ef:  callvirt instance string class [mscorlib]System.Exception::get_Message()
	    IL_02f4:  call string string::Concat(string, string)
	    IL_02f9:  call void class MadCat.Log::W(string)
	    IL_02fe:  ldarg.0 
	    IL_02ff:  ldfld class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle MadCat.Dac::h
	    IL_0304:  ldloc.s 5
	    IL_0306:  bne.un.s IL_030f

	    IL_0308:  ldarg.0 
	    IL_0309:  ldnull 
	    IL_030a:  stfld class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle MadCat.Dac::h
	    IL_030f:  ldloc.s 5
	    IL_0311:  brfalse.s IL_031a

	    IL_0313:  ldloc.s 5
	    IL_0315:  call instance void class [mscorlib]System.Runtime.InteropServices.SafeHandle::Dispose()
	    IL_031a:  leave.s IL_031c

	  } // end handler 1
	  IL_031c:  ldloca.s 3
	  IL_031e:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
	  IL_0323:  brtrue IL_0058

	  IL_0328:  leave.s IL_0338

	} // end .try 2
	finally  { // 2
	  IL_032a:  ldloca.s 3
	  IL_032c:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>
	  IL_0332:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0337:  endfinally 
	} // end handler 2
	IL_0338:  ldc.i4.0 
	IL_0339:  ret 
	IL_033a:  ldloc.2 
	IL_033b:  ret 
    } // end of method Dac::TryOpen

    // method line 49
    .method private static hidebysig 
           default class [mscorlib]System.Collections.Generic.List`1<string> Paths ()  cil managed 
    {
        	// Code size 270 (0x10e)
	.maxstack 6
	.locals init (
		class [mscorlib]System.Collections.Generic.List`1<string>	V_0,
		valuetype [mscorlib]System.Guid	V_1,
		native int	V_2,
		valuetype MadCat.Native/SP_DEVICE_INTERFACE_DATA	V_3,
		int32	V_4,
		int32	V_5,
		native int	V_6,
		string	V_7,
		class [mscorlib]System.Collections.Generic.List`1<string>	V_8)
	IL_0000:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<string>::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloca.s 1
	IL_0008:  call void class MadCat.Native::HidD_GetHidGuid([out] valuetype [mscorlib]System.Guid&)
	IL_000d:  ldloca.s 1
	IL_000f:  ldsfld native int [mscorlib]System.IntPtr::Zero
	IL_0014:  ldsfld native int [mscorlib]System.IntPtr::Zero
	IL_0019:  ldc.i4.s 0x12
	IL_001b:  call native int class MadCat.Native::SetupDiGetClassDevs([out] valuetype [mscorlib]System.Guid&, native int, native int, int32)
	IL_0020:  stloc.2 
	IL_0021:  ldloc.2 
	IL_0022:  ldsfld native int [mscorlib]System.IntPtr::Zero
	IL_0027:  call bool native int::op_Equality(native int, native int)
	IL_002c:  brtrue.s IL_003c

	IL_002e:  ldloc.2 
	IL_002f:  ldc.i4.m1 
	IL_0030:  newobj instance void native int::'.ctor'(int32)
	IL_0035:  call bool native int::op_Equality(native int, native int)
	IL_003a:  brfalse.s IL_003e

	IL_003c:  ldloc.0 
	IL_003d:  ret 
	IL_003e:  nop 
	.try { // 1
	  IL_003f:  ldloca.s 3
	  IL_0041:  initobj MadCat.Native/SP_DEVICE_INTERFACE_DATA
	  IL_0047:  ldloca.s 3
	  IL_0049:  ldloc.3 
	  IL_004a:  box MadCat.Native/SP_DEVICE_INTERFACE_DATA
	  IL_004f:  call int32 class [mscorlib]System.Runtime.InteropServices.Marshal::SizeOf(object)
	  IL_0054:  stfld int32 MadCat.Native/SP_DEVICE_INTERFACE_DATA::cbSize
	  IL_0059:  ldc.i4.0 
	  IL_005a:  stloc.s 4
	  IL_005c:  br IL_00e8

	  IL_0061:  ldloc.2 
	  IL_0062:  ldloca.s 3
	  IL_0064:  ldsfld native int [mscorlib]System.IntPtr::Zero
	  IL_0069:  ldc.i4.0 
	  IL_006a:  ldloca.s 5
	  IL_006c:  ldsfld native int [mscorlib]System.IntPtr::Zero
	  IL_0071:  call bool class MadCat.Native::SetupDiGetDeviceInterfaceDetail(native int, [out] valuetype MadCat.Native/SP_DEVICE_INTERFACE_DATA&, native int, int32, [out] int32&, native int)
	  IL_0076:  pop 
	  IL_0077:  ldloc.s 5
	  IL_0079:  ldc.i4.0 
	  IL_007a:  ble.s IL_00e2

	  IL_007c:  ldloc.s 5
	  IL_007e:  call native int class [mscorlib]System.Runtime.InteropServices.Marshal::AllocHGlobal(int32)
	  IL_0083:  stloc.s 6
	  .try { // 0
	    IL_0085:  ldloc.s 6
	    IL_0087:  call int32 native int::get_Size()
	    IL_008c:  ldc.i4.8 
	    IL_008d:  bne.un.s IL_0092

	    IL_008f:  ldc.i4.8 
	    IL_0090:  br.s IL_0093

	    IL_0092:  ldc.i4.6 
	    IL_0093:  call void class [mscorlib]System.Runtime.InteropServices.Marshal::WriteInt32(native int, int32)
	    IL_0098:  ldloc.2 
	    IL_0099:  ldloca.s 3
	    IL_009b:  ldloc.s 6
	    IL_009d:  ldloc.s 5
	    IL_009f:  ldloca.s 5
	    IL_00a1:  ldsfld native int [mscorlib]System.IntPtr::Zero
	    IL_00a6:  call bool class MadCat.Native::SetupDiGetDeviceInterfaceDetail(native int, [out] valuetype MadCat.Native/SP_DEVICE_INTERFACE_DATA&, native int, int32, [out] int32&, native int)
	    IL_00ab:  brfalse.s IL_00d8

	    IL_00ad:  ldloca.s 6
	    IL_00af:  call instance int64 native int::ToInt64()
	    IL_00b4:  ldc.i4.4 
	    IL_00b5:  conv.i8 
	    IL_00b6:  add 
	    IL_00b7:  newobj instance void native int::'.ctor'(int64)
	    IL_00bc:  call string class [mscorlib]System.Runtime.InteropServices.Marshal::PtrToStringUni(native int)
	    IL_00c1:  stloc.s 7
	    IL_00c3:  ldloc.s 7
	    IL_00c5:  brfalse.s IL_00d8

	    IL_00c7:  ldloc.s 7
	    IL_00c9:  call class MadCat.DevProfile class MadCat.DevProfile::ForPath(string)
	    IL_00ce:  brfalse.s IL_00d8

	    IL_00d0:  ldloc.0 
	    IL_00d1:  ldloc.s 7
	    IL_00d3:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	    IL_00d8:  leave.s IL_00e2

	  } // end .try 0
	  finally  { // 0
	    IL_00da:  ldloc.s 6
	    IL_00dc:  call void class [mscorlib]System.Runtime.InteropServices.Marshal::FreeHGlobal(native int)
	    IL_00e1:  endfinally 
	  } // end handler 0
	  IL_00e2:  ldloc.s 4
	  IL_00e4:  ldc.i4.1 
	  IL_00e5:  add 
	  IL_00e6:  stloc.s 4
	  IL_00e8:  ldloc.2 
	  IL_00e9:  ldsfld native int [mscorlib]System.IntPtr::Zero
	  IL_00ee:  ldloca.s 1
	  IL_00f0:  ldloc.s 4
	  IL_00f2:  ldloca.s 3
	  IL_00f4:  call bool class MadCat.Native::SetupDiEnumDeviceInterfaces(native int, native int, [out] valuetype [mscorlib]System.Guid&, int32, [out] valuetype MadCat.Native/SP_DEVICE_INTERFACE_DATA&)
	  IL_00f9:  brtrue IL_0061

	  IL_00fe:  ldloc.0 
	  IL_00ff:  stloc.s 8
	  IL_0101:  leave.s IL_010b

	} // end .try 1
	finally  { // 1
	  IL_0103:  ldloc.2 
	  IL_0104:  call bool class MadCat.Native::SetupDiDestroyDeviceInfoList(native int)
	  IL_0109:  pop 
	  IL_010a:  endfinally 
	} // end handler 1
	IL_010b:  ldloc.s 8
	IL_010d:  ret 
    } // end of method Dac::Paths

    // method line 50
    .method public hidebysig 
           instance default void Close ()  cil managed 
    {
        	// Code size 32 (0x20)
	.maxstack 2
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle MadCat.Dac::h
	IL_0006:  brfalse.s IL_001f

	.try { // 0
	  IL_0008:  ldarg.0 
	  IL_0009:  ldfld class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle MadCat.Dac::h
	  IL_000e:  callvirt instance void class [mscorlib]System.Runtime.InteropServices.SafeHandle::Dispose()
	  IL_0013:  leave.s IL_0018

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_0015:  pop 
	  IL_0016:  leave.s IL_0018

	} // end handler 0
	IL_0018:  ldarg.0 
	IL_0019:  ldnull 
	IL_001a:  stfld class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle MadCat.Dac::h
	IL_001f:  ret 
    } // end of method Dac::Close

    // method line 51
    .method private hidebysig 
           instance default bool Io (bool write, unsigned int8[] data, int32 len, int32 ms)  cil managed 
    {
        	// Code size 289 (0x121)
	.maxstack 5
	.locals init (
		native int	V_0,
		native int	V_1,
		valuetype [mscorlib]System.Threading.NativeOverlapped	V_2,
		int32	V_3,
		int32	V_4,
		bool	V_5)
	IL_0000:  ldtoken [mscorlib]System.Threading.NativeOverlapped
	IL_0005:  call class [mscorlib]System.Type class [mscorlib]System.Type::GetTypeFromHandle(valuetype [mscorlib]System.RuntimeTypeHandle)
	IL_000a:  call int32 class [mscorlib]System.Runtime.InteropServices.Marshal::SizeOf(class [mscorlib]System.Type)
	IL_000f:  ldarg.3 
	IL_0010:  call native int class [mscorlib]System.Runtime.InteropServices.Marshal::AllocHGlobal(int32)
	IL_0015:  stloc.0 
	IL_0016:  call native int class [mscorlib]System.Runtime.InteropServices.Marshal::AllocHGlobal(int32)
	IL_001b:  stloc.1 
	.try { // 0
	  IL_001c:  ldarg.1 
	  IL_001d:  brfalse.s IL_0028

	  IL_001f:  ldarg.2 
	  IL_0020:  ldc.i4.0 
	  IL_0021:  ldloc.0 
	  IL_0022:  ldarg.3 
	  IL_0023:  call void class [mscorlib]System.Runtime.InteropServices.Marshal::Copy(unsigned int8[], int32, native int, int32)
	  IL_0028:  ldarg.0 
	  IL_0029:  ldfld class [mscorlib]System.Threading.ManualResetEvent MadCat.Dac::ev
	  IL_002e:  callvirt instance bool class [mscorlib]System.Threading.EventWaitHandle::Reset()
	  IL_0033:  pop 
	  IL_0034:  ldloca.s 2
	  IL_0036:  initobj [mscorlib]System.Threading.NativeOverlapped
	  IL_003c:  ldloca.s 2
	  IL_003e:  ldarg.0 
	  IL_003f:  ldfld class [mscorlib]System.Threading.ManualResetEvent MadCat.Dac::ev
	  IL_0044:  callvirt instance class [mscorlib]Microsoft.Win32.SafeHandles.SafeWaitHandle class [mscorlib]System.Threading.WaitHandle::get_SafeWaitHandle()
	  IL_0049:  callvirt instance native int class [mscorlib]System.Runtime.InteropServices.SafeHandle::DangerousGetHandle()
	  IL_004e:  stfld native int [mscorlib]System.Threading.NativeOverlapped::EventHandle
	  IL_0053:  ldloc.2 
	  IL_0054:  box [mscorlib]System.Threading.NativeOverlapped
	  IL_0059:  ldloc.1 
	  IL_005a:  ldc.i4.0 
	  IL_005b:  call void class [mscorlib]System.Runtime.InteropServices.Marshal::StructureToPtr(object, native int, bool)
	  IL_0060:  ldarg.1 
	  IL_0061:  brfalse.s IL_0078

	  IL_0063:  ldarg.0 
	  IL_0064:  ldfld class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle MadCat.Dac::h
	  IL_0069:  ldloc.0 
	  IL_006a:  ldarg.3 
	  IL_006b:  ldsfld native int [mscorlib]System.IntPtr::Zero
	  IL_0070:  ldloc.1 
	  IL_0071:  call bool class MadCat.Native::WriteFile(class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle, native int, int32, native int, native int)
	  IL_0076:  br.s IL_008b

	  IL_0078:  ldarg.0 
	  IL_0079:  ldfld class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle MadCat.Dac::h
	  IL_007e:  ldloc.0 
	  IL_007f:  ldarg.3 
	  IL_0080:  ldsfld native int [mscorlib]System.IntPtr::Zero
	  IL_0085:  ldloc.1 
	  IL_0086:  call bool class MadCat.Native::ReadFile(class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle, native int, int32, native int, native int)
	  IL_008b:  brtrue.s IL_00b4

	  IL_008d:  call int32 class [mscorlib]System.Runtime.InteropServices.Marshal::GetLastWin32Error()
	  IL_0092:  stloc.s 4
	  IL_0094:  ldloc.s 4
	  IL_0096:  ldc.i4 997
	  IL_009b:  beq.s IL_00b4

	  IL_009d:  ldstr "HID erro "
		  call string class MadCat.X::T(string)
	  IL_00a2:  ldloca.s 4
	  IL_00a4:  call instance string int32::ToString()
	  IL_00a9:  call string string::Concat(string, string)
	  IL_00ae:  newobj instance void class [mscorlib]System.IO.IOException::'.ctor'(string)
	  IL_00b3:  throw 
	  IL_00b4:  ldarg.0 
	  IL_00b5:  ldfld class [mscorlib]System.Threading.ManualResetEvent MadCat.Dac::ev
	  IL_00ba:  ldarg.s 4
	  IL_00bc:  callvirt instance bool class [mscorlib]System.Threading.WaitHandle::WaitOne(int32)
	  IL_00c1:  brtrue.s IL_00e4

	  IL_00c3:  ldarg.0 
	  IL_00c4:  ldfld class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle MadCat.Dac::h
	  IL_00c9:  call bool class MadCat.Native::CancelIo(class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle)
	  IL_00ce:  pop 
	  IL_00cf:  ldarg.0 
	  IL_00d0:  ldfld class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle MadCat.Dac::h
	  IL_00d5:  ldloc.1 
	  IL_00d6:  ldloca.s 3
	  IL_00d8:  ldc.i4.1 
	  IL_00d9:  call bool class MadCat.Native::GetOverlappedResult(class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle, native int, [out] int32&, bool)
	  IL_00de:  pop 
	  IL_00df:  ldc.i4.0 
	  IL_00e0:  stloc.s 5
	  IL_00e2:  leave.s IL_011e

	  IL_00e4:  ldarg.0 
	  IL_00e5:  ldfld class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle MadCat.Dac::h
	  IL_00ea:  ldloc.1 
	  IL_00eb:  ldloca.s 3
	  IL_00ed:  ldc.i4.0 
	  IL_00ee:  call bool class MadCat.Native::GetOverlappedResult(class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle, native int, [out] int32&, bool)
	  IL_00f3:  brtrue.s IL_0100

	  IL_00f5:  ldstr "HID falhou"
		  call string class MadCat.X::T(string)
	  IL_00fa:  newobj instance void class [mscorlib]System.IO.IOException::'.ctor'(string)
	  IL_00ff:  throw 
	  IL_0100:  ldarg.1 
	  IL_0101:  brtrue.s IL_010c

	  IL_0103:  ldloc.0 
	  IL_0104:  ldarg.2 
	  IL_0105:  ldc.i4.0 
	  IL_0106:  ldarg.3 
	  IL_0107:  call void class [mscorlib]System.Runtime.InteropServices.Marshal::Copy(native int, unsigned int8[], int32, int32)
	  IL_010c:  ldc.i4.1 
	  IL_010d:  stloc.s 5
	  IL_010f:  leave.s IL_011e

	} // end .try 0
	finally  { // 0
	  IL_0111:  ldloc.0 
	  IL_0112:  call void class [mscorlib]System.Runtime.InteropServices.Marshal::FreeHGlobal(native int)
	  IL_0117:  ldloc.1 
	  IL_0118:  call void class [mscorlib]System.Runtime.InteropServices.Marshal::FreeHGlobal(native int)
	  IL_011d:  endfinally 
	} // end handler 0
	IL_011e:  ldloc.s 5
	IL_0120:  ret 
    } // end of method Dac::Io

    // method line 52
    .method private static hidebysig 
           default unsigned int32 LE (unsigned int8[] b, int32 i)  cil managed 
    {
        	// Code size 30 (0x1e)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  ldelem.u1 
	IL_0003:  ldarg.0 
	IL_0004:  ldarg.1 
	IL_0005:  ldc.i4.1 
	IL_0006:  add 
	IL_0007:  ldelem.u1 
	IL_0008:  ldc.i4.8 
	IL_0009:  shl 
	IL_000a:  or 
	IL_000b:  ldarg.0 
	IL_000c:  ldarg.1 
	IL_000d:  ldc.i4.2 
	IL_000e:  add 
	IL_000f:  ldelem.u1 
	IL_0010:  ldc.i4.s 0x10
	IL_0012:  shl 
	IL_0013:  or 
	IL_0014:  ldarg.0 
	IL_0015:  ldarg.1 
	IL_0016:  ldc.i4.3 
	IL_0017:  add 
	IL_0018:  ldelem.u1 
	IL_0019:  ldc.i4.s 0x18
	IL_001b:  shl 
	IL_001c:  or 
	IL_001d:  ret 
    } // end of method Dac::LE

    // method line 53
    .method public hidebysig 
           instance default unsigned int32 Xfer (unsigned int32 addr, unsigned int8 cmd, unsigned int32 val)  cil managed 
    {
        	// Code size 254 (0xfe)
	.maxstack 5
	.locals init (
		unsigned int8[]	V_0,
		unsigned int8[]	V_1,
		int64	V_2,
		int32	V_3)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle MadCat.Dac::h
	IL_0006:  brtrue.s IL_0013

	IL_0008:  ldstr "sem DAC"
		  call string class MadCat.X::T(string)
	IL_000d:  newobj instance void class [mscorlib]System.IO.IOException::'.ctor'(string)
	IL_0012:  throw 
	IL_0013:  ldarg.0 
	IL_0014:  ldfld class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle MadCat.Dac::h
	IL_0019:  call bool class MadCat.Native::HidD_FlushQueue(class [mscorlib]Microsoft.Win32.SafeHandles.SafeFileHandle)
	IL_001e:  pop 
	IL_001f:  ldarg.0 
	IL_0020:  ldfld int32 MadCat.Dac::outLen
	IL_0025:  newarr [mscorlib]System.Byte
	IL_002a:  stloc.0 
	IL_002b:  ldloc.0 
	IL_002c:  ldc.i4.0 
	IL_002d:  ldc.i4.s 0x4b
	IL_002f:  stelem.i1 
	IL_0030:  ldloc.0 
	IL_0031:  ldc.i4.1 
	IL_0032:  ldarg.1 
	IL_0033:  conv.u1 
	IL_0034:  stelem.i1 
	IL_0035:  ldloc.0 
	IL_0036:  ldc.i4.2 
	IL_0037:  ldarg.1 
	IL_0038:  ldc.i4.8 
	IL_0039:  shr.un 
	IL_003a:  conv.u1 
	IL_003b:  stelem.i1 
	IL_003c:  ldloc.0 
	IL_003d:  ldc.i4.3 
	IL_003e:  ldarg.1 
	IL_003f:  ldc.i4.s 0x10
	IL_0041:  shr.un 
	IL_0042:  conv.u1 
	IL_0043:  stelem.i1 
	IL_0044:  ldloc.0 
	IL_0045:  ldc.i4.4 
	IL_0046:  ldarg.1 
	IL_0047:  ldc.i4.s 0x18
	IL_0049:  shr.un 
	IL_004a:  conv.u1 
	IL_004b:  stelem.i1 
	IL_004c:  ldloc.0 
	IL_004d:  ldc.i4.5 
	IL_004e:  ldarg.2 
	IL_004f:  stelem.i1 
	IL_0050:  ldloc.0 
	IL_0051:  ldc.i4.6 
	IL_0052:  ldc.i4.0 
	IL_0053:  stelem.i1 
	IL_0054:  ldloc.0 
	IL_0055:  ldc.i4.7 
	IL_0056:  ldarg.3 
	IL_0057:  conv.u1 
	IL_0058:  stelem.i1 
	IL_0059:  ldloc.0 
	IL_005a:  ldc.i4.8 
	IL_005b:  ldarg.3 
	IL_005c:  ldc.i4.8 
	IL_005d:  shr.un 
	IL_005e:  conv.u1 
	IL_005f:  stelem.i1 
	IL_0060:  ldloc.0 
	IL_0061:  ldc.i4.s 0x09
	IL_0063:  ldarg.3 
	IL_0064:  ldc.i4.s 0x10
	IL_0066:  shr.un 
	IL_0067:  conv.u1 
	IL_0068:  stelem.i1 
	IL_0069:  ldloc.0 
	IL_006a:  ldc.i4.s 0x0a
	IL_006c:  ldarg.3 
	IL_006d:  ldc.i4.s 0x18
	IL_006f:  shr.un 
	IL_0070:  conv.u1 
	IL_0071:  stelem.i1 
	IL_0072:  ldarg.0 
	IL_0073:  ldc.i4.1 
	IL_0074:  ldloc.0 
	IL_0075:  ldarg.0 
	IL_0076:  ldfld int32 MadCat.Dac::outLen
	IL_007b:  ldc.i4 1000
	IL_0080:  call instance bool class MadCat.Dac::Io(bool, unsigned int8[], int32, int32)
	IL_0085:  brtrue.s IL_0092

	IL_0087:  ldstr bytearray (
	61 00 20 00 44 00 41 00 43 00 20 00 6e 00 e3 00  // a. .D.A.C. .n...
	6f 00 20 00 61 00 63 00 65 00 69 00 74 00 6f 00  // o. .a.c.e.i.t.o.
	75 00 20 00 6f 00 20 00 63 00 6f 00 6d 00 61 00  // u. .o. .c.o.m.a.
	6e 00 64 00 6f 00 01 )                           // n.d.o..
		  call string class MadCat.X::T(string)
	
	IL_008c:  newobj instance void class [mscorlib]System.IO.IOException::'.ctor'(string)
	IL_0091:  throw 
	IL_0092:  ldarg.0 
	IL_0093:  ldfld int32 MadCat.Dac::inLen
	IL_0098:  newarr [mscorlib]System.Byte
	IL_009d:  stloc.1 
	IL_009e:  call int64 class MadCat.K::get_Now()
	IL_00a3:  stloc.2 
	IL_00a4:  ldc.i4 1500
	IL_00a9:  call int64 class MadCat.K::get_Now()
	IL_00ae:  ldloc.2 
	IL_00af:  sub 
	IL_00b0:  conv.i4 
	IL_00b1:  sub 
	IL_00b2:  stloc.3 
	IL_00b3:  ldloc.3 
	IL_00b4:  ldc.i4.0 
	IL_00b5:  ble.s IL_00c8

	IL_00b7:  ldarg.0 
	IL_00b8:  ldc.i4.0 
	IL_00b9:  ldloc.1 
	IL_00ba:  ldarg.0 
	IL_00bb:  ldfld int32 MadCat.Dac::inLen
	IL_00c0:  ldloc.3 
	IL_00c1:  call instance bool class MadCat.Dac::Io(bool, unsigned int8[], int32, int32)
	IL_00c6:  brtrue.s IL_00d3

	IL_00c8:  ldstr "sem resposta da DAC"
		  call string class MadCat.X::T(string)
	IL_00cd:  newobj instance void class [mscorlib]System.IO.IOException::'.ctor'(string)
	IL_00d2:  throw 
	IL_00d3:  ldloc.1 
	IL_00d4:  ldc.i4.0 
	IL_00d5:  ldelem.u1 
	IL_00d6:  ldc.i4.s 0x4b
	IL_00d8:  bne.un.s IL_00a4

	IL_00da:  ldarg.2 
	IL_00db:  ldc.i4.8 
	IL_00dc:  bne.un.s IL_00e6

	IL_00de:  ldloc.1 
	IL_00df:  ldc.i4.1 
	IL_00e0:  call unsigned int32 class MadCat.Dac::LE(unsigned int8[], int32)
	IL_00e5:  ret 
	IL_00e6:  ldloc.1 
	IL_00e7:  ldc.i4.5 
	IL_00e8:  ldelem.u1 
	IL_00e9:  ldarg.2 
	IL_00ea:  bne.un.s IL_00a4

	IL_00ec:  ldloc.1 
	IL_00ed:  ldc.i4.1 
	IL_00ee:  call unsigned int32 class MadCat.Dac::LE(unsigned int8[], int32)
	IL_00f3:  ldarg.1 
	IL_00f4:  bne.un.s IL_00a4

	IL_00f6:  ldloc.1 
	IL_00f7:  ldc.i4.7 
	IL_00f8:  call unsigned int32 class MadCat.Dac::LE(unsigned int8[], int32)
	IL_00fd:  ret 
    } // end of method Dac::Xfer

    // method line 54
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 43 (0x2b)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.0 
	IL_0002:  newobj instance void class [mscorlib]System.Threading.ManualResetEvent::'.ctor'(bool)
	IL_0007:  stfld class [mscorlib]System.Threading.ManualResetEvent MadCat.Dac::ev
	IL_000c:  ldarg.0 
	IL_000d:  ldsfld string [mscorlib]System.String::Empty
	IL_0012:  stfld string MadCat.Dac::Name
	IL_0017:  ldarg.0 
	IL_0018:  ldsfld class MadCat.DevProfile[] MadCat.DevProfile::All
	IL_001d:  ldc.i4.0 
	IL_001e:  ldelem.ref 
	IL_001f:  stfld class MadCat.DevProfile MadCat.Dac::P
	IL_0024:  ldarg.0 
	IL_0025:  call instance void object::'.ctor'()
	IL_002a:  ret 
    } // end of method Dac::.ctor

	.property instance bool IsOpen ()
	{
		.get instance default bool MadCat.Dac::get_IsOpen () 
	}
  } // end of class MadCat.Dac
}

.namespace MadCat
{
  .class private auto ansi beforefieldinit Worker
  	extends [mscorlib]System.Object
  {
    .field  private initonly  class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action> q

    // method line 55
    .method public hidebysig specialname 
           instance default int32 get_Count ()  cil managed 
    {
        	// Code size 43 (0x2b)
	.maxstack 2
	.locals init (
		class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action>	V_0,
		bool	V_1,
		int32	V_2)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action> MadCat.Worker::q
	IL_0006:  stloc.0 
	IL_0007:  ldc.i4.0 
	IL_0008:  stloc.1 
	.try { // 0
	  IL_0009:  ldloc.0 
	  IL_000a:  ldloca.s 1
	  IL_000c:  call void class [mscorlib]System.Threading.Monitor::Enter(object, [out] bool&)
	  IL_0011:  ldarg.0 
	  IL_0012:  ldfld class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action> MadCat.Worker::q
	  IL_0017:  callvirt instance int32 class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action>::get_Count()
	  IL_001c:  stloc.2 
	  IL_001d:  leave.s IL_0029

	} // end .try 0
	finally  { // 0
	  IL_001f:  ldloc.1 
	  IL_0020:  brfalse.s IL_0028

	  IL_0022:  ldloc.0 
	  IL_0023:  call void class [mscorlib]System.Threading.Monitor::Exit(object)
	  IL_0028:  endfinally 
	} // end handler 0
	IL_0029:  ldloc.2 
	IL_002a:  ret 
    } // end of method Worker::get_Count

    // method line 56
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 58 (0x3a)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  newobj instance void class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action>::'.ctor'()
	IL_0006:  stfld class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action> MadCat.Worker::q
	IL_000b:  ldarg.0 
	IL_000c:  call instance void object::'.ctor'()
	IL_0011:  ldarg.0 
	IL_0012:  ldftn instance void class MadCat.Worker::Loop()
	IL_0018:  newobj instance void class [mscorlib]System.Threading.ThreadStart::'.ctor'(object, native int)
	IL_001d:  newobj instance void class [mscorlib]System.Threading.Thread::'.ctor'(class [mscorlib]System.Threading.ThreadStart)
	IL_0022:  dup 
	IL_0023:  ldc.i4.1 
	IL_0024:  callvirt instance void class [mscorlib]System.Threading.Thread::set_IsBackground(bool)
	IL_0029:  dup 
	IL_002a:  ldstr "hid"
	IL_002f:  callvirt instance void class [mscorlib]System.Threading.Thread::set_Name(string)
	IL_0034:  callvirt instance void class [mscorlib]System.Threading.Thread::Start()
	IL_0039:  ret 
    } // end of method Worker::.ctor

    // method line 57
    .method public hidebysig 
           instance default void Post (class [mscorlib]System.Action a)  cil managed 
    {
        	// Code size 53 (0x35)
	.maxstack 2
	.locals init (
		class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action>	V_0,
		bool	V_1)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action> MadCat.Worker::q
	IL_0006:  stloc.0 
	IL_0007:  ldc.i4.0 
	IL_0008:  stloc.1 
	.try { // 0
	  IL_0009:  ldloc.0 
	  IL_000a:  ldloca.s 1
	  IL_000c:  call void class [mscorlib]System.Threading.Monitor::Enter(object, [out] bool&)
	  IL_0011:  ldarg.0 
	  IL_0012:  ldfld class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action> MadCat.Worker::q
	  IL_0017:  ldarg.1 
	  IL_0018:  callvirt instance void class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action>::Enqueue(!0)
	  IL_001d:  ldarg.0 
	  IL_001e:  ldfld class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action> MadCat.Worker::q
	  IL_0023:  call void class [mscorlib]System.Threading.Monitor::Pulse(object)
	  IL_0028:  leave.s IL_0034

	} // end .try 0
	finally  { // 0
	  IL_002a:  ldloc.1 
	  IL_002b:  brfalse.s IL_0033

	  IL_002d:  ldloc.0 
	  IL_002e:  call void class [mscorlib]System.Threading.Monitor::Exit(object)
	  IL_0033:  endfinally 
	} // end handler 0
	IL_0034:  ret 
    } // end of method Worker::Post

    // method line 58
    .method private hidebysig 
           instance default void Loop ()  cil managed 
    {
        	// Code size 80 (0x50)
	.maxstack 2
	.locals init (
		class [mscorlib]System.Action	V_0,
		class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action>	V_1,
		bool	V_2)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action> MadCat.Worker::q
	IL_0006:  stloc.1 
	IL_0007:  ldc.i4.0 
	IL_0008:  stloc.2 
	.try { // 0
	  IL_0009:  ldloc.1 
	  IL_000a:  ldloca.s 2
	  IL_000c:  call void class [mscorlib]System.Threading.Monitor::Enter(object, [out] bool&)
	  IL_0011:  br.s IL_001f

	  IL_0013:  ldarg.0 
	  IL_0014:  ldfld class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action> MadCat.Worker::q
	  IL_0019:  call bool class [mscorlib]System.Threading.Monitor::Wait(object)
	  IL_001e:  pop 
	  IL_001f:  ldarg.0 
	  IL_0020:  ldfld class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action> MadCat.Worker::q
	  IL_0025:  callvirt instance int32 class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action>::get_Count()
	  IL_002a:  brfalse.s IL_0013

	  IL_002c:  ldarg.0 
	  IL_002d:  ldfld class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action> MadCat.Worker::q
	  IL_0032:  callvirt instance !0 class [mscorlib]System.Collections.Generic.Queue`1<class [mscorlib]System.Action>::Dequeue()
	  IL_0037:  stloc.0 
	  IL_0038:  leave.s IL_0044

	} // end .try 0
	finally  { // 0
	  IL_003a:  ldloc.2 
	  IL_003b:  brfalse.s IL_0043

	  IL_003d:  ldloc.1 
	  IL_003e:  call void class [mscorlib]System.Threading.Monitor::Exit(object)
	  IL_0043:  endfinally 
	} // end handler 0
	IL_0044:  nop 
	.try { // 1
	  IL_0045:  ldloc.0 
	  IL_0046:  callvirt instance void class [mscorlib]System.Action::Invoke()
	  IL_004b:  leave.s IL_0000

	} // end .try 1
	catch class [mscorlib]System.Object { // 1
	  IL_004d:  pop 
	  IL_004e:  leave.s IL_0000

	} // end handler 1
    } // end of method Worker::Loop

	.property instance int32 Count ()
	{
		.get instance default int32 MadCat.Worker::get_Count () 
	}
  } // end of class MadCat.Worker
}

.namespace MadCat
{
  .class private auto ansi abstract sealed beforefieldinit Art
  	extends [mscorlib]System.Object
  {

    // method line 59
    .method private static hidebysig 
           default valuetype [System.Drawing]System.Drawing.PointF Bz (valuetype [System.Drawing]System.Drawing.PointF a, valuetype [System.Drawing]System.Drawing.PointF b, valuetype [System.Drawing]System.Drawing.PointF c, valuetype [System.Drawing]System.Drawing.PointF d, float32 t)  cil managed 
    {
        	// Code size 161 (0xa1)
	.maxstack 4
	.locals init (
		float32	V_0)
	IL_0000:  ldc.r4 1.
	IL_0005:  ldarg.s 4
	IL_0007:  sub 
	IL_0008:  stloc.0 
	IL_0009:  ldloc.0 
	IL_000a:  ldloc.0 
	IL_000b:  mul 
	IL_000c:  ldloc.0 
	IL_000d:  mul 
	IL_000e:  ldarga.s 0
	IL_0010:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0015:  mul 
	IL_0016:  ldc.r4 3.
	IL_001b:  ldloc.0 
	IL_001c:  mul 
	IL_001d:  ldloc.0 
	IL_001e:  mul 
	IL_001f:  ldarg.s 4
	IL_0021:  mul 
	IL_0022:  ldarga.s 1
	IL_0024:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0029:  mul 
	IL_002a:  add 
	IL_002b:  ldc.r4 3.
	IL_0030:  ldloc.0 
	IL_0031:  mul 
	IL_0032:  ldarg.s 4
	IL_0034:  mul 
	IL_0035:  ldarg.s 4
	IL_0037:  mul 
	IL_0038:  ldarga.s 2
	IL_003a:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_003f:  mul 
	IL_0040:  add 
	IL_0041:  ldarg.s 4
	IL_0043:  ldarg.s 4
	IL_0045:  mul 
	IL_0046:  ldarg.s 4
	IL_0048:  mul 
	IL_0049:  ldarga.s 3
	IL_004b:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0050:  mul 
	IL_0051:  add 
	IL_0052:  ldloc.0 
	IL_0053:  ldloc.0 
	IL_0054:  mul 
	IL_0055:  ldloc.0 
	IL_0056:  mul 
	IL_0057:  ldarga.s 0
	IL_0059:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_005e:  mul 
	IL_005f:  ldc.r4 3.
	IL_0064:  ldloc.0 
	IL_0065:  mul 
	IL_0066:  ldloc.0 
	IL_0067:  mul 
	IL_0068:  ldarg.s 4
	IL_006a:  mul 
	IL_006b:  ldarga.s 1
	IL_006d:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0072:  mul 
	IL_0073:  add 
	IL_0074:  ldc.r4 3.
	IL_0079:  ldloc.0 
	IL_007a:  mul 
	IL_007b:  ldarg.s 4
	IL_007d:  mul 
	IL_007e:  ldarg.s 4
	IL_0080:  mul 
	IL_0081:  ldarga.s 2
	IL_0083:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0088:  mul 
	IL_0089:  add 
	IL_008a:  ldarg.s 4
	IL_008c:  ldarg.s 4
	IL_008e:  mul 
	IL_008f:  ldarg.s 4
	IL_0091:  mul 
	IL_0092:  ldarga.s 3
	IL_0094:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0099:  mul 
	IL_009a:  add 
	IL_009b:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_00a0:  ret 
    } // end of method Art::Bz

    // method line 60
    .method public static hidebysig 
           default void Cat (class [System.Drawing]System.Drawing.Graphics g, valuetype [System.Drawing]System.Drawing.RectangleF r, valuetype [System.Drawing]System.Drawing.Color c, float32 w)  cil managed 
    {
        	// Code size 719 (0x2cf)
	.maxstack 8
	.locals init (
		class MadCat.Art/'<>c__DisplayClass1_0'	V_0,
		class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>	V_1,
		class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>	V_2,
		class [System.Drawing]System.Drawing.SolidBrush	V_3,
		float32	V_4,
		int32	V_5,
		int32	V_6,
		class [System.Drawing]System.Drawing.Pen	V_7)
	IL_0000:  newobj instance void class MadCat.Art/'<>c__DisplayClass1_0'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld valuetype [System.Drawing]System.Drawing.RectangleF MadCat.Art/'<>c__DisplayClass1_0'::r
	IL_000d:  ldloc.0 
	IL_000e:  ldloc.0 
	IL_000f:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF MadCat.Art/'<>c__DisplayClass1_0'::r
	IL_0014:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Width()
	IL_0019:  ldloc.0 
	IL_001a:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF MadCat.Art/'<>c__DisplayClass1_0'::r
	IL_001f:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Height()
	IL_0024:  call float32 class [mscorlib]System.Math::Min(float32, float32)
	IL_0029:  ldc.r4 24.
	IL_002e:  div 
	IL_002f:  stfld float32 MadCat.Art/'<>c__DisplayClass1_0'::i
	IL_0034:  ldloc.0 
	IL_0035:  ldftn instance valuetype [System.Drawing]System.Drawing.PointF class MadCat.Art/'<>c__DisplayClass1_0'::'<Cat>b__0'(float32, float32)
	IL_003b:  newobj instance void class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>::'.ctor'(object, native int)
	IL_0040:  stloc.1 
	IL_0041:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::'.ctor'()
	IL_0046:  dup 
	IL_0047:  ldloc.1 
	IL_0048:  ldc.r4 4.5
	IL_004d:  ldc.r4 9.5
	IL_0052:  callvirt instance !2 class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>::Invoke(!0, !1)
	IL_0057:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::Add(!0)
	IL_005c:  dup 
	IL_005d:  ldloc.1 
	IL_005e:  ldc.r4 5.
	IL_0063:  ldc.r4 3.
	IL_0068:  callvirt instance !2 class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>::Invoke(!0, !1)
	IL_006d:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::Add(!0)
	IL_0072:  dup 
	IL_0073:  ldloc.1 
	IL_0074:  ldc.r4 9.5
	IL_0079:  ldc.r4 6.8000001907348633
	IL_007e:  callvirt instance !2 class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>::Invoke(!0, !1)
	IL_0083:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::Add(!0)
	IL_0088:  dup 
	IL_0089:  ldloc.1 
	IL_008a:  ldc.r4 14.5
	IL_008f:  ldc.r4 6.8000001907348633
	IL_0094:  callvirt instance !2 class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>::Invoke(!0, !1)
	IL_0099:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::Add(!0)
	IL_009e:  dup 
	IL_009f:  ldloc.1 
	IL_00a0:  ldc.r4 19.
	IL_00a5:  ldc.r4 3.
	IL_00aa:  callvirt instance !2 class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>::Invoke(!0, !1)
	IL_00af:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::Add(!0)
	IL_00b4:  dup 
	IL_00b5:  ldloc.1 
	IL_00b6:  ldc.r4 19.5
	IL_00bb:  ldc.r4 9.5
	IL_00c0:  callvirt instance !2 class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>::Invoke(!0, !1)
	IL_00c5:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::Add(!0)
	IL_00ca:  stloc.2 
	IL_00cb:  ldc.i4.1 
	IL_00cc:  stloc.s 5
	IL_00ce:  br.s IL_012a

	IL_00d0:  ldloc.2 
	IL_00d1:  ldloc.1 
	IL_00d2:  ldc.r4 19.5
	IL_00d7:  ldc.r4 9.5
	IL_00dc:  callvirt instance !2 class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>::Invoke(!0, !1)
	IL_00e1:  ldloc.1 
	IL_00e2:  ldc.r4 21.
	IL_00e7:  ldc.r4 14.
	IL_00ec:  callvirt instance !2 class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>::Invoke(!0, !1)
	IL_00f1:  ldloc.1 
	IL_00f2:  ldc.r4 18.
	IL_00f7:  ldc.r4 20.5
	IL_00fc:  callvirt instance !2 class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>::Invoke(!0, !1)
	IL_0101:  ldloc.1 
	IL_0102:  ldc.r4 12.
	IL_0107:  ldc.r4 20.5
	IL_010c:  callvirt instance !2 class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>::Invoke(!0, !1)
	IL_0111:  ldloc.s 5
	IL_0113:  conv.r4 
	IL_0114:  ldc.r4 16.
	IL_0119:  div 
	IL_011a:  call valuetype [System.Drawing]System.Drawing.PointF class MadCat.Art::Bz(valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF, float32)
	IL_011f:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::Add(!0)
	IL_0124:  ldloc.s 5
	IL_0126:  ldc.i4.1 
	IL_0127:  add 
	IL_0128:  stloc.s 5
	IL_012a:  ldloc.s 5
	IL_012c:  ldc.i4.s 0x10
	IL_012e:  ble.s IL_00d0

	IL_0130:  ldc.i4.1 
	IL_0131:  stloc.s 6
	IL_0133:  br.s IL_018f

	IL_0135:  ldloc.2 
	IL_0136:  ldloc.1 
	IL_0137:  ldc.r4 12.
	IL_013c:  ldc.r4 20.5
	IL_0141:  callvirt instance !2 class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>::Invoke(!0, !1)
	IL_0146:  ldloc.1 
	IL_0147:  ldc.r4 6.
	IL_014c:  ldc.r4 20.5
	IL_0151:  callvirt instance !2 class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>::Invoke(!0, !1)
	IL_0156:  ldloc.1 
	IL_0157:  ldc.r4 3.
	IL_015c:  ldc.r4 14.
	IL_0161:  callvirt instance !2 class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>::Invoke(!0, !1)
	IL_0166:  ldloc.1 
	IL_0167:  ldc.r4 4.5
	IL_016c:  ldc.r4 9.5
	IL_0171:  callvirt instance !2 class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>::Invoke(!0, !1)
	IL_0176:  ldloc.s 6
	IL_0178:  conv.r4 
	IL_0179:  ldc.r4 16.
	IL_017e:  div 
	IL_017f:  call valuetype [System.Drawing]System.Drawing.PointF class MadCat.Art::Bz(valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF, float32)
	IL_0184:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::Add(!0)
	IL_0189:  ldloc.s 6
	IL_018b:  ldc.i4.1 
	IL_018c:  add 
	IL_018d:  stloc.s 6
	IL_018f:  ldloc.s 6
	IL_0191:  ldc.i4.s 0x10
	IL_0193:  blt.s IL_0135

	IL_0195:  ldarg.2 
	IL_0196:  ldarg.3 
	IL_0197:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_019c:  dup 
	IL_019d:  ldc.i4.2 
	IL_019e:  callvirt instance void class [System.Drawing]System.Drawing.Pen::set_LineJoin(valuetype [System.Drawing]System.Drawing.Drawing2D.LineJoin)
	IL_01a3:  stloc.s 7
	.try { // 0
	  IL_01a5:  ldarg.0 
	  IL_01a6:  ldloc.s 7
	  IL_01a8:  ldloc.2 
	  IL_01a9:  callvirt instance !0[] class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::ToArray()
	  IL_01ae:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawPolygon(class [System.Drawing]System.Drawing.Pen, valuetype [System.Drawing]System.Drawing.PointF[])
	  IL_01b3:  leave.s IL_01c1

	} // end .try 0
	finally  { // 0
	  IL_01b5:  ldloc.s 7
	  IL_01b7:  brfalse.s IL_01c0

	  IL_01b9:  ldloc.s 7
	  IL_01bb:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_01c0:  endfinally 
	} // end handler 0
	IL_01c1:  ldarg.2 
	IL_01c2:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_01c7:  stloc.3 
	.try { // 1
	  IL_01c8:  ldc.r4 1.25
	  IL_01cd:  ldloc.0 
	  IL_01ce:  ldfld float32 MadCat.Art/'<>c__DisplayClass1_0'::i
	  IL_01d3:  mul 
	  IL_01d4:  stloc.s 4
	  IL_01d6:  ldarg.0 
	  IL_01d7:  ldloc.3 
	  IL_01d8:  ldloc.0 
	  IL_01d9:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF MadCat.Art/'<>c__DisplayClass1_0'::r
	  IL_01de:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	  IL_01e3:  ldc.r4 9.
	  IL_01e8:  ldloc.0 
	  IL_01e9:  ldfld float32 MadCat.Art/'<>c__DisplayClass1_0'::i
	  IL_01ee:  mul 
	  IL_01ef:  add 
	  IL_01f0:  ldloc.s 4
	  IL_01f2:  sub 
	  IL_01f3:  ldloc.0 
	  IL_01f4:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF MadCat.Art/'<>c__DisplayClass1_0'::r
	  IL_01f9:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	  IL_01fe:  ldc.r4 12.5
	  IL_0203:  ldloc.0 
	  IL_0204:  ldfld float32 MadCat.Art/'<>c__DisplayClass1_0'::i
	  IL_0209:  mul 
	  IL_020a:  add 
	  IL_020b:  ldloc.s 4
	  IL_020d:  sub 
	  IL_020e:  ldc.r4 2.
	  IL_0213:  ldloc.s 4
	  IL_0215:  mul 
	  IL_0216:  ldc.r4 2.
	  IL_021b:  ldloc.s 4
	  IL_021d:  mul 
	  IL_021e:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillEllipse(class [System.Drawing]System.Drawing.Brush, float32, float32, float32, float32)
	  IL_0223:  ldarg.0 
	  IL_0224:  ldloc.3 
	  IL_0225:  ldloc.0 
	  IL_0226:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF MadCat.Art/'<>c__DisplayClass1_0'::r
	  IL_022b:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	  IL_0230:  ldc.r4 15.
	  IL_0235:  ldloc.0 
	  IL_0236:  ldfld float32 MadCat.Art/'<>c__DisplayClass1_0'::i
	  IL_023b:  mul 
	  IL_023c:  add 
	  IL_023d:  ldloc.s 4
	  IL_023f:  sub 
	  IL_0240:  ldloc.0 
	  IL_0241:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF MadCat.Art/'<>c__DisplayClass1_0'::r
	  IL_0246:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	  IL_024b:  ldc.r4 12.5
	  IL_0250:  ldloc.0 
	  IL_0251:  ldfld float32 MadCat.Art/'<>c__DisplayClass1_0'::i
	  IL_0256:  mul 
	  IL_0257:  add 
	  IL_0258:  ldloc.s 4
	  IL_025a:  sub 
	  IL_025b:  ldc.r4 2.
	  IL_0260:  ldloc.s 4
	  IL_0262:  mul 
	  IL_0263:  ldc.r4 2.
	  IL_0268:  ldloc.s 4
	  IL_026a:  mul 
	  IL_026b:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillEllipse(class [System.Drawing]System.Drawing.Brush, float32, float32, float32, float32)
	  IL_0270:  ldarg.0 
	  IL_0271:  ldloc.3 
	  IL_0272:  ldc.i4.3 
	  IL_0273:  newarr [System.Drawing]System.Drawing.PointF
	  IL_0278:  dup 
	  IL_0279:  ldc.i4.0 
	  IL_027a:  ldloc.1 
	  IL_027b:  ldc.r4 11.
	  IL_0280:  ldc.r4 15.199999809265137
	  IL_0285:  callvirt instance !2 class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>::Invoke(!0, !1)
	  IL_028a:  stelem [System.Drawing]System.Drawing.PointF
	  IL_028f:  dup 
	  IL_0290:  ldc.i4.1 
	  IL_0291:  ldloc.1 
	  IL_0292:  ldc.r4 13.
	  IL_0297:  ldc.r4 15.199999809265137
	  IL_029c:  callvirt instance !2 class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>::Invoke(!0, !1)
	  IL_02a1:  stelem [System.Drawing]System.Drawing.PointF
	  IL_02a6:  dup 
	  IL_02a7:  ldc.i4.2 
	  IL_02a8:  ldloc.1 
	  IL_02a9:  ldc.r4 12.
	  IL_02ae:  ldc.r4 16.399999618530273
	  IL_02b3:  callvirt instance !2 class [mscorlib]System.Func`3<float32, float32, valuetype [System.Drawing]System.Drawing.PointF>::Invoke(!0, !1)
	  IL_02b8:  stelem [System.Drawing]System.Drawing.PointF
	  IL_02bd:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillPolygon(class [System.Drawing]System.Drawing.Brush, valuetype [System.Drawing]System.Drawing.PointF[])
	  IL_02c2:  leave.s IL_02ce

	} // end .try 1
	finally  { // 1
	  IL_02c4:  ldloc.3 
	  IL_02c5:  brfalse.s IL_02cd

	  IL_02c7:  ldloc.3 
	  IL_02c8:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_02cd:  endfinally 
	} // end handler 1
	IL_02ce:  ret 
    } // end of method Art::Cat

    // method line 61
    .method public static hidebysig 
           default void Sun (class [System.Drawing]System.Drawing.Graphics g, valuetype [System.Drawing]System.Drawing.RectangleF r, valuetype [System.Drawing]System.Drawing.Color c, float32 w)  cil managed 
    {
        	// Code size 240 (0xf0)
	.maxstack 8
	.locals init (
		float32	V_0,
		float32	V_1,
		float32	V_2,
		class [System.Drawing]System.Drawing.Pen	V_3,
		int32	V_4,
		float64	V_5)
	IL_0000:  ldarga.s 1
	IL_0002:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Width()
	IL_0007:  ldc.r4 24.
	IL_000c:  div 
	IL_000d:  stloc.0 
	IL_000e:  ldarga.s 1
	IL_0010:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_0015:  ldc.r4 12.
	IL_001a:  ldloc.0 
	IL_001b:  mul 
	IL_001c:  add 
	IL_001d:  stloc.1 
	IL_001e:  ldarga.s 1
	IL_0020:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_0025:  ldc.r4 12.
	IL_002a:  ldloc.0 
	IL_002b:  mul 
	IL_002c:  add 
	IL_002d:  stloc.2 
	IL_002e:  ldarg.2 
	IL_002f:  ldarg.3 
	IL_0030:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_0035:  dup 
	IL_0036:  ldc.i4.2 
	IL_0037:  callvirt instance void class [System.Drawing]System.Drawing.Pen::set_StartCap(valuetype [System.Drawing]System.Drawing.Drawing2D.LineCap)
	IL_003c:  dup 
	IL_003d:  ldc.i4.2 
	IL_003e:  callvirt instance void class [System.Drawing]System.Drawing.Pen::set_EndCap(valuetype [System.Drawing]System.Drawing.Drawing2D.LineCap)
	IL_0043:  stloc.3 
	.try { // 0
	  IL_0044:  ldarg.0 
	  IL_0045:  ldloc.3 
	  IL_0046:  ldloc.1 
	  IL_0047:  ldc.r4 4.
	  IL_004c:  ldloc.0 
	  IL_004d:  mul 
	  IL_004e:  sub 
	  IL_004f:  ldloc.2 
	  IL_0050:  ldc.r4 4.
	  IL_0055:  ldloc.0 
	  IL_0056:  mul 
	  IL_0057:  sub 
	  IL_0058:  ldc.r4 8.
	  IL_005d:  ldloc.0 
	  IL_005e:  mul 
	  IL_005f:  ldc.r4 8.
	  IL_0064:  ldloc.0 
	  IL_0065:  mul 
	  IL_0066:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawEllipse(class [System.Drawing]System.Drawing.Pen, float32, float32, float32, float32)
	  IL_006b:  ldc.i4.0 
	  IL_006c:  stloc.s 4
	  IL_006e:  br.s IL_00de

	  IL_0070:  ldloc.s 4
	  IL_0072:  conv.r8 
	  IL_0073:  ldc.r8 3.1415926535897931
	  IL_007c:  mul 
	  IL_007d:  ldc.r8 4.
	  IL_0086:  div 
	  IL_0087:  stloc.s 5
	  IL_0089:  ldarg.0 
	  IL_008a:  ldloc.3 
	  IL_008b:  ldloc.1 
	  IL_008c:  ldloc.s 5
	  IL_008e:  call float64 class [mscorlib]System.Math::Cos(float64)
	  IL_0093:  conv.r4 
	  IL_0094:  ldc.r4 8.
	  IL_0099:  mul 
	  IL_009a:  ldloc.0 
	  IL_009b:  mul 
	  IL_009c:  add 
	  IL_009d:  ldloc.2 
	  IL_009e:  ldloc.s 5
	  IL_00a0:  call float64 class [mscorlib]System.Math::Sin(float64)
	  IL_00a5:  conv.r4 
	  IL_00a6:  ldc.r4 8.
	  IL_00ab:  mul 
	  IL_00ac:  ldloc.0 
	  IL_00ad:  mul 
	  IL_00ae:  add 
	  IL_00af:  ldloc.1 
	  IL_00b0:  ldloc.s 5
	  IL_00b2:  call float64 class [mscorlib]System.Math::Cos(float64)
	  IL_00b7:  conv.r4 
	  IL_00b8:  ldc.r4 10.
	  IL_00bd:  mul 
	  IL_00be:  ldloc.0 
	  IL_00bf:  mul 
	  IL_00c0:  add 
	  IL_00c1:  ldloc.2 
	  IL_00c2:  ldloc.s 5
	  IL_00c4:  call float64 class [mscorlib]System.Math::Sin(float64)
	  IL_00c9:  conv.r4 
	  IL_00ca:  ldc.r4 10.
	  IL_00cf:  mul 
	  IL_00d0:  ldloc.0 
	  IL_00d1:  mul 
	  IL_00d2:  add 
	  IL_00d3:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawLine(class [System.Drawing]System.Drawing.Pen, float32, float32, float32, float32)
	  IL_00d8:  ldloc.s 4
	  IL_00da:  ldc.i4.1 
	  IL_00db:  add 
	  IL_00dc:  stloc.s 4
	  IL_00de:  ldloc.s 4
	  IL_00e0:  ldc.i4.8 
	  IL_00e1:  blt.s IL_0070

	  IL_00e3:  leave.s IL_00ef

	} // end .try 0
	finally  { // 0
	  IL_00e5:  ldloc.3 
	  IL_00e6:  brfalse.s IL_00ee

	  IL_00e8:  ldloc.3 
	  IL_00e9:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00ee:  endfinally 
	} // end handler 0
	IL_00ef:  ret 
    } // end of method Art::Sun

    // method line 62
    .method public static hidebysig 
           default void Moon (class [System.Drawing]System.Drawing.Graphics g, valuetype [System.Drawing]System.Drawing.RectangleF r, valuetype [System.Drawing]System.Drawing.Color c, float32 w)  cil managed 
    {
        	// Code size 192 (0xc0)
	.maxstack 7
	.locals init (
		float32	V_0,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_1,
		class [System.Drawing]System.Drawing.Pen	V_2)
	IL_0000:  ldarga.s 1
	IL_0002:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Width()
	IL_0007:  ldc.r4 24.
	IL_000c:  div 
	IL_000d:  stloc.0 
	IL_000e:  newobj instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::'.ctor'()
	IL_0013:  stloc.1 
	.try { // 1
	  IL_0014:  ldarg.2 
	  IL_0015:  ldarg.3 
	  IL_0016:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	  IL_001b:  dup 
	  IL_001c:  ldc.i4.2 
	  IL_001d:  callvirt instance void class [System.Drawing]System.Drawing.Pen::set_LineJoin(valuetype [System.Drawing]System.Drawing.Drawing2D.LineJoin)
	  IL_0022:  stloc.2 
	  .try { // 0
	    IL_0023:  ldloc.1 
	    IL_0024:  ldarga.s 1
	    IL_0026:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	    IL_002b:  ldc.r4 3.
	    IL_0030:  ldloc.0 
	    IL_0031:  mul 
	    IL_0032:  add 
	    IL_0033:  ldarga.s 1
	    IL_0035:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	    IL_003a:  ldc.r4 3.
	    IL_003f:  ldloc.0 
	    IL_0040:  mul 
	    IL_0041:  add 
	    IL_0042:  ldc.r4 18.
	    IL_0047:  ldloc.0 
	    IL_0048:  mul 
	    IL_0049:  ldc.r4 18.
	    IL_004e:  ldloc.0 
	    IL_004f:  mul 
	    IL_0050:  ldc.r4 5.0799999237060547
	    IL_0055:  ldc.r4 259.83999633789062
	    IL_005a:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::AddArc(float32, float32, float32, float32, float32, float32)
	    IL_005f:  ldloc.1 
	    IL_0060:  ldarga.s 1
	    IL_0062:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	    IL_0067:  ldc.r4 9.8000001907348633
	    IL_006c:  ldloc.0 
	    IL_006d:  mul 
	    IL_006e:  add 
	    IL_006f:  ldarga.s 1
	    IL_0071:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	    IL_0076:  ldc.r4 0.20000000298023224
	    IL_007b:  ldloc.0 
	    IL_007c:  mul 
	    IL_007d:  add 
	    IL_007e:  ldc.r4 14.
	    IL_0083:  ldloc.0 
	    IL_0084:  mul 
	    IL_0085:  ldc.r4 14.
	    IL_008a:  ldloc.0 
	    IL_008b:  mul 
	    IL_008c:  ldc.r4 216.89999389648438
	    IL_0091:  ldc.r4 -163.80000305175781
	    IL_0096:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::AddArc(float32, float32, float32, float32, float32, float32)
	    IL_009b:  ldloc.1 
	    IL_009c:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::CloseFigure()
	    IL_00a1:  ldarg.0 
	    IL_00a2:  ldloc.2 
	    IL_00a3:  ldloc.1 
	    IL_00a4:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawPath(class [System.Drawing]System.Drawing.Pen, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_00a9:  leave.s IL_00bf

	  } // end .try 0
	  finally  { // 0
	    IL_00ab:  ldloc.2 
	    IL_00ac:  brfalse.s IL_00b4

	    IL_00ae:  ldloc.2 
	    IL_00af:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_00b4:  endfinally 
	  } // end handler 0
	} // end .try 1
	finally  { // 1
	  IL_00b5:  ldloc.1 
	  IL_00b6:  brfalse.s IL_00be

	  IL_00b8:  ldloc.1 
	  IL_00b9:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00be:  endfinally 
	} // end handler 1
	IL_00bf:  ret 
    } // end of method Art::Moon

    // method line 63
    .method public static hidebysig 
           default void Gear (class [System.Drawing]System.Drawing.Graphics g, valuetype [System.Drawing]System.Drawing.RectangleF r, valuetype [System.Drawing]System.Drawing.Color c, float32 w)  cil managed 
    {
        	// Code size 268 (0x10c)
	.maxstack 7
	.locals init (
		float32	V_0,
		float32	V_1,
		float32	V_2,
		class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>	V_3,
		int32	V_4,
		class [System.Drawing]System.Drawing.Pen	V_5,
		int32	V_6,
		float64	V_7,
		float32	V_8)
	IL_0000:  ldarga.s 1
	IL_0002:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Width()
	IL_0007:  ldc.r4 24.
	IL_000c:  div 
	IL_000d:  stloc.0 
	IL_000e:  ldarga.s 1
	IL_0010:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_0015:  ldc.r4 12.
	IL_001a:  ldloc.0 
	IL_001b:  mul 
	IL_001c:  add 
	IL_001d:  stloc.1 
	IL_001e:  ldarga.s 1
	IL_0020:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_0025:  ldc.r4 12.
	IL_002a:  ldloc.0 
	IL_002b:  mul 
	IL_002c:  add 
	IL_002d:  stloc.2 
	IL_002e:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::'.ctor'()
	IL_0033:  stloc.3 
	IL_0034:  ldc.i4.8 
	IL_0035:  stloc.s 4
	IL_0037:  ldc.i4.0 
	IL_0038:  stloc.s 6
	IL_003a:  br.s IL_00af

	IL_003c:  ldloc.s 6
	IL_003e:  conv.r8 
	IL_003f:  ldloc.s 4
	IL_0041:  ldc.i4.4 
	IL_0042:  mul 
	IL_0043:  conv.r8 
	IL_0044:  div 
	IL_0045:  ldc.r8 2.
	IL_004e:  mul 
	IL_004f:  ldc.r8 3.1415926535897931
	IL_0058:  mul 
	IL_0059:  ldc.r8 1.5707963267948966
	IL_0062:  sub 
	IL_0063:  stloc.s 7
	IL_0065:  ldloc.s 6
	IL_0067:  ldc.i4.4 
	IL_0068:  rem 
	IL_0069:  brfalse.s IL_0072

	IL_006b:  ldloc.s 6
	IL_006d:  ldc.i4.4 
	IL_006e:  rem 
	IL_006f:  ldc.i4.1 
	IL_0070:  bne.un.s IL_0079

	IL_0072:  ldc.r4 9.6000003814697266
	IL_0077:  br.s IL_007e

	IL_0079:  ldc.r4 7.1999998092651367
	IL_007e:  stloc.s 8
	IL_0080:  ldloc.3 
	IL_0081:  ldloc.1 
	IL_0082:  ldloc.s 7
	IL_0084:  call float64 class [mscorlib]System.Math::Cos(float64)
	IL_0089:  conv.r4 
	IL_008a:  ldloc.s 8
	IL_008c:  mul 
	IL_008d:  ldloc.0 
	IL_008e:  mul 
	IL_008f:  add 
	IL_0090:  ldloc.2 
	IL_0091:  ldloc.s 7
	IL_0093:  call float64 class [mscorlib]System.Math::Sin(float64)
	IL_0098:  conv.r4 
	IL_0099:  ldloc.s 8
	IL_009b:  mul 
	IL_009c:  ldloc.0 
	IL_009d:  mul 
	IL_009e:  add 
	IL_009f:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_00a4:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::Add(!0)
	IL_00a9:  ldloc.s 6
	IL_00ab:  ldc.i4.1 
	IL_00ac:  add 
	IL_00ad:  stloc.s 6
	IL_00af:  ldloc.s 6
	IL_00b1:  ldloc.s 4
	IL_00b3:  ldc.i4.4 
	IL_00b4:  mul 
	IL_00b5:  blt.s IL_003c

	IL_00b7:  ldarg.2 
	IL_00b8:  ldarg.3 
	IL_00b9:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_00be:  dup 
	IL_00bf:  ldc.i4.2 
	IL_00c0:  callvirt instance void class [System.Drawing]System.Drawing.Pen::set_LineJoin(valuetype [System.Drawing]System.Drawing.Drawing2D.LineJoin)
	IL_00c5:  stloc.s 5
	.try { // 0
	  IL_00c7:  ldarg.0 
	  IL_00c8:  ldloc.s 5
	  IL_00ca:  ldloc.3 
	  IL_00cb:  callvirt instance !0[] class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::ToArray()
	  IL_00d0:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawPolygon(class [System.Drawing]System.Drawing.Pen, valuetype [System.Drawing]System.Drawing.PointF[])
	  IL_00d5:  ldarg.0 
	  IL_00d6:  ldloc.s 5
	  IL_00d8:  ldloc.1 
	  IL_00d9:  ldc.r4 3.
	  IL_00de:  ldloc.0 
	  IL_00df:  mul 
	  IL_00e0:  sub 
	  IL_00e1:  ldloc.2 
	  IL_00e2:  ldc.r4 3.
	  IL_00e7:  ldloc.0 
	  IL_00e8:  mul 
	  IL_00e9:  sub 
	  IL_00ea:  ldc.r4 6.
	  IL_00ef:  ldloc.0 
	  IL_00f0:  mul 
	  IL_00f1:  ldc.r4 6.
	  IL_00f6:  ldloc.0 
	  IL_00f7:  mul 
	  IL_00f8:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawEllipse(class [System.Drawing]System.Drawing.Pen, float32, float32, float32, float32)
	  IL_00fd:  leave.s IL_010b

	} // end .try 0
	finally  { // 0
	  IL_00ff:  ldloc.s 5
	  IL_0101:  brfalse.s IL_010a

	  IL_0103:  ldloc.s 5
	  IL_0105:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_010a:  endfinally 
	} // end handler 0
	IL_010b:  ret 
    } // end of method Art::Gear

    // method line 64
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath Round (valuetype [System.Drawing]System.Drawing.RectangleF r, float32 rad)  cil managed 
    {
        	// Code size 156 (0x9c)
	.maxstack 8
	.locals init (
		float32	V_0)
	IL_0000:  newobj instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::'.ctor'()
	IL_0005:  ldarg.1 
	IL_0006:  ldc.r4 2.
	IL_000b:  mul 
	IL_000c:  stloc.0 
	IL_000d:  dup 
	IL_000e:  ldarga.s 0
	IL_0010:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_0015:  ldarga.s 0
	IL_0017:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_001c:  ldloc.0 
	IL_001d:  ldloc.0 
	IL_001e:  ldc.r4 180.
	IL_0023:  ldc.r4 90.
	IL_0028:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::AddArc(float32, float32, float32, float32, float32, float32)
	IL_002d:  dup 
	IL_002e:  ldarga.s 0
	IL_0030:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Right()
	IL_0035:  ldloc.0 
	IL_0036:  sub 
	IL_0037:  ldarga.s 0
	IL_0039:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_003e:  ldloc.0 
	IL_003f:  ldloc.0 
	IL_0040:  ldc.r4 270.
	IL_0045:  ldc.r4 90.
	IL_004a:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::AddArc(float32, float32, float32, float32, float32, float32)
	IL_004f:  dup 
	IL_0050:  ldarga.s 0
	IL_0052:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Right()
	IL_0057:  ldloc.0 
	IL_0058:  sub 
	IL_0059:  ldarga.s 0
	IL_005b:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Bottom()
	IL_0060:  ldloc.0 
	IL_0061:  sub 
	IL_0062:  ldloc.0 
	IL_0063:  ldloc.0 
	IL_0064:  ldc.r4 0.
	IL_0069:  ldc.r4 90.
	IL_006e:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::AddArc(float32, float32, float32, float32, float32, float32)
	IL_0073:  dup 
	IL_0074:  ldarga.s 0
	IL_0076:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_007b:  ldarga.s 0
	IL_007d:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Bottom()
	IL_0082:  ldloc.0 
	IL_0083:  sub 
	IL_0084:  ldloc.0 
	IL_0085:  ldloc.0 
	IL_0086:  ldc.r4 90.
	IL_008b:  ldc.r4 90.
	IL_0090:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::AddArc(float32, float32, float32, float32, float32, float32)
	IL_0095:  dup 
	IL_0096:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::CloseFigure()
	IL_009b:  ret 
    } // end of method Art::Round

    // method line 65
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Icon Dot (valuetype [System.Drawing]System.Drawing.Color c, bool 'on', int32 sz)  cil managed 
    {
        	// Code size 226 (0xe2)
	.maxstack 8
	.locals init (
		class [System.Drawing]System.Drawing.Bitmap	V_0,
		class [System.Drawing]System.Drawing.Icon	V_1,
		class [System.Drawing]System.Drawing.Graphics	V_2,
		float32	V_3,
		class [System.Drawing]System.Drawing.SolidBrush	V_4,
		class [System.Drawing]System.Drawing.Pen	V_5,
		class [System.Drawing]System.Drawing.Icon	V_6)
	IL_0000:  ldarg.2 
	IL_0001:  ldarg.2 
	IL_0002:  newobj instance void class [System.Drawing]System.Drawing.Bitmap::'.ctor'(int32, int32)
	IL_0007:  stloc.0 
	.try { // 3
	  IL_0008:  ldloc.0 
	  IL_0009:  call class [System.Drawing]System.Drawing.Graphics class [System.Drawing]System.Drawing.Graphics::FromImage(class [System.Drawing]System.Drawing.Image)
	  IL_000e:  stloc.2 
	  .try { // 2
	    IL_000f:  ldloc.2 
	    IL_0010:  ldc.i4.4 
	    IL_0011:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_SmoothingMode(valuetype [System.Drawing]System.Drawing.Drawing2D.SmoothingMode)
	    IL_0016:  ldloc.2 
	    IL_0017:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_Transparent()
	    IL_001c:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::Clear(valuetype [System.Drawing]System.Drawing.Color)
	    IL_0021:  ldarg.2 
	    IL_0022:  conv.r4 
	    IL_0023:  ldc.r4 8.
	    IL_0028:  div 
	    IL_0029:  stloc.3 
	    IL_002a:  ldarg.1 
	    IL_002b:  brfalse.s IL_0061

	    IL_002d:  ldarg.0 
	    IL_002e:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	    IL_0033:  stloc.s 4
	    .try { // 0
	      IL_0035:  ldloc.2 
	      IL_0036:  ldloc.s 4
	      IL_0038:  ldloc.3 
	      IL_0039:  ldloc.3 
	      IL_003a:  ldarg.2 
	      IL_003b:  conv.r4 
	      IL_003c:  ldc.r4 2.
	      IL_0041:  ldloc.3 
	      IL_0042:  mul 
	      IL_0043:  sub 
	      IL_0044:  ldarg.2 
	      IL_0045:  conv.r4 
	      IL_0046:  ldc.r4 2.
	      IL_004b:  ldloc.3 
	      IL_004c:  mul 
	      IL_004d:  sub 
	      IL_004e:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillEllipse(class [System.Drawing]System.Drawing.Brush, float32, float32, float32, float32)
	      IL_0053:  leave.s IL_00b3

	    } // end .try 0
	    finally  { // 0
	      IL_0055:  ldloc.s 4
	      IL_0057:  brfalse.s IL_0060

	      IL_0059:  ldloc.s 4
	      IL_005b:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	      IL_0060:  endfinally 
	    } // end handler 0
	    IL_0061:  ldarg.0 
	    IL_0062:  ldarg.2 
	    IL_0063:  conv.r4 
	    IL_0064:  ldc.r4 8.
	    IL_0069:  div 
	    IL_006a:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	    IL_006f:  stloc.s 5
	    .try { // 1
	      IL_0071:  ldloc.2 
	      IL_0072:  ldloc.s 5
	      IL_0074:  ldloc.3 
	      IL_0075:  ldc.r4 1.3999999761581421
	      IL_007a:  mul 
	      IL_007b:  ldloc.3 
	      IL_007c:  ldc.r4 1.3999999761581421
	      IL_0081:  mul 
	      IL_0082:  ldarg.2 
	      IL_0083:  conv.r4 
	      IL_0084:  ldc.r4 2.7999999523162842
	      IL_0089:  ldloc.3 
	      IL_008a:  mul 
	      IL_008b:  sub 
	      IL_008c:  ldarg.2 
	      IL_008d:  conv.r4 
	      IL_008e:  ldc.r4 2.7999999523162842
	      IL_0093:  ldloc.3 
	      IL_0094:  mul 
	      IL_0095:  sub 
	      IL_0096:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawEllipse(class [System.Drawing]System.Drawing.Pen, float32, float32, float32, float32)
	      IL_009b:  leave.s IL_00b3

	    } // end .try 1
	    finally  { // 1
	      IL_009d:  ldloc.s 5
	      IL_009f:  brfalse.s IL_00a8

	      IL_00a1:  ldloc.s 5
	      IL_00a3:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	      IL_00a8:  endfinally 
	    } // end handler 1
	  } // end .try 2
	  finally  { // 2
	    IL_00a9:  ldloc.2 
	    IL_00aa:  brfalse.s IL_00b2

	    IL_00ac:  ldloc.2 
	    IL_00ad:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_00b2:  endfinally 
	  } // end handler 2
	  IL_00b3:  ldloc.0 
	  IL_00b4:  callvirt instance native int class [System.Drawing]System.Drawing.Bitmap::GetHicon()
	  IL_00b9:  dup 
	  IL_00ba:  call class [System.Drawing]System.Drawing.Icon class [System.Drawing]System.Drawing.Icon::FromHandle(native int)
	  IL_00bf:  callvirt instance object class [System.Drawing]System.Drawing.Icon::Clone()
	  IL_00c4:  castclass [System.Drawing]System.Drawing.Icon
	  IL_00c9:  stloc.1 
	  IL_00ca:  call bool class MadCat.Native::DestroyIcon(native int)
	  IL_00cf:  pop 
	  IL_00d0:  ldloc.1 
	  IL_00d1:  stloc.s 6
	  IL_00d3:  leave.s IL_00df

	} // end .try 3
	finally  { // 3
	  IL_00d5:  ldloc.0 
	  IL_00d6:  brfalse.s IL_00de

	  IL_00d8:  ldloc.0 
	  IL_00d9:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00de:  endfinally 
	} // end handler 3
	IL_00df:  ldloc.s 6
	IL_00e1:  ret 
    } // end of method Art::Dot

  .class nested private auto ansi sealed beforefieldinit '<>c__DisplayClass1_0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  valuetype [System.Drawing]System.Drawing.RectangleF r
    .field  public  float32 i

    // method line 127
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass1_0::.ctor

    // method line 128
    .method assembly hidebysig 
           instance default valuetype [System.Drawing]System.Drawing.PointF '<Cat>b__0' (float32 x, float32 y)  cil managed 
    {
        	// Code size 46 (0x2e)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF MadCat.Art/'<>c__DisplayClass1_0'::r
	IL_0006:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_000b:  ldarg.1 
	IL_000c:  ldarg.0 
	IL_000d:  ldfld float32 MadCat.Art/'<>c__DisplayClass1_0'::i
	IL_0012:  mul 
	IL_0013:  add 
	IL_0014:  ldarg.0 
	IL_0015:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF MadCat.Art/'<>c__DisplayClass1_0'::r
	IL_001a:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_001f:  ldarg.2 
	IL_0020:  ldarg.0 
	IL_0021:  ldfld float32 MadCat.Art/'<>c__DisplayClass1_0'::i
	IL_0026:  mul 
	IL_0027:  add 
	IL_0028:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_002d:  ret 
    } // end of method <>c__DisplayClass1_0::<Cat>b__0

  } // end of class <>c__DisplayClass1_0

  } // end of class MadCat.Art
}

.namespace MadCat
{
  .class private auto ansi beforefieldinit Osd
  	extends [System.Windows.Forms]System.Windows.Forms.Form
  {
    .field  private initonly  class [System.Windows.Forms]System.Windows.Forms.Timer tm
    .field  private  string text
    .field  private  valuetype [System.Drawing]System.Drawing.Color dot
    .field  private  class MadCat.Theme th
    .field  private  int64 until
    .field  private initonly  float32 S

    // method line 66
    .method family virtual hidebysig specialname 
           instance default bool get_ShowWithoutActivation ()  cil managed 
    {
        	// Code size 2 (0x2)
	.maxstack 8
	IL_0000:  ldc.i4.1 
	IL_0001:  ret 
    } // end of method Osd::get_ShowWithoutActivation

    // method line 67
    .method family virtual hidebysig specialname 
           instance default class [System.Windows.Forms]System.Windows.Forms.CreateParams get_CreateParams ()  cil managed 
    {
        	// Code size 25 (0x19)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance class [System.Windows.Forms]System.Windows.Forms.CreateParams class [System.Windows.Forms]System.Windows.Forms.Form::get_CreateParams()
	IL_0006:  dup 
	IL_0007:  dup 
	IL_0008:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.CreateParams::get_ExStyle()
	IL_000d:  ldc.i4 134217864
	IL_0012:  or 
	IL_0013:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.CreateParams::set_ExStyle(int32)
	IL_0018:  ret 
    } // end of method Osd::get_CreateParams

    // method line 68
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (float32 s)  cil managed 
    {
        	// Code size 129 (0x81)
	.maxstack 4
	IL_0000:  ldarg.0 
	IL_0001:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Timer::'.ctor'()
	IL_0006:  stfld class [System.Windows.Forms]System.Windows.Forms.Timer MadCat.Osd::tm
	IL_000b:  ldarg.0 
	IL_000c:  ldsfld string [mscorlib]System.String::Empty
	IL_0011:  stfld string MadCat.Osd::text
	IL_0016:  ldarg.0 
	IL_0017:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::'.ctor'()
	IL_001c:  ldarg.0 
	IL_001d:  ldarg.1 
	IL_001e:  stfld float32 MadCat.Osd::S
	IL_0023:  ldarg.0 
	IL_0024:  ldc.i4.0 
	IL_0025:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_FormBorderStyle(valuetype [System.Windows.Forms]System.Windows.Forms.FormBorderStyle)
	IL_002a:  ldarg.0 
	IL_002b:  ldc.i4.0 
	IL_002c:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_ShowInTaskbar(bool)
	IL_0031:  ldarg.0 
	IL_0032:  ldc.i4.1 
	IL_0033:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_TopMost(bool)
	IL_0038:  ldarg.0 
	IL_0039:  ldc.i4.0 
	IL_003a:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_StartPosition(valuetype [System.Windows.Forms]System.Windows.Forms.FormStartPosition)
	IL_003f:  ldarg.0 
	IL_0040:  ldc.i4.1 
	IL_0041:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_DoubleBuffered(bool)
	IL_0046:  ldarg.0 
	IL_0047:  ldstr "Segoe UI"
	IL_004c:  ldc.r4 10.5
	IL_0051:  ldc.i4.1 
	IL_0052:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(string, float32, valuetype [System.Drawing]System.Drawing.FontStyle)
	IL_0057:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Font(class [System.Drawing]System.Drawing.Font)
	IL_005c:  ldarg.0 
	IL_005d:  ldfld class [System.Windows.Forms]System.Windows.Forms.Timer MadCat.Osd::tm
	IL_0062:  ldc.i4.s 0x1e
	IL_0064:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Timer::set_Interval(int32)
	IL_0069:  ldarg.0 
	IL_006a:  ldfld class [System.Windows.Forms]System.Windows.Forms.Timer MadCat.Osd::tm
	IL_006f:  ldarg.0 
	IL_0070:  ldftn instance void class MadCat.Osd::'<.ctor>b__10_0'(object, class [mscorlib]System.EventArgs)
	IL_0076:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_007b:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Timer::add_Tick(class [mscorlib]System.EventHandler)
	IL_0080:  ret 
    } // end of method Osd::.ctor

    // method line 69
    .method public hidebysig 
           instance default void Flash (string t, valuetype [System.Drawing]System.Drawing.Color c, class MadCat.Theme theme)  cil managed 
    {
        	// Code size 295 (0x127)
	.maxstack 8
	.locals init (
		valuetype [System.Drawing]System.Drawing.Size	V_0,
		int32	V_1,
		int32	V_2,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_3)
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  stfld string MadCat.Osd::text
	IL_0007:  ldarg.0 
	IL_0008:  ldarg.2 
	IL_0009:  stfld valuetype [System.Drawing]System.Drawing.Color MadCat.Osd::dot
	IL_000e:  ldarg.0 
	IL_000f:  ldarg.3 
	IL_0010:  stfld class MadCat.Theme MadCat.Osd::th
	IL_0015:  ldarg.1 
	IL_0016:  ldarg.0 
	IL_0017:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_001c:  call valuetype [System.Drawing]System.Drawing.Size class [System.Windows.Forms]System.Windows.Forms.TextRenderer::MeasureText(string, class [System.Drawing]System.Drawing.Font)
	IL_0021:  stloc.0 
	IL_0022:  ldc.r4 420.
	IL_0027:  ldarg.0 
	IL_0028:  ldfld float32 MadCat.Osd::S
	IL_002d:  mul 
	IL_002e:  conv.i4 
	IL_002f:  ldloca.s 0
	IL_0031:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	IL_0036:  ldc.r4 56.
	IL_003b:  ldarg.0 
	IL_003c:  ldfld float32 MadCat.Osd::S
	IL_0041:  mul 
	IL_0042:  conv.i4 
	IL_0043:  add 
	IL_0044:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_0049:  stloc.1 
	IL_004a:  ldc.r4 44.
	IL_004f:  ldarg.0 
	IL_0050:  ldfld float32 MadCat.Osd::S
	IL_0055:  mul 
	IL_0056:  conv.i4 
	IL_0057:  stloc.2 
	IL_0058:  call class [System.Windows.Forms]System.Windows.Forms.Screen class [System.Windows.Forms]System.Windows.Forms.Screen::get_PrimaryScreen()
	IL_005d:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.Screen::get_WorkingArea()
	IL_0062:  stloc.3 
	IL_0063:  ldarg.0 
	IL_0064:  ldloca.s 3
	IL_0066:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Right()
	IL_006b:  ldloc.1 
	IL_006c:  sub 
	IL_006d:  ldc.r4 16.
	IL_0072:  ldarg.0 
	IL_0073:  ldfld float32 MadCat.Osd::S
	IL_0078:  mul 
	IL_0079:  conv.i4 
	IL_007a:  sub 
	IL_007b:  ldloca.s 3
	IL_007d:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Bottom()
	IL_0082:  ldloc.2 
	IL_0083:  sub 
	IL_0084:  ldc.r4 16.
	IL_0089:  ldarg.0 
	IL_008a:  ldfld float32 MadCat.Osd::S
	IL_008f:  mul 
	IL_0090:  conv.i4 
	IL_0091:  sub 
	IL_0092:  ldloc.1 
	IL_0093:  ldloc.2 
	IL_0094:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_0099:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Bounds(valuetype [System.Drawing]System.Drawing.Rectangle)
	.try { // 0
	  IL_009e:  ldarg.0 
	  IL_009f:  ldc.i4.0 
	  IL_00a0:  ldc.i4.0 
	  IL_00a1:  ldloc.1 
	  IL_00a2:  ldc.i4.1 
	  IL_00a3:  add 
	  IL_00a4:  ldloc.2 
	  IL_00a5:  ldc.i4.1 
	  IL_00a6:  add 
	  IL_00a7:  ldc.r4 22.
	  IL_00ac:  ldarg.0 
	  IL_00ad:  ldfld float32 MadCat.Osd::S
	  IL_00b2:  mul 
	  IL_00b3:  conv.i4 
	  IL_00b4:  ldc.r4 22.
	  IL_00b9:  ldarg.0 
	  IL_00ba:  ldfld float32 MadCat.Osd::S
	  IL_00bf:  mul 
	  IL_00c0:  conv.i4 
	  IL_00c1:  call native int class MadCat.Native::CreateRoundRectRgn(int32, int32, int32, int32, int32, int32)
	  IL_00c6:  call class [System.Drawing]System.Drawing.Region class [System.Drawing]System.Drawing.Region::FromHrgn(native int)
	  IL_00cb:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Region(class [System.Drawing]System.Drawing.Region)
	  IL_00d0:  leave.s IL_00d5

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_00d2:  pop 
	  IL_00d3:  leave.s IL_00d5

	} // end handler 0
	IL_00d5:  ldarg.0 
	IL_00d6:  ldarg.0 
	IL_00d7:  ldfld class MadCat.Theme MadCat.Osd::th
	IL_00dc:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Bg
	IL_00e1:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_00e6:  ldarg.0 
	IL_00e7:  ldc.r8 0.96999999999999997
	IL_00f0:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_Opacity(float64)
	IL_00f5:  ldarg.0 
	IL_00f6:  call int64 class MadCat.K::get_Now()
	IL_00fb:  ldc.i4 1300
	IL_0100:  conv.i8 
	IL_0101:  add 
	IL_0102:  stfld int64 MadCat.Osd::until
	IL_0107:  ldarg.0 
	IL_0108:  call instance bool class [System.Windows.Forms]System.Windows.Forms.Control::get_Visible()
	IL_010d:  brtrue.s IL_0115

	IL_010f:  ldarg.0 
	IL_0110:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Show()
	IL_0115:  ldarg.0 
	IL_0116:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_011b:  ldarg.0 
	IL_011c:  ldfld class [System.Windows.Forms]System.Windows.Forms.Timer MadCat.Osd::tm
	IL_0121:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Timer::Start()
	IL_0126:  ret 
    } // end of method Osd::Flash

    // method line 70
    .method family virtual hidebysig 
           instance default void OnPaint (class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        	// Code size 286 (0x11e)
	.maxstack 6
	.locals init (
		class [System.Drawing]System.Drawing.Graphics	V_0,
		float32	V_1,
		class [System.Drawing]System.Drawing.Pen	V_2,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_3,
		class [System.Drawing]System.Drawing.SolidBrush	V_4,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_5)
	IL_0000:  ldarg.1 
	IL_0001:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs::get_Graphics()
	IL_0006:  stloc.0 
	IL_0007:  ldloc.0 
	IL_0008:  ldc.i4.4 
	IL_0009:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_SmoothingMode(valuetype [System.Drawing]System.Drawing.Drawing2D.SmoothingMode)
	IL_000e:  ldarg.0 
	IL_000f:  ldfld class MadCat.Theme MadCat.Osd::th
	IL_0014:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Bd
	IL_0019:  ldc.r4 1.
	IL_001e:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_0023:  stloc.2 
	.try { // 1
	  IL_0024:  ldc.r4 0.5
	  IL_0029:  ldc.r4 0.5
	  IL_002e:  ldarg.0 
	  IL_002f:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	  IL_0034:  conv.r4 
	  IL_0035:  ldc.r4 1.5
	  IL_003a:  sub 
	  IL_003b:  ldarg.0 
	  IL_003c:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	  IL_0041:  conv.r4 
	  IL_0042:  ldc.r4 1.5
	  IL_0047:  sub 
	  IL_0048:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	  IL_004d:  ldc.r4 11.
	  IL_0052:  ldarg.0 
	  IL_0053:  ldfld float32 MadCat.Osd::S
	  IL_0058:  mul 
	  IL_0059:  call class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath class MadCat.Art::Round(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	  IL_005e:  stloc.3 
	  .try { // 0
	    IL_005f:  ldloc.0 
	    IL_0060:  ldloc.2 
	    IL_0061:  ldloc.3 
	    IL_0062:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawPath(class [System.Drawing]System.Drawing.Pen, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_0067:  leave.s IL_007d

	  } // end .try 0
	  finally  { // 0
	    IL_0069:  ldloc.3 
	    IL_006a:  brfalse.s IL_0072

	    IL_006c:  ldloc.3 
	    IL_006d:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0072:  endfinally 
	  } // end handler 0
	} // end .try 1
	finally  { // 1
	  IL_0073:  ldloc.2 
	  IL_0074:  brfalse.s IL_007c

	  IL_0076:  ldloc.2 
	  IL_0077:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_007c:  endfinally 
	} // end handler 1
	IL_007d:  ldc.r4 16.
	IL_0082:  ldarg.0 
	IL_0083:  ldfld float32 MadCat.Osd::S
	IL_0088:  mul 
	IL_0089:  stloc.1 
	IL_008a:  ldarg.0 
	IL_008b:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Osd::dot
	IL_0090:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_0095:  stloc.s 4
	.try { // 2
	  IL_0097:  ldloc.0 
	  IL_0098:  ldloc.s 4
	  IL_009a:  ldc.r4 16.
	  IL_009f:  ldarg.0 
	  IL_00a0:  ldfld float32 MadCat.Osd::S
	  IL_00a5:  mul 
	  IL_00a6:  ldarg.0 
	  IL_00a7:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	  IL_00ac:  conv.r4 
	  IL_00ad:  ldloc.1 
	  IL_00ae:  sub 
	  IL_00af:  ldc.r4 2.
	  IL_00b4:  div 
	  IL_00b5:  ldloc.1 
	  IL_00b6:  ldloc.1 
	  IL_00b7:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillEllipse(class [System.Drawing]System.Drawing.Brush, float32, float32, float32, float32)
	  IL_00bc:  leave.s IL_00ca

	} // end .try 2
	finally  { // 2
	  IL_00be:  ldloc.s 4
	  IL_00c0:  brfalse.s IL_00c9

	  IL_00c2:  ldloc.s 4
	  IL_00c4:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00c9:  endfinally 
	} // end handler 2
	IL_00ca:  ldloca.s 5
	IL_00cc:  ldc.r4 42.
	IL_00d1:  ldarg.0 
	IL_00d2:  ldfld float32 MadCat.Osd::S
	IL_00d7:  mul 
	IL_00d8:  conv.i4 
	IL_00d9:  ldc.i4.0 
	IL_00da:  ldarg.0 
	IL_00db:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_00e0:  ldc.r4 54.
	IL_00e5:  ldarg.0 
	IL_00e6:  ldfld float32 MadCat.Osd::S
	IL_00eb:  mul 
	IL_00ec:  conv.i4 
	IL_00ed:  sub 
	IL_00ee:  ldarg.0 
	IL_00ef:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_00f4:  call instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_00f9:  ldloc.0 
	IL_00fa:  ldarg.0 
	IL_00fb:  ldfld string MadCat.Osd::text
	IL_0100:  ldarg.0 
	IL_0101:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_0106:  ldloc.s 5
	IL_0108:  ldarg.0 
	IL_0109:  ldfld class MadCat.Theme MadCat.Osd::th
	IL_010e:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Fg
	IL_0113:  ldc.i4 34852
	IL_0118:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	IL_011d:  ret 
    } // end of method Osd::OnPaint

    // method line 71
    .method private hidebysig 
           instance default void '<.ctor>b__10_0' (object '<p0>', class [mscorlib]System.EventArgs '<p1>')  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        	// Code size 70 (0x46)
	.maxstack 3
	IL_0000:  call int64 class MadCat.K::get_Now()
	IL_0005:  ldarg.0 
	IL_0006:  ldfld int64 MadCat.Osd::until
	IL_000b:  blt.s IL_0045

	IL_000d:  ldarg.0 
	IL_000e:  ldarg.0 
	IL_000f:  call instance float64 class [System.Windows.Forms]System.Windows.Forms.Form::get_Opacity()
	IL_0014:  ldc.r8 0.080000000000000002
	IL_001d:  sub 
	IL_001e:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_Opacity(float64)
	IL_0023:  ldarg.0 
	IL_0024:  call instance float64 class [System.Windows.Forms]System.Windows.Forms.Form::get_Opacity()
	IL_0029:  ldc.r8 0.050000000000000003
	IL_0032:  bgt.un.s IL_0045

	IL_0034:  ldarg.0 
	IL_0035:  ldfld class [System.Windows.Forms]System.Windows.Forms.Timer MadCat.Osd::tm
	IL_003a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Timer::Stop()
	IL_003f:  ldarg.0 
	IL_0040:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Hide()
	IL_0045:  ret 
    } // end of method Osd::<.ctor>b__10_0

	.property instance bool ShowWithoutActivation ()
	{
		.get instance default bool MadCat.Osd::get_ShowWithoutActivation () 
	}
	.property instance class [System.Windows.Forms]System.Windows.Forms.CreateParams CreateParams ()
	{
		.get instance default class [System.Windows.Forms]System.Windows.Forms.CreateParams MadCat.Osd::get_CreateParams () 
	}
  } // end of class MadCat.Osd
}

.namespace MadCat
{
  .class private auto ansi beforefieldinit KeyBox
  	extends [System.Windows.Forms]System.Windows.Forms.TextBox
  {
    .field  public  int32 Mods
    .field  public  int32 Vk
    .field  public  class [mscorlib]System.Action Changed

    // method line 72
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 46 (0x2e)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class [System.Windows.Forms]System.Windows.Forms.TextBox::'.ctor'()
	IL_0006:  ldarg.0 
	IL_0007:  ldc.i4.1 
	IL_0008:  call instance void class [System.Windows.Forms]System.Windows.Forms.TextBoxBase::set_ReadOnly(bool)
	IL_000d:  ldarg.0 
	IL_000e:  ldc.i4.0 
	IL_000f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TextBoxBase::set_ShortcutsEnabled(bool)
	IL_0014:  ldarg.0 
	IL_0015:  ldc.i4.2 
	IL_0016:  call instance void class [System.Windows.Forms]System.Windows.Forms.TextBox::set_TextAlign(valuetype [System.Windows.Forms]System.Windows.Forms.HorizontalAlignment)
	IL_001b:  ldarg.0 
	IL_001c:  call class [System.Windows.Forms]System.Windows.Forms.Cursor class [System.Windows.Forms]System.Windows.Forms.Cursors::get_Hand()
	IL_0021:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Cursor(class [System.Windows.Forms]System.Windows.Forms.Cursor)
	IL_0026:  ldarg.0 
	IL_0027:  ldc.i4.1 
	IL_0028:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_TabStop(bool)
	IL_002d:  ret 
    } // end of method KeyBox::.ctor

    // method line 73
    .method public hidebysig 
           instance default void Set (int32 m, int32 v)  cil managed 
    {
        	// Code size 28 (0x1c)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  stfld int32 MadCat.KeyBox::Mods
	IL_0007:  ldarg.0 
	IL_0008:  ldarg.2 
	IL_0009:  stfld int32 MadCat.KeyBox::Vk
	IL_000e:  ldarg.0 
	IL_000f:  ldarg.1 
	IL_0010:  ldarg.2 
	IL_0011:  call string class MadCat.Config::KeyText(int32, int32)
	IL_0016:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_001b:  ret 
    } // end of method KeyBox::Set

    // method line 74
    .method family virtual hidebysig 
           instance default bool IsInputKey (valuetype [System.Windows.Forms]System.Windows.Forms.Keys k)  cil managed 
    {
        	// Code size 2 (0x2)
	.maxstack 8
	IL_0000:  ldc.i4.1 
	IL_0001:  ret 
    } // end of method KeyBox::IsInputKey

    // method line 75
    .method family virtual hidebysig 
           instance default bool ProcessCmdKey (valuetype [System.Windows.Forms]System.Windows.Forms.Message& msg, valuetype [System.Windows.Forms]System.Windows.Forms.Keys keyData)  cil managed 
    {
        	// Code size 194 (0xc2)
	.maxstack 3
	.locals init (
		valuetype [System.Windows.Forms]System.Windows.Forms.Keys	V_0,
		int32	V_1)
	IL_0000:  ldarg.2 
	IL_0001:  ldc.i4 65535
	IL_0006:  and 
	IL_0007:  stloc.0 
	IL_0008:  ldloc.0 
	IL_0009:  ldc.i4.s 0x10
	IL_000b:  beq.s IL_0021

	IL_000d:  ldloc.0 
	IL_000e:  ldc.i4.s 0x11
	IL_0010:  beq.s IL_0021

	IL_0012:  ldloc.0 
	IL_0013:  ldc.i4.s 0x12
	IL_0015:  beq.s IL_0021

	IL_0017:  ldloc.0 
	IL_0018:  ldc.i4.s 0x5b
	IL_001a:  beq.s IL_0021

	IL_001c:  ldloc.0 
	IL_001d:  ldc.i4.s 0x5c
	IL_001f:  bne.un.s IL_0023

	IL_0021:  ldc.i4.1 
	IL_0022:  ret 
	IL_0023:  ldc.i4.0 
	IL_0024:  stloc.1 
	IL_0025:  ldarg.2 
	IL_0026:  ldc.i4 131072
	IL_002b:  and 
	IL_002c:  brfalse.s IL_0032

	IL_002e:  ldloc.1 
	IL_002f:  ldc.i4.2 
	IL_0030:  or 
	IL_0031:  stloc.1 
	IL_0032:  ldarg.2 
	IL_0033:  ldc.i4 262144
	IL_0038:  and 
	IL_0039:  brfalse.s IL_003f

	IL_003b:  ldloc.1 
	IL_003c:  ldc.i4.1 
	IL_003d:  or 
	IL_003e:  stloc.1 
	IL_003f:  ldarg.2 
	IL_0040:  ldc.i4 65536
	IL_0045:  and 
	IL_0046:  brfalse.s IL_004c

	IL_0048:  ldloc.1 
	IL_0049:  ldc.i4.4 
	IL_004a:  or 
	IL_004b:  stloc.1 
	IL_004c:  ldloc.1 
	IL_004d:  brtrue.s IL_005d

	IL_004f:  ldloc.0 
	IL_0050:  ldc.i4.s 0x09
	IL_0052:  bne.un.s IL_005d

	IL_0054:  ldarg.0 
	IL_0055:  ldarg.1 
	IL_0056:  ldarg.2 
	IL_0057:  call instance bool class [System.Windows.Forms]System.Windows.Forms.TextBoxBase::ProcessCmdKey([out] valuetype [System.Windows.Forms]System.Windows.Forms.Message&, valuetype [System.Windows.Forms]System.Windows.Forms.Keys)
	IL_005c:  ret 
	IL_005d:  ldloc.1 
	IL_005e:  brtrue.s IL_0086

	IL_0060:  ldloc.0 
	IL_0061:  ldc.i4.s 0x2e
	IL_0063:  beq.s IL_0069

	IL_0065:  ldloc.0 
	IL_0066:  ldc.i4.8 
	IL_0067:  bne.un.s IL_0086

	IL_0069:  ldarg.0 
	IL_006a:  ldc.i4.0 
	IL_006b:  ldc.i4.0 
	IL_006c:  call instance void class MadCat.KeyBox::Set(int32, int32)
	IL_0071:  ldarg.0 
	IL_0072:  ldfld class [mscorlib]System.Action MadCat.KeyBox::Changed
	IL_0077:  brfalse.s IL_0084

	IL_0079:  ldarg.0 
	IL_007a:  ldfld class [mscorlib]System.Action MadCat.KeyBox::Changed
	IL_007f:  callvirt instance void class [mscorlib]System.Action::Invoke()
	IL_0084:  ldc.i4.1 
	IL_0085:  ret 
	IL_0086:  ldloc.1 
	IL_0087:  ldc.i4.3 
	IL_0088:  and 
	IL_0089:  brtrue.s IL_00a5

	IL_008b:  ldloc.0 
	IL_008c:  ldc.i4.s 0x70
	IL_008e:  blt.s IL_0098

	IL_0090:  ldloc.0 
	IL_0091:  ldc.i4 135
	IL_0096:  ble.s IL_00a5

	IL_0098:  ldarg.0 
	IL_0099:  ldstr "use Ctrl e/ou Alt"
		  call string class MadCat.X::T(string)
	IL_009e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_00a3:  ldc.i4.1 
	IL_00a4:  ret 
	IL_00a5:  ldarg.0 
	IL_00a6:  ldloc.1 
	IL_00a7:  ldloc.0 
	IL_00a8:  call instance void class MadCat.KeyBox::Set(int32, int32)
	IL_00ad:  ldarg.0 
	IL_00ae:  ldfld class [mscorlib]System.Action MadCat.KeyBox::Changed
	IL_00b3:  brfalse.s IL_00c0

	IL_00b5:  ldarg.0 
	IL_00b6:  ldfld class [mscorlib]System.Action MadCat.KeyBox::Changed
	IL_00bb:  callvirt instance void class [mscorlib]System.Action::Invoke()
	IL_00c0:  ldc.i4.1 
	IL_00c1:  ret 
    } // end of method KeyBox::ProcessCmdKey

    // method line 76
    .method family virtual hidebysig 
           instance default void OnGotFocus (class [mscorlib]System.EventArgs e)  cil managed 
    {
        	// Code size 27 (0x1b)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  call instance void class [System.Windows.Forms]System.Windows.Forms.TextBox::OnGotFocus(class [mscorlib]System.EventArgs)
	IL_0007:  ldarg.0 
	IL_0008:  ldarg.0 
	IL_0009:  ldftn instance void class MadCat.KeyBox::'<OnGotFocus>b__7_0'()
	IL_000f:  newobj instance void class [mscorlib]System.Action::'.ctor'(object, native int)
	IL_0014:  call instance class [mscorlib]System.IAsyncResult class [System.Windows.Forms]System.Windows.Forms.Control::BeginInvoke(class [mscorlib]System.Delegate)
	IL_0019:  pop 
	IL_001a:  ret 
    } // end of method KeyBox::OnGotFocus

    // method line 77
    .method family virtual hidebysig 
           instance default void OnLostFocus (class [mscorlib]System.EventArgs e)  cil managed 
    {
        	// Code size 31 (0x1f)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::OnLostFocus(class [mscorlib]System.EventArgs)
	IL_0007:  ldarg.0 
	IL_0008:  ldarg.0 
	IL_0009:  ldfld int32 MadCat.KeyBox::Mods
	IL_000e:  ldarg.0 
	IL_000f:  ldfld int32 MadCat.KeyBox::Vk
	IL_0014:  call string class MadCat.Config::KeyText(int32, int32)
	IL_0019:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_001e:  ret 
    } // end of method KeyBox::OnLostFocus

    // method line 78
    .method private hidebysig 
           instance default void '<OnGotFocus>b__7_0' ()  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        	// Code size 25 (0x19)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.0 
	IL_0002:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	IL_0007:  callvirt instance int32 string::get_Length()
	IL_000c:  call instance void class [System.Windows.Forms]System.Windows.Forms.TextBoxBase::set_SelectionStart(int32)
	IL_0011:  ldarg.0 
	IL_0012:  ldc.i4.0 
	IL_0013:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TextBoxBase::set_SelectionLength(int32)
	IL_0018:  ret 
    } // end of method KeyBox::<OnGotFocus>b__7_0

  } // end of class MadCat.KeyBox
}

.namespace MadCat
{
  .class private auto ansi beforefieldinit HotkeyDialog
  	extends [System.Windows.Forms]System.Windows.Forms.Form
  {
    .field  private initonly  class MadCat.KeyBox[] boxes
    .field  private initonly  class [System.Windows.Forms]System.Windows.Forms.Label msg
    .field  public  int32[] Mods
    .field  public  int32[] Vks
    .field  public  string BootOnExit
    .field  private initonly  class [System.Windows.Forms]System.Windows.Forms.ComboBox cbBoot

    // method line 79
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (class MadCat.Config cfg, class MadCat.Theme th, float32 S, class [System.Drawing]System.Drawing.Icon ic)  cil managed 
    {
        	// Code size 1811 (0x713)
	.maxstack 8
	.locals init (
		class MadCat.HotkeyDialog/'<>c__DisplayClass6_0'	V_0,
		class MadCat.HotkeyDialog/'<>c__DisplayClass6_1'	V_1,
		int32	V_2,
		int32	V_3,
		int32	V_4,
		class [System.Windows.Forms]System.Windows.Forms.Label	V_5,
		class [System.Windows.Forms]System.Windows.Forms.Button	V_6,
		class [System.Windows.Forms]System.Windows.Forms.Button	V_7,
		class [System.Windows.Forms]System.Windows.Forms.Button	V_8,
		int32	V_9,
		class MadCat.HotkeyDialog/'<>c__DisplayClass6_2'	V_10,
		class MadCat.KeyBox	V_11,
		class [mscorlib]System.Action	V_12,
		class [System.Windows.Forms]System.Windows.Forms.Button[]	V_13,
		int32	V_14)
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.4 
	IL_0002:  newarr MadCat.KeyBox
	IL_0007:  stfld class MadCat.KeyBox[] MadCat.HotkeyDialog::boxes
	IL_000c:  ldarg.0 
	IL_000d:  ldc.i4.4 
	IL_000e:  newarr [mscorlib]System.Int32
	IL_0013:  stfld int32[] MadCat.HotkeyDialog::Mods
	IL_0018:  ldarg.0 
	IL_0019:  ldc.i4.4 
	IL_001a:  newarr [mscorlib]System.Int32
	IL_001f:  stfld int32[] MadCat.HotkeyDialog::Vks
	IL_0024:  newobj instance void class MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::'.ctor'()
	IL_0029:  stloc.0 
	IL_002a:  ldloc.0 
	IL_002b:  ldarg.2 
	IL_002c:  stfld class MadCat.Theme MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::th
	IL_0031:  ldloc.0 
	IL_0032:  ldarg.3 
	IL_0033:  stfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_0038:  ldarg.0 
	IL_0039:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::'.ctor'()
	IL_003e:  newobj instance void class MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::'.ctor'()
	IL_0043:  stloc.1 
	IL_0044:  ldloc.1 
	IL_0045:  ldarg.0 
	IL_0046:  stfld class MadCat.HotkeyDialog MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::hotkeyDialog
	IL_004b:  ldarg.0 
	IL_004c:  ldstr bytearray (
	43 00 6f 00 6e 00 66 00 69 00 67 00 75 00 72 00  // C.o.n.f.i.g.u.r.
	61 00 e7 00 f5 00 65 00 73 00 01 )               // a.....e.s..
		  call string class MadCat.X::T(string)
	
	IL_0051:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_0056:  ldarg.0 
	IL_0057:  ldarg.s 4
	IL_0059:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_Icon(class [System.Drawing]System.Drawing.Icon)
	IL_005e:  ldarg.0 
	IL_005f:  ldc.i4.3 
	IL_0060:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_FormBorderStyle(valuetype [System.Windows.Forms]System.Windows.Forms.FormBorderStyle)
	IL_0065:  ldarg.0 
	IL_0066:  ldc.i4.0 
	IL_0067:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_MaximizeBox(bool)
	IL_006c:  ldarg.0 
	IL_006d:  ldc.i4.0 
	IL_006e:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_MinimizeBox(bool)
	IL_0073:  ldarg.0 
	IL_0074:  ldc.i4.4 
	IL_0075:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_StartPosition(valuetype [System.Windows.Forms]System.Windows.Forms.FormStartPosition)
	IL_007a:  ldarg.0 
	IL_007b:  ldc.i4.0 
	IL_007c:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_ShowInTaskbar(bool)
	IL_0081:  ldarg.0 
	IL_0082:  ldloc.0 
	IL_0083:  ldfld class MadCat.Theme MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::th
	IL_0088:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Bg
	IL_008d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0092:  ldarg.0 
	IL_0093:  ldloc.0 
	IL_0094:  ldfld class MadCat.Theme MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::th
	IL_0099:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Fg
	IL_009e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_00a3:  ldarg.0 
	IL_00a4:  ldstr "Segoe UI"
	IL_00a9:  ldc.r4 9.5
	IL_00ae:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(string, float32)
	IL_00b3:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Font(class [System.Drawing]System.Drawing.Font)
	IL_00b8:  ldarg.0 
	IL_00b9:  ldc.i4.0 
	IL_00ba:  call instance void class [System.Windows.Forms]System.Windows.Forms.ContainerControl::set_AutoScaleMode(valuetype [System.Windows.Forms]System.Windows.Forms.AutoScaleMode)
	IL_00bf:  ldc.r4 330.
	IL_00c4:  ldloc.0 
	IL_00c5:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_00ca:  mul 
	IL_00cb:  conv.i4 
	IL_00cc:  stloc.2 
	IL_00cd:  ldc.r4 40.
	IL_00d2:  ldloc.0 
	IL_00d3:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_00d8:  mul 
	IL_00d9:  conv.i4 
	IL_00da:  stloc.3 
	IL_00db:  ldc.r4 14.
	IL_00e0:  ldloc.0 
	IL_00e1:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_00e6:  mul 
	IL_00e7:  conv.i4 
	IL_00e8:  stloc.s 4
	IL_00ea:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Label::'.ctor'()
	IL_00ef:  dup 
	IL_00f0:  ldstr bytearray (
	43 00 6c 00 69 00 71 00 75 00 65 00 20 00 6e 00  // C.l.i.q.u.e. .n.
	6f 00 20 00 63 00 61 00 6d 00 70 00 6f 00 20 00  // o. .c.a.m.p.o. .
	65 00 20 00 70 00 72 00 65 00 73 00 73 00 69 00  // e. .p.r.e.s.s.i.
	6f 00 6e 00 65 00 20 00 61 00 20 00 63 00 6f 00  // o.n.e. .a. .c.o.
	6d 00 62 00 69 00 6e 00 61 00 e7 00 e3 00 6f 00  // m.b.i.n.a.....o.
	2e 00 0a 00 44 00 65 00 6c 00 20 00 3d 00 20 00  // ....D.e.l. .=. .
	73 00 65 00 6d 00 20 00 61 00 74 00 61 00 6c 00  // s.e.m. .a.t.a.l.
	68 00 6f 00 2e 00 01 )                           // h.o....
		  call string class MadCat.X::T(string)
	
	IL_00f5:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_00fa:  dup 
	IL_00fb:  ldloc.0 
	IL_00fc:  ldfld class MadCat.Theme MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::th
	IL_0101:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Mut
	IL_0106:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_010b:  dup 
	IL_010c:  ldc.i4.0 
	IL_010d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_0112:  dup 
	IL_0113:  ldc.r4 16.
	IL_0118:  ldloc.0 
	IL_0119:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_011e:  mul 
	IL_011f:  conv.i4 
	IL_0120:  ldloc.s 4
	IL_0122:  ldloc.2 
	IL_0123:  ldc.r4 32.
	IL_0128:  ldloc.0 
	IL_0129:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_012e:  mul 
	IL_012f:  conv.i4 
	IL_0130:  sub 
	IL_0131:  ldc.r4 38.
	IL_0136:  ldloc.0 
	IL_0137:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_013c:  mul 
	IL_013d:  conv.i4 
	IL_013e:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_0143:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Bounds(valuetype [System.Drawing]System.Drawing.Rectangle)
	IL_0148:  stloc.s 5
	IL_014a:  ldarg.0 
	IL_014b:  call instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_0150:  ldloc.s 5
	IL_0152:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_0157:  ldloc.s 4
	IL_0159:  ldc.r4 44.
	IL_015e:  ldloc.0 
	IL_015f:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_0164:  mul 
	IL_0165:  conv.i4 
	IL_0166:  add 
	IL_0167:  stloc.s 4
	IL_0169:  ldc.i4.0 
	IL_016a:  stloc.s 9
	IL_016c:  br IL_0359

	IL_0171:  newobj instance void class MadCat.HotkeyDialog/'<>c__DisplayClass6_2'::'.ctor'()
	IL_0176:  stloc.s 10
	IL_0178:  ldloc.s 10
	IL_017a:  ldloc.s 9
	IL_017c:  stfld int32 MadCat.HotkeyDialog/'<>c__DisplayClass6_2'::i
	IL_0181:  ldloc.s 10
	IL_0183:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Panel::'.ctor'()
	IL_0188:  dup 
	IL_0189:  ldc.r4 16.
	IL_018e:  ldloc.0 
	IL_018f:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_0194:  mul 
	IL_0195:  conv.i4 
	IL_0196:  ldloc.s 4
	IL_0198:  ldc.r4 8.
	IL_019d:  ldloc.0 
	IL_019e:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_01a3:  mul 
	IL_01a4:  conv.i4 
	IL_01a5:  add 
	IL_01a6:  ldc.r4 18.
	IL_01ab:  ldloc.0 
	IL_01ac:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_01b1:  mul 
	IL_01b2:  conv.i4 
	IL_01b3:  ldc.r4 18.
	IL_01b8:  ldloc.0 
	IL_01b9:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_01be:  mul 
	IL_01bf:  conv.i4 
	IL_01c0:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_01c5:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Bounds(valuetype [System.Drawing]System.Drawing.Rectangle)
	IL_01ca:  stfld class [System.Windows.Forms]System.Windows.Forms.Panel MadCat.HotkeyDialog/'<>c__DisplayClass6_2'::dot
	IL_01cf:  ldloc.s 10
	IL_01d1:  ldfld class [System.Windows.Forms]System.Windows.Forms.Panel MadCat.HotkeyDialog/'<>c__DisplayClass6_2'::dot
	IL_01d6:  ldloc.s 10
	IL_01d8:  ldftn instance void class MadCat.HotkeyDialog/'<>c__DisplayClass6_2'::'<.ctor>b__5'(object, class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs)
	IL_01de:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.PaintEventHandler::'.ctor'(object, native int)
	IL_01e3:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Paint(class [System.Windows.Forms]System.Windows.Forms.PaintEventHandler)
	IL_01e8:  ldarg.0 
	IL_01e9:  call instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_01ee:  ldloc.s 10
	IL_01f0:  ldfld class [System.Windows.Forms]System.Windows.Forms.Panel MadCat.HotkeyDialog/'<>c__DisplayClass6_2'::dot
	IL_01f5:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_01fa:  ldarg.0 
	IL_01fb:  call instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_0200:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Label::'.ctor'()
	IL_0205:  dup 
	IL_0206:  ldsfld string[] MadCat.K::SK
	IL_020b:  ldloc.s 9
	IL_020d:  ldelem.ref 
	IL_020e:  ldstr bytearray (
	20 00 b7 00 20 00 01 )                           //  ... ..
	
	IL_0213:  ldsfld string[] MadCat.K::SN
	IL_0218:  ldloc.s 9
	IL_021a:  ldelem.ref 
		  call string class MadCat.X::T(string)
	IL_021b:  call string string::Concat(string, string, string)
	IL_0220:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_0225:  dup 
	IL_0226:  ldc.i4.0 
	IL_0227:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_022c:  dup 
	IL_022d:  ldc.i4.s 0x10
	IL_022f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Label::set_TextAlign(valuetype [System.Drawing]System.Drawing.ContentAlignment)
	IL_0234:  dup 
	IL_0235:  ldc.r4 42.
	IL_023a:  ldloc.0 
	IL_023b:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_0240:  mul 
	IL_0241:  conv.i4 
	IL_0242:  ldloc.s 4
	IL_0244:  ldc.r4 110.
	IL_0249:  ldloc.0 
	IL_024a:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_024f:  mul 
	IL_0250:  conv.i4 
	IL_0251:  ldc.r4 34.
	IL_0256:  ldloc.0 
	IL_0257:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_025c:  mul 
	IL_025d:  conv.i4 
	IL_025e:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_0263:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Bounds(valuetype [System.Drawing]System.Drawing.Rectangle)
	IL_0268:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_026d:  newobj instance void class MadCat.KeyBox::'.ctor'()
	IL_0272:  dup 
	IL_0273:  ldc.r4 156.
	IL_0278:  ldloc.0 
	IL_0279:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_027e:  mul 
	IL_027f:  conv.i4 
	IL_0280:  ldloc.s 4
	IL_0282:  ldc.r4 4.
	IL_0287:  ldloc.0 
	IL_0288:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_028d:  mul 
	IL_028e:  conv.i4 
	IL_028f:  add 
	IL_0290:  ldloc.2 
	IL_0291:  ldc.r4 172.
	IL_0296:  ldloc.0 
	IL_0297:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_029c:  mul 
	IL_029d:  conv.i4 
	IL_029e:  sub 
	IL_029f:  ldc.r4 26.
	IL_02a4:  ldloc.0 
	IL_02a5:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_02aa:  mul 
	IL_02ab:  conv.i4 
	IL_02ac:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_02b1:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Bounds(valuetype [System.Drawing]System.Drawing.Rectangle)
	IL_02b6:  dup 
	IL_02b7:  ldloc.0 
	IL_02b8:  ldfld class MadCat.Theme MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::th
	IL_02bd:  ldfld bool MadCat.Theme::Dark
	IL_02c2:  brfalse.s IL_02d0

	IL_02c4:  ldstr "#1e1e1e"
	IL_02c9:  call valuetype [System.Drawing]System.Drawing.Color class MadCat.K::Hex(string)
	IL_02ce:  br.s IL_02d5

	IL_02d0:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	IL_02d5:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_02da:  dup 
	IL_02db:  ldloc.0 
	IL_02dc:  ldfld class MadCat.Theme MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::th
	IL_02e1:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Fg
	IL_02e6:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_02eb:  dup 
	IL_02ec:  ldc.i4.1 
	IL_02ed:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TextBoxBase::set_BorderStyle(valuetype [System.Windows.Forms]System.Windows.Forms.BorderStyle)
	IL_02f2:  stloc.s 11
	IL_02f4:  ldloc.s 11
	IL_02f6:  ldarg.1 
	IL_02f7:  ldfld int32[] MadCat.Config::Mods
	IL_02fc:  ldloc.s 9
	IL_02fe:  ldelem.i4 
	IL_02ff:  ldarg.1 
	IL_0300:  ldfld int32[] MadCat.Config::Vks
	IL_0305:  ldloc.s 9
	IL_0307:  ldelem.i4 
	IL_0308:  callvirt instance void class MadCat.KeyBox::Set(int32, int32)
	IL_030d:  ldloc.s 11
	IL_030f:  ldloc.1 
	IL_0310:  ldfld class [mscorlib]System.Action MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::'<>9__6'
	IL_0315:  dup 
	IL_0316:  brtrue.s IL_0330

	IL_0318:  pop 
	IL_0319:  ldloc.1 
	IL_031a:  ldloc.1 
	IL_031b:  ldftn instance void class MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::'<.ctor>b__6'()
	IL_0321:  newobj instance void class [mscorlib]System.Action::'.ctor'(object, native int)
	IL_0326:  dup 
	IL_0327:  stloc.s 12
	IL_0329:  stfld class [mscorlib]System.Action MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::'<>9__6'
	IL_032e:  ldloc.s 12
	IL_0330:  stfld class [mscorlib]System.Action MadCat.KeyBox::Changed
	IL_0335:  ldarg.0 
	IL_0336:  ldfld class MadCat.KeyBox[] MadCat.HotkeyDialog::boxes
	IL_033b:  ldloc.s 9
	IL_033d:  ldloc.s 11
	IL_033f:  stelem.ref 
	IL_0340:  ldarg.0 
	IL_0341:  call instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_0346:  ldloc.s 11
	IL_0348:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_034d:  ldloc.s 4
	IL_034f:  ldloc.3 
	IL_0350:  add 
	IL_0351:  stloc.s 4
	IL_0353:  ldloc.s 9
	IL_0355:  ldc.i4.1 
	IL_0356:  add 
	IL_0357:  stloc.s 9
	IL_0359:  ldloc.s 9
	IL_035b:  ldc.i4.4 
	IL_035c:  blt IL_0171

	IL_0361:  ldarg.0 
	IL_0362:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Label::'.ctor'()
	IL_0367:  dup 
	IL_0368:  ldc.i4.0 
	IL_0369:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_036e:  dup 
	IL_036f:  ldstr "#d6403a"
	IL_0374:  call valuetype [System.Drawing]System.Drawing.Color class MadCat.K::Hex(string)
	IL_0379:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_037e:  dup 
	IL_037f:  ldc.r4 16.
	IL_0384:  ldloc.0 
	IL_0385:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_038a:  mul 
	IL_038b:  conv.i4 
	IL_038c:  ldloc.s 4
	IL_038e:  ldloc.2 
	IL_038f:  ldc.r4 32.
	IL_0394:  ldloc.0 
	IL_0395:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_039a:  mul 
	IL_039b:  conv.i4 
	IL_039c:  sub 
	IL_039d:  ldc.r4 22.
	IL_03a2:  ldloc.0 
	IL_03a3:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_03a8:  mul 
	IL_03a9:  conv.i4 
	IL_03aa:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_03af:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Bounds(valuetype [System.Drawing]System.Drawing.Rectangle)
	IL_03b4:  stfld class [System.Windows.Forms]System.Windows.Forms.Label MadCat.HotkeyDialog::msg
	IL_03b9:  ldarg.0 
	IL_03ba:  call instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_03bf:  ldarg.0 
	IL_03c0:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label MadCat.HotkeyDialog::msg
	IL_03c5:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_03ca:  ldloc.s 4
	IL_03cc:  ldc.r4 26.
	IL_03d1:  ldloc.0 
	IL_03d2:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_03d7:  mul 
	IL_03d8:  conv.i4 
	IL_03d9:  add 
	IL_03da:  stloc.s 4
	IL_03dc:  ldarg.0 
	IL_03dd:  call instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_03e2:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Label::'.ctor'()
	IL_03e7:  dup 
	IL_03e8:  ldstr bytearray (
	41 00 6f 00 20 00 73 00 61 00 69 00 72 00 3a 00  // A.o. .s.a.i.r.:.
	20 00 69 00 6e 00 69 00 63 00 69 00 61 00 72 00  //  .i.n.i.c.i.a.r.
	20 00 61 00 20 00 44 00 41 00 43 00 20 00 63 00  //  .a. .D.A.C. .c.
	6f 00 6d 00 20 00 6f 00 20 00 fa 00 6c 00 74 00  // o.m. .o. ...l.t.
	69 00 6d 00 6f 00 20 00 70 00 65 00 72 00 66 00  // i.m.o. .p.e.r.f.
	69 00 6c 00 20 00 73 00 65 00 6c 00 65 00 63 00  // i.l. .s.e.l.e.c.
	69 00 6f 00 6e 00 61 00 64 00 6f 00 3f 00 01 )   // i.o.n.a.d.o.?..
		  call string class MadCat.X::T(string)
	
	IL_03ed:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_03f2:  dup 
	IL_03f3:  ldc.i4.0 
	IL_03f4:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_03f9:  dup 
	IL_03fa:  ldc.r4 16.
	IL_03ff:  ldloc.0 
	IL_0400:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_0405:  mul 
	IL_0406:  conv.i4 
	IL_0407:  ldloc.s 4
	IL_0409:  ldloc.2 
	IL_040a:  ldc.r4 32.
	IL_040f:  ldloc.0 
	IL_0410:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_0415:  mul 
	IL_0416:  conv.i4 
	IL_0417:  sub 
	IL_0418:  ldc.r4 40.
	IL_041d:  ldloc.0 
	IL_041e:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_0423:  mul 
	IL_0424:  conv.i4 
	IL_0425:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_042a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Bounds(valuetype [System.Drawing]System.Drawing.Rectangle)
	IL_042f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_0434:  ldloc.s 4
	IL_0436:  ldc.r4 42.
	IL_043b:  ldloc.0 
	IL_043c:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_0441:  mul 
	IL_0442:  conv.i4 
	IL_0443:  add 
	IL_0444:  stloc.s 4
	IL_0446:  ldarg.0 
	IL_0447:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ComboBox::'.ctor'()
	IL_044c:  dup 
	IL_044d:  ldc.i4.2 
	IL_044e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ComboBox::set_DropDownStyle(valuetype [System.Windows.Forms]System.Windows.Forms.ComboBoxStyle)
	IL_0453:  dup 
	IL_0454:  ldc.i4.0 
	IL_0455:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ComboBox::set_FlatStyle(valuetype [System.Windows.Forms]System.Windows.Forms.FlatStyle)
	IL_045a:  dup 
	IL_045b:  ldloc.0 
	IL_045c:  ldfld class MadCat.Theme MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::th
	IL_0461:  ldfld bool MadCat.Theme::Dark
	IL_0466:  brfalse.s IL_0474

	IL_0468:  ldstr "#1e1e1e"
	IL_046d:  call valuetype [System.Drawing]System.Drawing.Color class MadCat.K::Hex(string)
	IL_0472:  br.s IL_0479

	IL_0474:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	IL_0479:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_047e:  dup 
	IL_047f:  ldloc.0 
	IL_0480:  ldfld class MadCat.Theme MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::th
	IL_0485:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Fg
	IL_048a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_048f:  dup 
	IL_0490:  ldc.r4 16.
	IL_0495:  ldloc.0 
	IL_0496:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_049b:  mul 
	IL_049c:  conv.i4 
	IL_049d:  ldloc.s 4
	IL_049f:  ldloc.2 
	IL_04a0:  ldc.r4 32.
	IL_04a5:  ldloc.0 
	IL_04a6:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_04ab:  mul 
	IL_04ac:  conv.i4 
	IL_04ad:  sub 
	IL_04ae:  ldc.r4 26.
	IL_04b3:  ldloc.0 
	IL_04b4:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_04b9:  mul 
	IL_04ba:  conv.i4 
	IL_04bb:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_04c0:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Bounds(valuetype [System.Drawing]System.Drawing.Rectangle)
	IL_04c5:  stfld class [System.Windows.Forms]System.Windows.Forms.ComboBox MadCat.HotkeyDialog::cbBoot
	IL_04ca:  ldarg.0 
	IL_04cb:  ldfld class [System.Windows.Forms]System.Windows.Forms.ComboBox MadCat.HotkeyDialog::cbBoot
	IL_04d0:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ComboBox/ObjectCollection class [System.Windows.Forms]System.Windows.Forms.ComboBox::get_Items()
	IL_04d5:  ldc.i4.3 
	IL_04d6:  newarr [mscorlib]System.Object
	IL_04db:  dup 
	IL_04dc:  ldc.i4.0 
	IL_04dd:  ldstr "Perguntar ao sair"
		  call string class MadCat.X::T(string)
	IL_04e2:  stelem.ref 
	IL_04e3:  dup 
	IL_04e4:  ldc.i4.1 
	IL_04e5:  ldstr "Sim, sempre (sem perguntar)"
		  call string class MadCat.X::T(string)
	IL_04ea:  stelem.ref 
	IL_04eb:  dup 
	IL_04ec:  ldc.i4.2 
	IL_04ed:  ldstr bytearray (
	4e 00 e3 00 6f 00 2c 00 20 00 6e 00 75 00 6e 00  // N...o.,. .n.u.n.
	63 00 61 00 20 00 28 00 73 00 65 00 6d 00 20 00  // c.a. .(.s.e.m. .
	70 00 65 00 72 00 67 00 75 00 6e 00 74 00 61 00  // p.e.r.g.u.n.t.a.
	72 00 29 00 01 )                                 // r.)..
		  call string class MadCat.X::T(string)
	
	IL_04f2:  stelem.ref 
	IL_04f3:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ComboBox/ObjectCollection::AddRange(object[])
	IL_04f8:  ldarg.0 
	IL_04f9:  ldfld class [System.Windows.Forms]System.Windows.Forms.ComboBox MadCat.HotkeyDialog::cbBoot
	IL_04fe:  ldarg.1 
	IL_04ff:  ldfld string MadCat.Config::BootOnExit
	IL_0504:  ldstr "yes"
	IL_0509:  call bool string::op_Equality(string, string)
	IL_050e:  brtrue.s IL_0528

	IL_0510:  ldarg.1 
	IL_0511:  ldfld string MadCat.Config::BootOnExit
	IL_0516:  ldstr "no"
	IL_051b:  call bool string::op_Equality(string, string)
	IL_0520:  brtrue.s IL_0525

	IL_0522:  ldc.i4.0 
	IL_0523:  br.s IL_0529

	IL_0525:  ldc.i4.2 
	IL_0526:  br.s IL_0529

	IL_0528:  ldc.i4.1 
	IL_0529:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListControl::set_SelectedIndex(int32)
	IL_052e:  ldarg.0 
	IL_052f:  call instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_0534:  ldarg.0 
	IL_0535:  ldfld class [System.Windows.Forms]System.Windows.Forms.ComboBox MadCat.HotkeyDialog::cbBoot
	IL_053a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_053f:  ldloc.s 4
	IL_0541:  ldc.r4 40.
	IL_0546:  ldloc.0 
	IL_0547:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_054c:  mul 
	IL_054d:  conv.i4 
	IL_054e:  add 
	IL_054f:  stloc.s 4
	IL_0551:  ldloc.0 
	IL_0552:  ldftn instance class [System.Windows.Forms]System.Windows.Forms.Button class MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::'<.ctor>b__0'(string)
	IL_0558:  newobj instance void class [mscorlib]System.Func`2<string, class [System.Windows.Forms]System.Windows.Forms.Button>::'.ctor'(object, native int)
	IL_055d:  dup 
	IL_055e:  ldstr bytearray (
	50 00 61 00 64 00 72 00 e3 00 6f 00 01 )         // P.a.d.r...o..
		  call string class MadCat.X::T(string)
	
	IL_0563:  callvirt instance !1 class [mscorlib]System.Func`2<string, class [System.Windows.Forms]System.Windows.Forms.Button>::Invoke(!0)
	IL_0568:  stloc.s 6
	IL_056a:  dup 
	IL_056b:  ldstr "Cancelar"
		  call string class MadCat.X::T(string)
	IL_0570:  callvirt instance !1 class [mscorlib]System.Func`2<string, class [System.Windows.Forms]System.Windows.Forms.Button>::Invoke(!0)
	IL_0575:  stloc.s 7
	IL_0577:  ldstr "Salvar"
		  call string class MadCat.X::T(string)
	IL_057c:  callvirt instance !1 class [mscorlib]System.Func`2<string, class [System.Windows.Forms]System.Windows.Forms.Button>::Invoke(!0)
	IL_0581:  stloc.s 8
	IL_0583:  ldc.i4.3 
	IL_0584:  newarr [System.Windows.Forms]System.Windows.Forms.Button
	IL_0589:  dup 
	IL_058a:  ldc.i4.0 
	IL_058b:  ldloc.s 6
	IL_058d:  stelem.ref 
	IL_058e:  dup 
	IL_058f:  ldc.i4.1 
	IL_0590:  ldloc.s 7
	IL_0592:  stelem.ref 
	IL_0593:  dup 
	IL_0594:  ldc.i4.2 
	IL_0595:  ldloc.s 8
	IL_0597:  stelem.ref 
	IL_0598:  stloc.s 13
	IL_059a:  ldc.i4.0 
	IL_059b:  stloc.s 14
	IL_059d:  br.s IL_05bf

	IL_059f:  ldloc.s 13
	IL_05a1:  ldloc.s 14
	IL_05a3:  ldelem.ref 
	IL_05a4:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.FlatButtonAppearance class [System.Windows.Forms]System.Windows.Forms.ButtonBase::get_FlatAppearance()
	IL_05a9:  ldloc.0 
	IL_05aa:  ldfld class MadCat.Theme MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::th
	IL_05af:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Bd
	IL_05b4:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlatButtonAppearance::set_BorderColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_05b9:  ldloc.s 14
	IL_05bb:  ldc.i4.1 
	IL_05bc:  add 
	IL_05bd:  stloc.s 14
	IL_05bf:  ldloc.s 14
	IL_05c1:  ldloc.s 13
	IL_05c3:  ldlen 
	IL_05c4:  conv.i4 
	IL_05c5:  blt.s IL_059f

	IL_05c7:  ldloc.s 8
	IL_05c9:  ldloc.0 
	IL_05ca:  ldfld class MadCat.Theme MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::th
	IL_05cf:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Ac
	IL_05d4:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_05d9:  ldloc.s 8
	IL_05db:  ldloc.0 
	IL_05dc:  ldfld class MadCat.Theme MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::th
	IL_05e1:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Acf
	IL_05e6:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_05eb:  ldloc.s 8
	IL_05ed:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.FlatButtonAppearance class [System.Windows.Forms]System.Windows.Forms.ButtonBase::get_FlatAppearance()
	IL_05f2:  ldloc.0 
	IL_05f3:  ldfld class MadCat.Theme MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::th
	IL_05f8:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Ac
	IL_05fd:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlatButtonAppearance::set_BorderColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0602:  ldloc.s 6
	IL_0604:  ldc.r4 16.
	IL_0609:  ldloc.0 
	IL_060a:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_060f:  mul 
	IL_0610:  conv.i4 
	IL_0611:  ldloc.s 4
	IL_0613:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	IL_0618:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Location(valuetype [System.Drawing]System.Drawing.Point)
	IL_061d:  ldloc.s 8
	IL_061f:  ldloc.2 
	IL_0620:  ldc.r4 16.
	IL_0625:  ldloc.0 
	IL_0626:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_062b:  mul 
	IL_062c:  conv.i4 
	IL_062d:  sub 
	IL_062e:  ldloc.s 8
	IL_0630:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_0635:  sub 
	IL_0636:  ldloc.s 4
	IL_0638:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	IL_063d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Location(valuetype [System.Drawing]System.Drawing.Point)
	IL_0642:  ldloc.s 7
	IL_0644:  ldloc.s 8
	IL_0646:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Left()
	IL_064b:  ldc.r4 8.
	IL_0650:  ldloc.0 
	IL_0651:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_0656:  mul 
	IL_0657:  conv.i4 
	IL_0658:  sub 
	IL_0659:  ldloc.s 7
	IL_065b:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_0660:  sub 
	IL_0661:  ldloc.s 4
	IL_0663:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	IL_0668:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Location(valuetype [System.Drawing]System.Drawing.Point)
	IL_066d:  ldloc.s 6
	IL_066f:  ldloc.1 
	IL_0670:  ldftn instance void class MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::'<.ctor>b__1'(object, class [mscorlib]System.EventArgs)
	IL_0676:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_067b:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Click(class [mscorlib]System.EventHandler)
	IL_0680:  ldloc.s 7
	IL_0682:  ldloc.1 
	IL_0683:  ldftn instance void class MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::'<.ctor>b__2'(object, class [mscorlib]System.EventArgs)
	IL_0689:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_068e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Click(class [mscorlib]System.EventHandler)
	IL_0693:  ldloc.s 8
	IL_0695:  ldloc.1 
	IL_0696:  ldftn instance void class MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::'<.ctor>b__3'(object, class [mscorlib]System.EventArgs)
	IL_069c:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_06a1:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Click(class [mscorlib]System.EventHandler)
	IL_06a6:  ldarg.0 
	IL_06a7:  call instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_06ac:  ldc.i4.3 
	IL_06ad:  newarr [System.Windows.Forms]System.Windows.Forms.Control
	IL_06b2:  dup 
	IL_06b3:  ldc.i4.0 
	IL_06b4:  ldloc.s 6
	IL_06b6:  stelem.ref 
	IL_06b7:  dup 
	IL_06b8:  ldc.i4.1 
	IL_06b9:  ldloc.s 7
	IL_06bb:  stelem.ref 
	IL_06bc:  dup 
	IL_06bd:  ldc.i4.2 
	IL_06be:  ldloc.s 8
	IL_06c0:  stelem.ref 
	IL_06c1:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::AddRange(class [System.Windows.Forms]System.Windows.Forms.Control[])
	IL_06c6:  ldarg.0 
	IL_06c7:  ldloc.s 7
	IL_06c9:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_CancelButton(class [System.Windows.Forms]System.Windows.Forms.IButtonControl)
	IL_06ce:  ldarg.0 
	IL_06cf:  ldloc.2 
	IL_06d0:  ldloc.s 4
	IL_06d2:  ldloc.s 8
	IL_06d4:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_06d9:  add 
	IL_06da:  ldc.r4 16.
	IL_06df:  ldloc.0 
	IL_06e0:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_06e5:  mul 
	IL_06e6:  conv.i4 
	IL_06e7:  add 
	IL_06e8:  newobj instance void valuetype [System.Drawing]System.Drawing.Size::'.ctor'(int32, int32)
	IL_06ed:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_ClientSize(valuetype [System.Drawing]System.Drawing.Size)
	IL_06f2:  ldloc.0 
	IL_06f3:  ldfld class MadCat.Theme MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::th
	IL_06f8:  ldfld bool MadCat.Theme::Dark
	IL_06fd:  brtrue.s IL_0700

	IL_06ff:  ret 
	IL_0700:  ldarg.0 
	IL_0701:  ldloc.1 
	IL_0702:  ldftn instance void class MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::'<.ctor>b__4'(object, class [mscorlib]System.EventArgs)
	IL_0708:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_070d:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::add_Load(class [mscorlib]System.EventHandler)
	IL_0712:  ret 
    } // end of method HotkeyDialog::.ctor

    // method line 80
    .method private hidebysig 
           instance default bool Check ()  cil managed 
    {
        	// Code size 195 (0xc3)
	.maxstack 6
	.locals init (
		int32	V_0,
		int32	V_1)
	IL_0000:  ldc.i4.0 
	IL_0001:  stloc.0 
	IL_0002:  br IL_00aa

	IL_0007:  ldloc.0 
	IL_0008:  ldc.i4.1 
	IL_0009:  add 
	IL_000a:  stloc.1 
	IL_000b:  br IL_009f

	IL_0010:  ldarg.0 
	IL_0011:  ldfld class MadCat.KeyBox[] MadCat.HotkeyDialog::boxes
	IL_0016:  ldloc.0 
	IL_0017:  ldelem.ref 
	IL_0018:  ldfld int32 MadCat.KeyBox::Vk
	IL_001d:  brfalse.s IL_009b

	IL_001f:  ldarg.0 
	IL_0020:  ldfld class MadCat.KeyBox[] MadCat.HotkeyDialog::boxes
	IL_0025:  ldloc.0 
	IL_0026:  ldelem.ref 
	IL_0027:  ldfld int32 MadCat.KeyBox::Vk
	IL_002c:  ldarg.0 
	IL_002d:  ldfld class MadCat.KeyBox[] MadCat.HotkeyDialog::boxes
	IL_0032:  ldloc.1 
	IL_0033:  ldelem.ref 
	IL_0034:  ldfld int32 MadCat.KeyBox::Vk
	IL_0039:  bne.un.s IL_009b

	IL_003b:  ldarg.0 
	IL_003c:  ldfld class MadCat.KeyBox[] MadCat.HotkeyDialog::boxes
	IL_0041:  ldloc.0 
	IL_0042:  ldelem.ref 
	IL_0043:  ldfld int32 MadCat.KeyBox::Mods
	IL_0048:  ldarg.0 
	IL_0049:  ldfld class MadCat.KeyBox[] MadCat.HotkeyDialog::boxes
	IL_004e:  ldloc.1 
	IL_004f:  ldelem.ref 
	IL_0050:  ldfld int32 MadCat.KeyBox::Mods
	IL_0055:  bne.un.s IL_009b

	IL_0057:  ldarg.0 
	IL_0058:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label MadCat.HotkeyDialog::msg
	IL_005d:  ldc.i4.5 
	IL_005e:  newarr [mscorlib]System.String
	IL_0063:  dup 
	IL_0064:  ldc.i4.0 
	IL_0065:  ldstr "Atalho repetido em "
		  call string class MadCat.X::T(string)
	IL_006a:  stelem.ref 
	IL_006b:  dup 
	IL_006c:  ldc.i4.1 
	IL_006d:  ldsfld string[] MadCat.K::SK
	IL_0072:  ldloc.0 
	IL_0073:  ldelem.ref 
	IL_0074:  stelem.ref 
	IL_0075:  dup 
	IL_0076:  ldc.i4.2 
	IL_0077:  ldstr " e "
		  call string class MadCat.X::T(string)
	IL_007c:  stelem.ref 
	IL_007d:  dup 
	IL_007e:  ldc.i4.3 
	IL_007f:  ldsfld string[] MadCat.K::SK
	IL_0084:  ldloc.1 
	IL_0085:  ldelem.ref 
	IL_0086:  stelem.ref 
	IL_0087:  dup 
	IL_0088:  ldc.i4.4 
	IL_0089:  ldstr "."
	IL_008e:  stelem.ref 
	IL_008f:  call string string::Concat(string[])
	IL_0094:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_0099:  ldc.i4.0 
	IL_009a:  ret 
	IL_009b:  ldloc.1 
	IL_009c:  ldc.i4.1 
	IL_009d:  add 
	IL_009e:  stloc.1 
	IL_009f:  ldloc.1 
	IL_00a0:  ldc.i4.4 
	IL_00a1:  blt IL_0010

	IL_00a6:  ldloc.0 
	IL_00a7:  ldc.i4.1 
	IL_00a8:  add 
	IL_00a9:  stloc.0 
	IL_00aa:  ldloc.0 
	IL_00ab:  ldc.i4.4 
	IL_00ac:  blt IL_0007

	IL_00b1:  ldarg.0 
	IL_00b2:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label MadCat.HotkeyDialog::msg
	IL_00b7:  ldsfld string [mscorlib]System.String::Empty
	IL_00bc:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_00c1:  ldc.i4.1 
	IL_00c2:  ret 
    } // end of method HotkeyDialog::Check

  .class nested private auto ansi sealed beforefieldinit '<>c__DisplayClass6_0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class MadCat.Theme th
    .field  public  float32 S

    // method line 129
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass6_0::.ctor

    // method line 130
    .method assembly hidebysig 
           instance default class [System.Windows.Forms]System.Windows.Forms.Button '<.ctor>b__0' (string t)  cil managed 
    {
        	// Code size 92 (0x5c)
	.maxstack 4
	IL_0000:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Button::'.ctor'()
	IL_0005:  dup 
	IL_0006:  ldarg.1 
	IL_0007:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_000c:  dup 
	IL_000d:  ldc.i4.0 
	IL_000e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ButtonBase::set_FlatStyle(valuetype [System.Windows.Forms]System.Windows.Forms.FlatStyle)
	IL_0013:  dup 
	IL_0014:  ldarg.0 
	IL_0015:  ldfld class MadCat.Theme MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::th
	IL_001a:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Bg
	IL_001f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0024:  dup 
	IL_0025:  ldarg.0 
	IL_0026:  ldfld class MadCat.Theme MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::th
	IL_002b:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Fg
	IL_0030:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0035:  dup 
	IL_0036:  ldc.r4 30.
	IL_003b:  ldarg.0 
	IL_003c:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_0041:  mul 
	IL_0042:  conv.i4 
	IL_0043:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Height(int32)
	IL_0048:  dup 
	IL_0049:  ldc.r4 90.
	IL_004e:  ldarg.0 
	IL_004f:  ldfld float32 MadCat.HotkeyDialog/'<>c__DisplayClass6_0'::S
	IL_0054:  mul 
	IL_0055:  conv.i4 
	IL_0056:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Width(int32)
	IL_005b:  ret 
    } // end of method <>c__DisplayClass6_0::<.ctor>b__0

  } // end of class <>c__DisplayClass6_0

  .class nested private auto ansi sealed beforefieldinit '<>c__DisplayClass6_1'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class MadCat.HotkeyDialog hotkeyDialog
    .field  public  class [mscorlib]System.Action '<>9__6'

    // method line 131
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass6_1::.ctor

    // method line 132
    .method assembly hidebysig 
           instance default void '<.ctor>b__6' ()  cil managed 
    {
        	// Code size 13 (0xd)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.HotkeyDialog MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::hotkeyDialog
	IL_0006:  callvirt instance bool class MadCat.HotkeyDialog::Check()
	IL_000b:  pop 
	IL_000c:  ret 
    } // end of method <>c__DisplayClass6_1::<.ctor>b__6

    // method line 133
    .method assembly hidebysig 
           instance default void '<.ctor>b__1' (object '<p0>', class [mscorlib]System.EventArgs '<p1>')  cil managed 
    {
        	// Code size 74 (0x4a)
	.maxstack 4
	.locals init (
		int32	V_0)
	IL_0000:  ldc.i4.0 
	IL_0001:  stloc.0 
	IL_0002:  br.s IL_0028

	IL_0004:  ldarg.0 
	IL_0005:  ldfld class MadCat.HotkeyDialog MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::hotkeyDialog
	IL_000a:  ldfld class MadCat.KeyBox[] MadCat.HotkeyDialog::boxes
	IL_000f:  ldloc.0 
	IL_0010:  ldelem.ref 
	IL_0011:  ldsfld int32[] MadCat.Config::DefMods
	IL_0016:  ldloc.0 
	IL_0017:  ldelem.i4 
	IL_0018:  ldsfld int32[] MadCat.Config::DefVks
	IL_001d:  ldloc.0 
	IL_001e:  ldelem.i4 
	IL_001f:  callvirt instance void class MadCat.KeyBox::Set(int32, int32)
	IL_0024:  ldloc.0 
	IL_0025:  ldc.i4.1 
	IL_0026:  add 
	IL_0027:  stloc.0 
	IL_0028:  ldloc.0 
	IL_0029:  ldc.i4.4 
	IL_002a:  blt.s IL_0004

	IL_002c:  ldarg.0 
	IL_002d:  ldfld class MadCat.HotkeyDialog MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::hotkeyDialog
	IL_0032:  ldfld class [System.Windows.Forms]System.Windows.Forms.ComboBox MadCat.HotkeyDialog::cbBoot
	IL_0037:  ldc.i4.0 
	IL_0038:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListControl::set_SelectedIndex(int32)
	IL_003d:  ldarg.0 
	IL_003e:  ldfld class MadCat.HotkeyDialog MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::hotkeyDialog
	IL_0043:  callvirt instance bool class MadCat.HotkeyDialog::Check()
	IL_0048:  pop 
	IL_0049:  ret 
    } // end of method <>c__DisplayClass6_1::<.ctor>b__1

    // method line 134
    .method assembly hidebysig 
           instance default void '<.ctor>b__2' (object '<p0>', class [mscorlib]System.EventArgs '<p1>')  cil managed 
    {
        	// Code size 13 (0xd)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.HotkeyDialog MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::hotkeyDialog
	IL_0006:  ldc.i4.2 
	IL_0007:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_DialogResult(valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult)
	IL_000c:  ret 
    } // end of method <>c__DisplayClass6_1::<.ctor>b__2

    // method line 135
    .method assembly hidebysig 
           instance default void '<.ctor>b__3' (object '<p0>', class [mscorlib]System.EventArgs '<p1>')  cil managed 
    {
        	// Code size 171 (0xab)
	.maxstack 4
	.locals init (
		int32	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.HotkeyDialog MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::hotkeyDialog
	IL_0006:  callvirt instance bool class MadCat.HotkeyDialog::Check()
	IL_000b:  brfalse IL_00aa

	IL_0010:  ldc.i4.0 
	IL_0011:  stloc.0 
	IL_0012:  br.s IL_0056

	IL_0014:  ldarg.0 
	IL_0015:  ldfld class MadCat.HotkeyDialog MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::hotkeyDialog
	IL_001a:  ldfld int32[] MadCat.HotkeyDialog::Mods
	IL_001f:  ldloc.0 
	IL_0020:  ldarg.0 
	IL_0021:  ldfld class MadCat.HotkeyDialog MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::hotkeyDialog
	IL_0026:  ldfld class MadCat.KeyBox[] MadCat.HotkeyDialog::boxes
	IL_002b:  ldloc.0 
	IL_002c:  ldelem.ref 
	IL_002d:  ldfld int32 MadCat.KeyBox::Mods
	IL_0032:  stelem.i4 
	IL_0033:  ldarg.0 
	IL_0034:  ldfld class MadCat.HotkeyDialog MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::hotkeyDialog
	IL_0039:  ldfld int32[] MadCat.HotkeyDialog::Vks
	IL_003e:  ldloc.0 
	IL_003f:  ldarg.0 
	IL_0040:  ldfld class MadCat.HotkeyDialog MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::hotkeyDialog
	IL_0045:  ldfld class MadCat.KeyBox[] MadCat.HotkeyDialog::boxes
	IL_004a:  ldloc.0 
	IL_004b:  ldelem.ref 
	IL_004c:  ldfld int32 MadCat.KeyBox::Vk
	IL_0051:  stelem.i4 
	IL_0052:  ldloc.0 
	IL_0053:  ldc.i4.1 
	IL_0054:  add 
	IL_0055:  stloc.0 
	IL_0056:  ldloc.0 
	IL_0057:  ldc.i4.4 
	IL_0058:  blt.s IL_0014

	IL_005a:  ldarg.0 
	IL_005b:  ldfld class MadCat.HotkeyDialog MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::hotkeyDialog
	IL_0060:  ldarg.0 
	IL_0061:  ldfld class MadCat.HotkeyDialog MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::hotkeyDialog
	IL_0066:  ldfld class [System.Windows.Forms]System.Windows.Forms.ComboBox MadCat.HotkeyDialog::cbBoot
	IL_006b:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.ListControl::get_SelectedIndex()
	IL_0070:  ldc.i4.1 
	IL_0071:  beq.s IL_0094

	IL_0073:  ldarg.0 
	IL_0074:  ldfld class MadCat.HotkeyDialog MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::hotkeyDialog
	IL_0079:  ldfld class [System.Windows.Forms]System.Windows.Forms.ComboBox MadCat.HotkeyDialog::cbBoot
	IL_007e:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.ListControl::get_SelectedIndex()
	IL_0083:  ldc.i4.2 
	IL_0084:  bne.un.s IL_008d

	IL_0086:  ldstr "no"
	IL_008b:  br.s IL_0099

	IL_008d:  ldstr "ask"
	IL_0092:  br.s IL_0099

	IL_0094:  ldstr "yes"
	IL_0099:  stfld string MadCat.HotkeyDialog::BootOnExit
	IL_009e:  ldarg.0 
	IL_009f:  ldfld class MadCat.HotkeyDialog MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::hotkeyDialog
	IL_00a4:  ldc.i4.1 
	IL_00a5:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_DialogResult(valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult)
	IL_00aa:  ret 
    } // end of method <>c__DisplayClass6_1::<.ctor>b__3

    // method line 136
    .method assembly hidebysig 
           instance default void '<.ctor>b__4' (object '<p0>', class [mscorlib]System.EventArgs '<p1>')  cil managed 
    {
        	// Code size 53 (0x35)
	.maxstack 4
	.locals init (
		int32	V_0)
	IL_0000:  ldc.i4.1 
	IL_0001:  stloc.0 
	.try { // 0
	  IL_0002:  ldarg.0 
	  IL_0003:  ldfld class MadCat.HotkeyDialog MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::hotkeyDialog
	  IL_0008:  callvirt instance native int class [System.Windows.Forms]System.Windows.Forms.Control::get_Handle()
	  IL_000d:  ldc.i4.s 0x14
	  IL_000f:  ldloca.s 0
	  IL_0011:  ldc.i4.4 
	  IL_0012:  call int32 class MadCat.Native::DwmSetWindowAttribute(native int, int32, [out] int32&, int32)
	  IL_0017:  brfalse.s IL_002f

	  IL_0019:  ldarg.0 
	  IL_001a:  ldfld class MadCat.HotkeyDialog MadCat.HotkeyDialog/'<>c__DisplayClass6_1'::hotkeyDialog
	  IL_001f:  callvirt instance native int class [System.Windows.Forms]System.Windows.Forms.Control::get_Handle()
	  IL_0024:  ldc.i4.s 0x13
	  IL_0026:  ldloca.s 0
	  IL_0028:  ldc.i4.4 
	  IL_0029:  call int32 class MadCat.Native::DwmSetWindowAttribute(native int, int32, [out] int32&, int32)
	  IL_002e:  pop 
	  IL_002f:  leave.s IL_0034

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_0031:  pop 
	  IL_0032:  leave.s IL_0034

	} // end handler 0
	IL_0034:  ret 
    } // end of method <>c__DisplayClass6_1::<.ctor>b__4

  } // end of class <>c__DisplayClass6_1

  .class nested private auto ansi sealed beforefieldinit '<>c__DisplayClass6_2'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  int32 i
    .field  public  class [System.Windows.Forms]System.Windows.Forms.Panel dot

    // method line 137
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass6_2::.ctor

    // method line 138
    .method assembly hidebysig 
           instance default void '<.ctor>b__5' (object a, class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        	// Code size 87 (0x57)
	.maxstack 7
	.locals init (
		class [System.Drawing]System.Drawing.SolidBrush	V_0)
	IL_0000:  ldarg.2 
	IL_0001:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs::get_Graphics()
	IL_0006:  ldc.i4.4 
	IL_0007:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_SmoothingMode(valuetype [System.Drawing]System.Drawing.Drawing2D.SmoothingMode)
	IL_000c:  ldsfld valuetype [System.Drawing]System.Drawing.Color[] MadCat.K::SC
	IL_0011:  ldarg.0 
	IL_0012:  ldfld int32 MadCat.HotkeyDialog/'<>c__DisplayClass6_2'::i
	IL_0017:  ldelem [System.Drawing]System.Drawing.Color
	IL_001c:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_0021:  stloc.0 
	.try { // 0
	  IL_0022:  ldarg.2 
	  IL_0023:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs::get_Graphics()
	  IL_0028:  ldloc.0 
	  IL_0029:  ldc.i4.0 
	  IL_002a:  ldc.i4.0 
	  IL_002b:  ldarg.0 
	  IL_002c:  ldfld class [System.Windows.Forms]System.Windows.Forms.Panel MadCat.HotkeyDialog/'<>c__DisplayClass6_2'::dot
	  IL_0031:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	  IL_0036:  ldc.i4.1 
	  IL_0037:  sub 
	  IL_0038:  ldarg.0 
	  IL_0039:  ldfld class [System.Windows.Forms]System.Windows.Forms.Panel MadCat.HotkeyDialog/'<>c__DisplayClass6_2'::dot
	  IL_003e:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	  IL_0043:  ldc.i4.1 
	  IL_0044:  sub 
	  IL_0045:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillEllipse(class [System.Drawing]System.Drawing.Brush, int32, int32, int32, int32)
	  IL_004a:  leave.s IL_0056

	} // end .try 0
	finally  { // 0
	  IL_004c:  ldloc.0 
	  IL_004d:  brfalse.s IL_0055

	  IL_004f:  ldloc.0 
	  IL_0050:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0055:  endfinally 
	} // end handler 0
	IL_0056:  ret 
    } // end of method <>c__DisplayClass6_2::<.ctor>b__5

  } // end of class <>c__DisplayClass6_2

  } // end of class MadCat.HotkeyDialog
}

.namespace MadCat
{
  .class private auto ansi beforefieldinit BootAskDialog
  	extends [System.Windows.Forms]System.Windows.Forms.Form
  {
    .field  private initonly  class [System.Windows.Forms]System.Windows.Forms.CheckBox cb

    // method line 81
    .method public hidebysig specialname 
           instance default bool get_DontAsk ()  cil managed 
    {
        	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox MadCat.BootAskDialog::cb
	IL_0006:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.CheckBox::get_Checked()
	IL_000b:  ret 
    } // end of method BootAskDialog::get_DontAsk

    // method line 82
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (class MadCat.Theme th, float32 S, class [System.Drawing]System.Drawing.Icon ic, int32 m, string name)  cil managed 
    {
        	// Code size 1431 (0x597)
	.maxstack 8
	.locals init (
		class MadCat.BootAskDialog/'<>c__DisplayClass3_0'	V_0,
		class MadCat.BootAskDialog/'<>c__DisplayClass3_1'	V_1,
		int32	V_2,
		int32	V_3,
		class [System.Windows.Forms]System.Windows.Forms.Button	V_4,
		class [System.Windows.Forms]System.Windows.Forms.Button	V_5,
		class [System.Windows.Forms]System.Windows.Forms.Button	V_6,
		class [System.Windows.Forms]System.Windows.Forms.Button[]	V_7,
		int32	V_8)
	IL_0000:  newobj instance void class MadCat.BootAskDialog/'<>c__DisplayClass3_0'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.s 4
	IL_0009:  stfld int32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::m
	IL_000e:  ldloc.0 
	IL_000f:  ldarg.1 
	IL_0010:  stfld class MadCat.Theme MadCat.BootAskDialog/'<>c__DisplayClass3_0'::th
	IL_0015:  ldloc.0 
	IL_0016:  ldarg.2 
	IL_0017:  stfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_001c:  ldarg.0 
	IL_001d:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::'.ctor'()
	IL_0022:  newobj instance void class MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'.ctor'()
	IL_0027:  stloc.1 
	IL_0028:  ldloc.1 
	IL_0029:  ldloc.0 
	IL_002a:  stfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_002f:  ldloc.1 
	IL_0030:  ldarg.0 
	IL_0031:  stfld class MadCat.BootAskDialog MadCat.BootAskDialog/'<>c__DisplayClass3_1'::bootAskDialog
	IL_0036:  ldarg.0 
	IL_0037:  ldstr "MadCatEQ Seletor de Slots"
		  call string class MadCat.X::T(string)
	IL_003c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_0041:  ldarg.0 
	IL_0042:  ldarg.3 
	IL_0043:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_Icon(class [System.Drawing]System.Drawing.Icon)
	IL_0048:  ldarg.0 
	IL_0049:  ldc.i4.3 
	IL_004a:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_FormBorderStyle(valuetype [System.Windows.Forms]System.Windows.Forms.FormBorderStyle)
	IL_004f:  ldarg.0 
	IL_0050:  ldc.i4.0 
	IL_0051:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_MaximizeBox(bool)
	IL_0056:  ldarg.0 
	IL_0057:  ldc.i4.0 
	IL_0058:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_MinimizeBox(bool)
	IL_005d:  ldarg.0 
	IL_005e:  ldc.i4.1 
	IL_005f:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_StartPosition(valuetype [System.Windows.Forms]System.Windows.Forms.FormStartPosition)
	IL_0064:  ldarg.0 
	IL_0065:  ldc.i4.1 
	IL_0066:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_ShowInTaskbar(bool)
	IL_006b:  ldarg.0 
	IL_006c:  ldc.i4.1 
	IL_006d:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_TopMost(bool)
	IL_0072:  ldarg.0 
	IL_0073:  ldloc.1 
	IL_0074:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_0079:  ldfld class MadCat.Theme MadCat.BootAskDialog/'<>c__DisplayClass3_0'::th
	IL_007e:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Bg
	IL_0083:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0088:  ldarg.0 
	IL_0089:  ldloc.1 
	IL_008a:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_008f:  ldfld class MadCat.Theme MadCat.BootAskDialog/'<>c__DisplayClass3_0'::th
	IL_0094:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Fg
	IL_0099:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_009e:  ldarg.0 
	IL_009f:  ldstr "Segoe UI"
	IL_00a4:  ldc.r4 9.5
	IL_00a9:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(string, float32)
	IL_00ae:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Font(class [System.Drawing]System.Drawing.Font)
	IL_00b3:  ldarg.0 
	IL_00b4:  ldc.i4.0 
	IL_00b5:  call instance void class [System.Windows.Forms]System.Windows.Forms.ContainerControl::set_AutoScaleMode(valuetype [System.Windows.Forms]System.Windows.Forms.AutoScaleMode)
	IL_00ba:  ldc.r4 400.
	IL_00bf:  ldloc.1 
	IL_00c0:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_00c5:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_00ca:  mul 
	IL_00cb:  conv.i4 
	IL_00cc:  stloc.2 
	IL_00cd:  ldc.r4 16.
	IL_00d2:  ldloc.1 
	IL_00d3:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_00d8:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_00dd:  mul 
	IL_00de:  conv.i4 
	IL_00df:  stloc.3 
	IL_00e0:  ldarg.0 
	IL_00e1:  call instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_00e6:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Label::'.ctor'()
	IL_00eb:  dup 
	IL_00ec:  ldstr bytearray (
	49 00 6e 00 69 00 63 00 69 00 61 00 72 00 20 00  // I.n.i.c.i.a.r. .
	61 00 20 00 44 00 41 00 43 00 20 00 63 00 6f 00  // a. .D.A.C. .c.o.
	6d 00 20 00 6f 00 20 00 fa 00 6c 00 74 00 69 00  // m. .o. ...l.t.i.
	6d 00 6f 00 20 00 70 00 65 00 72 00 66 00 69 00  // m.o. .p.e.r.f.i.
	6c 00 20 00 73 00 65 00 6c 00 65 00 63 00 69 00  // l. .s.e.l.e.c.i.
	6f 00 6e 00 61 00 64 00 6f 00 3f 00 01 )         // o.n.a.d.o.?..
		  call string class MadCat.X::T(string)
	
	IL_00f1:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_00f6:  dup 
	IL_00f7:  ldstr "Segoe UI"
	IL_00fc:  ldc.r4 10.5
	IL_0101:  ldc.i4.1 
	IL_0102:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(string, float32, valuetype [System.Drawing]System.Drawing.FontStyle)
	IL_0107:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Font(class [System.Drawing]System.Drawing.Font)
	IL_010c:  dup 
	IL_010d:  ldc.i4.0 
	IL_010e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_0113:  dup 
	IL_0114:  ldc.r4 16.
	IL_0119:  ldloc.1 
	IL_011a:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_011f:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_0124:  mul 
	IL_0125:  conv.i4 
	IL_0126:  ldloc.3 
	IL_0127:  ldloc.2 
	IL_0128:  ldc.r4 32.
	IL_012d:  ldloc.1 
	IL_012e:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_0133:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_0138:  mul 
	IL_0139:  conv.i4 
	IL_013a:  sub 
	IL_013b:  ldc.r4 24.
	IL_0140:  ldloc.1 
	IL_0141:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_0146:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_014b:  mul 
	IL_014c:  conv.i4 
	IL_014d:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_0152:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Bounds(valuetype [System.Drawing]System.Drawing.Rectangle)
	IL_0157:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_015c:  ldloc.3 
	IL_015d:  ldc.r4 30.
	IL_0162:  ldloc.1 
	IL_0163:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_0168:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_016d:  mul 
	IL_016e:  conv.i4 
	IL_016f:  add 
	IL_0170:  stloc.3 
	IL_0171:  ldloc.1 
	IL_0172:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Panel::'.ctor'()
	IL_0177:  dup 
	IL_0178:  ldc.r4 16.
	IL_017d:  ldloc.1 
	IL_017e:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_0183:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_0188:  mul 
	IL_0189:  conv.i4 
	IL_018a:  ldloc.3 
	IL_018b:  ldc.r4 3.
	IL_0190:  ldloc.1 
	IL_0191:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_0196:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_019b:  mul 
	IL_019c:  conv.i4 
	IL_019d:  add 
	IL_019e:  ldc.r4 16.
	IL_01a3:  ldloc.1 
	IL_01a4:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_01a9:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_01ae:  mul 
	IL_01af:  conv.i4 
	IL_01b0:  ldc.r4 16.
	IL_01b5:  ldloc.1 
	IL_01b6:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_01bb:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_01c0:  mul 
	IL_01c1:  conv.i4 
	IL_01c2:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_01c7:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Bounds(valuetype [System.Drawing]System.Drawing.Rectangle)
	IL_01cc:  stfld class [System.Windows.Forms]System.Windows.Forms.Panel MadCat.BootAskDialog/'<>c__DisplayClass3_1'::dot
	IL_01d1:  ldloc.1 
	IL_01d2:  ldfld class [System.Windows.Forms]System.Windows.Forms.Panel MadCat.BootAskDialog/'<>c__DisplayClass3_1'::dot
	IL_01d7:  ldloc.1 
	IL_01d8:  ldftn instance void class MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'<.ctor>b__0'(object, class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs)
	IL_01de:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.PaintEventHandler::'.ctor'(object, native int)
	IL_01e3:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Paint(class [System.Windows.Forms]System.Windows.Forms.PaintEventHandler)
	IL_01e8:  ldarg.0 
	IL_01e9:  call instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_01ee:  ldloc.1 
	IL_01ef:  ldfld class [System.Windows.Forms]System.Windows.Forms.Panel MadCat.BootAskDialog/'<>c__DisplayClass3_1'::dot
	IL_01f4:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_01f9:  ldarg.0 
	IL_01fa:  call instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_01ff:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Label::'.ctor'()
	IL_0204:  dup 
	IL_0205:  ldsfld string[] MadCat.K::SK
	IL_020a:  ldloc.1 
	IL_020b:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_0210:  ldfld int32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::m
	IL_0215:  ldelem.ref 
	IL_0216:  ldstr bytearray (
	20 00 b7 00 20 00 01 )                           //  ... ..
	
	IL_021b:  ldarg.s 5
	IL_021d:  call string string::Concat(string, string, string)
	IL_0222:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_0227:  dup 
	IL_0228:  ldc.i4.0 
	IL_0229:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_022e:  dup 
	IL_022f:  ldc.i4.1 
	IL_0230:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Label::set_AutoEllipsis(bool)
	IL_0235:  dup 
	IL_0236:  ldc.r4 40.
	IL_023b:  ldloc.1 
	IL_023c:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_0241:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_0246:  mul 
	IL_0247:  conv.i4 
	IL_0248:  ldloc.3 
	IL_0249:  ldloc.2 
	IL_024a:  ldc.r4 56.
	IL_024f:  ldloc.1 
	IL_0250:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_0255:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_025a:  mul 
	IL_025b:  conv.i4 
	IL_025c:  sub 
	IL_025d:  ldc.r4 22.
	IL_0262:  ldloc.1 
	IL_0263:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_0268:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_026d:  mul 
	IL_026e:  conv.i4 
	IL_026f:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_0274:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Bounds(valuetype [System.Drawing]System.Drawing.Rectangle)
	IL_0279:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_027e:  ldloc.3 
	IL_027f:  ldc.r4 26.
	IL_0284:  ldloc.1 
	IL_0285:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_028a:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_028f:  mul 
	IL_0290:  conv.i4 
	IL_0291:  add 
	IL_0292:  stloc.3 
	IL_0293:  ldarg.0 
	IL_0294:  call instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_0299:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Label::'.ctor'()
	IL_029e:  dup 
	IL_029f:  ldstr bytearray (
	41 00 20 00 44 00 41 00 43 00 20 00 67 00 72 00  // A. .D.A.C. .g.r.
	61 00 76 00 61 00 20 00 73 00 f3 00 20 00 6f 00  // a.v.a. .s... .o.
	20 00 73 00 6c 00 6f 00 74 00 20 00 64 00 65 00  //  .s.l.o.t. .d.e.
	20 00 69 00 6e 00 ed 00 63 00 69 00 6f 00 20 00  //  .i.n...c.i.o. .
	65 00 20 00 72 00 65 00 69 00 6e 00 69 00 63 00  // e. .r.e.i.n.i.c.
	69 00 61 00 2e 00 20 00 42 00 61 00 6e 00 64 00  // i.a... .B.a.n.d.
	61 00 73 00 20 00 65 00 20 00 70 00 72 00 65 00  // a.s. .e. .p.r.e.
	61 00 6d 00 70 00 20 00 66 00 69 00 63 00 61 00  // a.m.p. .f.i.c.a.
	6d 00 20 00 63 00 6f 00 6d 00 6f 00 20 00 65 00  // m. .c.o.m.o. .e.
	73 00 74 00 e3 00 6f 00 20 00 67 00 72 00 61 00  // s.t...o. .g.r.a.
	76 00 61 00 64 00 6f 00 73 00 2e 00 01 )         // v.a.d.o.s....
		  call string class MadCat.X::T(string)
	
	IL_02a4:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_02a9:  dup 
	IL_02aa:  ldloc.1 
	IL_02ab:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_02b0:  ldfld class MadCat.Theme MadCat.BootAskDialog/'<>c__DisplayClass3_0'::th
	IL_02b5:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Mut
	IL_02ba:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_02bf:  dup 
	IL_02c0:  ldc.i4.0 
	IL_02c1:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_02c6:  dup 
	IL_02c7:  ldc.r4 16.
	IL_02cc:  ldloc.1 
	IL_02cd:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_02d2:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_02d7:  mul 
	IL_02d8:  conv.i4 
	IL_02d9:  ldloc.3 
	IL_02da:  ldloc.2 
	IL_02db:  ldc.r4 32.
	IL_02e0:  ldloc.1 
	IL_02e1:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_02e6:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_02eb:  mul 
	IL_02ec:  conv.i4 
	IL_02ed:  sub 
	IL_02ee:  ldc.r4 36.
	IL_02f3:  ldloc.1 
	IL_02f4:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_02f9:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_02fe:  mul 
	IL_02ff:  conv.i4 
	IL_0300:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_0305:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Bounds(valuetype [System.Drawing]System.Drawing.Rectangle)
	IL_030a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_030f:  ldloc.3 
	IL_0310:  ldc.r4 42.
	IL_0315:  ldloc.1 
	IL_0316:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_031b:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_0320:  mul 
	IL_0321:  conv.i4 
	IL_0322:  add 
	IL_0323:  stloc.3 
	IL_0324:  ldarg.0 
	IL_0325:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.CheckBox::'.ctor'()
	IL_032a:  dup 
	IL_032b:  ldstr bytearray (
	4e 00 e3 00 6f 00 20 00 70 00 65 00 72 00 67 00  // N...o. .p.e.r.g.
	75 00 6e 00 74 00 61 00 72 00 20 00 6e 00 6f 00  // u.n.t.a.r. .n.o.
	76 00 61 00 6d 00 65 00 6e 00 74 00 65 00 01 )   // v.a.m.e.n.t.e..
		  call string class MadCat.X::T(string)
	
	IL_0330:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_0335:  dup 
	IL_0336:  ldc.i4.0 
	IL_0337:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_033c:  dup 
	IL_033d:  ldc.r4 16.
	IL_0342:  ldloc.1 
	IL_0343:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_0348:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_034d:  mul 
	IL_034e:  conv.i4 
	IL_034f:  ldloc.3 
	IL_0350:  ldloc.2 
	IL_0351:  ldc.r4 32.
	IL_0356:  ldloc.1 
	IL_0357:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_035c:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_0361:  mul 
	IL_0362:  conv.i4 
	IL_0363:  sub 
	IL_0364:  ldc.r4 22.
	IL_0369:  ldloc.1 
	IL_036a:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_036f:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_0374:  mul 
	IL_0375:  conv.i4 
	IL_0376:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_037b:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Bounds(valuetype [System.Drawing]System.Drawing.Rectangle)
	IL_0380:  dup 
	IL_0381:  ldloc.1 
	IL_0382:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_0387:  ldfld class MadCat.Theme MadCat.BootAskDialog/'<>c__DisplayClass3_0'::th
	IL_038c:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Fg
	IL_0391:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0396:  stfld class [System.Windows.Forms]System.Windows.Forms.CheckBox MadCat.BootAskDialog::cb
	IL_039b:  ldarg.0 
	IL_039c:  call instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_03a1:  ldarg.0 
	IL_03a2:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox MadCat.BootAskDialog::cb
	IL_03a7:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_03ac:  ldloc.3 
	IL_03ad:  ldc.r4 34.
	IL_03b2:  ldloc.1 
	IL_03b3:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_03b8:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_03bd:  mul 
	IL_03be:  conv.i4 
	IL_03bf:  add 
	IL_03c0:  stloc.3 
	IL_03c1:  ldloc.1 
	IL_03c2:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_03c7:  ldftn instance class [System.Windows.Forms]System.Windows.Forms.Button class MadCat.BootAskDialog/'<>c__DisplayClass3_0'::'<.ctor>b__1'(string)
	IL_03cd:  newobj instance void class [mscorlib]System.Func`2<string, class [System.Windows.Forms]System.Windows.Forms.Button>::'.ctor'(object, native int)
	IL_03d2:  dup 
	IL_03d3:  ldstr "Sim"
		  call string class MadCat.X::T(string)
	IL_03d8:  callvirt instance !1 class [mscorlib]System.Func`2<string, class [System.Windows.Forms]System.Windows.Forms.Button>::Invoke(!0)
	IL_03dd:  stloc.s 4
	IL_03df:  dup 
	IL_03e0:  ldstr bytearray (
	4e 00 e3 00 6f 00 01 )                           // N...o..
		  call string class MadCat.X::T(string)
	
	IL_03e5:  callvirt instance !1 class [mscorlib]System.Func`2<string, class [System.Windows.Forms]System.Windows.Forms.Button>::Invoke(!0)
	IL_03ea:  stloc.s 5
	IL_03ec:  ldstr "Cancelar"
		  call string class MadCat.X::T(string)
	IL_03f1:  callvirt instance !1 class [mscorlib]System.Func`2<string, class [System.Windows.Forms]System.Windows.Forms.Button>::Invoke(!0)
	IL_03f6:  stloc.s 6
	IL_03f8:  ldc.i4.3 
	IL_03f9:  newarr [System.Windows.Forms]System.Windows.Forms.Button
	IL_03fe:  dup 
	IL_03ff:  ldc.i4.0 
	IL_0400:  ldloc.s 4
	IL_0402:  stelem.ref 
	IL_0403:  dup 
	IL_0404:  ldc.i4.1 
	IL_0405:  ldloc.s 5
	IL_0407:  stelem.ref 
	IL_0408:  dup 
	IL_0409:  ldc.i4.2 
	IL_040a:  ldloc.s 6
	IL_040c:  stelem.ref 
	IL_040d:  stloc.s 7
	IL_040f:  ldc.i4.0 
	IL_0410:  stloc.s 8
	IL_0412:  br.s IL_0439

	IL_0414:  ldloc.s 7
	IL_0416:  ldloc.s 8
	IL_0418:  ldelem.ref 
	IL_0419:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.FlatButtonAppearance class [System.Windows.Forms]System.Windows.Forms.ButtonBase::get_FlatAppearance()
	IL_041e:  ldloc.1 
	IL_041f:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_0424:  ldfld class MadCat.Theme MadCat.BootAskDialog/'<>c__DisplayClass3_0'::th
	IL_0429:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Bd
	IL_042e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlatButtonAppearance::set_BorderColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0433:  ldloc.s 8
	IL_0435:  ldc.i4.1 
	IL_0436:  add 
	IL_0437:  stloc.s 8
	IL_0439:  ldloc.s 8
	IL_043b:  ldloc.s 7
	IL_043d:  ldlen 
	IL_043e:  conv.i4 
	IL_043f:  blt.s IL_0414

	IL_0441:  ldloc.s 4
	IL_0443:  ldsfld valuetype [System.Drawing]System.Drawing.Color[] MadCat.K::SC
	IL_0448:  ldloc.1 
	IL_0449:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_044e:  ldfld int32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::m
	IL_0453:  ldelem [System.Drawing]System.Drawing.Color
	IL_0458:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_045d:  ldloc.s 4
	IL_045f:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	IL_0464:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0469:  ldloc.s 4
	IL_046b:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.FlatButtonAppearance class [System.Windows.Forms]System.Windows.Forms.ButtonBase::get_FlatAppearance()
	IL_0470:  ldsfld valuetype [System.Drawing]System.Drawing.Color[] MadCat.K::SC
	IL_0475:  ldloc.1 
	IL_0476:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_047b:  ldfld int32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::m
	IL_0480:  ldelem [System.Drawing]System.Drawing.Color
	IL_0485:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlatButtonAppearance::set_BorderColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_048a:  ldloc.s 4
	IL_048c:  ldc.i4.6 
	IL_048d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Button::set_DialogResult(valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult)
	IL_0492:  ldloc.s 5
	IL_0494:  ldc.i4.7 
	IL_0495:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Button::set_DialogResult(valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult)
	IL_049a:  ldloc.s 6
	IL_049c:  ldc.i4.2 
	IL_049d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Button::set_DialogResult(valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult)
	IL_04a2:  ldloc.s 4
	IL_04a4:  ldloc.2 
	IL_04a5:  ldc.r4 16.
	IL_04aa:  ldloc.1 
	IL_04ab:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_04b0:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_04b5:  mul 
	IL_04b6:  conv.i4 
	IL_04b7:  sub 
	IL_04b8:  ldloc.s 4
	IL_04ba:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_04bf:  sub 
	IL_04c0:  ldloc.3 
	IL_04c1:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	IL_04c6:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Location(valuetype [System.Drawing]System.Drawing.Point)
	IL_04cb:  ldloc.s 5
	IL_04cd:  ldloc.s 4
	IL_04cf:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Left()
	IL_04d4:  ldc.r4 8.
	IL_04d9:  ldloc.1 
	IL_04da:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_04df:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_04e4:  mul 
	IL_04e5:  conv.i4 
	IL_04e6:  sub 
	IL_04e7:  ldloc.s 5
	IL_04e9:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_04ee:  sub 
	IL_04ef:  ldloc.3 
	IL_04f0:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	IL_04f5:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Location(valuetype [System.Drawing]System.Drawing.Point)
	IL_04fa:  ldloc.s 6
	IL_04fc:  ldc.r4 16.
	IL_0501:  ldloc.1 
	IL_0502:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_0507:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_050c:  mul 
	IL_050d:  conv.i4 
	IL_050e:  ldloc.3 
	IL_050f:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	IL_0514:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Location(valuetype [System.Drawing]System.Drawing.Point)
	IL_0519:  ldarg.0 
	IL_051a:  call instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_051f:  ldc.i4.3 
	IL_0520:  newarr [System.Windows.Forms]System.Windows.Forms.Control
	IL_0525:  dup 
	IL_0526:  ldc.i4.0 
	IL_0527:  ldloc.s 4
	IL_0529:  stelem.ref 
	IL_052a:  dup 
	IL_052b:  ldc.i4.1 
	IL_052c:  ldloc.s 5
	IL_052e:  stelem.ref 
	IL_052f:  dup 
	IL_0530:  ldc.i4.2 
	IL_0531:  ldloc.s 6
	IL_0533:  stelem.ref 
	IL_0534:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::AddRange(class [System.Windows.Forms]System.Windows.Forms.Control[])
	IL_0539:  ldarg.0 
	IL_053a:  ldloc.s 4
	IL_053c:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_AcceptButton(class [System.Windows.Forms]System.Windows.Forms.IButtonControl)
	IL_0541:  ldarg.0 
	IL_0542:  ldloc.s 6
	IL_0544:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_CancelButton(class [System.Windows.Forms]System.Windows.Forms.IButtonControl)
	IL_0549:  ldarg.0 
	IL_054a:  ldloc.2 
	IL_054b:  ldloc.3 
	IL_054c:  ldloc.s 4
	IL_054e:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_0553:  add 
	IL_0554:  ldc.r4 16.
	IL_0559:  ldloc.1 
	IL_055a:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_055f:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_0564:  mul 
	IL_0565:  conv.i4 
	IL_0566:  add 
	IL_0567:  newobj instance void valuetype [System.Drawing]System.Drawing.Size::'.ctor'(int32, int32)
	IL_056c:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_ClientSize(valuetype [System.Drawing]System.Drawing.Size)
	IL_0571:  ldloc.1 
	IL_0572:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_0577:  ldfld class MadCat.Theme MadCat.BootAskDialog/'<>c__DisplayClass3_0'::th
	IL_057c:  ldfld bool MadCat.Theme::Dark
	IL_0581:  brtrue.s IL_0584

	IL_0583:  ret 
	IL_0584:  ldarg.0 
	IL_0585:  ldloc.1 
	IL_0586:  ldftn instance void class MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'<.ctor>b__2'(object, class [mscorlib]System.EventArgs)
	IL_058c:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_0591:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::add_Load(class [mscorlib]System.EventHandler)
	IL_0596:  ret 
    } // end of method BootAskDialog::.ctor

	.property instance bool DontAsk ()
	{
		.get instance default bool MadCat.BootAskDialog::get_DontAsk () 
	}
  .class nested private auto ansi sealed beforefieldinit '<>c__DisplayClass3_0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  int32 m
    .field  public  class MadCat.Theme th
    .field  public  float32 S

    // method line 139
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass3_0::.ctor

    // method line 140
    .method assembly hidebysig 
           instance default class [System.Windows.Forms]System.Windows.Forms.Button '<.ctor>b__1' (string t)  cil managed 
    {
        	// Code size 92 (0x5c)
	.maxstack 4
	IL_0000:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Button::'.ctor'()
	IL_0005:  dup 
	IL_0006:  ldarg.1 
	IL_0007:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_000c:  dup 
	IL_000d:  ldc.i4.0 
	IL_000e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ButtonBase::set_FlatStyle(valuetype [System.Windows.Forms]System.Windows.Forms.FlatStyle)
	IL_0013:  dup 
	IL_0014:  ldarg.0 
	IL_0015:  ldfld class MadCat.Theme MadCat.BootAskDialog/'<>c__DisplayClass3_0'::th
	IL_001a:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Bg
	IL_001f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0024:  dup 
	IL_0025:  ldarg.0 
	IL_0026:  ldfld class MadCat.Theme MadCat.BootAskDialog/'<>c__DisplayClass3_0'::th
	IL_002b:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Fg
	IL_0030:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0035:  dup 
	IL_0036:  ldc.r4 30.
	IL_003b:  ldarg.0 
	IL_003c:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_0041:  mul 
	IL_0042:  conv.i4 
	IL_0043:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Height(int32)
	IL_0048:  dup 
	IL_0049:  ldc.r4 90.
	IL_004e:  ldarg.0 
	IL_004f:  ldfld float32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::S
	IL_0054:  mul 
	IL_0055:  conv.i4 
	IL_0056:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Width(int32)
	IL_005b:  ret 
    } // end of method <>c__DisplayClass3_0::<.ctor>b__1

  } // end of class <>c__DisplayClass3_0

  .class nested private auto ansi sealed beforefieldinit '<>c__DisplayClass3_1'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class [System.Windows.Forms]System.Windows.Forms.Panel dot
    .field  public  class MadCat.BootAskDialog bootAskDialog
    .field  public  class MadCat.BootAskDialog/'<>c__DisplayClass3_0' 'CS$<>8__locals1'

    // method line 141
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass3_1::.ctor

    // method line 142
    .method assembly hidebysig 
           instance default void '<.ctor>b__0' (object a, class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        	// Code size 92 (0x5c)
	.maxstack 7
	.locals init (
		class [System.Drawing]System.Drawing.SolidBrush	V_0)
	IL_0000:  ldarg.2 
	IL_0001:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs::get_Graphics()
	IL_0006:  ldc.i4.4 
	IL_0007:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_SmoothingMode(valuetype [System.Drawing]System.Drawing.Drawing2D.SmoothingMode)
	IL_000c:  ldsfld valuetype [System.Drawing]System.Drawing.Color[] MadCat.K::SC
	IL_0011:  ldarg.0 
	IL_0012:  ldfld class MadCat.BootAskDialog/'<>c__DisplayClass3_0' MadCat.BootAskDialog/'<>c__DisplayClass3_1'::'CS$<>8__locals1'
	IL_0017:  ldfld int32 MadCat.BootAskDialog/'<>c__DisplayClass3_0'::m
	IL_001c:  ldelem [System.Drawing]System.Drawing.Color
	IL_0021:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_0026:  stloc.0 
	.try { // 0
	  IL_0027:  ldarg.2 
	  IL_0028:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs::get_Graphics()
	  IL_002d:  ldloc.0 
	  IL_002e:  ldc.i4.0 
	  IL_002f:  ldc.i4.0 
	  IL_0030:  ldarg.0 
	  IL_0031:  ldfld class [System.Windows.Forms]System.Windows.Forms.Panel MadCat.BootAskDialog/'<>c__DisplayClass3_1'::dot
	  IL_0036:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	  IL_003b:  ldc.i4.1 
	  IL_003c:  sub 
	  IL_003d:  ldarg.0 
	  IL_003e:  ldfld class [System.Windows.Forms]System.Windows.Forms.Panel MadCat.BootAskDialog/'<>c__DisplayClass3_1'::dot
	  IL_0043:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	  IL_0048:  ldc.i4.1 
	  IL_0049:  sub 
	  IL_004a:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillEllipse(class [System.Drawing]System.Drawing.Brush, int32, int32, int32, int32)
	  IL_004f:  leave.s IL_005b

	} // end .try 0
	finally  { // 0
	  IL_0051:  ldloc.0 
	  IL_0052:  brfalse.s IL_005a

	  IL_0054:  ldloc.0 
	  IL_0055:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_005a:  endfinally 
	} // end handler 0
	IL_005b:  ret 
    } // end of method <>c__DisplayClass3_1::<.ctor>b__0

    // method line 143
    .method assembly hidebysig 
           instance default void '<.ctor>b__2' (object '<p0>', class [mscorlib]System.EventArgs '<p1>')  cil managed 
    {
        	// Code size 53 (0x35)
	.maxstack 4
	.locals init (
		int32	V_0)
	IL_0000:  ldc.i4.1 
	IL_0001:  stloc.0 
	.try { // 0
	  IL_0002:  ldarg.0 
	  IL_0003:  ldfld class MadCat.BootAskDialog MadCat.BootAskDialog/'<>c__DisplayClass3_1'::bootAskDialog
	  IL_0008:  callvirt instance native int class [System.Windows.Forms]System.Windows.Forms.Control::get_Handle()
	  IL_000d:  ldc.i4.s 0x14
	  IL_000f:  ldloca.s 0
	  IL_0011:  ldc.i4.4 
	  IL_0012:  call int32 class MadCat.Native::DwmSetWindowAttribute(native int, int32, [out] int32&, int32)
	  IL_0017:  brfalse.s IL_002f

	  IL_0019:  ldarg.0 
	  IL_001a:  ldfld class MadCat.BootAskDialog MadCat.BootAskDialog/'<>c__DisplayClass3_1'::bootAskDialog
	  IL_001f:  callvirt instance native int class [System.Windows.Forms]System.Windows.Forms.Control::get_Handle()
	  IL_0024:  ldc.i4.s 0x13
	  IL_0026:  ldloca.s 0
	  IL_0028:  ldc.i4.4 
	  IL_0029:  call int32 class MadCat.Native::DwmSetWindowAttribute(native int, int32, [out] int32&, int32)
	  IL_002e:  pop 
	  IL_002f:  leave.s IL_0034

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_0031:  pop 
	  IL_0032:  leave.s IL_0034

	} // end handler 0
	IL_0034:  ret 
    } // end of method <>c__DisplayClass3_1::<.ctor>b__2

  } // end of class <>c__DisplayClass3_1

  } // end of class MadCat.BootAskDialog
}

.namespace MadCat
{
  .class private auto ansi beforefieldinit MainForm
  	extends [System.Windows.Forms]System.Windows.Forms.Form
  {
    .field  private initonly  float32 S
    .field  private  class MadCat.Config cfg
    .field  private  class MadCat.Theme th
    .field  private initonly  class MadCat.Dac dac
    .field  private initonly  class MadCat.Worker work
    .field  private initonly  class [System.Windows.Forms]System.Windows.Forms.NotifyIcon tray
    .field  private initonly  class [System.Windows.Forms]System.Windows.Forms.ToolTip tip
    .field  private initonly  class MadCat.Osd osd
    .field  private initonly  class [System.Drawing]System.Drawing.Icon appIcon
    .field  private initonly  class [System.Drawing]System.Drawing.Image catImg
    .field  private initonly  class [System.Windows.Forms]System.Windows.Forms.Timer tick
    .field  private initonly  int32 showMsg
    .field  private  bool exiting
    .field  private  bool hideNoticeShown
    .field  private  class [System.Drawing]System.Drawing.Font fTitle
    .field  private  class [System.Drawing]System.Drawing.Font fName
    .field  private  class [System.Drawing]System.Drawing.Font fSmall
    .field  private initonly  object lk
    .field  private  int32 modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) mode
    .field  private  bool modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) connected
    .field  private  string devName
    .field  private  string hkErr
    .field  private  string httpErr
    .field  private  int64 lastSync
    .field  private  int64 lastOpenTry
    .field  private  int64 pendAt
    .field  private  bool pageDev
    .field  private  bool pageReady
    .field  private  bool pageBye
    .field  private  int32 pendSel
    .field  private  valuetype [System.Drawing]System.Drawing.RectangleF rSun
    .field  private  valuetype [System.Drawing]System.Drawing.RectangleF rMoon
    .field  private  valuetype [System.Drawing]System.Drawing.RectangleF rGear
    .field  private  valuetype [System.Drawing]System.Drawing.RectangleF rCat
    .field  private initonly  valuetype [System.Drawing]System.Drawing.RectangleF[] rRow
    .field  private  int32 hover
    .field  private  int32 lastTrayMode
    .field  private  bool lastTrayConn

    // method line 83
    .method private hidebysig specialname 
           instance default bool get_PageOpen ()  cil managed 
    {
        	// Code size 63 (0x3f)
	.maxstack 2
	.locals init (
		object	V_0,
		bool	V_1,
		bool	V_2)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld object MadCat.MainForm::lk
	IL_0006:  stloc.0 
	IL_0007:  ldc.i4.0 
	IL_0008:  stloc.1 
	.try { // 0
	  IL_0009:  ldloc.0 
	  IL_000a:  ldloca.s 1
	  IL_000c:  call void class [mscorlib]System.Threading.Monitor::Enter(object, [out] bool&)
	  IL_0011:  ldarg.0 
	  IL_0012:  ldfld bool MadCat.MainForm::pageBye
	  IL_0017:  brtrue.s IL_002f

	  IL_0019:  call int64 class MadCat.K::get_Now()
	  IL_001e:  ldarg.0 
	  IL_001f:  ldfld int64 MadCat.MainForm::lastSync
	  IL_0024:  sub 
	  IL_0025:  ldc.i4 90000
	  IL_002a:  conv.i8 
	  IL_002b:  clt 
	  IL_002d:  br.s IL_0030

	  IL_002f:  ldc.i4.0 
	  IL_0030:  stloc.2 
	  IL_0031:  leave.s IL_003d

	} // end .try 0
	finally  { // 0
	  IL_0033:  ldloc.1 
	  IL_0034:  brfalse.s IL_003c

	  IL_0036:  ldloc.0 
	  IL_0037:  call void class [mscorlib]System.Threading.Monitor::Exit(object)
	  IL_003c:  endfinally 
	} // end handler 0
	IL_003d:  ldloc.2 
	IL_003e:  ret 
    } // end of method MainForm::get_PageOpen

    // method line 84
    .method private hidebysig specialname 
           instance default bool get_PageOwns ()  cil managed 
    {
        	// Code size 71 (0x47)
	.maxstack 2
	.locals init (
		object	V_0,
		bool	V_1,
		bool	V_2)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld object MadCat.MainForm::lk
	IL_0006:  stloc.0 
	IL_0007:  ldc.i4.0 
	IL_0008:  stloc.1 
	.try { // 0
	  IL_0009:  ldloc.0 
	  IL_000a:  ldloca.s 1
	  IL_000c:  call void class [mscorlib]System.Threading.Monitor::Enter(object, [out] bool&)
	  IL_0011:  ldarg.0 
	  IL_0012:  ldfld bool MadCat.MainForm::pageBye
	  IL_0017:  brtrue.s IL_0037

	  IL_0019:  ldarg.0 
	  IL_001a:  ldfld bool MadCat.MainForm::pageDev
	  IL_001f:  brfalse.s IL_0037

	  IL_0021:  call int64 class MadCat.K::get_Now()
	  IL_0026:  ldarg.0 
	  IL_0027:  ldfld int64 MadCat.MainForm::lastSync
	  IL_002c:  sub 
	  IL_002d:  ldc.i4 90000
	  IL_0032:  conv.i8 
	  IL_0033:  clt 
	  IL_0035:  br.s IL_0038

	  IL_0037:  ldc.i4.0 
	  IL_0038:  stloc.2 
	  IL_0039:  leave.s IL_0045

	} // end .try 0
	finally  { // 0
	  IL_003b:  ldloc.1 
	  IL_003c:  brfalse.s IL_0044

	  IL_003e:  ldloc.0 
	  IL_003f:  call void class [mscorlib]System.Threading.Monitor::Exit(object)
	  IL_0044:  endfinally 
	} // end handler 0
	IL_0045:  ldloc.2 
	IL_0046:  ret 
    } // end of method MainForm::get_PageOwns

    // method line 85
    .method private hidebysig specialname 
           instance default bool get_PageFresh ()  cil managed 
    {
        	// Code size 79 (0x4f)
	.maxstack 2
	.locals init (
		object	V_0,
		bool	V_1,
		bool	V_2)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld object MadCat.MainForm::lk
	IL_0006:  stloc.0 
	IL_0007:  ldc.i4.0 
	IL_0008:  stloc.1 
	.try { // 0
	  IL_0009:  ldloc.0 
	  IL_000a:  ldloca.s 1
	  IL_000c:  call void class [mscorlib]System.Threading.Monitor::Enter(object, [out] bool&)
	  IL_0011:  ldarg.0 
	  IL_0012:  ldfld bool MadCat.MainForm::pageBye
	  IL_0017:  brtrue.s IL_003f

	  IL_0019:  ldarg.0 
	  IL_001a:  ldfld bool MadCat.MainForm::pageDev
	  IL_001f:  brfalse.s IL_003f

	  IL_0021:  ldarg.0 
	  IL_0022:  ldfld bool MadCat.MainForm::pageReady
	  IL_0027:  brfalse.s IL_003f

	  IL_0029:  call int64 class MadCat.K::get_Now()
	  IL_002e:  ldarg.0 
	  IL_002f:  ldfld int64 MadCat.MainForm::lastSync
	  IL_0034:  sub 
	  IL_0035:  ldc.i4 800
	  IL_003a:  conv.i8 
	  IL_003b:  clt 
	  IL_003d:  br.s IL_0040

	  IL_003f:  ldc.i4.0 
	  IL_0040:  stloc.2 
	  IL_0041:  leave.s IL_004d

	} // end .try 0
	finally  { // 0
	  IL_0043:  ldloc.1 
	  IL_0044:  brfalse.s IL_004c

	  IL_0046:  ldloc.0 
	  IL_0047:  call void class [mscorlib]System.Threading.Monitor::Exit(object)
	  IL_004c:  endfinally 
	} // end handler 0
	IL_004d:  ldloc.2 
	IL_004e:  ret 
    } // end of method MainForm::get_PageFresh

    // method line 86
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (bool startHidden)  cil managed 
    {
        	// Code size 1407 (0x57f)
	.maxstack 5
	.locals init (
		class MadCat.MainForm/'<>c__DisplayClass44_0'	V_0,
		class [mscorlib]System.Reflection.Assembly	V_1,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_2,
		valuetype [System.Drawing]System.Drawing.Point	V_3,
		bool	V_4,
		class [System.Drawing]System.Drawing.Graphics	V_5,
		class [mscorlib]System.IO.Stream	V_6,
		class [mscorlib]System.IO.Stream	V_7,
		class [System.Windows.Forms]System.Windows.Forms.Screen[]	V_8,
		int32	V_9,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_10,
		int32	V_11,
		class MadCat.MainForm/'<>c__DisplayClass44_1'	V_12)
	IL_0000:  ldarg.0 
	IL_0001:  call class MadCat.Config class MadCat.Config::Load()
	IL_0006:  stfld class MadCat.Config MadCat.MainForm::cfg
	IL_000b:  ldarg.0 
	IL_000c:  newobj instance void class MadCat.Dac::'.ctor'()
	IL_0011:  stfld class MadCat.Dac MadCat.MainForm::dac
	IL_0016:  ldarg.0 
	IL_0017:  newobj instance void class MadCat.Worker::'.ctor'()
	IL_001c:  stfld class MadCat.Worker MadCat.MainForm::work
	IL_0021:  ldarg.0 
	IL_0022:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.NotifyIcon::'.ctor'()
	IL_0027:  stfld class [System.Windows.Forms]System.Windows.Forms.NotifyIcon MadCat.MainForm::tray
	IL_002c:  ldarg.0 
	IL_002d:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::'.ctor'()
	IL_0032:  dup 
	IL_0033:  ldc.i4 450
	IL_0038:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::set_InitialDelay(int32)
	IL_003d:  dup 
	IL_003e:  ldc.i4 200
	IL_0043:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::set_ReshowDelay(int32)
	IL_0048:  stfld class [System.Windows.Forms]System.Windows.Forms.ToolTip MadCat.MainForm::tip
	IL_004d:  ldarg.0 
	IL_004e:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Timer::'.ctor'()
	IL_0053:  stfld class [System.Windows.Forms]System.Windows.Forms.Timer MadCat.MainForm::tick
	IL_0058:  ldarg.0 
	IL_0059:  newobj instance void object::'.ctor'()
	IL_005e:  stfld object MadCat.MainForm::lk
	IL_0063:  ldarg.0 
	IL_0064:  ldc.i4.m1 
	IL_0065:  volatile. 
	IL_0067:  stfld int32 modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::mode
	IL_006c:  ldarg.0 
	IL_006d:  ldsfld string [mscorlib]System.String::Empty
	IL_0072:  stfld string MadCat.MainForm::devName
	IL_0077:  ldarg.0 
	IL_0078:  ldsfld string [mscorlib]System.String::Empty
	IL_007d:  stfld string MadCat.MainForm::hkErr
	IL_0082:  ldarg.0 
	IL_0083:  ldsfld string [mscorlib]System.String::Empty
	IL_0088:  stfld string MadCat.MainForm::httpErr
	IL_008d:  ldarg.0 
	IL_008e:  ldc.i4 -100000
	IL_0093:  conv.i8 
	IL_0094:  stfld int64 MadCat.MainForm::lastSync
	IL_0099:  ldarg.0 
	IL_009a:  ldc.i4 -100000
	IL_009f:  conv.i8 
	IL_00a0:  stfld int64 MadCat.MainForm::lastOpenTry
	IL_00a5:  ldarg.0 
	IL_00a6:  ldc.i4.1 
	IL_00a7:  stfld bool MadCat.MainForm::pageBye
	IL_00ac:  ldarg.0 
	IL_00ad:  ldc.i4.m1 
	IL_00ae:  stfld int32 MadCat.MainForm::pendSel
	IL_00b3:  ldarg.0 
	IL_00b4:  ldc.i4.4 
	IL_00b5:  newarr [System.Drawing]System.Drawing.RectangleF
	IL_00ba:  stfld valuetype [System.Drawing]System.Drawing.RectangleF[] MadCat.MainForm::rRow
	IL_00bf:  ldarg.0 
	IL_00c0:  ldc.i4.s 0xffffff9d
	IL_00c2:  stfld int32 MadCat.MainForm::hover
	IL_00c7:  ldarg.0 
	IL_00c8:  ldc.i4.s 0xfffffffe
	IL_00ca:  stfld int32 MadCat.MainForm::lastTrayMode
	IL_00cf:  ldarg.0 
	IL_00d0:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::'.ctor'()
	IL_00d5:  newobj instance void class MadCat.MainForm/'<>c__DisplayClass44_0'::'.ctor'()
	IL_00da:  stloc.0 
	IL_00db:  ldloc.0 
	IL_00dc:  ldarg.0 
	IL_00dd:  stfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_00e2:  ldsfld native int [mscorlib]System.IntPtr::Zero
	IL_00e7:  call class [System.Drawing]System.Drawing.Graphics class [System.Drawing]System.Drawing.Graphics::FromHwnd(native int)
	IL_00ec:  stloc.s 5
	.try { // 0
	  IL_00ee:  ldarg.0 
	  IL_00ef:  ldloc.s 5
	  IL_00f1:  callvirt instance float32 class [System.Drawing]System.Drawing.Graphics::get_DpiX()
	  IL_00f6:  ldc.r4 96.
	  IL_00fb:  div 
	  IL_00fc:  stfld float32 MadCat.MainForm::S
	  IL_0101:  leave.s IL_010f

	} // end .try 0
	finally  { // 0
	  IL_0103:  ldloc.s 5
	  IL_0105:  brfalse.s IL_010e

	  IL_0107:  ldloc.s 5
	  IL_0109:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_010e:  endfinally 
	} // end handler 0
	IL_010f:  ldarg.0 
	IL_0110:  ldstr "Segoe UI"
	IL_0115:  ldc.r4 12.
	IL_011a:  ldc.i4.1 
	IL_011b:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(string, float32, valuetype [System.Drawing]System.Drawing.FontStyle)
	IL_0120:  stfld class [System.Drawing]System.Drawing.Font MadCat.MainForm::fTitle
	IL_0125:  ldarg.0 
	IL_0126:  ldstr "Segoe UI"
	IL_012b:  ldc.r4 10.
	IL_0130:  ldc.i4.1 
	IL_0131:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(string, float32, valuetype [System.Drawing]System.Drawing.FontStyle)
	IL_0136:  stfld class [System.Drawing]System.Drawing.Font MadCat.MainForm::fName
	IL_013b:  ldarg.0 
	IL_013c:  ldstr "Segoe UI"
	IL_0141:  ldc.r4 8.5
	IL_0146:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(string, float32)
	IL_014b:  stfld class [System.Drawing]System.Drawing.Font MadCat.MainForm::fSmall
	IL_0150:  ldarg.0 
	IL_0151:  ldstr "Segoe UI"
	IL_0156:  ldc.r4 9.
	IL_015b:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(string, float32)
	IL_0160:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Font(class [System.Drawing]System.Drawing.Font)
	IL_0165:  ldarg.0 
	IL_0166:  ldc.i4.0 
	IL_0167:  call instance void class [System.Windows.Forms]System.Windows.Forms.ContainerControl::set_AutoScaleMode(valuetype [System.Windows.Forms]System.Windows.Forms.AutoScaleMode)
	IL_016c:  call class [mscorlib]System.Reflection.Assembly class [mscorlib]System.Reflection.Assembly::GetExecutingAssembly()
	IL_0171:  stloc.1 
	.try { // 2
	  IL_0172:  ldloc.1 
	  IL_0173:  ldstr "app.ico"
	  IL_0178:  callvirt instance class [mscorlib]System.IO.Stream class [mscorlib]System.Reflection.Assembly::GetManifestResourceStream(string)
	  IL_017d:  stloc.s 6
	  .try { // 1
	    IL_017f:  ldarg.0 
	    IL_0180:  ldloc.s 6
	    IL_0182:  newobj instance void class [System.Drawing]System.Drawing.Icon::'.ctor'(class [mscorlib]System.IO.Stream)
	    IL_0187:  stfld class [System.Drawing]System.Drawing.Icon MadCat.MainForm::appIcon
	    IL_018c:  leave.s IL_019a

	  } // end .try 1
	  finally  { // 1
	    IL_018e:  ldloc.s 6
	    IL_0190:  brfalse.s IL_0199

	    IL_0192:  ldloc.s 6
	    IL_0194:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0199:  endfinally 
	  } // end handler 1
	  IL_019a:  leave.s IL_01aa

	} // end .try 2
	catch class [mscorlib]System.Object { // 2
	  IL_019c:  pop 
	  IL_019d:  ldarg.0 
	  IL_019e:  call class [System.Drawing]System.Drawing.Icon class [System.Drawing]System.Drawing.SystemIcons::get_Application()
	  IL_01a3:  stfld class [System.Drawing]System.Drawing.Icon MadCat.MainForm::appIcon
	  IL_01a8:  leave.s IL_01aa

	} // end handler 2
	IL_01aa:  nop 
	.try { // 4
	  IL_01ab:  ldloc.1 
	  IL_01ac:  ldstr "cat.png"
	  IL_01b1:  callvirt instance class [mscorlib]System.IO.Stream class [mscorlib]System.Reflection.Assembly::GetManifestResourceStream(string)
	  IL_01b6:  stloc.s 7
	  .try { // 3
	    IL_01b8:  ldarg.0 
	    IL_01b9:  ldloc.s 7
	    IL_01bb:  call class [System.Drawing]System.Drawing.Image class [System.Drawing]System.Drawing.Image::FromStream(class [mscorlib]System.IO.Stream)
	    IL_01c0:  stfld class [System.Drawing]System.Drawing.Image MadCat.MainForm::catImg
	    IL_01c5:  leave.s IL_01d3

	  } // end .try 3
	  finally  { // 3
	    IL_01c7:  ldloc.s 7
	    IL_01c9:  brfalse.s IL_01d2

	    IL_01cb:  ldloc.s 7
	    IL_01cd:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_01d2:  endfinally 
	  } // end handler 3
	  IL_01d3:  leave.s IL_01df

	} // end .try 4
	catch class [mscorlib]System.Object { // 4
	  IL_01d5:  pop 
	  IL_01d6:  ldarg.0 
	  IL_01d7:  ldnull 
	  IL_01d8:  stfld class [System.Drawing]System.Drawing.Image MadCat.MainForm::catImg
	  IL_01dd:  leave.s IL_01df

	} // end handler 4
	IL_01df:  ldarg.0 
	IL_01e0:  ldarg.0 
	IL_01e1:  ldfld class [System.Drawing]System.Drawing.Icon MadCat.MainForm::appIcon
	IL_01e6:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_Icon(class [System.Drawing]System.Drawing.Icon)
	IL_01eb:  ldarg.0 
	IL_01ec:  ldstr "MadCatEQ Seletor de Slots"
		  call string class MadCat.X::T(string)
	IL_01f1:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_01f6:  ldarg.0 
	IL_01f7:  ldc.i4.1 
	IL_01f8:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_FormBorderStyle(valuetype [System.Windows.Forms]System.Windows.Forms.FormBorderStyle)
	IL_01fd:  ldarg.0 
	IL_01fe:  ldc.i4.0 
	IL_01ff:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_MaximizeBox(bool)
	IL_0204:  ldarg.0 
	IL_0205:  ldc.i4.1 
	IL_0206:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_DoubleBuffered(bool)
	IL_020b:  ldarg.0 
	IL_020c:  ldc.i4 139282
	IL_0211:  ldc.i4.1 
	IL_0212:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::SetStyle(valuetype [System.Windows.Forms]System.Windows.Forms.ControlStyles, bool)
	IL_0217:  ldarg.0 
	IL_0218:  call instance void class MadCat.MainForm::Layout0()
	IL_021d:  ldarg.0 
	IL_021e:  ldc.i4.0 
	IL_021f:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_StartPosition(valuetype [System.Windows.Forms]System.Windows.Forms.FormStartPosition)
	IL_0224:  call class [System.Windows.Forms]System.Windows.Forms.Screen class [System.Windows.Forms]System.Windows.Forms.Screen::get_PrimaryScreen()
	IL_0229:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.Screen::get_WorkingArea()
	IL_022e:  stloc.2 
	IL_022f:  ldloca.s 3
	IL_0231:  ldarg.0 
	IL_0232:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_0237:  ldfld int32 MadCat.Config::X
	IL_023c:  ldarg.0 
	IL_023d:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_0242:  ldfld int32 MadCat.Config::Y
	IL_0247:  call instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	IL_024c:  ldc.i4.0 
	IL_024d:  stloc.s 4
	IL_024f:  call class [System.Windows.Forms]System.Windows.Forms.Screen[] class [System.Windows.Forms]System.Windows.Forms.Screen::get_AllScreens()
	IL_0254:  stloc.s 8
	IL_0256:  ldc.i4.0 
	IL_0257:  stloc.s 9
	IL_0259:  br.s IL_0292

	IL_025b:  ldloc.s 8
	IL_025d:  ldloc.s 9
	IL_025f:  ldelem.ref 
	IL_0260:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.Screen::get_WorkingArea()
	IL_0265:  stloc.s 10
	IL_0267:  ldloca.s 10
	IL_0269:  ldloca.s 3
	IL_026b:  call instance int32 valuetype [System.Drawing]System.Drawing.Point::get_X()
	IL_0270:  ldc.i4.s 0x28
	IL_0272:  add 
	IL_0273:  ldloca.s 3
	IL_0275:  call instance int32 valuetype [System.Drawing]System.Drawing.Point::get_Y()
	IL_027a:  ldc.i4.s 0x14
	IL_027c:  add 
	IL_027d:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	IL_0282:  call instance bool valuetype [System.Drawing]System.Drawing.Rectangle::Contains(valuetype [System.Drawing]System.Drawing.Point)
	IL_0287:  brfalse.s IL_028c

	IL_0289:  ldc.i4.1 
	IL_028a:  stloc.s 4
	IL_028c:  ldloc.s 9
	IL_028e:  ldc.i4.1 
	IL_028f:  add 
	IL_0290:  stloc.s 9
	IL_0292:  ldloc.s 9
	IL_0294:  ldloc.s 8
	IL_0296:  ldlen 
	IL_0297:  conv.i4 
	IL_0298:  blt.s IL_025b

	IL_029a:  ldarg.0 
	IL_029b:  ldloc.s 4
	IL_029d:  brfalse.s IL_02a2

	IL_029f:  ldloc.3 
	IL_02a0:  br.s IL_02c9

	IL_02a2:  ldloca.s 2
	IL_02a4:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Right()
	IL_02a9:  ldarg.0 
	IL_02aa:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_02af:  sub 
	IL_02b0:  ldc.i4.s 0x18
	IL_02b2:  sub 
	IL_02b3:  ldloca.s 2
	IL_02b5:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Bottom()
	IL_02ba:  ldarg.0 
	IL_02bb:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_02c0:  sub 
	IL_02c1:  ldc.i4.s 0x18
	IL_02c3:  sub 
	IL_02c4:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	IL_02c9:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_Location(valuetype [System.Drawing]System.Drawing.Point)
	IL_02ce:  ldarg.0 
	IL_02cf:  ldarg.0 
	IL_02d0:  ldfld float32 MadCat.MainForm::S
	IL_02d5:  newobj instance void class MadCat.Osd::'.ctor'(float32)
	IL_02da:  stfld class MadCat.Osd MadCat.MainForm::osd
	.try { // 5
	  IL_02df:  ldarg.0 
	  IL_02e0:  ldstr "MadCatEQSeletor.Show"
	  IL_02e5:  call int32 class MadCat.Native::RegisterWindowMessage(string)
	  IL_02ea:  stfld int32 MadCat.MainForm::showMsg
	  IL_02ef:  leave.s IL_02fb

	} // end .try 5
	catch class [mscorlib]System.Object { // 5
	  IL_02f1:  pop 
	  IL_02f2:  ldarg.0 
	  IL_02f3:  ldc.i4.m1 
	  IL_02f4:  stfld int32 MadCat.MainForm::showMsg
	  IL_02f9:  leave.s IL_02fb

	} // end handler 5
	IL_02fb:  ldarg.0 
	IL_02fc:  call instance void class MadCat.MainForm::ApplyTheme()
	IL_0301:  ldarg.0 
	IL_0302:  ldfld class [System.Windows.Forms]System.Windows.Forms.NotifyIcon MadCat.MainForm::tray
	IL_0307:  ldstr "MadCatEQ Seletor de Slots"
		  call string class MadCat.X::T(string)
	IL_030c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.NotifyIcon::set_Text(string)
	.try { // 6
	  IL_0311:  ldarg.0 
	  IL_0312:  ldfld class [System.Windows.Forms]System.Windows.Forms.NotifyIcon MadCat.MainForm::tray
	  IL_0317:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_Gray()
	  IL_031c:  ldc.i4.0 
	  IL_031d:  ldc.i4.s 0x20
	  IL_031f:  call class [System.Drawing]System.Drawing.Icon class MadCat.Art::Dot(valuetype [System.Drawing]System.Drawing.Color, bool, int32)
	  IL_0324:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.NotifyIcon::set_Icon(class [System.Drawing]System.Drawing.Icon)
	  IL_0329:  leave.s IL_033f

	} // end .try 6
	catch class [mscorlib]System.Object { // 6
	  IL_032b:  pop 
	  IL_032c:  ldarg.0 
	  IL_032d:  ldfld class [System.Windows.Forms]System.Windows.Forms.NotifyIcon MadCat.MainForm::tray
	  IL_0332:  ldarg.0 
	  IL_0333:  ldfld class [System.Drawing]System.Drawing.Icon MadCat.MainForm::appIcon
	  IL_0338:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.NotifyIcon::set_Icon(class [System.Drawing]System.Drawing.Icon)
	  IL_033d:  leave.s IL_033f

	} // end handler 6
	IL_033f:  ldarg.0 
	IL_0340:  ldfld class [System.Windows.Forms]System.Windows.Forms.NotifyIcon MadCat.MainForm::tray
	IL_0345:  ldc.i4.1 
	IL_0346:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.NotifyIcon::set_Visible(bool)
	IL_034b:  ldloc.0 
	IL_034c:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ContextMenuStrip::'.ctor'()
	IL_0351:  stfld class [System.Windows.Forms]System.Windows.Forms.ContextMenuStrip MadCat.MainForm/'<>c__DisplayClass44_0'::menu
	IL_0356:  ldloc.0 
	IL_0357:  ldfld class [System.Windows.Forms]System.Windows.Forms.ContextMenuStrip MadCat.MainForm/'<>c__DisplayClass44_0'::menu
	IL_035c:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection class [System.Windows.Forms]System.Windows.Forms.ToolStrip::get_Items()
	IL_0361:  ldstr "Mostrar"
		  call string class MadCat.X::T(string)
	IL_0366:  ldnull 
	IL_0367:  ldloc.0 
	IL_0368:  ldftn instance void class MadCat.MainForm/'<>c__DisplayClass44_0'::'<.ctor>b__0'(object, class [mscorlib]System.EventArgs)
	IL_036e:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_0373:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ToolStripItem class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection::Add(string, class [System.Drawing]System.Drawing.Image, class [mscorlib]System.EventHandler)
	IL_0378:  pop 
	IL_0379:  ldloc.0 
	IL_037a:  ldfld class [System.Windows.Forms]System.Windows.Forms.ContextMenuStrip MadCat.MainForm/'<>c__DisplayClass44_0'::menu
	IL_037f:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection class [System.Windows.Forms]System.Windows.Forms.ToolStrip::get_Items()
	IL_0384:  ldstr "Abrir o app (editar)"
		  call string class MadCat.X::T(string)
	IL_0389:  ldnull 
	IL_038a:  ldloc.0 
	IL_038b:  ldftn instance void class MadCat.MainForm/'<>c__DisplayClass44_0'::'<.ctor>b__1'(object, class [mscorlib]System.EventArgs)
	IL_0391:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_0396:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ToolStripItem class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection::Add(string, class [System.Drawing]System.Drawing.Image, class [mscorlib]System.EventHandler)
	IL_039b:  pop 
	IL_039c:  ldloc.0 
	IL_039d:  ldfld class [System.Windows.Forms]System.Windows.Forms.ContextMenuStrip MadCat.MainForm/'<>c__DisplayClass44_0'::menu
	IL_03a2:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection class [System.Windows.Forms]System.Windows.Forms.ToolStrip::get_Items()
	IL_03a7:  ldstr bytearray (
	43 00 6f 00 6e 00 66 00 69 00 67 00 75 00 72 00  // C.o.n.f.i.g.u.r.
	61 00 e7 00 f5 00 65 00 73 00 26 20 01 )         // a.....e.s.& .
		  call string class MadCat.X::T(string)
	
	IL_03ac:  ldnull 
	IL_03ad:  ldloc.0 
	IL_03ae:  ldftn instance void class MadCat.MainForm/'<>c__DisplayClass44_0'::'<.ctor>b__2'(object, class [mscorlib]System.EventArgs)
	IL_03b4:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_03b9:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ToolStripItem class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection::Add(string, class [System.Drawing]System.Drawing.Image, class [mscorlib]System.EventHandler)
	IL_03be:  pop 
	IL_03bf:  ldloc.0 
	IL_03c0:  ldfld class [System.Windows.Forms]System.Windows.Forms.ContextMenuStrip MadCat.MainForm/'<>c__DisplayClass44_0'::menu
	IL_03c5:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection class [System.Windows.Forms]System.Windows.Forms.ToolStrip::get_Items()
	IL_03ca:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ToolStripSeparator::'.ctor'()
	IL_03cf:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection::Add(class [System.Windows.Forms]System.Windows.Forms.ToolStripItem)
	IL_03d4:  pop 
	IL_03d5:  ldc.i4.0 
	IL_03d6:  stloc.s 11
	IL_03d8:  br.s IL_0437

	IL_03da:  newobj instance void class MadCat.MainForm/'<>c__DisplayClass44_1'::'.ctor'()
	IL_03df:  stloc.s 12
	IL_03e1:  ldloc.s 12
	IL_03e3:  ldloc.0 
	IL_03e4:  stfld class MadCat.MainForm/'<>c__DisplayClass44_0' MadCat.MainForm/'<>c__DisplayClass44_1'::'CS$<>8__locals1'
	IL_03e9:  ldloc.s 12
	IL_03eb:  ldloc.s 11
	IL_03ed:  stfld int32 MadCat.MainForm/'<>c__DisplayClass44_1'::i
	IL_03f2:  ldloc.s 12
	IL_03f4:  ldfld class MadCat.MainForm/'<>c__DisplayClass44_0' MadCat.MainForm/'<>c__DisplayClass44_1'::'CS$<>8__locals1'
	IL_03f9:  ldfld class [System.Windows.Forms]System.Windows.Forms.ContextMenuStrip MadCat.MainForm/'<>c__DisplayClass44_0'::menu
	IL_03fe:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection class [System.Windows.Forms]System.Windows.Forms.ToolStrip::get_Items()
	IL_0403:  ldsfld string[] MadCat.K::SK
	IL_0408:  ldloc.s 11
	IL_040a:  ldelem.ref 
	IL_040b:  ldstr bytearray (
	20 00 b7 00 20 00 01 )                           //  ... ..
	
	IL_0410:  ldsfld string[] MadCat.K::SN
	IL_0415:  ldloc.s 11
	IL_0417:  ldelem.ref 
		  call string class MadCat.X::T(string)
	IL_0418:  call string string::Concat(string, string, string)
	IL_041d:  ldnull 
	IL_041e:  ldloc.s 12
	IL_0420:  ldftn instance void class MadCat.MainForm/'<>c__DisplayClass44_1'::'<.ctor>b__10'(object, class [mscorlib]System.EventArgs)
	IL_0426:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_042b:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ToolStripItem class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection::Add(string, class [System.Drawing]System.Drawing.Image, class [mscorlib]System.EventHandler)
	IL_0430:  pop 
	IL_0431:  ldloc.s 11
	IL_0433:  ldc.i4.1 
	IL_0434:  add 
	IL_0435:  stloc.s 11
	IL_0437:  ldloc.s 11
	IL_0439:  ldc.i4.4 
	IL_043a:  blt.s IL_03da

	IL_043c:  ldloc.0 
	IL_043d:  ldfld class [System.Windows.Forms]System.Windows.Forms.ContextMenuStrip MadCat.MainForm/'<>c__DisplayClass44_0'::menu
	IL_0442:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection class [System.Windows.Forms]System.Windows.Forms.ToolStrip::get_Items()
	IL_0447:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ToolStripSeparator::'.ctor'()
	IL_044c:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection::Add(class [System.Windows.Forms]System.Windows.Forms.ToolStripItem)
	IL_0451:  pop 
	IL_0452:  ldloc.0 
	IL_0453:  ldfld class [System.Windows.Forms]System.Windows.Forms.ContextMenuStrip MadCat.MainForm/'<>c__DisplayClass44_0'::menu
	IL_0458:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection class [System.Windows.Forms]System.Windows.Forms.ToolStrip::get_Items()
	IL_045d:  ldstr bytearray (
	41 00 62 00 72 00 69 00 72 00 20 00 6f 00 20 00  // A.b.r.i.r. .o. .
	72 00 65 00 67 00 69 00 73 00 74 00 72 00 6f 00  // r.e.g.i.s.t.r.o.
	20 00 28 00 64 00 69 00 61 00 67 00 6e 00 f3 00  //  .(.d.i.a.g.n...
	73 00 74 00 69 00 63 00 6f 00 29 00 01 )         // s.t.i.c.o.)..
		  call string class MadCat.X::T(string)
	
	IL_0462:  ldnull 
	IL_0463:  ldsfld class [mscorlib]System.EventHandler MadCat.MainForm/'<>c'::'<>9__44_3'
	IL_0468:  dup 
	IL_0469:  brtrue.s IL_0482

	IL_046b:  pop 
	IL_046c:  ldsfld class MadCat.MainForm/'<>c' MadCat.MainForm/'<>c'::'<>9'
	IL_0471:  ldftn instance void class MadCat.MainForm/'<>c'::'<.ctor>b__44_3'(object, class [mscorlib]System.EventArgs)
	IL_0477:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_047c:  dup 
	IL_047d:  stsfld class [mscorlib]System.EventHandler MadCat.MainForm/'<>c'::'<>9__44_3'
	IL_0482:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ToolStripItem class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection::Add(string, class [System.Drawing]System.Drawing.Image, class [mscorlib]System.EventHandler)
	IL_0487:  pop 
		  ldloc.0
		  ldfld class [System.Windows.Forms]System.Windows.Forms.ContextMenuStrip MadCat.MainForm/'<>c__DisplayClass44_0'::menu
		  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection class [System.Windows.Forms]System.Windows.Forms.ToolStrip::get_Items()
		  ldarg.0
		  call class [System.Windows.Forms]System.Windows.Forms.ToolStripItem class MadCat.X::LangItem(class [System.Windows.Forms]System.Windows.Forms.Form)
		  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection::Add(class [System.Windows.Forms]System.Windows.Forms.ToolStripItem)
		  pop
	IL_0488:  ldloc.0 
	IL_0489:  ldfld class [System.Windows.Forms]System.Windows.Forms.ContextMenuStrip MadCat.MainForm/'<>c__DisplayClass44_0'::menu
	IL_048e:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection class [System.Windows.Forms]System.Windows.Forms.ToolStrip::get_Items()
	IL_0493:  ldstr "Sair"
		  call string class MadCat.X::T(string)
	IL_0498:  ldnull 
	IL_0499:  ldloc.0 
	IL_049a:  ldftn instance void class MadCat.MainForm/'<>c__DisplayClass44_0'::'<.ctor>b__4'(object, class [mscorlib]System.EventArgs)
	IL_04a0:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_04a5:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ToolStripItem class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection::Add(string, class [System.Drawing]System.Drawing.Image, class [mscorlib]System.EventHandler)
	IL_04aa:  pop 
	IL_04ab:  ldloc.0 
	IL_04ac:  ldfld class [System.Windows.Forms]System.Windows.Forms.ContextMenuStrip MadCat.MainForm/'<>c__DisplayClass44_0'::menu
	IL_04b1:  ldloc.0 
	IL_04b2:  ldftn instance void class MadCat.MainForm/'<>c__DisplayClass44_0'::'<.ctor>b__5'(object, class [System]System.ComponentModel.CancelEventArgs)
	IL_04b8:  newobj instance void class [System]System.ComponentModel.CancelEventHandler::'.ctor'(object, native int)
	IL_04bd:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolStripDropDown::add_Opening(class [System]System.ComponentModel.CancelEventHandler)
	IL_04c2:  ldarg.0 
	IL_04c3:  ldfld class [System.Windows.Forms]System.Windows.Forms.NotifyIcon MadCat.MainForm::tray
	IL_04c8:  ldloc.0 
	IL_04c9:  ldfld class [System.Windows.Forms]System.Windows.Forms.ContextMenuStrip MadCat.MainForm/'<>c__DisplayClass44_0'::menu
	IL_04ce:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.NotifyIcon::set_ContextMenuStrip(class [System.Windows.Forms]System.Windows.Forms.ContextMenuStrip)
	IL_04d3:  ldarg.0 
	IL_04d4:  ldfld class [System.Windows.Forms]System.Windows.Forms.NotifyIcon MadCat.MainForm::tray
	IL_04d9:  ldloc.0 
	IL_04da:  ldftn instance void class MadCat.MainForm/'<>c__DisplayClass44_0'::'<.ctor>b__6'(object, class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs)
	IL_04e0:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.MouseEventHandler::'.ctor'(object, native int)
	IL_04e5:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.NotifyIcon::add_MouseClick(class [System.Windows.Forms]System.Windows.Forms.MouseEventHandler)
	IL_04ea:  ldarg.0 
	IL_04eb:  ldftn instance void class MadCat.MainForm::Serve()
	IL_04f1:  newobj instance void class [mscorlib]System.Threading.ThreadStart::'.ctor'(object, native int)
	IL_04f6:  newobj instance void class [mscorlib]System.Threading.Thread::'.ctor'(class [mscorlib]System.Threading.ThreadStart)
	IL_04fb:  dup 
	IL_04fc:  ldc.i4.1 
	IL_04fd:  callvirt instance void class [mscorlib]System.Threading.Thread::set_IsBackground(bool)
	IL_0502:  dup 
	IL_0503:  ldstr "http"
	IL_0508:  callvirt instance void class [mscorlib]System.Threading.Thread::set_Name(string)
	IL_050d:  callvirt instance void class [mscorlib]System.Threading.Thread::Start()
	IL_0512:  ldarg.0 
	IL_0513:  ldfld class [System.Windows.Forms]System.Windows.Forms.Timer MadCat.MainForm::tick
	IL_0518:  ldc.i4 1500
	IL_051d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Timer::set_Interval(int32)
	IL_0522:  ldarg.0 
	IL_0523:  ldfld class [System.Windows.Forms]System.Windows.Forms.Timer MadCat.MainForm::tick
	IL_0528:  ldloc.0 
	IL_0529:  ldftn instance void class MadCat.MainForm/'<>c__DisplayClass44_0'::'<.ctor>b__7'(object, class [mscorlib]System.EventArgs)
	IL_052f:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_0534:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Timer::add_Tick(class [mscorlib]System.EventHandler)
	IL_0539:  ldarg.0 
	IL_053a:  ldfld class [System.Windows.Forms]System.Windows.Forms.Timer MadCat.MainForm::tick
	IL_053f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Timer::Start()
	IL_0544:  ldarg.0 
	IL_0545:  ldfld class MadCat.Worker MadCat.MainForm::work
	IL_054a:  ldloc.0 
	IL_054b:  ldftn instance void class MadCat.MainForm/'<>c__DisplayClass44_0'::'<.ctor>b__8'()
	IL_0551:  newobj instance void class [mscorlib]System.Action::'.ctor'(object, native int)
	IL_0556:  callvirt instance void class MadCat.Worker::Post(class [mscorlib]System.Action)
	IL_055b:  ldarg.1 
	IL_055c:  brfalse.s IL_057e

	IL_055e:  ldarg.0 
	IL_055f:  ldc.i4.1 
	IL_0560:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_WindowState(valuetype [System.Windows.Forms]System.Windows.Forms.FormWindowState)
	IL_0565:  ldarg.0 
	IL_0566:  ldc.i4.0 
	IL_0567:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_ShowInTaskbar(bool)
	IL_056c:  ldarg.0 
	IL_056d:  ldloc.0 
	IL_056e:  ldftn instance void class MadCat.MainForm/'<>c__DisplayClass44_0'::'<.ctor>b__9'(object, class [mscorlib]System.EventArgs)
	IL_0574:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_0579:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::add_Load(class [mscorlib]System.EventHandler)
	IL_057e:  ret 
    } // end of method MainForm::.ctor

    // method line 87
    .method private hidebysig 
           instance default string SlotName (int32 m)  cil managed 
    {
        	// Code size 8 (0x8)
	.maxstack 8
	IL_0000:  ldsfld string[] MadCat.K::SN
	IL_0005:  ldarg.1 
	IL_0006:  ldelem.ref 
		  call string class MadCat.X::T(string)
	IL_0007:  ret 
    } // end of method MainForm::SlotName

    // method line 88
    .method private hidebysig 
           instance default void Layout0 ()  cil managed 
    {
        	// Code size 358 (0x166)
	.maxstack 6
	.locals init (
		float32	V_0,
		float32	V_1,
		float32	V_2,
		float32	V_3,
		float32	V_4,
		float32	V_5,
		int32	V_6)
	IL_0000:  ldc.r4 300.
	IL_0005:  ldarg.0 
	IL_0006:  ldfld float32 MadCat.MainForm::S
	IL_000b:  mul 
	IL_000c:  stloc.0 
	IL_000d:  ldc.r4 16.
	IL_0012:  ldarg.0 
	IL_0013:  ldfld float32 MadCat.MainForm::S
	IL_0018:  mul 
	IL_0019:  stloc.1 
	IL_001a:  ldc.r4 28.
	IL_001f:  ldarg.0 
	IL_0020:  ldfld float32 MadCat.MainForm::S
	IL_0025:  mul 
	IL_0026:  stloc.2 
	IL_0027:  ldc.r4 14.
	IL_002c:  ldarg.0 
	IL_002d:  ldfld float32 MadCat.MainForm::S
	IL_0032:  mul 
	IL_0033:  stloc.3 
	IL_0034:  ldarg.0 
	IL_0035:  ldloc.0 
	IL_0036:  ldloc.1 
	IL_0037:  sub 
	IL_0038:  ldloc.2 
	IL_0039:  sub 
	IL_003a:  ldloc.3 
	IL_003b:  ldloc.2 
	IL_003c:  ldloc.2 
	IL_003d:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_0042:  stfld valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rGear
	IL_0047:  ldarg.0 
	IL_0048:  ldarg.0 
	IL_0049:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rGear
	IL_004e:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_0053:  ldc.r4 6.
	IL_0058:  ldarg.0 
	IL_0059:  ldfld float32 MadCat.MainForm::S
	IL_005e:  mul 
	IL_005f:  sub 
	IL_0060:  ldloc.2 
	IL_0061:  sub 
	IL_0062:  ldloc.3 
	IL_0063:  ldloc.2 
	IL_0064:  ldloc.2 
	IL_0065:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_006a:  stfld valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rMoon
	IL_006f:  ldarg.0 
	IL_0070:  ldarg.0 
	IL_0071:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rMoon
	IL_0076:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_007b:  ldc.r4 6.
	IL_0080:  ldarg.0 
	IL_0081:  ldfld float32 MadCat.MainForm::S
	IL_0086:  mul 
	IL_0087:  sub 
	IL_0088:  ldloc.2 
	IL_0089:  sub 
	IL_008a:  ldloc.3 
	IL_008b:  ldloc.2 
	IL_008c:  ldloc.2 
	IL_008d:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_0092:  stfld valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rSun
	IL_0097:  ldc.r4 58.
	IL_009c:  ldarg.0 
	IL_009d:  ldfld float32 MadCat.MainForm::S
	IL_00a2:  mul 
	IL_00a3:  stloc.s 4
	IL_00a5:  ldc.r4 42.
	IL_00aa:  ldarg.0 
	IL_00ab:  ldfld float32 MadCat.MainForm::S
	IL_00b0:  mul 
	IL_00b1:  stloc.s 5
	IL_00b3:  ldc.i4.0 
	IL_00b4:  stloc.s 6
	IL_00b6:  br.s IL_00fa

	IL_00b8:  ldarg.0 
	IL_00b9:  ldfld valuetype [System.Drawing]System.Drawing.RectangleF[] MadCat.MainForm::rRow
	IL_00be:  ldloc.s 6
	IL_00c0:  ldelema [System.Drawing]System.Drawing.RectangleF
	IL_00c5:  ldc.r4 8.
	IL_00ca:  ldarg.0 
	IL_00cb:  ldfld float32 MadCat.MainForm::S
	IL_00d0:  mul 
	IL_00d1:  ldloc.s 4
	IL_00d3:  ldloc.0 
	IL_00d4:  ldc.r4 16.
	IL_00d9:  ldarg.0 
	IL_00da:  ldfld float32 MadCat.MainForm::S
	IL_00df:  mul 
	IL_00e0:  sub 
	IL_00e1:  ldloc.s 5
	IL_00e3:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_00e8:  stobj [System.Drawing]System.Drawing.RectangleF
	IL_00ed:  ldloc.s 4
	IL_00ef:  ldloc.s 5
	IL_00f1:  add 
	IL_00f2:  stloc.s 4
	IL_00f4:  ldloc.s 6
	IL_00f6:  ldc.i4.1 
	IL_00f7:  add 
	IL_00f8:  stloc.s 6
	IL_00fa:  ldloc.s 6
	IL_00fc:  ldc.i4.4 
	IL_00fd:  blt.s IL_00b8

	IL_00ff:  ldarg.0 
	IL_0100:  ldc.r4 8.
	IL_0105:  ldarg.0 
	IL_0106:  ldfld float32 MadCat.MainForm::S
	IL_010b:  mul 
	IL_010c:  ldloc.s 4
	IL_010e:  ldc.r4 4.
	IL_0113:  ldarg.0 
	IL_0114:  ldfld float32 MadCat.MainForm::S
	IL_0119:  mul 
	IL_011a:  add 
	IL_011b:  ldloc.0 
	IL_011c:  ldc.r4 16.
	IL_0121:  ldarg.0 
	IL_0122:  ldfld float32 MadCat.MainForm::S
	IL_0127:  mul 
	IL_0128:  sub 
	IL_0129:  ldc.r4 40.
	IL_012e:  ldarg.0 
	IL_012f:  ldfld float32 MadCat.MainForm::S
	IL_0134:  mul 
	IL_0135:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_013a:  stfld valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rCat
	IL_013f:  ldarg.0 
	IL_0140:  ldloc.0 
	IL_0141:  conv.i4 
	IL_0142:  ldarg.0 
	IL_0143:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rCat
	IL_0148:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Bottom()
	IL_014d:  ldc.r4 36.
	IL_0152:  ldarg.0 
	IL_0153:  ldfld float32 MadCat.MainForm::S
	IL_0158:  mul 
	IL_0159:  add 
	IL_015a:  conv.i4 
	IL_015b:  newobj instance void valuetype [System.Drawing]System.Drawing.Size::'.ctor'(int32, int32)
	IL_0160:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_ClientSize(valuetype [System.Drawing]System.Drawing.Size)
	IL_0165:  ret 
    } // end of method MainForm::Layout0

    // method line 89
    .method family virtual hidebysig 
           instance default void OnHandleCreated (class [mscorlib]System.EventArgs e)  cil managed 
    {
        	// Code size 20 (0x14)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::OnHandleCreated(class [mscorlib]System.EventArgs)
	IL_0007:  ldarg.0 
	IL_0008:  call instance void class MadCat.MainForm::RegisterAll()
	IL_000d:  ldarg.0 
	IL_000e:  call instance void class MadCat.MainForm::ApplyTitleBar()
	IL_0013:  ret 
    } // end of method MainForm::OnHandleCreated

    // method line 90
    .method private hidebysig 
           instance default void ApplyTheme ()  cil managed 
    {
        	// Code size 108 (0x6c)
	.maxstack 2
	.locals init (
		bool	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_0006:  ldfld string MadCat.Config::Theme
	IL_000b:  ldstr "dark"
	IL_0010:  call bool string::op_Equality(string, string)
	IL_0015:  brtrue.s IL_0038

	IL_0017:  ldarg.0 
	IL_0018:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_001d:  ldfld string MadCat.Config::Theme
	IL_0022:  ldstr "light"
	IL_0027:  call bool string::op_Inequality(string, string)
	IL_002c:  brfalse.s IL_0035

	IL_002e:  call bool class MadCat.Theme::SystemDark()
	IL_0033:  br.s IL_0039

	IL_0035:  ldc.i4.0 
	IL_0036:  br.s IL_0039

	IL_0038:  ldc.i4.1 
	IL_0039:  stloc.0 
	IL_003a:  ldarg.0 
	IL_003b:  ldloc.0 
	IL_003c:  call class MadCat.Theme class MadCat.Theme::Make(bool)
	IL_0041:  stfld class MadCat.Theme MadCat.MainForm::th
	IL_0046:  ldarg.0 
	IL_0047:  ldarg.0 
	IL_0048:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_004d:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Bg
	IL_0052:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0057:  ldarg.0 
	IL_0058:  call instance bool class [System.Windows.Forms]System.Windows.Forms.Control::get_IsHandleCreated()
	IL_005d:  brfalse.s IL_0065

	IL_005f:  ldarg.0 
	IL_0060:  call instance void class MadCat.MainForm::ApplyTitleBar()
	IL_0065:  ldarg.0 
	IL_0066:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_006b:  ret 
    } // end of method MainForm::ApplyTheme

    // method line 91
    .method private hidebysig 
           instance default void ApplyTitleBar ()  cil managed 
    {
        	// Code size 65 (0x41)
	.maxstack 4
	.locals init (
		int32	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_0006:  brtrue.s IL_0009

	IL_0008:  ret 
	IL_0009:  ldarg.0 
	IL_000a:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_000f:  ldfld bool MadCat.Theme::Dark
	IL_0014:  ldc.i4.0 
	IL_0015:  cgt.un 
	IL_0017:  stloc.0 
	.try { // 0
	  IL_0018:  ldarg.0 
	  IL_0019:  call instance native int class [System.Windows.Forms]System.Windows.Forms.Control::get_Handle()
	  IL_001e:  ldc.i4.s 0x14
	  IL_0020:  ldloca.s 0
	  IL_0022:  ldc.i4.4 
	  IL_0023:  call int32 class MadCat.Native::DwmSetWindowAttribute(native int, int32, [out] int32&, int32)
	  IL_0028:  brfalse.s IL_003b

	  IL_002a:  ldarg.0 
	  IL_002b:  call instance native int class [System.Windows.Forms]System.Windows.Forms.Control::get_Handle()
	  IL_0030:  ldc.i4.s 0x13
	  IL_0032:  ldloca.s 0
	  IL_0034:  ldc.i4.4 
	  IL_0035:  call int32 class MadCat.Native::DwmSetWindowAttribute(native int, int32, [out] int32&, int32)
	  IL_003a:  pop 
	  IL_003b:  leave.s IL_0040

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_003d:  pop 
	  IL_003e:  leave.s IL_0040

	} // end handler 0
	IL_0040:  ret 
    } // end of method MainForm::ApplyTitleBar

    // method line 92
    .method private hidebysig 
           instance default void RegisterAll ()  cil managed 
    {
        	// Code size 259 (0x103)
	.maxstack 5
	.locals init (
		class [mscorlib]System.Collections.Generic.List`1<string>	V_0,
		int32	V_1,
		bool	V_2)
	IL_0000:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<string>::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldc.i4.0 
	IL_0007:  stloc.1 
	IL_0008:  br IL_00c6

	IL_000d:  nop 
	.try { // 0
	  IL_000e:  ldarg.0 
	  IL_000f:  call instance native int class [System.Windows.Forms]System.Windows.Forms.Control::get_Handle()
	  IL_0014:  ldc.i4.1 
	  IL_0015:  ldloc.1 
	  IL_0016:  add 
	  IL_0017:  call bool class MadCat.Native::UnregisterHotKey(native int, int32)
	  IL_001c:  pop 
	  IL_001d:  leave.s IL_0022

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_001f:  pop 
	  IL_0020:  leave.s IL_0022

	} // end handler 0
	IL_0022:  ldarg.0 
	IL_0023:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_0028:  ldfld int32[] MadCat.Config::Vks
	IL_002d:  ldloc.1 
	IL_002e:  ldelem.i4 
	IL_002f:  brfalse IL_00c2

	IL_0034:  ldc.i4.0 
	IL_0035:  stloc.2 
	.try { // 1
	  IL_0036:  ldarg.0 
	  IL_0037:  call instance native int class [System.Windows.Forms]System.Windows.Forms.Control::get_Handle()
	  IL_003c:  ldc.i4.1 
	  IL_003d:  ldloc.1 
	  IL_003e:  add 
	  IL_003f:  ldarg.0 
	  IL_0040:  ldfld class MadCat.Config MadCat.MainForm::cfg
	  IL_0045:  ldfld int32[] MadCat.Config::Mods
	  IL_004a:  ldloc.1 
	  IL_004b:  ldelem.i4 
	  IL_004c:  ldc.i4 16384
	  IL_0051:  or 
	  IL_0052:  ldarg.0 
	  IL_0053:  ldfld class MadCat.Config MadCat.MainForm::cfg
	  IL_0058:  ldfld int32[] MadCat.Config::Vks
	  IL_005d:  ldloc.1 
	  IL_005e:  ldelem.i4 
	  IL_005f:  call bool class MadCat.Native::RegisterHotKey(native int, int32, int32, int32)
	  IL_0064:  stloc.2 
	  IL_0065:  leave.s IL_006c

	} // end .try 1
	catch class [mscorlib]System.Object { // 1
	  IL_0067:  pop 
	  IL_0068:  ldc.i4.1 
	  IL_0069:  stloc.2 
	  IL_006a:  leave.s IL_006c

	} // end handler 1
	IL_006c:  ldloc.2 
	IL_006d:  brtrue.s IL_00c2

	IL_006f:  ldloc.0 
	IL_0070:  ldarg.0 
	IL_0071:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_0076:  ldfld int32[] MadCat.Config::Mods
	IL_007b:  ldloc.1 
	IL_007c:  ldelem.i4 
	IL_007d:  ldarg.0 
	IL_007e:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_0083:  ldfld int32[] MadCat.Config::Vks
	IL_0088:  ldloc.1 
	IL_0089:  ldelem.i4 
	IL_008a:  call string class MadCat.Config::KeyText(int32, int32)
	IL_008f:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_0094:  ldstr "atalho em uso: "
	IL_0099:  ldarg.0 
	IL_009a:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_009f:  ldfld int32[] MadCat.Config::Mods
	IL_00a4:  ldloc.1 
	IL_00a5:  ldelem.i4 
	IL_00a6:  ldarg.0 
	IL_00a7:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_00ac:  ldfld int32[] MadCat.Config::Vks
	IL_00b1:  ldloc.1 
	IL_00b2:  ldelem.i4 
	IL_00b3:  call string class MadCat.Config::KeyText(int32, int32)
	IL_00b8:  call string string::Concat(string, string)
	IL_00bd:  call void class MadCat.Log::W(string)
	IL_00c2:  ldloc.1 
	IL_00c3:  ldc.i4.1 
	IL_00c4:  add 
	IL_00c5:  stloc.1 
	IL_00c6:  ldloc.1 
	IL_00c7:  ldc.i4.4 
	IL_00c8:  blt IL_000d

	IL_00cd:  ldarg.0 
	IL_00ce:  ldloc.0 
	IL_00cf:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_00d4:  brtrue.s IL_00dd

	IL_00d6:  ldsfld string [mscorlib]System.String::Empty
	IL_00db:  br.s IL_00f7

	IL_00dd:  ldstr "Em uso por outro programa: "
		  call string class MadCat.X::T(string)
	IL_00e2:  ldstr ", "
	IL_00e7:  ldloc.0 
	IL_00e8:  callvirt instance !0[] class [mscorlib]System.Collections.Generic.List`1<string>::ToArray()
	IL_00ed:  call string string::Join(string, string[])
	IL_00f2:  call string string::Concat(string, string)
	IL_00f7:  stfld string MadCat.MainForm::hkErr
	IL_00fc:  ldarg.0 
	IL_00fd:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_0102:  ret 
    } // end of method MainForm::RegisterAll

    // method line 93
    .method private hidebysig 
           instance default void UnregisterAll ()  cil managed 
    {
        	// Code size 34 (0x22)
	.maxstack 3
	.locals init (
		int32	V_0)
	IL_0000:  ldc.i4.0 
	IL_0001:  stloc.0 
	IL_0002:  br.s IL_001d

	IL_0004:  nop 
	.try { // 0
	  IL_0005:  ldarg.0 
	  IL_0006:  call instance native int class [System.Windows.Forms]System.Windows.Forms.Control::get_Handle()
	  IL_000b:  ldc.i4.1 
	  IL_000c:  ldloc.0 
	  IL_000d:  add 
	  IL_000e:  call bool class MadCat.Native::UnregisterHotKey(native int, int32)
	  IL_0013:  pop 
	  IL_0014:  leave.s IL_0019

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_0016:  pop 
	  IL_0017:  leave.s IL_0019

	} // end handler 0
	IL_0019:  ldloc.0 
	IL_001a:  ldc.i4.1 
	IL_001b:  add 
	IL_001c:  stloc.0 
	IL_001d:  ldloc.0 
	IL_001e:  ldc.i4.4 
	IL_001f:  blt.s IL_0004

	IL_0021:  ret 
    } // end of method MainForm::UnregisterAll

    // method line 94
    .method private hidebysig 
           instance default void EditHotkeys ()  cil managed 
    {
        	// Code size 127 (0x7f)
	.maxstack 4
	.locals init (
		class MadCat.HotkeyDialog	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class MadCat.MainForm::UnregisterAll()
	IL_0006:  ldarg.0 
	IL_0007:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_000c:  ldarg.0 
	IL_000d:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_0012:  ldarg.0 
	IL_0013:  ldfld float32 MadCat.MainForm::S
	IL_0018:  ldarg.0 
	IL_0019:  ldfld class [System.Drawing]System.Drawing.Icon MadCat.MainForm::appIcon
	IL_001e:  newobj instance void class MadCat.HotkeyDialog::'.ctor'(class MadCat.Config, class MadCat.Theme, float32, class [System.Drawing]System.Drawing.Icon)
	IL_0023:  stloc.0 
	.try { // 0
	  IL_0024:  ldloc.0 
	  IL_0025:  ldarg.0 
	  IL_0026:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.Form::ShowDialog(class [System.Windows.Forms]System.Windows.Forms.IWin32Window)
	  IL_002b:  ldc.i4.1 
	  IL_002c:  bne.un.s IL_006c

	  IL_002e:  ldarg.0 
	  IL_002f:  ldfld class MadCat.Config MadCat.MainForm::cfg
	  IL_0034:  ldloc.0 
	  IL_0035:  ldfld int32[] MadCat.HotkeyDialog::Mods
	  IL_003a:  stfld int32[] MadCat.Config::Mods
	  IL_003f:  ldarg.0 
	  IL_0040:  ldfld class MadCat.Config MadCat.MainForm::cfg
	  IL_0045:  ldloc.0 
	  IL_0046:  ldfld int32[] MadCat.HotkeyDialog::Vks
	  IL_004b:  stfld int32[] MadCat.Config::Vks
	  IL_0050:  ldarg.0 
	  IL_0051:  ldfld class MadCat.Config MadCat.MainForm::cfg
	  IL_0056:  ldloc.0 
	  IL_0057:  ldfld string MadCat.HotkeyDialog::BootOnExit
	  IL_005c:  stfld string MadCat.Config::BootOnExit
	  IL_0061:  ldarg.0 
	  IL_0062:  ldfld class MadCat.Config MadCat.MainForm::cfg
	  IL_0067:  callvirt instance void class MadCat.Config::Save()
	  IL_006c:  leave.s IL_0078

	} // end .try 0
	finally  { // 0
	  IL_006e:  ldloc.0 
	  IL_006f:  brfalse.s IL_0077

	  IL_0071:  ldloc.0 
	  IL_0072:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0077:  endfinally 
	} // end handler 0
	IL_0078:  ldarg.0 
	IL_0079:  call instance void class MadCat.MainForm::RegisterAll()
	IL_007e:  ret 
    } // end of method MainForm::EditHotkeys

    // method line 95
    .method family virtual hidebysig 
           instance default void WndProc (valuetype [System.Windows.Forms]System.Windows.Forms.Message& m)  cil managed 
    {
        	// Code size 107 (0x6b)
	.maxstack 3
	.locals init (
		int32	V_0,
		native int	V_1)
	IL_0000:  ldarg.1 
	IL_0001:  call instance int32 valuetype [System.Windows.Forms]System.Windows.Forms.Message::get_Msg()
	IL_0006:  ldc.i4 786
	IL_000b:  bne.un.s IL_0045

	IL_000d:  ldarg.1 
	IL_000e:  call instance native int valuetype [System.Windows.Forms]System.Windows.Forms.Message::get_WParam()
	IL_0013:  stloc.1 
	IL_0014:  ldloca.s 1
	IL_0016:  call instance int32 native int::ToInt32()
	IL_001b:  ldc.i4.1 
	IL_001c:  sub 
	IL_001d:  stloc.0 
	IL_001e:  ldstr "atalho do slot "
	IL_0023:  ldloca.s 0
	IL_0025:  call instance string int32::ToString()
	IL_002a:  call string string::Concat(string, string)
	IL_002f:  call void class MadCat.Log::W(string)
	IL_0034:  ldloc.0 
	IL_0035:  ldc.i4.0 
	IL_0036:  blt.s IL_006a

	IL_0038:  ldloc.0 
	IL_0039:  ldc.i4.4 
	IL_003a:  bge.s IL_006a

	IL_003c:  ldarg.0 
	IL_003d:  ldloc.0 
	IL_003e:  ldc.i4.1 
	IL_003f:  call instance void class MadCat.MainForm::Select(int32, bool)
	IL_0044:  ret 
	IL_0045:  ldarg.0 
	IL_0046:  ldfld int32 MadCat.MainForm::showMsg
	IL_004b:  ldc.i4.0 
	IL_004c:  ble.s IL_0063

	IL_004e:  ldarg.1 
	IL_004f:  call instance int32 valuetype [System.Windows.Forms]System.Windows.Forms.Message::get_Msg()
	IL_0054:  ldarg.0 
	IL_0055:  ldfld int32 MadCat.MainForm::showMsg
	IL_005a:  bne.un.s IL_0063

	IL_005c:  ldarg.0 
	IL_005d:  call instance void class MadCat.MainForm::ShowMain()
	IL_0062:  ret 
	IL_0063:  ldarg.0 
	IL_0064:  ldarg.1 
	IL_0065:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::WndProc([out] valuetype [System.Windows.Forms]System.Windows.Forms.Message&)
	IL_006a:  ret 
    } // end of method MainForm::WndProc

    // method line 96
    .method private hidebysig 
           instance default void Select (int32 m, bool fromKey)  cil managed 
    {
        	// Code size 196 (0xc4)
	.maxstack 5
	.locals init (
		class MadCat.MainForm/'<>c__DisplayClass54_0'	V_0,
		object	V_1,
		bool	V_2)
	IL_0000:  newobj instance void class MadCat.MainForm/'<>c__DisplayClass54_0'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  stfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass54_0'::'<>4__this'
	IL_000d:  ldloc.0 
	IL_000e:  ldarg.1 
	IL_000f:  stfld int32 MadCat.MainForm/'<>c__DisplayClass54_0'::m
	IL_0014:  ldarg.0 
	IL_0015:  call instance bool class MadCat.MainForm::get_PageFresh()
	IL_001a:  brfalse.s IL_0066

	IL_001c:  ldarg.0 
	IL_001d:  ldfld object MadCat.MainForm::lk
	IL_0022:  stloc.1 
	IL_0023:  ldc.i4.0 
	IL_0024:  stloc.2 
	.try { // 0
	  IL_0025:  ldloc.1 
	  IL_0026:  ldloca.s 2
	  IL_0028:  call void class [mscorlib]System.Threading.Monitor::Enter(object, [out] bool&)
	  IL_002d:  ldarg.0 
	  IL_002e:  ldloc.0 
	  IL_002f:  ldfld int32 MadCat.MainForm/'<>c__DisplayClass54_0'::m
	  IL_0034:  stfld int32 MadCat.MainForm::pendSel
	  IL_0039:  ldarg.0 
	  IL_003a:  call int64 class MadCat.K::get_Now()
	  IL_003f:  stfld int64 MadCat.MainForm::pendAt
	  IL_0044:  leave.s IL_0050

	} // end .try 0
	finally  { // 0
	  IL_0046:  ldloc.2 
	  IL_0047:  brfalse.s IL_004f

	  IL_0049:  ldloc.1 
	  IL_004a:  call void class [mscorlib]System.Threading.Monitor::Exit(object)
	  IL_004f:  endfinally 
	} // end handler 0
	IL_0050:  ldarg.0 
	IL_0051:  ldloc.0 
	IL_0052:  ldfld int32 MadCat.MainForm/'<>c__DisplayClass54_0'::m
	IL_0057:  volatile. 
	IL_0059:  stfld int32 modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::mode
	IL_005e:  ldarg.0 
	IL_005f:  call instance void class MadCat.MainForm::Ui()
	IL_0064:  br.s IL_007d

	IL_0066:  ldarg.0 
	IL_0067:  ldfld class MadCat.Worker MadCat.MainForm::work
	IL_006c:  ldloc.0 
	IL_006d:  ldftn instance void class MadCat.MainForm/'<>c__DisplayClass54_0'::'<Select>b__0'()
	IL_0073:  newobj instance void class [mscorlib]System.Action::'.ctor'(object, native int)
	IL_0078:  callvirt instance void class MadCat.Worker::Post(class [mscorlib]System.Action)
	IL_007d:  ldarg.2 
	IL_007e:  brfalse.s IL_00c3

	IL_0080:  ldarg.0 
	IL_0081:  ldfld class MadCat.Osd MadCat.MainForm::osd
	IL_0086:  ldsfld string[] MadCat.K::SK
	IL_008b:  ldloc.0 
	IL_008c:  ldfld int32 MadCat.MainForm/'<>c__DisplayClass54_0'::m
	IL_0091:  ldelem.ref 
	IL_0092:  ldstr bytearray (
	20 00 b7 00 20 00 01 )                           //  ... ..
	
	IL_0097:  ldarg.0 
	IL_0098:  ldloc.0 
	IL_0099:  ldfld int32 MadCat.MainForm/'<>c__DisplayClass54_0'::m
	IL_009e:  call instance string class MadCat.MainForm::SlotName(int32)
	IL_00a3:  call string string::Concat(string, string, string)
	IL_00a8:  ldsfld valuetype [System.Drawing]System.Drawing.Color[] MadCat.K::SC
	IL_00ad:  ldloc.0 
	IL_00ae:  ldfld int32 MadCat.MainForm/'<>c__DisplayClass54_0'::m
	IL_00b3:  ldelem [System.Drawing]System.Drawing.Color
	IL_00b8:  ldarg.0 
	IL_00b9:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_00be:  callvirt instance void class MadCat.Osd::Flash(string, valuetype [System.Drawing]System.Drawing.Color, class MadCat.Theme)
	IL_00c3:  ret 
    } // end of method MainForm::Select

    // method line 97
    .method private hidebysig 
           instance default void DoSelect (int32 m)  cil managed 
    {
        	// Code size 182 (0xb6)
	.maxstack 4
	.locals init (
		int32	V_0,
		class [mscorlib]System.Exception	V_1)
	IL_0000:  ldc.i4.0 
	IL_0001:  stloc.0 
	IL_0002:  br IL_009f

	IL_0007:  ldarg.0 
	IL_0008:  ldfld class MadCat.Dac MadCat.MainForm::dac
	IL_000d:  callvirt instance bool class MadCat.Dac::get_IsOpen()
	IL_0012:  brtrue.s IL_002c

	IL_0014:  ldarg.0 
	IL_0015:  call instance bool class MadCat.MainForm::OpenFresh()
	IL_001a:  brtrue.s IL_002c

	IL_001c:  ldarg.0 
	IL_001d:  ldc.i4.0 
	IL_001e:  volatile. 
	IL_0020:  stfld bool modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::connected
	IL_0025:  ldarg.0 
	IL_0026:  call instance void class MadCat.MainForm::Ui()
	IL_002b:  ret 
	IL_002c:  nop 
	.try { // 0
	  IL_002d:  ldarg.0 
	  IL_002e:  ldfld class MadCat.Dac MadCat.MainForm::dac
	  IL_0033:  ldc.i4 240
	  IL_0038:  ldc.i4.s 0x57
	  IL_003a:  ldarg.1 
	  IL_003b:  callvirt instance unsigned int32 class MadCat.Dac::Xfer(unsigned int32, unsigned int8, unsigned int32)
	  IL_0040:  pop 
	  IL_0041:  ldarg.0 
	  IL_0042:  ldc.i4.1 
	  IL_0043:  volatile. 
	  IL_0045:  stfld bool modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::connected
	  IL_004a:  ldarg.0 
	  IL_004b:  ldarg.0 
	  IL_004c:  ldfld class MadCat.Dac MadCat.MainForm::dac
	  IL_0051:  ldfld string MadCat.Dac::Name
	  IL_0056:  stfld string MadCat.MainForm::devName
	  IL_005b:  ldarg.0 
	  IL_005c:  ldarg.1 
	  IL_005d:  volatile. 
	  IL_005f:  stfld int32 modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::mode
	  IL_0064:  ldarg.0 
	  IL_0065:  call instance void class MadCat.MainForm::Ui()
	  IL_006a:  leave.s IL_00b5

	} // end .try 0
	catch class [mscorlib]System.Exception { // 0
	  IL_006c:  stloc.1 
	  IL_006d:  ldstr "trocar para o slot "
	  IL_0072:  ldarga.s 1
	  IL_0074:  call instance string int32::ToString()
	  IL_0079:  ldstr ": "
	  IL_007e:  ldloc.1 
	  IL_007f:  callvirt instance string class [mscorlib]System.Exception::get_Message()
	  IL_0084:  call string string::Concat(string, string, string, string)
	  IL_0089:  call void class MadCat.Log::W(string)
	  IL_008e:  ldarg.0 
	  IL_008f:  ldfld class MadCat.Dac MadCat.MainForm::dac
	  IL_0094:  callvirt instance void class MadCat.Dac::Close()
	  IL_0099:  leave.s IL_009b

	} // end handler 0
	IL_009b:  ldloc.0 
	IL_009c:  ldc.i4.1 
	IL_009d:  add 
	IL_009e:  stloc.0 
	IL_009f:  ldloc.0 
	IL_00a0:  ldc.i4.2 
	IL_00a1:  blt IL_0007

	IL_00a6:  ldarg.0 
	IL_00a7:  ldc.i4.0 
	IL_00a8:  volatile. 
	IL_00aa:  stfld bool modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::connected
	IL_00af:  ldarg.0 
	IL_00b0:  call instance void class MadCat.MainForm::Ui()
	IL_00b5:  ret 
    } // end of method MainForm::DoSelect

    // method line 98
    .method private hidebysig 
           instance default bool OpenFresh ()  cil managed 
    {
        	// Code size 134 (0x86)
	.maxstack 4
	.locals init (
		unsigned int32	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.Dac MadCat.MainForm::dac
	IL_0006:  callvirt instance bool class MadCat.Dac::TryOpen()
	IL_000b:  brtrue.s IL_000f

	IL_000d:  ldc.i4.0 
	IL_000e:  ret 
	IL_000f:  ldarg.0 
	IL_0010:  ldarg.0 
	IL_0011:  ldfld class MadCat.Dac MadCat.MainForm::dac
	IL_0016:  ldfld string MadCat.Dac::Name
	IL_001b:  stfld string MadCat.MainForm::devName
	IL_0020:  ldarg.0 
	IL_0021:  ldc.i4.1 
	IL_0022:  volatile. 
	IL_0024:  stfld bool modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::connected
	.try { // 0
	  IL_0029:  ldarg.0 
	  IL_002a:  ldfld class MadCat.Dac MadCat.MainForm::dac
	  IL_002f:  ldarg.0 
	  IL_0030:  ldfld class MadCat.Dac MadCat.MainForm::dac
	  IL_0035:  ldfld class MadCat.DevProfile MadCat.Dac::P
	  IL_003a:  ldfld unsigned int32 MadCat.DevProfile::RamMode
	  IL_003f:  ldc.i4.8 
	  IL_0040:  ldc.i4.0 
	  IL_0041:  callvirt instance unsigned int32 class MadCat.Dac::Xfer(unsigned int32, unsigned int8, unsigned int32)
	  IL_0046:  ldc.i4 255
	  IL_004b:  and 
	  IL_004c:  stloc.0 
	  IL_004d:  ldloc.0 
	  IL_004e:  ldc.i4.4 
	  IL_004f:  bge.un.s IL_007f

	  IL_0051:  ldarg.0 
	  IL_0052:  ldloc.0 
	  IL_0053:  volatile. 
	  IL_0055:  stfld int32 modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::mode
	  IL_005a:  ldarg.0 
	  IL_005b:  ldfld class MadCat.Config MadCat.MainForm::cfg
	  IL_0060:  ldfld int32 MadCat.Config::Boot
	  IL_0065:  ldloc.0 
	  IL_0066:  beq.s IL_007f

	  IL_0068:  ldarg.0 
	  IL_0069:  ldfld class MadCat.Config MadCat.MainForm::cfg
	  IL_006e:  ldloc.0 
	  IL_006f:  stfld int32 MadCat.Config::Boot
	  IL_0074:  ldarg.0 
	  IL_0075:  ldfld class MadCat.Config MadCat.MainForm::cfg
	  IL_007a:  callvirt instance void class MadCat.Config::Save()
	  IL_007f:  leave.s IL_0084

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_0081:  pop 
	  IL_0082:  leave.s IL_0084

	} // end handler 0
	IL_0084:  ldc.i4.1 
	IL_0085:  ret 
    } // end of method MainForm::OpenFresh

    // method line 99
    .method private hidebysig 
           instance default void PollMode ()  cil managed 
    {
        	// Code size 99 (0x63)
	.maxstack 4
	.locals init (
		unsigned int32	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.Dac MadCat.MainForm::dac
	IL_0006:  callvirt instance bool class MadCat.Dac::get_IsOpen()
	IL_000b:  brtrue.s IL_000e

	IL_000d:  ret 
	IL_000e:  nop 
	.try { // 0
	  IL_000f:  ldarg.0 
	  IL_0010:  ldfld class MadCat.Dac MadCat.MainForm::dac
	  IL_0015:  ldarg.0 
	  IL_0016:  ldfld class MadCat.Dac MadCat.MainForm::dac
	  IL_001b:  ldfld class MadCat.DevProfile MadCat.Dac::P
	  IL_0020:  ldfld unsigned int32 MadCat.DevProfile::RamMode
	  IL_0025:  ldc.i4.8 
	  IL_0026:  ldc.i4.0 
	  IL_0027:  callvirt instance unsigned int32 class MadCat.Dac::Xfer(unsigned int32, unsigned int8, unsigned int32)
	  IL_002c:  ldc.i4 255
	  IL_0031:  and 
	  IL_0032:  stloc.0 
	  IL_0033:  ldloc.0 
	  IL_0034:  ldc.i4.4 
	  IL_0035:  bge.un.s IL_0040

	  IL_0037:  ldarg.0 
	  IL_0038:  ldloc.0 
	  IL_0039:  volatile. 
	  IL_003b:  stfld int32 modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::mode
	  IL_0040:  ldarg.0 
	  IL_0041:  ldc.i4.1 
	  IL_0042:  volatile. 
	  IL_0044:  stfld bool modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::connected
	  IL_0049:  leave.s IL_0062

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_004b:  pop 
	  IL_004c:  ldarg.0 
	  IL_004d:  ldfld class MadCat.Dac MadCat.MainForm::dac
	  IL_0052:  callvirt instance void class MadCat.Dac::Close()
	  IL_0057:  ldarg.0 
	  IL_0058:  ldc.i4.0 
	  IL_0059:  volatile. 
	  IL_005b:  stfld bool modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::connected
	  IL_0060:  leave.s IL_0062

	} // end handler 0
	IL_0062:  ret 
    } // end of method MainForm::PollMode

    // method line 100
    .method private hidebysig 
           instance default void Tick ()  cil managed 
    {
        	// Code size 183 (0xb7)
	.maxstack 3
	.locals init (
		class MadCat.MainForm/'<>c__DisplayClass58_0'	V_0,
		object	V_1,
		bool	V_2)
	IL_0000:  newobj instance void class MadCat.MainForm/'<>c__DisplayClass58_0'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  stfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass58_0'::'<>4__this'
	IL_000d:  ldloc.0 
	IL_000e:  ldc.i4.m1 
	IL_000f:  stfld int32 MadCat.MainForm/'<>c__DisplayClass58_0'::late
	IL_0014:  ldarg.0 
	IL_0015:  ldfld object MadCat.MainForm::lk
	IL_001a:  stloc.1 
	IL_001b:  ldc.i4.0 
	IL_001c:  stloc.2 
	.try { // 0
	  IL_001d:  ldloc.1 
	  IL_001e:  ldloca.s 2
	  IL_0020:  call void class [mscorlib]System.Threading.Monitor::Enter(object, [out] bool&)
	  IL_0025:  ldarg.0 
	  IL_0026:  ldfld int32 MadCat.MainForm::pendSel
	  IL_002b:  ldc.i4.0 
	  IL_002c:  blt.s IL_0055

	  IL_002e:  call int64 class MadCat.K::get_Now()
	  IL_0033:  ldarg.0 
	  IL_0034:  ldfld int64 MadCat.MainForm::pendAt
	  IL_0039:  sub 
	  IL_003a:  ldc.i4 1000
	  IL_003f:  conv.i8 
	  IL_0040:  ble.s IL_0055

	  IL_0042:  ldloc.0 
	  IL_0043:  ldarg.0 
	  IL_0044:  ldfld int32 MadCat.MainForm::pendSel
	  IL_0049:  stfld int32 MadCat.MainForm/'<>c__DisplayClass58_0'::late
	  IL_004e:  ldarg.0 
	  IL_004f:  ldc.i4.m1 
	  IL_0050:  stfld int32 MadCat.MainForm::pendSel
	  IL_0055:  leave.s IL_0061

	} // end .try 0
	finally  { // 0
	  IL_0057:  ldloc.2 
	  IL_0058:  brfalse.s IL_0060

	  IL_005a:  ldloc.1 
	  IL_005b:  call void class [mscorlib]System.Threading.Monitor::Exit(object)
	  IL_0060:  endfinally 
	} // end handler 0
	IL_0061:  ldloc.0 
	IL_0062:  ldfld int32 MadCat.MainForm/'<>c__DisplayClass58_0'::late
	IL_0067:  ldc.i4.0 
	IL_0068:  blt.s IL_0081

	IL_006a:  ldarg.0 
	IL_006b:  ldfld class MadCat.Worker MadCat.MainForm::work
	IL_0070:  ldloc.0 
	IL_0071:  ldftn instance void class MadCat.MainForm/'<>c__DisplayClass58_0'::'<Tick>b__0'()
	IL_0077:  newobj instance void class [mscorlib]System.Action::'.ctor'(object, native int)
	IL_007c:  callvirt instance void class MadCat.Worker::Post(class [mscorlib]System.Action)
	IL_0081:  ldarg.0 
	IL_0082:  ldfld class MadCat.Worker MadCat.MainForm::work
	IL_0087:  callvirt instance int32 class MadCat.Worker::get_Count()
	IL_008c:  ldc.i4.0 
	IL_008d:  ble.s IL_0090

	IL_008f:  ret 
	IL_0090:  ldarg.0 
	IL_0091:  call instance bool class MadCat.MainForm::get_PageOwns()
	IL_0096:  brfalse.s IL_009f

	IL_0098:  ldarg.0 
	IL_0099:  call instance void class MadCat.MainForm::Ui()
	IL_009e:  ret 
	IL_009f:  ldarg.0 
	IL_00a0:  ldfld class MadCat.Worker MadCat.MainForm::work
	IL_00a5:  ldloc.0 
	IL_00a6:  ldftn instance void class MadCat.MainForm/'<>c__DisplayClass58_0'::'<Tick>b__1'()
	IL_00ac:  newobj instance void class [mscorlib]System.Action::'.ctor'(object, native int)
	IL_00b1:  callvirt instance void class MadCat.Worker::Post(class [mscorlib]System.Action)
	IL_00b6:  ret 
    } // end of method MainForm::Tick

    // method line 101
    .method private hidebysig 
           instance default void Ui ()  cil managed 
    {
        	// Code size 35 (0x23)
	.maxstack 3
	IL_0000:  ldarg.0 
	IL_0001:  call instance bool class [System.Windows.Forms]System.Windows.Forms.Control::get_IsDisposed()
	IL_0006:  brfalse.s IL_0009

	IL_0008:  ret 
	IL_0009:  nop 
	.try { // 0
	  IL_000a:  ldarg.0 
	  IL_000b:  ldarg.0 
	  IL_000c:  ldftn instance void class MadCat.MainForm::'<Ui>b__59_0'()
	  IL_0012:  newobj instance void class [mscorlib]System.Action::'.ctor'(object, native int)
	  IL_0017:  call instance class [mscorlib]System.IAsyncResult class [System.Windows.Forms]System.Windows.Forms.Control::BeginInvoke(class [mscorlib]System.Delegate)
	  IL_001c:  pop 
	  IL_001d:  leave.s IL_0022

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_001f:  pop 
	  IL_0020:  leave.s IL_0022

	} // end handler 0
	IL_0022:  ret 
    } // end of method MainForm::Ui

    // method line 102
    .method private hidebysig 
           instance default void UpdateTray ()  cil managed 
    {
        	// Code size 237 (0xed)
	.maxstack 5
	.locals init (
		bool	V_0,
		int32	V_1,
		string	V_2,
		class [System.Drawing]System.Drawing.Icon	V_3)
	IL_0000:  ldarg.0 
	IL_0001:  volatile. 
	IL_0003:  ldfld bool modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::connected
	IL_0008:  brtrue.s IL_0012

	IL_000a:  ldarg.0 
	IL_000b:  call instance bool class MadCat.MainForm::get_PageOwns()
	IL_0010:  br.s IL_0013

	IL_0012:  ldc.i4.1 
	IL_0013:  stloc.0 
	IL_0014:  ldarg.0 
	IL_0015:  volatile. 
	IL_0017:  ldfld int32 modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::mode
	IL_001c:  stloc.1 
	IL_001d:  ldloc.1 
	IL_001e:  ldarg.0 
	IL_001f:  ldfld int32 MadCat.MainForm::lastTrayMode
	IL_0024:  bne.un.s IL_0030

	IL_0026:  ldloc.0 
	IL_0027:  ldarg.0 
	IL_0028:  ldfld bool MadCat.MainForm::lastTrayConn
	IL_002d:  bne.un.s IL_0030

	IL_002f:  ret 
	IL_0030:  ldarg.0 
	IL_0031:  ldloc.1 
	IL_0032:  stfld int32 MadCat.MainForm::lastTrayMode
	IL_0037:  ldarg.0 
	IL_0038:  ldloc.0 
	IL_0039:  stfld bool MadCat.MainForm::lastTrayConn
	.try { // 0
	  IL_003e:  ldarg.0 
	  IL_003f:  ldfld class [System.Windows.Forms]System.Windows.Forms.NotifyIcon MadCat.MainForm::tray
	  IL_0044:  callvirt instance class [System.Drawing]System.Drawing.Icon class [System.Windows.Forms]System.Windows.Forms.NotifyIcon::get_Icon()
	  IL_0049:  stloc.3 
	  IL_004a:  ldarg.0 
	  IL_004b:  ldfld class [System.Windows.Forms]System.Windows.Forms.NotifyIcon MadCat.MainForm::tray
	  IL_0050:  ldloc.0 
	  IL_0051:  brfalse.s IL_006c

	  IL_0053:  ldloc.1 
	  IL_0054:  ldc.i4.0 
	  IL_0055:  blt.s IL_006c

	  IL_0057:  ldsfld valuetype [System.Drawing]System.Drawing.Color[] MadCat.K::SC
	  IL_005c:  ldloc.1 
	  IL_005d:  ldelem [System.Drawing]System.Drawing.Color
	  IL_0062:  ldc.i4.1 
	  IL_0063:  ldc.i4.s 0x20
	  IL_0065:  call class [System.Drawing]System.Drawing.Icon class MadCat.Art::Dot(valuetype [System.Drawing]System.Drawing.Color, bool, int32)
	  IL_006a:  br.s IL_0079

	  IL_006c:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_Gray()
	  IL_0071:  ldc.i4.0 
	  IL_0072:  ldc.i4.s 0x20
	  IL_0074:  call class [System.Drawing]System.Drawing.Icon class MadCat.Art::Dot(valuetype [System.Drawing]System.Drawing.Color, bool, int32)
	  IL_0079:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.NotifyIcon::set_Icon(class [System.Drawing]System.Drawing.Icon)
	  IL_007e:  ldloc.3 
	  IL_007f:  brfalse.s IL_0090

	  IL_0081:  ldloc.3 
	  IL_0082:  ldarg.0 
	  IL_0083:  ldfld class [System.Drawing]System.Drawing.Icon MadCat.MainForm::appIcon
	  IL_0088:  beq.s IL_0090

	  IL_008a:  ldloc.3 
	  IL_008b:  callvirt instance void class [System.Drawing]System.Drawing.Icon::Dispose()
	  IL_0090:  leave.s IL_0095

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_0092:  pop 
	  IL_0093:  leave.s IL_0095

	} // end handler 0
	IL_0095:  ldloc.0 
	IL_0096:  brfalse.s IL_00bb

	IL_0098:  ldloc.1 
	IL_0099:  ldc.i4.0 
	IL_009a:  blt.s IL_00bb

	IL_009c:  ldstr bytearray (
	4d 00 61 00 64 00 43 00 61 00 74 00 45 00 51 00  // M.a.d.C.a.t.E.Q.
	20 00 53 00 65 00 6c 00 65 00 74 00 6f 00 72 00  //  .S.e.l.e.t.o.r.
	20 00 64 00 65 00 20 00 53 00 6c 00 6f 00 74 00  //  .d.e. .S.l.o.t.
	73 00 20 00 14 20 20 00 01 )                     // s. ..  ..
		  call string class MadCat.X::T(string)
	
	IL_00a1:  ldsfld string[] MadCat.K::SK
	IL_00a6:  ldloc.1 
	IL_00a7:  ldelem.ref 
	IL_00a8:  ldstr bytearray (
	20 00 b7 00 20 00 01 )                           //  ... ..
	
	IL_00ad:  ldarg.0 
	IL_00ae:  ldloc.1 
	IL_00af:  call instance string class MadCat.MainForm::SlotName(int32)
	IL_00b4:  call string string::Concat(string, string, string, string)
	IL_00b9:  br.s IL_00c0

	IL_00bb:  ldstr bytearray (
	4d 00 61 00 64 00 43 00 61 00 74 00 45 00 51 00  // M.a.d.C.a.t.E.Q.
	20 00 53 00 65 00 6c 00 65 00 74 00 6f 00 72 00  //  .S.e.l.e.t.o.r.
	20 00 64 00 65 00 20 00 53 00 6c 00 6f 00 74 00  //  .d.e. .S.l.o.t.
	73 00 20 00 14 20 20 00 44 00 41 00 43 00 20 00  // s. ..  .D.A.C. .
	64 00 65 00 73 00 63 00 6f 00 6e 00 65 00 63 00  // d.e.s.c.o.n.e.c.
	74 00 61 00 64 00 61 00 01 )                     // t.a.d.a..
		  call string class MadCat.X::T(string)
	
	IL_00c0:  stloc.2 
	IL_00c1:  ldarg.0 
	IL_00c2:  ldfld class [System.Windows.Forms]System.Windows.Forms.NotifyIcon MadCat.MainForm::tray
	IL_00c7:  ldloc.2 
	IL_00c8:  callvirt instance int32 string::get_Length()
	IL_00cd:  ldc.i4.s 0x3f
	IL_00cf:  ble.s IL_00e6

	IL_00d1:  ldloc.2 
	IL_00d2:  ldc.i4.0 
	IL_00d3:  ldc.i4.s 0x3e
	IL_00d5:  callvirt instance string string::Substring(int32, int32)
	IL_00da:  ldstr bytearray (
	26 20 01 )                                       // & .
	
	IL_00df:  call string string::Concat(string, string)
	IL_00e4:  br.s IL_00e7

	IL_00e6:  ldloc.2 
	IL_00e7:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.NotifyIcon::set_Text(string)
	IL_00ec:  ret 
    } // end of method MainForm::UpdateTray

    // method line 103
    .method private hidebysig 
           instance default void OpenApp ()  cil managed 
    {
        	// Code size 205 (0xcd)
	.maxstack 5
	.locals init (
		string	V_0,
		int32	V_1,
		string[]	V_2,
		string	V_3,
		class [mscorlib]System.Exception	V_4)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld string MadCat.MainForm::httpErr
	IL_0006:  ldsfld string [mscorlib]System.String::Empty
	IL_000b:  call bool string::op_Inequality(string, string)
	IL_0010:  brfalse.s IL_0028

	IL_0012:  ldarg.0 
	IL_0013:  ldarg.0 
	IL_0014:  ldfld string MadCat.MainForm::httpErr
	IL_0019:  ldstr "MadCatEQ Seletor de Slots"
		  call string class MadCat.X::T(string)
	IL_001e:  ldc.i4.0 
	IL_001f:  ldc.i4.s 0x30
	IL_0021:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxButtons, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxIcon)
	IL_0026:  pop 
	IL_0027:  ret 
	IL_0028:  ldstr "http://127.0.0.1:"
	IL_002d:  ldc.i4 47123
	IL_0032:  stloc.1 
	IL_0033:  ldloca.s 1
	IL_0035:  call instance string int32::ToString()
	IL_003a:  ldstr "/"
	IL_003f:  call string string::Concat(string, string, string)
	IL_0044:  stloc.0 
	IL_0045:  ldc.i4.2 
	IL_0046:  newarr [mscorlib]System.String
	IL_004b:  dup 
	IL_004c:  ldc.i4.0 
	IL_004d:  ldstr "chrome.exe"
	IL_0052:  stelem.ref 
	IL_0053:  dup 
	IL_0054:  ldc.i4.1 
	IL_0055:  ldstr "msedge.exe"
	IL_005a:  stelem.ref 
	IL_005b:  stloc.2 
	IL_005c:  ldc.i4.0 
	IL_005d:  stloc.1 
	IL_005e:  br.s IL_009b

	IL_0060:  ldloc.2 
	IL_0061:  ldloc.1 
	IL_0062:  ldelem.ref 
	IL_0063:  call string class MadCat.MainForm::AppPath(string)
	IL_0068:  stloc.3 
	IL_0069:  ldloc.3 
	IL_006a:  brfalse.s IL_0097

	IL_006c:  ldloc.3 
	IL_006d:  call bool class [mscorlib]System.IO.File::Exists(string)
	IL_0072:  brfalse.s IL_0097

	.try { // 0
	  IL_0074:  ldloc.3 
	  IL_0075:  ldstr "--app="
	  IL_007a:  ldloc.0 
	  IL_007b:  call string string::Concat(string, string)
	  IL_0080:  newobj instance void class [System]System.Diagnostics.ProcessStartInfo::'.ctor'(string, string)
	  IL_0085:  dup 
	  IL_0086:  ldc.i4.0 
	  IL_0087:  callvirt instance void class [System]System.Diagnostics.ProcessStartInfo::set_UseShellExecute(bool)
	  IL_008c:  call class [System]System.Diagnostics.Process class [System]System.Diagnostics.Process::Start(class [System]System.Diagnostics.ProcessStartInfo)
	  IL_0091:  pop 
	  IL_0092:  leave.s IL_00cc

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_0094:  pop 
	  IL_0095:  leave.s IL_0097

	} // end handler 0
	IL_0097:  ldloc.1 
	IL_0098:  ldc.i4.1 
	IL_0099:  add 
	IL_009a:  stloc.1 
	IL_009b:  ldloc.1 
	IL_009c:  ldloc.2 
	IL_009d:  ldlen 
	IL_009e:  conv.i4 
	IL_009f:  blt.s IL_0060

	IL_00a1:  nop 
	.try { // 1
	  IL_00a2:  ldloc.0 
	  IL_00a3:  call class [System]System.Diagnostics.Process class [System]System.Diagnostics.Process::Start(string)
	  IL_00a8:  pop 
	  IL_00a9:  leave.s IL_00cc

	} // end .try 1
	catch class [mscorlib]System.Exception { // 1
	  IL_00ab:  stloc.s 4
	  IL_00ad:  ldarg.0 
	  IL_00ae:  ldstr bytearray (
	4e 00 e3 00 6f 00 20 00 63 00 6f 00 6e 00 73 00  // N...o. .c.o.n.s.
	65 00 67 00 75 00 69 00 20 00 61 00 62 00 72 00  // e.g.u.i. .a.b.r.
	69 00 72 00 20 00 6f 00 20 00 6e 00 61 00 76 00  // i.r. .o. .n.a.v.
	65 00 67 00 61 00 64 00 6f 00 72 00 3a 00 20 00  // e.g.a.d.o.r.:. .
	01 )                                             // .
		  call string class MadCat.X::T(string)
	
	  IL_00b3:  ldloc.s 4
	  IL_00b5:  callvirt instance string class [mscorlib]System.Exception::get_Message()
	  IL_00ba:  call string string::Concat(string, string)
	  IL_00bf:  ldstr "MadCatEQ Seletor de Slots"
		  call string class MadCat.X::T(string)
	  IL_00c4:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string)
	  IL_00c9:  pop 
	  IL_00ca:  leave.s IL_00cc

	} // end handler 1
	IL_00cc:  ret 
    } // end of method MainForm::OpenApp

    // method line 104
    .method private static hidebysig 
           default string AppPath (string exe)  cil managed 
    {
        	// Code size 136 (0x88)
	.maxstack 5
	.locals init (
		class [mscorlib]Microsoft.Win32.RegistryKey[]	V_0,
		int32	V_1,
		class [mscorlib]Microsoft.Win32.RegistryKey	V_2,
		class [mscorlib]Microsoft.Win32.RegistryKey	V_3,
		string	V_4,
		string	V_5)
	IL_0000:  ldc.i4.2 
	IL_0001:  newarr [mscorlib]Microsoft.Win32.RegistryKey
	IL_0006:  dup 
	IL_0007:  ldc.i4.0 
	IL_0008:  ldsfld class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.Registry::CurrentUser
	IL_000d:  stelem.ref 
	IL_000e:  dup 
	IL_000f:  ldc.i4.1 
	IL_0010:  ldsfld class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.Registry::LocalMachine
	IL_0015:  stelem.ref 
	IL_0016:  stloc.0 
	IL_0017:  ldc.i4.0 
	IL_0018:  stloc.1 
	IL_0019:  br.s IL_007d

	IL_001b:  ldloc.0 
	IL_001c:  ldloc.1 
	IL_001d:  ldelem.ref 
	IL_001e:  stloc.2 
	.try { // 1
	  IL_001f:  ldloc.2 
	  IL_0020:  ldstr "SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\App Paths\\"
	  IL_0025:  ldarg.0 
	  IL_0026:  call string string::Concat(string, string)
	  IL_002b:  callvirt instance class [mscorlib]Microsoft.Win32.RegistryKey class [mscorlib]Microsoft.Win32.RegistryKey::OpenSubKey(string)
	  IL_0030:  stloc.3 
	  .try { // 0
	    IL_0031:  ldloc.3 
	    IL_0032:  brtrue.s IL_0037

	    IL_0034:  ldnull 
	    IL_0035:  br.s IL_0047

	    IL_0037:  ldloc.3 
	    IL_0038:  ldsfld string [mscorlib]System.String::Empty
	    IL_003d:  callvirt instance object class [mscorlib]Microsoft.Win32.RegistryKey::GetValue(string)
	    IL_0042:  isinst [mscorlib]System.String
	    IL_0047:  stloc.s 4
	    IL_0049:  ldloc.s 4
	    IL_004b:  call bool string::IsNullOrEmpty(string)
	    IL_0050:  brtrue.s IL_0068

	    IL_0052:  ldloc.s 4
	    IL_0054:  ldc.i4.1 
	    IL_0055:  newarr [mscorlib]System.Char
	    IL_005a:  dup 
	    IL_005b:  ldc.i4.0 
	    IL_005c:  ldc.i4.s 0x22
	    IL_005e:  stelem.i2 
	    IL_005f:  callvirt instance string string::Trim(char[])
	    IL_0064:  stloc.s 5
	    IL_0066:  leave.s IL_0085

	    IL_0068:  leave.s IL_0074

	  } // end .try 0
	  finally  { // 0
	    IL_006a:  ldloc.3 
	    IL_006b:  brfalse.s IL_0073

	    IL_006d:  ldloc.3 
	    IL_006e:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0073:  endfinally 
	  } // end handler 0
	  IL_0074:  leave.s IL_0079

	} // end .try 1
	catch class [mscorlib]System.Object { // 1
	  IL_0076:  pop 
	  IL_0077:  leave.s IL_0079

	} // end handler 1
	IL_0079:  ldloc.1 
	IL_007a:  ldc.i4.1 
	IL_007b:  add 
	IL_007c:  stloc.1 
	IL_007d:  ldloc.1 
	IL_007e:  ldloc.0 
	IL_007f:  ldlen 
	IL_0080:  conv.i4 
	IL_0081:  blt.s IL_001b

	IL_0083:  ldnull 
	IL_0084:  ret 
	IL_0085:  ldloc.s 5
	IL_0087:  ret 
    } // end of method MainForm::AppPath

    // method line 105
    .method private hidebysig 
           instance default void Serve ()  cil managed 
    {
        	// Code size 164 (0xa4)
	.maxstack 4
	.locals init (
		class [System]System.Net.Sockets.TcpListener	V_0,
		class [mscorlib]System.Exception	V_1,
		int32	V_2)
	.try { // 0
	  IL_0000:  ldsfld class [System]System.Net.IPAddress [System]System.Net.IPAddress::Loopback
	  IL_0005:  ldc.i4 47123
	  IL_000a:  newobj instance void class [System]System.Net.Sockets.TcpListener::'.ctor'(class [System]System.Net.IPAddress, int32)
	  IL_000f:  stloc.0 
	  IL_0010:  ldloc.0 
	  IL_0011:  callvirt instance void class [System]System.Net.Sockets.TcpListener::Start()
	  IL_0016:  leave.s IL_006a

	} // end .try 0
	catch class [mscorlib]System.Exception { // 0
	  IL_0018:  stloc.1 
	  IL_0019:  ldstr "porta "
	  IL_001e:  ldc.i4 47123
	  IL_0023:  stloc.2 
	  IL_0024:  ldloca.s 2
	  IL_0026:  call instance string int32::ToString()
	  IL_002b:  ldstr ": "
	  IL_0030:  ldloc.1 
	  IL_0031:  callvirt instance string class [mscorlib]System.Exception::get_Message()
	  IL_0036:  call string string::Concat(string, string, string, string)
	  IL_003b:  call void class MadCat.Log::W(string)
	  IL_0040:  ldarg.0 
	  IL_0041:  ldstr "A porta "
		  call string class MadCat.X::T(string)
	  IL_0046:  ldc.i4 47123
	  IL_004b:  stloc.2 
	  IL_004c:  ldloca.s 2
	  IL_004e:  call instance string int32::ToString()
	  IL_0053:  ldstr bytearray (
	20 00 65 00 73 00 74 00 e1 00 20 00 6f 00 63 00  //  .e.s.t... .o.c.
	75 00 70 00 61 00 64 00 61 00 20 00 28 00 6f 00  // u.p.a.d.a. .(.o.
	75 00 74 00 72 00 6f 00 20 00 4d 00 61 00 64 00  // u.t.r.o. .M.a.d.
	43 00 61 00 74 00 45 00 51 00 20 00 53 00 65 00  // C.a.t.E.Q. .S.e.
	6c 00 65 00 74 00 6f 00 72 00 20 00 64 00 65 00  // l.e.t.o.r. .d.e.
	20 00 53 00 6c 00 6f 00 74 00 73 00 20 00 61 00  //  .S.l.o.t.s. .a.
	62 00 65 00 72 00 74 00 6f 00 3f 00 29 00 2e 00  // b.e.r.t.o.?.)...
	20 00 4e 00 e3 00 6f 00 20 00 64 00 e1 00 20 00  //  .N...o. .d... .
	70 00 61 00 72 00 61 00 20 00 61 00 62 00 72 00  // p.a.r.a. .a.b.r.
	69 00 72 00 20 00 6f 00 20 00 61 00 70 00 70 00  // i.r. .o. .a.p.p.
	20 00 70 00 65 00 6c 00 6f 00 20 00 67 00 61 00  //  .p.e.l.o. .g.a.
	74 00 69 00 6e 00 68 00 6f 00 2e 00 01 )         // t.i.n.h.o....
		  call string class MadCat.X::T(string)
	
	  IL_0058:  call string string::Concat(string, string, string)
	  IL_005d:  stfld string MadCat.MainForm::httpErr
	  IL_0062:  ldarg.0 
	  IL_0063:  call instance void class MadCat.MainForm::Ui()
	  IL_0068:  leave.s IL_00a3

	} // end handler 0
	IL_006a:  nop 
	.try { // 1
	  IL_006b:  newobj instance void class MadCat.MainForm/'<>c__DisplayClass63_0'::'.ctor'()
	  IL_0070:  dup 
	  IL_0071:  ldarg.0 
	  IL_0072:  stfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass63_0'::'<>4__this'
	  IL_0077:  dup 
	  IL_0078:  ldloc.0 
	  IL_0079:  callvirt instance class [System]System.Net.Sockets.TcpClient class [System]System.Net.Sockets.TcpListener::AcceptTcpClient()
	  IL_007e:  stfld class [System]System.Net.Sockets.TcpClient MadCat.MainForm/'<>c__DisplayClass63_0'::c
	  IL_0083:  ldftn instance void class MadCat.MainForm/'<>c__DisplayClass63_0'::'<Serve>b__0'(object)
	  IL_0089:  newobj instance void class [mscorlib]System.Threading.WaitCallback::'.ctor'(object, native int)
	  IL_008e:  call bool class [mscorlib]System.Threading.ThreadPool::QueueUserWorkItem(class [mscorlib]System.Threading.WaitCallback)
	  IL_0093:  pop 
	  IL_0094:  leave.s IL_006a

	} // end .try 1
	catch class [mscorlib]System.Object { // 1
	  IL_0096:  pop 
	  IL_0097:  ldc.i4 200
	  IL_009c:  call void class [mscorlib]System.Threading.Thread::Sleep(int32)
	  IL_00a1:  leave.s IL_006a

	} // end handler 1
	IL_00a3:  ret 
    } // end of method MainForm::Serve

    // method line 106
    .method private static hidebysig 
           default class [mscorlib]System.Collections.Generic.Dictionary`2<string, string> ParseForm (string s)  cil managed 
    {
        	// Code size 157 (0x9d)
	.maxstack 5
	.locals init (
		class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>	V_0,
		string[]	V_1,
		int32	V_2,
		string	V_3,
		int32	V_4,
		string	V_5,
		string	V_6)
	IL_0000:  newobj instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldarg.0 
	IL_0007:  dup 
	IL_0008:  brtrue.s IL_0010

	IL_000a:  pop 
	IL_000b:  ldsfld string [mscorlib]System.String::Empty
	IL_0010:  ldc.i4.1 
	IL_0011:  newarr [mscorlib]System.Char
	IL_0016:  dup 
	IL_0017:  ldc.i4.0 
	IL_0018:  ldc.i4.s 0x26
	IL_001a:  stelem.i2 
	IL_001b:  callvirt instance string[] string::Split(char[])
	IL_0020:  stloc.1 
	IL_0021:  ldc.i4.0 
	IL_0022:  stloc.2 
	IL_0023:  br.s IL_0095

	IL_0025:  ldloc.1 
	IL_0026:  ldloc.2 
	IL_0027:  ldelem.ref 
	IL_0028:  stloc.3 
	IL_0029:  ldloc.3 
	IL_002a:  callvirt instance int32 string::get_Length()
	IL_002f:  brfalse.s IL_0091

	IL_0031:  ldloc.3 
	IL_0032:  ldc.i4.s 0x3d
	IL_0034:  callvirt instance int32 string::IndexOf(char)
	IL_0039:  stloc.s 4
	IL_003b:  ldloc.s 4
	IL_003d:  ldc.i4.0 
	IL_003e:  bge.s IL_0043

	IL_0040:  ldloc.3 
	IL_0041:  br.s IL_004c

	IL_0043:  ldloc.3 
	IL_0044:  ldc.i4.0 
	IL_0045:  ldloc.s 4
	IL_0047:  callvirt instance string string::Substring(int32, int32)
	IL_004c:  stloc.s 5
	IL_004e:  ldloc.s 4
	IL_0050:  ldc.i4.0 
	IL_0051:  bge.s IL_005a

	IL_0053:  ldsfld string [mscorlib]System.String::Empty
	IL_0058:  br.s IL_0064

	IL_005a:  ldloc.3 
	IL_005b:  ldloc.s 4
	IL_005d:  ldc.i4.1 
	IL_005e:  add 
	IL_005f:  callvirt instance string string::Substring(int32)
	IL_0064:  stloc.s 6
	.try { // 0
	  IL_0066:  ldloc.0 
	  IL_0067:  ldloc.s 5
	  IL_0069:  ldc.i4.s 0x2b
	  IL_006b:  ldc.i4.s 0x20
	  IL_006d:  callvirt instance string string::Replace(char, char)
	  IL_0072:  call string class [System]System.Uri::UnescapeDataString(string)
	  IL_0077:  ldloc.s 6
	  IL_0079:  ldc.i4.s 0x2b
	  IL_007b:  ldc.i4.s 0x20
	  IL_007d:  callvirt instance string string::Replace(char, char)
	  IL_0082:  call string class [System]System.Uri::UnescapeDataString(string)
	  IL_0087:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::set_Item(!0, !1)
	  IL_008c:  leave.s IL_0091

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_008e:  pop 
	  IL_008f:  leave.s IL_0091

	} // end handler 0
	IL_0091:  ldloc.2 
	IL_0092:  ldc.i4.1 
	IL_0093:  add 
	IL_0094:  stloc.2 
	IL_0095:  ldloc.2 
	IL_0096:  ldloc.1 
	IL_0097:  ldlen 
	IL_0098:  conv.i4 
	IL_0099:  blt.s IL_0025

	IL_009b:  ldloc.0 
	IL_009c:  ret 
    } // end of method MainForm::ParseForm

    // method line 107
    .method private hidebysig 
           instance default void HandleHttp (class [System]System.Net.Sockets.TcpClient c)  cil managed 
    {
        	// Code size 1179 (0x49b)
	.maxstack 6
	.locals init (
		class [System]System.Net.Sockets.TcpClient	V_0,
		class [System]System.Net.Sockets.NetworkStream	V_1,
		class [mscorlib]System.Collections.Generic.List`1<unsigned int8>	V_2,
		int32	V_3,
		string[]	V_4,
		string[]	V_5,
		string	V_6,
		string	V_7,
		int32	V_8,
		class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>	V_9,
		string	V_10,
		string	V_11,
		string	V_12,
		int32	V_13,
		string	V_14,
		unsigned int8[]	V_15,
		int32	V_16,
		int32	V_17,
		string	V_18,
		int32	V_19,
		int32	V_20,
		int32	V_21,
		int32	V_22,
		class [mscorlib]System.IO.MemoryStream	V_23,
		class [mscorlib]System.Text.StringBuilder	V_24,
		int32	V_25,
		object	V_26,
		bool	V_27)
	.try { // 3
	  IL_0000:  ldarg.1 
	  IL_0001:  stloc.0 
	  .try { // 2
	    IL_0002:  ldarg.1 
	    IL_0003:  ldc.i4 3000
	    IL_0008:  callvirt instance void class [System]System.Net.Sockets.TcpClient::set_ReceiveTimeout(int32)
	    IL_000d:  ldarg.1 
	    IL_000e:  ldc.i4 3000
	    IL_0013:  callvirt instance void class [System]System.Net.Sockets.TcpClient::set_SendTimeout(int32)
	    IL_0018:  ldarg.1 
	    IL_0019:  callvirt instance class [System]System.Net.Sockets.NetworkStream class [System]System.Net.Sockets.TcpClient::GetStream()
	    IL_001e:  stloc.1 
	    IL_001f:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::'.ctor'()
	    IL_0024:  stloc.2 
	    IL_0025:  br.s IL_0082

	    IL_0027:  ldloc.2 
	    IL_0028:  ldloc.3 
	    IL_0029:  conv.u1 
	    IL_002a:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::Add(!0)
	    IL_002f:  ldloc.2 
	    IL_0030:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::get_Count()
	    IL_0035:  stloc.s 19
	    IL_0037:  ldloc.s 19
	    IL_0039:  ldc.i4.4 
	    IL_003a:  blt.s IL_0074

	    IL_003c:  ldloc.2 
	    IL_003d:  ldloc.s 19
	    IL_003f:  ldc.i4.4 
	    IL_0040:  sub 
	    IL_0041:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::get_Item(int32)
	    IL_0046:  ldc.i4.s 0x0d
	    IL_0048:  bne.un.s IL_0074

	    IL_004a:  ldloc.2 
	    IL_004b:  ldloc.s 19
	    IL_004d:  ldc.i4.3 
	    IL_004e:  sub 
	    IL_004f:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::get_Item(int32)
	    IL_0054:  ldc.i4.s 0x0a
	    IL_0056:  bne.un.s IL_0074

	    IL_0058:  ldloc.2 
	    IL_0059:  ldloc.s 19
	    IL_005b:  ldc.i4.2 
	    IL_005c:  sub 
	    IL_005d:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::get_Item(int32)
	    IL_0062:  ldc.i4.s 0x0d
	    IL_0064:  bne.un.s IL_0074

	    IL_0066:  ldloc.2 
	    IL_0067:  ldloc.s 19
	    IL_0069:  ldc.i4.1 
	    IL_006a:  sub 
	    IL_006b:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::get_Item(int32)
	    IL_0070:  ldc.i4.s 0x0a
	    IL_0072:  beq.s IL_008d

	    IL_0074:  ldloc.s 19
	    IL_0076:  ldc.i4 16384
	    IL_007b:  ble.s IL_0082

	    IL_007d:  leave IL_049a

	    IL_0082:  ldloc.1 
	    IL_0083:  callvirt instance int32 class [mscorlib]System.IO.Stream::ReadByte()
	    IL_0088:  dup 
	    IL_0089:  stloc.3 
	    IL_008a:  ldc.i4.0 
	    IL_008b:  bge.s IL_0027

	    IL_008d:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_ASCII()
	    IL_0092:  ldloc.2 
	    IL_0093:  callvirt instance !0[] class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::ToArray()
	    IL_0098:  callvirt instance string class [mscorlib]System.Text.Encoding::GetString(unsigned int8[])
	    IL_009d:  ldc.i4.1 
	    IL_009e:  newarr [mscorlib]System.String
	    IL_00a3:  dup 
	    IL_00a4:  ldc.i4.0 
	    IL_00a5:  ldstr "\r\n"
	    IL_00aa:  stelem.ref 
	    IL_00ab:  ldc.i4.0 
	    IL_00ac:  callvirt instance string[] string::Split(string[], valuetype [mscorlib]System.StringSplitOptions)
	    IL_00b1:  stloc.s 4
	    IL_00b3:  ldloc.s 4
	    IL_00b5:  ldc.i4.0 
	    IL_00b6:  ldelem.ref 
	    IL_00b7:  ldc.i4.1 
	    IL_00b8:  newarr [mscorlib]System.Char
	    IL_00bd:  dup 
	    IL_00be:  ldc.i4.0 
	    IL_00bf:  ldc.i4.s 0x20
	    IL_00c1:  stelem.i2 
	    IL_00c2:  callvirt instance string[] string::Split(char[])
	    IL_00c7:  stloc.s 5
	    IL_00c9:  ldloc.s 5
	    IL_00cb:  ldlen 
	    IL_00cc:  conv.i4 
	    IL_00cd:  ldc.i4.2 
	    IL_00ce:  bge.s IL_00d5

	    IL_00d0:  leave IL_049a

	    IL_00d5:  ldloc.s 5
	    IL_00d7:  ldc.i4.0 
	    IL_00d8:  ldelem.ref 
	    IL_00d9:  stloc.s 6
	    IL_00db:  ldloc.s 5
	    IL_00dd:  ldc.i4.1 
	    IL_00de:  ldelem.ref 
	    IL_00df:  stloc.s 7
	    IL_00e1:  ldloc.s 7
	    IL_00e3:  ldc.i4.s 0x3f
	    IL_00e5:  callvirt instance int32 string::IndexOf(char)
	    IL_00ea:  stloc.s 8
	    IL_00ec:  ldloc.s 8
	    IL_00ee:  ldc.i4.0 
	    IL_00ef:  blt.s IL_00fd

	    IL_00f1:  ldloc.s 7
	    IL_00f3:  ldc.i4.0 
	    IL_00f4:  ldloc.s 8
	    IL_00f6:  callvirt instance string string::Substring(int32, int32)
	    IL_00fb:  stloc.s 7
	    IL_00fd:  call class [mscorlib]System.StringComparer class [mscorlib]System.StringComparer::get_OrdinalIgnoreCase()
	    IL_0102:  newobj instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::'.ctor'(class [mscorlib]System.Collections.Generic.IEqualityComparer`1<!0>)
	    IL_0107:  stloc.s 9
	    IL_0109:  ldc.i4.1 
	    IL_010a:  stloc.s 20
	    IL_010c:  br.s IL_0153

	    IL_010e:  ldloc.s 4
	    IL_0110:  ldloc.s 20
	    IL_0112:  ldelem.ref 
	    IL_0113:  ldc.i4.s 0x3a
	    IL_0115:  callvirt instance int32 string::IndexOf(char)
	    IL_011a:  stloc.s 21
	    IL_011c:  ldloc.s 21
	    IL_011e:  ldc.i4.0 
	    IL_011f:  ble.s IL_014d

	    IL_0121:  ldloc.s 9
	    IL_0123:  ldloc.s 4
	    IL_0125:  ldloc.s 20
	    IL_0127:  ldelem.ref 
	    IL_0128:  ldc.i4.0 
	    IL_0129:  ldloc.s 21
	    IL_012b:  callvirt instance string string::Substring(int32, int32)
	    IL_0130:  callvirt instance string string::Trim()
	    IL_0135:  ldloc.s 4
	    IL_0137:  ldloc.s 20
	    IL_0139:  ldelem.ref 
	    IL_013a:  ldloc.s 21
	    IL_013c:  ldc.i4.1 
	    IL_013d:  add 
	    IL_013e:  callvirt instance string string::Substring(int32)
	    IL_0143:  callvirt instance string string::Trim()
	    IL_0148:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::set_Item(!0, !1)
	    IL_014d:  ldloc.s 20
	    IL_014f:  ldc.i4.1 
	    IL_0150:  add 
	    IL_0151:  stloc.s 20
	    IL_0153:  ldloc.s 20
	    IL_0155:  ldloc.s 4
	    IL_0157:  ldlen 
	    IL_0158:  conv.i4 
	    IL_0159:  blt.s IL_010e

	    IL_015b:  ldstr "127.0.0.1:"
	    IL_0160:  ldc.i4 47123
	    IL_0165:  stloc.s 22
	    IL_0167:  ldloca.s 22
	    IL_0169:  call instance string int32::ToString()
	    IL_016e:  call string string::Concat(string, string)
	    IL_0173:  stloc.s 10
	    IL_0175:  ldloc.s 9
	    IL_0177:  ldstr "Host"
	    IL_017c:  ldloca.s 11
	    IL_017e:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::TryGetValue(!0, [out] !1&)
	    IL_0183:  brfalse.s IL_0190

	    IL_0185:  ldloc.s 11
	    IL_0187:  ldloc.s 10
	    IL_0189:  call bool string::op_Inequality(string, string)
	    IL_018e:  brfalse.s IL_01aa

	    IL_0190:  ldloc.1 
	    IL_0191:  ldc.i4 403
	    IL_0196:  ldstr "text/plain"
	    IL_019b:  ldstr "host"
	    IL_01a0:  call void class MadCat.MainForm::Send(class [mscorlib]System.IO.Stream, int32, string, string)
	    IL_01a5:  leave IL_049a

	    IL_01aa:  ldloc.s 9
	    IL_01ac:  ldstr "Origin"
	    IL_01b1:  ldloca.s 12
	    IL_01b3:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::TryGetValue(!0, [out] !1&)
	    IL_01b8:  brfalse.s IL_01e9

	    IL_01ba:  ldloc.s 12
	    IL_01bc:  ldstr "http://"
	    IL_01c1:  ldloc.s 10
	    IL_01c3:  call string string::Concat(string, string)
	    IL_01c8:  call bool string::op_Inequality(string, string)
	    IL_01cd:  brfalse.s IL_01e9

	    IL_01cf:  ldloc.1 
	    IL_01d0:  ldc.i4 403
	    IL_01d5:  ldstr "text/plain"
	    IL_01da:  ldstr "origin"
	    IL_01df:  call void class MadCat.MainForm::Send(class [mscorlib]System.IO.Stream, int32, string, string)
	    IL_01e4:  leave IL_049a

	    IL_01e9:  ldc.i4.0 
	    IL_01ea:  stloc.s 13
	    IL_01ec:  ldloc.s 9
	    IL_01ee:  ldstr "Content-Length"
	    IL_01f3:  ldloca.s 14
	    IL_01f5:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::TryGetValue(!0, [out] !1&)
	    IL_01fa:  brfalse.s IL_0206

	    IL_01fc:  ldloc.s 14
	    IL_01fe:  ldloca.s 13
	    IL_0200:  call bool int32::TryParse(string, [out] int32&)
	    IL_0205:  pop 
	    IL_0206:  ldloc.s 13
	    IL_0208:  ldc.i4 65536
	    IL_020d:  ble.s IL_0214

	    IL_020f:  leave IL_049a

	    IL_0214:  ldloc.s 13
	    IL_0216:  newarr [mscorlib]System.Byte
	    IL_021b:  stloc.s 15
	    IL_021d:  ldc.i4.0 
	    IL_021e:  stloc.s 16
	    IL_0220:  br.s IL_023f

	    IL_0222:  ldloc.1 
	    IL_0223:  ldloc.s 15
	    IL_0225:  ldloc.s 16
	    IL_0227:  ldloc.s 13
	    IL_0229:  ldloc.s 16
	    IL_022b:  sub 
	    IL_022c:  callvirt instance int32 class [mscorlib]System.IO.Stream::Read(unsigned int8[], int32, int32)
	    IL_0231:  stloc.s 17
	    IL_0233:  ldloc.s 17
	    IL_0235:  ldc.i4.0 
	    IL_0236:  ble.s IL_0245

	    IL_0238:  ldloc.s 16
	    IL_023a:  ldloc.s 17
	    IL_023c:  add 
	    IL_023d:  stloc.s 16
	    IL_023f:  ldloc.s 16
	    IL_0241:  ldloc.s 13
	    IL_0243:  blt.s IL_0222

	    IL_0245:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_UTF8()
	    IL_024a:  ldloc.s 15
	    IL_024c:  ldc.i4.0 
	    IL_024d:  ldloc.s 16
	    IL_024f:  callvirt instance string class [mscorlib]System.Text.Encoding::GetString(unsigned int8[], int32, int32)
	    IL_0254:  stloc.s 18
	    IL_0256:  ldloc.s 6
	    IL_0258:  ldstr "GET"
	    IL_025d:  call bool string::op_Equality(string, string)
	    IL_0262:  brfalse.s IL_029a

	    IL_0264:  ldloc.s 7
	    IL_0266:  ldstr "/"
	    IL_026b:  call bool string::op_Equality(string, string)
	    IL_0270:  brtrue.s IL_0280

	    IL_0272:  ldloc.s 7
	    IL_0274:  ldstr "/index.html"
	    IL_0279:  call bool string::op_Equality(string, string)
	    IL_027e:  brfalse.s IL_029a

	    IL_0280:  ldloc.1 
	    IL_0281:  ldc.i4 200
	    IL_0286:  ldstr "text/html; charset=utf-8"
	    IL_028b:  call unsigned int8[] class MadCat.X::Html()
	    IL_0290:  call void class MadCat.MainForm::Send(class [mscorlib]System.IO.Stream, int32, string, unsigned int8[])
	    IL_0295:  leave IL_049a

	    IL_029a:  ldloc.s 6
	    IL_029c:  ldstr "GET"
	    IL_02a1:  call bool string::op_Equality(string, string)
	    IL_02a6:  brfalse.s IL_02f2

	    IL_02a8:  ldloc.s 7
	    IL_02aa:  ldstr "/favicon.ico"
	    IL_02af:  call bool string::op_Equality(string, string)
	    IL_02b4:  brfalse.s IL_02f2

	    IL_02b6:  newobj instance void class [mscorlib]System.IO.MemoryStream::'.ctor'()
	    IL_02bb:  stloc.s 23
	    .try { // 0
	      IL_02bd:  ldarg.0 
	      IL_02be:  ldfld class [System.Drawing]System.Drawing.Icon MadCat.MainForm::appIcon
	      IL_02c3:  ldloc.s 23
	      IL_02c5:  callvirt instance void class [System.Drawing]System.Drawing.Icon::Save(class [mscorlib]System.IO.Stream)
	      IL_02ca:  ldloc.1 
	      IL_02cb:  ldc.i4 200
	      IL_02d0:  ldstr "image/x-icon"
	      IL_02d5:  ldloc.s 23
	      IL_02d7:  callvirt instance unsigned int8[] class [mscorlib]System.IO.MemoryStream::ToArray()
	      IL_02dc:  call void class MadCat.MainForm::SendBytes(class [mscorlib]System.IO.Stream, int32, string, unsigned int8[])
	      IL_02e1:  leave IL_049a

	    } // end .try 0
	    finally  { // 0
	      IL_02e6:  ldloc.s 23
	      IL_02e8:  brfalse.s IL_02f1

	      IL_02ea:  ldloc.s 23
	      IL_02ec:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	      IL_02f1:  endfinally 
	    } // end handler 0
	    IL_02f2:  ldloc.s 6
	    IL_02f4:  ldstr "GET"
	    IL_02f9:  call bool string::op_Equality(string, string)
	    IL_02fe:  brfalse IL_03d7

	    IL_0303:  ldloc.s 7
	    IL_0305:  ldstr "/mc/names"
	    IL_030a:  call bool string::op_Equality(string, string)
	    IL_030f:  brfalse IL_03d7

	    IL_0314:  newobj instance void class [mscorlib]System.Text.StringBuilder::'.ctor'()
	    IL_0319:  stloc.s 24
	    IL_031b:  ldc.i4.0 
	    IL_031c:  stloc.s 25
	    IL_031e:  br.s IL_0386

	    IL_0320:  ldloc.s 24
	    IL_0322:  ldc.i4.5 
	    IL_0323:  newarr [mscorlib]System.String
	    IL_0328:  dup 
	    IL_0329:  ldc.i4.0 
	    IL_032a:  ldloc.s 25
	    IL_032c:  ldc.i4.0 
	    IL_032d:  ble.s IL_0336

	    IL_032f:  ldstr "&"
	    IL_0334:  br.s IL_033b

	    IL_0336:  ldsfld string [mscorlib]System.String::Empty
	    IL_033b:  stelem.ref 
	    IL_033c:  dup 
	    IL_033d:  ldc.i4.1 
	    IL_033e:  ldstr "n"
	    IL_0343:  stelem.ref 
	    IL_0344:  dup 
	    IL_0345:  ldc.i4.2 
	    IL_0346:  ldloca.s 25
	    IL_0348:  call instance string int32::ToString()
	    IL_034d:  stelem.ref 
	    IL_034e:  dup 
	    IL_034f:  ldc.i4.3 
	    IL_0350:  ldstr "="
	    IL_0355:  stelem.ref 
	    IL_0356:  dup 
	    IL_0357:  ldc.i4.4 
	    IL_0358:  ldarg.0 
	    IL_0359:  ldfld class MadCat.Config MadCat.MainForm::cfg
	    IL_035e:  ldfld string[] MadCat.Config::Names
	    IL_0363:  ldloc.s 25
	    IL_0365:  ldelem.ref 
	    IL_0366:  dup 
	    IL_0367:  brtrue.s IL_036f

	    IL_0369:  pop 
	    IL_036a:  ldsfld string [mscorlib]System.String::Empty
	    IL_036f:  call string class [System]System.Uri::EscapeDataString(string)
	    IL_0374:  stelem.ref 
	    IL_0375:  call string string::Concat(string[])
	    IL_037a:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Append(string)
	    IL_037f:  pop 
	    IL_0380:  ldloc.s 25
	    IL_0382:  ldc.i4.1 
	    IL_0383:  add 
	    IL_0384:  stloc.s 25
	    IL_0386:  ldloc.s 25
	    IL_0388:  ldc.i4.4 
	    IL_0389:  blt.s IL_0320

	    IL_038b:  ldarg.0 
	    IL_038c:  ldfld class MadCat.Config MadCat.MainForm::cfg
	    IL_0391:  ldfld int32 MadCat.Config::Boot
	    IL_0396:  ldc.i4.0 
	    IL_0397:  blt.s IL_03bb

	    IL_0399:  ldloc.s 24
	    IL_039b:  ldstr "&boot="
	    IL_03a0:  ldarg.0 
	    IL_03a1:  ldfld class MadCat.Config MadCat.MainForm::cfg
	    IL_03a6:  ldflda int32 MadCat.Config::Boot
	    IL_03ab:  call instance string int32::ToString()
	    IL_03b0:  call string string::Concat(string, string)
	    IL_03b5:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Append(string)
	    IL_03ba:  pop 
	    IL_03bb:  ldloc.1 
	    IL_03bc:  ldc.i4 200
	    IL_03c1:  ldstr "text/plain; charset=utf-8"
	    IL_03c6:  ldloc.s 24
	    IL_03c8:  callvirt instance string object::ToString()
		  call string class MadCat.X::AddLang(string)
	    IL_03cd:  call void class MadCat.MainForm::Send(class [mscorlib]System.IO.Stream, int32, string, string)
	    IL_03d2:  br IL_0489

	    IL_03d7:  ldloc.s 6
	    IL_03d9:  ldstr "POST"
	    IL_03de:  call bool string::op_Equality(string, string)
	    IL_03e3:  brfalse.s IL_0412

	    IL_03e5:  ldloc.s 7
	    IL_03e7:  ldstr "/mc/sync"
	    IL_03ec:  call bool string::op_Equality(string, string)
	    IL_03f1:  brfalse.s IL_0412

	    IL_03f3:  ldloc.1 
	    IL_03f4:  ldc.i4 200
	    IL_03f9:  ldstr "text/plain"
	    IL_03fe:  ldarg.0 
	    IL_03ff:  ldloc.s 18
	    IL_0401:  call class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> class MadCat.MainForm::ParseForm(string)
	    IL_0406:  call instance string class MadCat.MainForm::Sync(class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>)
	    IL_040b:  call void class MadCat.MainForm::Send(class [mscorlib]System.IO.Stream, int32, string, string)
	    IL_0410:  br.s IL_0489

	    IL_0412:  ldloc.s 6
	    IL_0414:  ldstr "POST"
	    IL_0419:  call bool string::op_Equality(string, string)
	    IL_041e:  brfalse.s IL_0474

	    IL_0420:  ldloc.s 7
	    IL_0422:  ldstr "/mc/bye"
	    IL_0427:  call bool string::op_Equality(string, string)
	    IL_042c:  brfalse.s IL_0474

	    IL_042e:  ldarg.0 
	    IL_042f:  ldfld object MadCat.MainForm::lk
	    IL_0434:  stloc.s 26
	    IL_0436:  ldc.i4.0 
	    IL_0437:  stloc.s 27
	    .try { // 1
	      IL_0439:  ldloc.s 26
	      IL_043b:  ldloca.s 27
	      IL_043d:  call void class [mscorlib]System.Threading.Monitor::Enter(object, [out] bool&)
	      IL_0442:  ldarg.0 
	      IL_0443:  ldc.i4.1 
	      IL_0444:  stfld bool MadCat.MainForm::pageBye
	      IL_0449:  leave.s IL_0457

	    } // end .try 1
	    finally  { // 1
	      IL_044b:  ldloc.s 27
	      IL_044d:  brfalse.s IL_0456

	      IL_044f:  ldloc.s 26
	      IL_0451:  call void class [mscorlib]System.Threading.Monitor::Exit(object)
	      IL_0456:  endfinally 
	    } // end handler 1
	    IL_0457:  ldarg.0 
	    IL_0458:  call instance void class MadCat.MainForm::Ui()
	    IL_045d:  ldloc.1 
	    IL_045e:  ldc.i4 200
	    IL_0463:  ldstr "text/plain"
	    IL_0468:  ldstr "ok"
	    IL_046d:  call void class MadCat.MainForm::Send(class [mscorlib]System.IO.Stream, int32, string, string)
	    IL_0472:  br.s IL_0489

	    IL_0474:  ldloc.1 
	    IL_0475:  ldc.i4 404
	    IL_047a:  ldstr "text/plain"
	    IL_047f:  ldstr bytearray (
	6e 00 e3 00 6f 00 20 00 65 00 6e 00 63 00 6f 00  // n...o. .e.n.c.o.
	6e 00 74 00 72 00 61 00 64 00 6f 00 01 )         // n.t.r.a.d.o..
	
	    IL_0484:  call void class MadCat.MainForm::Send(class [mscorlib]System.IO.Stream, int32, string, string)
	    IL_0489:  leave.s IL_0495

	  } // end .try 2
	  finally  { // 2
	    IL_048b:  ldloc.0 
	    IL_048c:  brfalse.s IL_0494

	    IL_048e:  ldloc.0 
	    IL_048f:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0494:  endfinally 
	  } // end handler 2
	  IL_0495:  leave.s IL_049a

	} // end .try 3
	catch class [mscorlib]System.Object { // 3
	  IL_0497:  pop 
	  IL_0498:  leave.s IL_049a

	} // end handler 3
	IL_049a:  ret 
    } // end of method MainForm::HandleHttp

    // method line 108
    .method private hidebysig 
           instance default string Sync (class [mscorlib]System.Collections.Generic.Dictionary`2<string, string> f)  cil managed 
    {
        	// Code size 462 (0x1ce)
	.maxstack 5
	.locals init (
		int32	V_0,
		string	V_1,
		bool	V_2,
		bool	V_3,
		int32	V_4,
		int32	V_5,
		string[]	V_6,
		bool	V_7,
		object	V_8,
		bool	V_9,
		int32	V_10)
	IL_0000:  ldc.i4.m1 
	IL_0001:  stloc.0 
	IL_0002:  ldarg.1 
	IL_0003:  ldstr "dev"
	IL_0008:  ldloca.s 1
	IL_000a:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::TryGetValue(!0, [out] !1&)
	IL_000f:  brfalse.s IL_001e

	IL_0011:  ldloc.1 
	IL_0012:  ldstr "1"
	IL_0017:  call bool string::op_Equality(string, string)
	IL_001c:  br.s IL_001f

	IL_001e:  ldc.i4.0 
	IL_001f:  stloc.2 
	IL_0020:  ldarg.1 
	IL_0021:  ldstr "ready"
	IL_0026:  ldloca.s 1
	IL_0028:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::TryGetValue(!0, [out] !1&)
	IL_002d:  brfalse.s IL_003c

	IL_002f:  ldloc.1 
	IL_0030:  ldstr "1"
	IL_0035:  call bool string::op_Equality(string, string)
	IL_003a:  br.s IL_003d

	IL_003c:  ldc.i4.0 
	IL_003d:  stloc.3 
	IL_003e:  ldarg.1 
	IL_003f:  ldstr "mode"
	IL_0044:  ldloca.s 1
	IL_0046:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::TryGetValue(!0, [out] !1&)
	IL_004b:  brfalse.s IL_0056

	IL_004d:  ldloc.1 
	IL_004e:  ldloca.s 0
	IL_0050:  call bool int32::TryParse(string, [out] int32&)
	IL_0055:  pop 
	IL_0056:  ldarg.1 
	IL_0057:  ldstr "boot"
	IL_005c:  ldloca.s 1
	IL_005e:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::TryGetValue(!0, [out] !1&)
	IL_0063:  brfalse.s IL_00a0

	IL_0065:  ldloc.1 
	IL_0066:  ldloca.s 4
	IL_0068:  call bool int32::TryParse(string, [out] int32&)
	IL_006d:  brfalse.s IL_00a0

	IL_006f:  ldloc.s 4
	IL_0071:  ldc.i4.0 
	IL_0072:  blt.s IL_00a0

	IL_0074:  ldloc.s 4
	IL_0076:  ldc.i4.4 
	IL_0077:  bge.s IL_00a0

	IL_0079:  ldloc.s 4
	IL_007b:  ldarg.0 
	IL_007c:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_0081:  ldfld int32 MadCat.Config::Boot
	IL_0086:  beq.s IL_00a0

	IL_0088:  ldarg.0 
	IL_0089:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_008e:  ldloc.s 4
	IL_0090:  stfld int32 MadCat.Config::Boot
	IL_0095:  ldarg.0 
	IL_0096:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_009b:  callvirt instance void class MadCat.Config::Save()
	IL_00a0:  ldc.i4.m1 
	IL_00a1:  stloc.s 5
	IL_00a3:  ldarg.0 
	IL_00a4:  ldfld object MadCat.MainForm::lk
	IL_00a9:  stloc.s 8
	IL_00ab:  ldc.i4.0 
	IL_00ac:  stloc.s 9
	.try { // 0
	  IL_00ae:  ldloc.s 8
	  IL_00b0:  ldloca.s 9
	  IL_00b2:  call void class [mscorlib]System.Threading.Monitor::Enter(object, [out] bool&)
	  IL_00b7:  ldarg.0 
	  IL_00b8:  call int64 class MadCat.K::get_Now()
	  IL_00bd:  stfld int64 MadCat.MainForm::lastSync
	  IL_00c2:  ldarg.0 
	  IL_00c3:  ldc.i4.0 
	  IL_00c4:  stfld bool MadCat.MainForm::pageBye
	  IL_00c9:  ldarg.0 
	  IL_00ca:  ldloc.2 
	  IL_00cb:  stfld bool MadCat.MainForm::pageDev
	  IL_00d0:  ldarg.0 
	  IL_00d1:  ldloc.3 
	  IL_00d2:  stfld bool MadCat.MainForm::pageReady
	  IL_00d7:  ldarg.0 
	  IL_00d8:  ldfld int32 MadCat.MainForm::pendSel
	  IL_00dd:  ldc.i4.0 
	  IL_00de:  clt 
	  IL_00e0:  ldc.i4.0 
	  IL_00e1:  ceq 
	  IL_00e3:  ldloc.3 
	  IL_00e4:  and 
	  IL_00e5:  brfalse.s IL_00f6

	  IL_00e7:  ldarg.0 
	  IL_00e8:  ldfld int32 MadCat.MainForm::pendSel
	  IL_00ed:  stloc.s 5
	  IL_00ef:  ldarg.0 
	  IL_00f0:  ldc.i4.m1 
	  IL_00f1:  stfld int32 MadCat.MainForm::pendSel
	  IL_00f6:  leave.s IL_0104

	} // end .try 0
	finally  { // 0
	  IL_00f8:  ldloc.s 9
	  IL_00fa:  brfalse.s IL_0103

	  IL_00fc:  ldloc.s 8
	  IL_00fe:  call void class [mscorlib]System.Threading.Monitor::Exit(object)
	  IL_0103:  endfinally 
	} // end handler 0
	IL_0104:  ldloc.2 
	IL_0105:  brfalse.s IL_0110

	IL_0107:  ldarg.0 
	IL_0108:  ldc.i4.1 
	IL_0109:  volatile. 
	IL_010b:  stfld bool modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::connected
	IL_0110:  ldloc.3 
	IL_0111:  brfalse.s IL_0129

	IL_0113:  ldloc.0 
	IL_0114:  ldc.i4.0 
	IL_0115:  blt.s IL_0129

	IL_0117:  ldloc.0 
	IL_0118:  ldc.i4.4 
	IL_0119:  bge.s IL_0129

	IL_011b:  ldloc.s 5
	IL_011d:  ldc.i4.0 
	IL_011e:  bge.s IL_0129

	IL_0120:  ldarg.0 
	IL_0121:  ldloc.0 
	IL_0122:  volatile. 
	IL_0124:  stfld int32 modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::mode
	IL_0129:  ldc.i4.4 
	IL_012a:  newarr [mscorlib]System.String
	IL_012f:  stloc.s 6
	IL_0131:  ldc.i4.0 
	IL_0132:  stloc.s 7
	IL_0134:  ldc.i4.0 
	IL_0135:  stloc.s 10
	IL_0137:  br.s IL_018d

	IL_0139:  ldloc.s 6
	IL_013b:  ldloc.s 10
	IL_013d:  ldarg.1 
	IL_013e:  ldstr "n"
	IL_0143:  ldloca.s 10
	IL_0145:  call instance string int32::ToString()
	IL_014a:  call string string::Concat(string, string)
	IL_014f:  ldloca.s 1
	IL_0151:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::TryGetValue(!0, [out] !1&)
	IL_0156:  brfalse.s IL_015b

	IL_0158:  ldloc.1 
	IL_0159:  br.s IL_0160

	IL_015b:  ldsfld string [mscorlib]System.String::Empty
	IL_0160:  stelem.ref 
	IL_0161:  ldloc.s 6
	IL_0163:  ldloc.s 10
	IL_0165:  ldelem.ref 
	IL_0166:  ldarg.0 
	IL_0167:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_016c:  ldfld string[] MadCat.Config::Names
	IL_0171:  ldloc.s 10
	IL_0173:  ldelem.ref 
	IL_0174:  dup 
	IL_0175:  brtrue.s IL_017d

	IL_0177:  pop 
	IL_0178:  ldsfld string [mscorlib]System.String::Empty
	IL_017d:  call bool string::op_Inequality(string, string)
	IL_0182:  brfalse.s IL_0187

	IL_0184:  ldc.i4.1 
	IL_0185:  stloc.s 7
	IL_0187:  ldloc.s 10
	IL_0189:  ldc.i4.1 
	IL_018a:  add 
	IL_018b:  stloc.s 10
	IL_018d:  ldloc.s 10
	IL_018f:  ldc.i4.4 
	IL_0190:  blt.s IL_0139

	IL_0192:  ldloc.s 7
	IL_0194:  brfalse.s IL_01b6

	IL_0196:  ldarg.0 
	IL_0197:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_019c:  ldloc.s 6
	IL_019e:  stfld string[] MadCat.Config::Names
	IL_01a3:  ldarg.0 
	IL_01a4:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_01a9:  callvirt instance void class MadCat.Config::Save()
	IL_01ae:  ldarg.0 
	IL_01af:  ldc.i4.s 0xfffffffe
	IL_01b1:  stfld int32 MadCat.MainForm::lastTrayMode
	IL_01b6:  ldarg.0 
	IL_01b7:  call instance void class MadCat.MainForm::Ui()
	IL_01bc:  ldstr "sel="
	IL_01c1:  ldloca.s 5
	IL_01c3:  call instance string int32::ToString()
	IL_01c8:  call string string::Concat(string, string)
	IL_01cd:  ret 
    } // end of method MainForm::Sync

    // method line 109
    .method private static hidebysig 
           default unsigned int8[] Html ()  cil managed 
    {
        	// Code size 103 (0x67)
	.maxstack 2
	.locals init (
		class [mscorlib]System.IO.Stream	V_0,
		class [mscorlib]System.IO.MemoryStream	V_1,
		string	V_2,
		unsigned int8[]	V_3)
	.try { // 0
	  IL_0000:  call string class [System.Windows.Forms]System.Windows.Forms.Application::get_ExecutablePath()
	  IL_0005:  call string class [mscorlib]System.IO.Path::GetDirectoryName(string)
	  IL_000a:  ldstr "MadCatEQ.html"
	  IL_000f:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	  IL_0014:  stloc.2 
	  IL_0015:  ldloc.2 
	  IL_0016:  call bool class [mscorlib]System.IO.File::Exists(string)
	  IL_001b:  brfalse.s IL_0026

	  IL_001d:  ldloc.2 
	  IL_001e:  call unsigned int8[] class [mscorlib]System.IO.File::ReadAllBytes(string)
	  IL_0023:  stloc.3 
	  IL_0024:  leave.s IL_0065

	  IL_0026:  leave.s IL_002b

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_0028:  pop 
	  IL_0029:  leave.s IL_002b

	} // end handler 0
	IL_002b:  call class [mscorlib]System.Reflection.Assembly class [mscorlib]System.Reflection.Assembly::GetExecutingAssembly()
	IL_0030:  ldstr "app.html"
	IL_0035:  callvirt instance class [mscorlib]System.IO.Stream class [mscorlib]System.Reflection.Assembly::GetManifestResourceStream(string)
	IL_003a:  stloc.0 
	.try { // 2
	  IL_003b:  newobj instance void class [mscorlib]System.IO.MemoryStream::'.ctor'()
	  IL_0040:  stloc.1 
	  .try { // 1
	    IL_0041:  ldloc.0 
	    IL_0042:  ldloc.1 
	    IL_0043:  callvirt instance void class [mscorlib]System.IO.Stream::CopyTo(class [mscorlib]System.IO.Stream)
	    IL_0048:  ldloc.1 
	    IL_0049:  callvirt instance unsigned int8[] class [mscorlib]System.IO.MemoryStream::ToArray()
	    IL_004e:  stloc.3 
	    IL_004f:  leave.s IL_0065

	  } // end .try 1
	  finally  { // 1
	    IL_0051:  ldloc.1 
	    IL_0052:  brfalse.s IL_005a

	    IL_0054:  ldloc.1 
	    IL_0055:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_005a:  endfinally 
	  } // end handler 1
	} // end .try 2
	finally  { // 2
	  IL_005b:  ldloc.0 
	  IL_005c:  brfalse.s IL_0064

	  IL_005e:  ldloc.0 
	  IL_005f:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0064:  endfinally 
	} // end handler 2
	IL_0065:  ldloc.3 
	IL_0066:  ret 
    } // end of method MainForm::Html

    // method line 110
    .method private static hidebysig 
           default void Send (class [mscorlib]System.IO.Stream s, int32 code, string 'type', string text)  cil managed 
    {
        	// Code size 20 (0x14)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  ldarg.2 
	IL_0003:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_UTF8()
	IL_0008:  ldarg.3 
	IL_0009:  callvirt instance unsigned int8[] class [mscorlib]System.Text.Encoding::GetBytes(string)
	IL_000e:  call void class MadCat.MainForm::SendBytes(class [mscorlib]System.IO.Stream, int32, string, unsigned int8[])
	IL_0013:  ret 
    } // end of method MainForm::Send

    // method line 111
    .method private static hidebysig 
           default void Send (class [mscorlib]System.IO.Stream s, int32 code, string 'type', unsigned int8[] data)  cil managed 
    {
        	// Code size 10 (0xa)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  ldarg.2 
	IL_0003:  ldarg.3 
	IL_0004:  call void class MadCat.MainForm::SendBytes(class [mscorlib]System.IO.Stream, int32, string, unsigned int8[])
	IL_0009:  ret 
    } // end of method MainForm::Send

    // method line 112
    .method private static hidebysig 
           default void SendBytes (class [mscorlib]System.IO.Stream s, int32 code, string 'type', unsigned int8[] data)  cil managed 
    {
        	// Code size 169 (0xa9)
	.maxstack 4
	.locals init (
		string	V_0,
		string	V_1,
		unsigned int8[]	V_2,
		string	V_3,
		int32	V_4)
	IL_0000:  ldarg.1 
	IL_0001:  ldc.i4 200
	IL_0006:  beq.s IL_0012

	IL_0008:  ldarg.1 
	IL_0009:  ldc.i4 403
	IL_000e:  beq.s IL_001a

	IL_0010:  br.s IL_0022

	IL_0012:  ldstr "OK"
	IL_0017:  stloc.3 
	IL_0018:  br.s IL_0028

	IL_001a:  ldstr "Forbidden"
	IL_001f:  stloc.3 
	IL_0020:  br.s IL_0028

	IL_0022:  ldstr "Not Found"
	IL_0027:  stloc.3 
	IL_0028:  ldloc.3 
	IL_0029:  stloc.0 
	IL_002a:  ldc.i4.s 0x09
	IL_002c:  newarr [mscorlib]System.String
	IL_0031:  dup 
	IL_0032:  ldc.i4.0 
	IL_0033:  ldstr "HTTP/1.1 "
	IL_0038:  stelem.ref 
	IL_0039:  dup 
	IL_003a:  ldc.i4.1 
	IL_003b:  ldarga.s 1
	IL_003d:  call instance string int32::ToString()
	IL_0042:  stelem.ref 
	IL_0043:  dup 
	IL_0044:  ldc.i4.2 
	IL_0045:  ldstr " "
	IL_004a:  stelem.ref 
	IL_004b:  dup 
	IL_004c:  ldc.i4.3 
	IL_004d:  ldloc.0 
	IL_004e:  stelem.ref 
	IL_004f:  dup 
	IL_0050:  ldc.i4.4 
	IL_0051:  ldstr "\r\nContent-Type: "
	IL_0056:  stelem.ref 
	IL_0057:  dup 
	IL_0058:  ldc.i4.5 
	IL_0059:  ldarg.2 
	IL_005a:  stelem.ref 
	IL_005b:  dup 
	IL_005c:  ldc.i4.6 
	IL_005d:  ldstr "\r\nContent-Length: "
	IL_0062:  stelem.ref 
	IL_0063:  dup 
	IL_0064:  ldc.i4.7 
	IL_0065:  ldarg.3 
	IL_0066:  ldlen 
	IL_0067:  conv.i4 
	IL_0068:  stloc.s 4
	IL_006a:  ldloca.s 4
	IL_006c:  call instance string int32::ToString()
	IL_0071:  stelem.ref 
	IL_0072:  dup 
	IL_0073:  ldc.i4.8 
	IL_0074:  ldstr "\r\nCache-Control: no-store\r\nConnection: close\r\n\r\n"
	IL_0079:  stelem.ref 
	IL_007a:  call string string::Concat(string[])
	IL_007f:  stloc.1 
	IL_0080:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_ASCII()
	IL_0085:  ldloc.1 
	IL_0086:  callvirt instance unsigned int8[] class [mscorlib]System.Text.Encoding::GetBytes(string)
	IL_008b:  stloc.2 
	IL_008c:  ldarg.0 
	IL_008d:  ldloc.2 
	IL_008e:  ldc.i4.0 
	IL_008f:  ldloc.2 
	IL_0090:  ldlen 
	IL_0091:  conv.i4 
	IL_0092:  callvirt instance void class [mscorlib]System.IO.Stream::Write(unsigned int8[], int32, int32)
	IL_0097:  ldarg.0 
	IL_0098:  ldarg.3 
	IL_0099:  ldc.i4.0 
	IL_009a:  ldarg.3 
	IL_009b:  ldlen 
	IL_009c:  conv.i4 
	IL_009d:  callvirt instance void class [mscorlib]System.IO.Stream::Write(unsigned int8[], int32, int32)
	IL_00a2:  ldarg.0 
	IL_00a3:  callvirt instance void class [mscorlib]System.IO.Stream::Flush()
	IL_00a8:  ret 
    } // end of method MainForm::SendBytes

    // method line 113
    .method private hidebysig 
           instance default void ShowMain ()  cil managed 
    {
        	// Code size 46 (0x2e)
	.maxstack 2
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Show()
	IL_0006:  ldarg.0 
	IL_0007:  call instance valuetype [System.Windows.Forms]System.Windows.Forms.FormWindowState class [System.Windows.Forms]System.Windows.Forms.Form::get_WindowState()
	IL_000c:  ldc.i4.1 
	IL_000d:  bne.un.s IL_0016

	IL_000f:  ldarg.0 
	IL_0010:  ldc.i4.0 
	IL_0011:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_WindowState(valuetype [System.Windows.Forms]System.Windows.Forms.FormWindowState)
	IL_0016:  ldarg.0 
	IL_0017:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::Activate()
	.try { // 0
	  IL_001c:  ldarg.0 
	  IL_001d:  call instance native int class [System.Windows.Forms]System.Windows.Forms.Control::get_Handle()
	  IL_0022:  call bool class MadCat.Native::SetForegroundWindow(native int)
	  IL_0027:  pop 
	  IL_0028:  leave.s IL_002d

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_002a:  pop 
	  IL_002b:  leave.s IL_002d

	} // end handler 0
	IL_002d:  ret 
    } // end of method MainForm::ShowMain

    // method line 114
    .method private hidebysig 
           instance default void ExitApp ()  cil managed 
    {
        	// Code size 397 (0x18d)
	.maxstack 6
	.locals init (
		class MadCat.MainForm/'<>c__DisplayClass72_0'	V_0,
		int32	V_1,
		bool	V_2,
		class MadCat.BootAskDialog	V_3,
		valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult	V_4)
	IL_0000:  newobj instance void class MadCat.MainForm/'<>c__DisplayClass72_0'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  stfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass72_0'::'<>4__this'
	IL_000d:  ldarg.0 
	IL_000e:  volatile. 
	IL_0010:  ldfld int32 modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::mode
	IL_0015:  stloc.1 
	IL_0016:  ldarg.0 
	IL_0017:  volatile. 
	IL_0019:  ldfld bool modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::connected
	IL_001e:  brtrue.s IL_002b

	IL_0020:  ldarg.0 
	IL_0021:  call instance bool class MadCat.MainForm::get_PageOwns()
	IL_0026:  brfalse IL_017f

	IL_002b:  ldloc.1 
	IL_002c:  ldc.i4.0 
	IL_002d:  blt IL_017f

	IL_0032:  ldloc.1 
	IL_0033:  ldc.i4.4 
	IL_0034:  bge IL_017f

	IL_0039:  ldarg.0 
	IL_003a:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_003f:  ldfld string MadCat.Config::BootOnExit
	IL_0044:  ldstr "no"
	IL_0049:  call bool string::op_Inequality(string, string)
	IL_004e:  brfalse IL_017f

	IL_0053:  ldarg.0 
	IL_0054:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_0059:  ldfld string MadCat.Config::BootOnExit
	IL_005e:  ldstr "yes"
	IL_0063:  call bool string::op_Equality(string, string)
	IL_0068:  stloc.2 
	IL_0069:  ldloc.2 
	IL_006a:  brtrue.s IL_00e9

	IL_006c:  ldarg.0 
	IL_006d:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_0072:  ldarg.0 
	IL_0073:  ldfld float32 MadCat.MainForm::S
	IL_0078:  ldarg.0 
	IL_0079:  ldfld class [System.Drawing]System.Drawing.Icon MadCat.MainForm::appIcon
	IL_007e:  ldloc.1 
	IL_007f:  ldarg.0 
	IL_0080:  ldloc.1 
	IL_0081:  call instance string class MadCat.MainForm::SlotName(int32)
	IL_0086:  newobj instance void class MadCat.BootAskDialog::'.ctor'(class MadCat.Theme, float32, class [System.Drawing]System.Drawing.Icon, int32, string)
	IL_008b:  stloc.3 
	.try { // 0
	  IL_008c:  ldloc.3 
	  IL_008d:  ldarg.0 
	  IL_008e:  call instance bool class [System.Windows.Forms]System.Windows.Forms.Control::get_Visible()
	  IL_0093:  brfalse.s IL_0098

	  IL_0095:  ldarg.0 
	  IL_0096:  br.s IL_0099

	  IL_0098:  ldnull 
	  IL_0099:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.Form::ShowDialog(class [System.Windows.Forms]System.Windows.Forms.IWin32Window)
	  IL_009e:  stloc.s 4
	  IL_00a0:  ldloc.s 4
	  IL_00a2:  ldc.i4.2 
	  IL_00a3:  bne.un.s IL_00aa

	  IL_00a5:  leave IL_018c

	  IL_00aa:  ldloc.s 4
	  IL_00ac:  ldc.i4.6 
	  IL_00ad:  ceq 
	  IL_00af:  stloc.2 
	  IL_00b0:  ldloc.3 
	  IL_00b1:  callvirt instance bool class MadCat.BootAskDialog::get_DontAsk()
	  IL_00b6:  brfalse.s IL_00dd

	  IL_00b8:  ldarg.0 
	  IL_00b9:  ldfld class MadCat.Config MadCat.MainForm::cfg
	  IL_00be:  ldloc.2 
	  IL_00bf:  brfalse.s IL_00c8

	  IL_00c1:  ldstr "yes"
	  IL_00c6:  br.s IL_00cd

	  IL_00c8:  ldstr "no"
	  IL_00cd:  stfld string MadCat.Config::BootOnExit
	  IL_00d2:  ldarg.0 
	  IL_00d3:  ldfld class MadCat.Config MadCat.MainForm::cfg
	  IL_00d8:  callvirt instance void class MadCat.Config::Save()
	  IL_00dd:  leave.s IL_00e9

	} // end .try 0
	finally  { // 0
	  IL_00df:  ldloc.3 
	  IL_00e0:  brfalse.s IL_00e8

	  IL_00e2:  ldloc.3 
	  IL_00e3:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00e8:  endfinally 
	} // end handler 0
	IL_00e9:  ldloc.2 
	IL_00ea:  brfalse IL_017f

	IL_00ef:  ldloc.0 
	IL_00f0:  ldnull 
	IL_00f1:  stfld string MadCat.MainForm/'<>c__DisplayClass72_0'::err
	IL_00f6:  ldloc.0 
	IL_00f7:  ldc.i4.0 
	IL_00f8:  newobj instance void class [mscorlib]System.Threading.ManualResetEvent::'.ctor'(bool)
	IL_00fd:  stfld class [mscorlib]System.Threading.ManualResetEvent MadCat.MainForm/'<>c__DisplayClass72_0'::done
	IL_0102:  ldarg.0 
	IL_0103:  call class [System.Windows.Forms]System.Windows.Forms.Cursor class [System.Windows.Forms]System.Windows.Forms.Cursors::get_WaitCursor()
	IL_0108:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Cursor(class [System.Windows.Forms]System.Windows.Forms.Cursor)
	IL_010d:  ldarg.0 
	IL_010e:  ldfld class MadCat.Worker MadCat.MainForm::work
	IL_0113:  ldloc.0 
	IL_0114:  ldftn instance void class MadCat.MainForm/'<>c__DisplayClass72_0'::'<ExitApp>b__0'()
	IL_011a:  newobj instance void class [mscorlib]System.Action::'.ctor'(object, native int)
	IL_011f:  callvirt instance void class MadCat.Worker::Post(class [mscorlib]System.Action)
	IL_0124:  br.s IL_012b

	IL_0126:  call void class [System.Windows.Forms]System.Windows.Forms.Application::DoEvents()
	IL_012b:  ldloc.0 
	IL_012c:  ldfld class [mscorlib]System.Threading.ManualResetEvent MadCat.MainForm/'<>c__DisplayClass72_0'::done
	IL_0131:  ldc.i4.s 0x32
	IL_0133:  callvirt instance bool class [mscorlib]System.Threading.WaitHandle::WaitOne(int32)
	IL_0138:  brfalse.s IL_0126

	IL_013a:  ldarg.0 
	IL_013b:  call class [System.Windows.Forms]System.Windows.Forms.Cursor class [System.Windows.Forms]System.Windows.Forms.Cursors::get_Default()
	IL_0140:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Cursor(class [System.Windows.Forms]System.Windows.Forms.Cursor)
	IL_0145:  ldloc.0 
	IL_0146:  ldfld string MadCat.MainForm/'<>c__DisplayClass72_0'::err
	IL_014b:  brfalse.s IL_017f

	IL_014d:  ldarg.0 
	IL_014e:  call instance bool class [System.Windows.Forms]System.Windows.Forms.Control::get_Visible()
	IL_0153:  brfalse.s IL_0158

	IL_0155:  ldarg.0 
	IL_0156:  br.s IL_0159

	IL_0158:  ldnull 
	IL_0159:  ldstr bytearray (
	4e 00 e3 00 6f 00 20 00 64 00 65 00 75 00 20 00  // N...o. .d.e.u. .
	70 00 61 00 72 00 61 00 20 00 67 00 72 00 61 00  // p.a.r.a. .g.r.a.
	76 00 61 00 72 00 20 00 6f 00 20 00 73 00 6c 00  // v.a.r. .o. .s.l.
	6f 00 74 00 20 00 64 00 65 00 20 00 69 00 6e 00  // o.t. .d.e. .i.n.
	ed 00 63 00 69 00 6f 00 3a 00 20 00 01 )         // ..c.i.o.:. ..
		  call string class MadCat.X::T(string)
	
	IL_015e:  ldloc.0 
	IL_015f:  ldfld string MadCat.MainForm/'<>c__DisplayClass72_0'::err
	IL_0164:  ldstr "\n\nSair assim mesmo?"
		  call string class MadCat.X::T(string)
	IL_0169:  call string string::Concat(string, string, string)
	IL_016e:  ldstr "MadCatEQ Seletor de Slots"
		  call string class MadCat.X::T(string)
	IL_0173:  ldc.i4.4 
	IL_0174:  ldc.i4.s 0x30
	IL_0176:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxButtons, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxIcon)
	IL_017b:  ldc.i4.6 
	IL_017c:  beq.s IL_017f

	IL_017e:  ret 
	IL_017f:  ldarg.0 
	IL_0180:  ldc.i4.1 
	IL_0181:  stfld bool MadCat.MainForm::exiting
	IL_0186:  ldarg.0 
	IL_0187:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::Close()
	IL_018c:  ret 
    } // end of method MainForm::ExitApp

    // method line 115
    .method private hidebysig 
           instance default string SetBoot ()  cil managed 
    {
        	// Code size 809 (0x329)
	.maxstack 6
	.locals init (
		class MadCat.MainForm/'<>c__DisplayClass73_0'	V_0,
		class MadCat.DevProfile	V_1,
		class [mscorlib]System.Func`2<unsigned int32, unsigned int32>	V_2,
		int32	V_3,
		class [mscorlib]System.Func`2<int32, bool>	V_4,
		class [mscorlib]System.Action`1<int32>	V_5,
		int32	V_6,
		unsigned int32	V_7,
		unsigned int32	V_8,
		unsigned int32	V_9,
		unsigned int32	V_10,
		unsigned int32	V_11,
		int32	V_12,
		int32	V_13,
		unsigned int32	V_14)
	IL_0000:  newobj instance void class MadCat.MainForm/'<>c__DisplayClass73_0'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  stfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass73_0'::'<>4__this'
	IL_000d:  ldarg.0 
	IL_000e:  ldfld class MadCat.Dac MadCat.MainForm::dac
	IL_0013:  callvirt instance bool class MadCat.Dac::get_IsOpen()
	IL_0018:  brtrue.s IL_002d

	IL_001a:  ldarg.0 
	IL_001b:  ldfld class MadCat.Dac MadCat.MainForm::dac
	IL_0020:  callvirt instance bool class MadCat.Dac::TryOpen()
	IL_0025:  brtrue.s IL_002d

	IL_0027:  ldstr bytearray (
	44 00 41 00 43 00 20 00 6e 00 e3 00 6f 00 20 00  // D.A.C. .n...o. .
	65 00 6e 00 63 00 6f 00 6e 00 74 00 72 00 61 00  // e.n.c.o.n.t.r.a.
	64 00 61 00 01 )                                 // d.a..
		  call string class MadCat.X::T(string)
	
	IL_002c:  ret 
	IL_002d:  ldarg.0 
	IL_002e:  ldfld class MadCat.Dac MadCat.MainForm::dac
	IL_0033:  ldfld class MadCat.DevProfile MadCat.Dac::P
	IL_0038:  stloc.1 
	IL_0039:  ldloc.0 
	IL_003a:  ldftn instance unsigned int32 class MadCat.MainForm/'<>c__DisplayClass73_0'::'<SetBoot>b__0'(unsigned int32)
	IL_0040:  newobj instance void class [mscorlib]System.Func`2<unsigned int32, unsigned int32>::'.ctor'(object, native int)
	IL_0045:  stloc.2 
	IL_0046:  ldloc.0 
	IL_0047:  ldloc.0 
	IL_0048:  ldftn instance unsigned int32 class MadCat.MainForm/'<>c__DisplayClass73_0'::'<SetBoot>b__1'(unsigned int32)
	IL_004e:  newobj instance void class [mscorlib]System.Func`2<unsigned int32, unsigned int32>::'.ctor'(object, native int)
	IL_0053:  stfld class [mscorlib]System.Func`2<unsigned int32,unsigned int32> MadCat.MainForm/'<>c__DisplayClass73_0'::rd
	IL_0058:  ldloc.0 
	IL_0059:  ldloc.0 
	IL_005a:  ldftn instance void class MadCat.MainForm/'<>c__DisplayClass73_0'::'<SetBoot>b__2'(unsigned int32, unsigned int32)
	IL_0060:  newobj instance void class [mscorlib]System.Action`2<unsigned int32, unsigned int32>::'.ctor'(object, native int)
	IL_0065:  stfld class [mscorlib]System.Action`2<unsigned int32,unsigned int32> MadCat.MainForm/'<>c__DisplayClass73_0'::wr
	IL_006a:  ldloc.2 
	IL_006b:  ldloc.1 
	IL_006c:  ldfld unsigned int32 MadCat.DevProfile::RamMode
	IL_0071:  callvirt instance !1 class [mscorlib]System.Func`2<unsigned int32, unsigned int32>::Invoke(!0)
	IL_0076:  ldc.i4 255
	IL_007b:  and 
	IL_007c:  stloc.3 
	IL_007d:  ldloc.3 
	IL_007e:  ldc.i4.3 
	IL_007f:  ble.s IL_0087

	IL_0081:  ldstr bytearray (
	6d 00 6f 00 64 00 6f 00 20 00 69 00 6e 00 76 00  // m.o.d.o. .i.n.v.
	e1 00 6c 00 69 00 64 00 6f 00 01 )               // ..l.i.d.o..
		  call string class MadCat.X::T(string)
	
	IL_0086:  ret 
	IL_0087:  ldloc.0 
	IL_0088:  ldc.i4.s 0x28
	IL_008a:  newarr [mscorlib]System.UInt32
	IL_008f:  stfld unsigned int32[] MadCat.MainForm/'<>c__DisplayClass73_0'::sw
	IL_0094:  ldloc.2 
	IL_0095:  ldc.i4 533504
	IL_009a:  callvirt instance !1 class [mscorlib]System.Func`2<unsigned int32, unsigned int32>::Invoke(!0)
	IL_009f:  ldc.i4 827409229
	IL_00a4:  bne.un.s IL_00e6

	IL_00a6:  ldloc.0 
	IL_00a7:  ldloc.2 
	IL_00a8:  ldc.i4 533508
	IL_00ad:  callvirt instance !1 class [mscorlib]System.Func`2<unsigned int32, unsigned int32>::Invoke(!0)
	IL_00b2:  stfld unsigned int32 MadCat.MainForm/'<>c__DisplayClass73_0'::sgt
	IL_00b7:  ldc.i4.0 
	IL_00b8:  stloc.s 8
	IL_00ba:  br.s IL_00db

	IL_00bc:  ldloc.0 
	IL_00bd:  ldfld unsigned int32[] MadCat.MainForm/'<>c__DisplayClass73_0'::sw
	IL_00c2:  ldloc.s 8
	IL_00c4:  ldloc.2 
	IL_00c5:  ldc.i4 533512
	IL_00ca:  ldc.i4.4 
	IL_00cb:  ldloc.s 8
	IL_00cd:  mul 
	IL_00ce:  add 
	IL_00cf:  callvirt instance !1 class [mscorlib]System.Func`2<unsigned int32, unsigned int32>::Invoke(!0)
	IL_00d4:  stelem.i4 
	IL_00d5:  ldloc.s 8
	IL_00d7:  ldc.i4.1 
	IL_00d8:  add 
	IL_00d9:  stloc.s 8
	IL_00db:  ldloc.s 8
	IL_00dd:  ldc.i4.s 0x28
	IL_00df:  blt.un.s IL_00bc

	IL_00e1:  br IL_016a

	IL_00e6:  ldloc.0 
	IL_00e7:  ldloc.2 
	IL_00e8:  ldloc.1 
	IL_00e9:  ldfld unsigned int32 MadCat.DevProfile::FlGt
	IL_00ee:  callvirt instance !1 class [mscorlib]System.Func`2<unsigned int32, unsigned int32>::Invoke(!0)
	IL_00f3:  stfld unsigned int32 MadCat.MainForm/'<>c__DisplayClass73_0'::sgt
	IL_00f8:  ldc.i4.0 
	IL_00f9:  stloc.s 9
	IL_00fb:  br.s IL_011d

	IL_00fd:  ldloc.0 
	IL_00fe:  ldfld unsigned int32[] MadCat.MainForm/'<>c__DisplayClass73_0'::sw
	IL_0103:  ldloc.s 9
	IL_0105:  ldloc.2 
	IL_0106:  ldloc.1 
	IL_0107:  ldfld unsigned int32 MadCat.DevProfile::FlPre
	IL_010c:  ldc.i4.4 
	IL_010d:  ldloc.s 9
	IL_010f:  mul 
	IL_0110:  add 
	IL_0111:  callvirt instance !1 class [mscorlib]System.Func`2<unsigned int32, unsigned int32>::Invoke(!0)
	IL_0116:  stelem.i4 
	IL_0117:  ldloc.s 9
	IL_0119:  ldc.i4.1 
	IL_011a:  add 
	IL_011b:  stloc.s 9
	IL_011d:  ldloc.s 9
	IL_011f:  ldc.i4.s 0x28
	IL_0121:  blt.un.s IL_00fd

	IL_0123:  ldloc.1 
	IL_0124:  ldfld bool MadCat.DevProfile::RedQuirk
	IL_0129:  brfalse.s IL_016a

	IL_012b:  ldloc.2 
	IL_012c:  ldc.i4 532480
	IL_0131:  callvirt instance !1 class [mscorlib]System.Func`2<unsigned int32, unsigned int32>::Invoke(!0)
	IL_0136:  ldc.i4 977749330
	IL_013b:  bne.un.s IL_016a

	IL_013d:  ldc.i4.0 
	IL_013e:  stloc.s 10
	IL_0140:  br.s IL_0164

	IL_0142:  ldloc.0 
	IL_0143:  ldfld unsigned int32[] MadCat.MainForm/'<>c__DisplayClass73_0'::sw
	IL_0148:  ldc.i4.s 0x1e
	IL_014a:  ldloc.s 10
	IL_014c:  add 
	IL_014d:  ldloc.2 
	IL_014e:  ldc.i4 532632
	IL_0153:  ldc.i4.4 
	IL_0154:  ldloc.s 10
	IL_0156:  mul 
	IL_0157:  add 
	IL_0158:  callvirt instance !1 class [mscorlib]System.Func`2<unsigned int32, unsigned int32>::Invoke(!0)
	IL_015d:  stelem.i4 
	IL_015e:  ldloc.s 10
	IL_0160:  ldc.i4.1 
	IL_0161:  add 
	IL_0162:  stloc.s 10
	IL_0164:  ldloc.s 10
	IL_0166:  ldc.i4.s 0x0a
	IL_0168:  blt.un.s IL_0142

	IL_016a:  ldloc.0 
	IL_016b:  ldloc.2 
	IL_016c:  ldloc.1 
	IL_016d:  ldfld unsigned int32 MadCat.DevProfile::RamGt
	IL_0172:  callvirt instance !1 class [mscorlib]System.Func`2<unsigned int32, unsigned int32>::Invoke(!0)
	IL_0177:  stfld unsigned int32 MadCat.MainForm/'<>c__DisplayClass73_0'::gt
	IL_017c:  ldloc.0 
	IL_017d:  ldc.i4.s 0x28
	IL_017f:  newarr [mscorlib]System.UInt32
	IL_0184:  stfld unsigned int32[] MadCat.MainForm/'<>c__DisplayClass73_0'::rw
	IL_0189:  ldc.i4.0 
	IL_018a:  stloc.s 11
	IL_018c:  br.s IL_01ae

	IL_018e:  ldloc.0 
	IL_018f:  ldfld unsigned int32[] MadCat.MainForm/'<>c__DisplayClass73_0'::rw
	IL_0194:  ldloc.s 11
	IL_0196:  ldloc.2 
	IL_0197:  ldloc.1 
	IL_0198:  ldfld unsigned int32 MadCat.DevProfile::RamPre
	IL_019d:  ldc.i4.4 
	IL_019e:  ldloc.s 11
	IL_01a0:  mul 
	IL_01a1:  add 
	IL_01a2:  callvirt instance !1 class [mscorlib]System.Func`2<unsigned int32, unsigned int32>::Invoke(!0)
	IL_01a7:  stelem.i4 
	IL_01a8:  ldloc.s 11
	IL_01aa:  ldc.i4.1 
	IL_01ab:  add 
	IL_01ac:  stloc.s 11
	IL_01ae:  ldloc.s 11
	IL_01b0:  ldc.i4.s 0x28
	IL_01b2:  blt.un.s IL_018e

	IL_01b4:  ldloc.0 
	IL_01b5:  ldftn instance bool class MadCat.MainForm/'<>c__DisplayClass73_0'::'<SetBoot>b__3'(int32)
	IL_01bb:  newobj instance void class [mscorlib]System.Func`2<int32, bool>::'.ctor'(object, native int)
	IL_01c0:  stloc.s 4
	IL_01c2:  ldloc.0 
	IL_01c3:  ldc.i4.0 
	IL_01c4:  stfld bool MadCat.MainForm/'<>c__DisplayClass73_0'::enOk
	IL_01c9:  ldloc.0 
	IL_01ca:  ldftn instance void class MadCat.MainForm/'<>c__DisplayClass73_0'::'<SetBoot>b__4'(int32)
	IL_01d0:  newobj instance void class [mscorlib]System.Action`1<int32>::'.ctor'(object, native int)
	IL_01d5:  stloc.s 5
	IL_01d7:  ldloc.3 
	IL_01d8:  stloc.s 6
	IL_01da:  ldc.i4.0 
	IL_01db:  stloc.s 12
	IL_01dd:  br.s IL_021e

	IL_01df:  ldloc.s 12
	IL_01e1:  ldloc.3 
	IL_01e2:  beq.s IL_0218

	IL_01e4:  ldloc.s 4
	IL_01e6:  ldloc.s 12
	IL_01e8:  callvirt instance !1 class [mscorlib]System.Func`2<int32, bool>::Invoke(!0)
	IL_01ed:  brtrue.s IL_0218

	IL_01ef:  ldloc.0 
	IL_01f0:  ldfld class [mscorlib]System.Action`2<unsigned int32,unsigned int32> MadCat.MainForm/'<>c__DisplayClass73_0'::wr
	IL_01f5:  ldc.i4 240
	IL_01fa:  ldloc.s 12
	IL_01fc:  callvirt instance void class [mscorlib]System.Action`2<unsigned int32, unsigned int32>::Invoke(!0, !1)
	IL_0201:  ldloc.s 12
	IL_0203:  stloc.s 6
	IL_0205:  ldc.i4 400
	IL_020a:  call void class [mscorlib]System.Threading.Thread::Sleep(int32)
	IL_020f:  ldloc.s 5
	IL_0211:  ldloc.s 12
	IL_0213:  callvirt instance void class [mscorlib]System.Action`1<int32>::Invoke(!0)
	IL_0218:  ldloc.s 12
	IL_021a:  ldc.i4.1 
	IL_021b:  add 
	IL_021c:  stloc.s 12
	IL_021e:  ldloc.s 12
	IL_0220:  ldc.i4.4 
	IL_0221:  blt.s IL_01df

	IL_0223:  ldloc.s 6
	IL_0225:  ldloc.3 
	IL_0226:  beq.s IL_0243

	IL_0228:  ldloc.0 
	IL_0229:  ldfld class [mscorlib]System.Action`2<unsigned int32,unsigned int32> MadCat.MainForm/'<>c__DisplayClass73_0'::wr
	IL_022e:  ldc.i4 240
	IL_0233:  ldloc.3 
	IL_0234:  callvirt instance void class [mscorlib]System.Action`2<unsigned int32, unsigned int32>::Invoke(!0, !1)
	IL_0239:  ldc.i4 400
	IL_023e:  call void class [mscorlib]System.Threading.Thread::Sleep(int32)
	IL_0243:  ldloc.s 4
	IL_0245:  ldloc.3 
	IL_0246:  callvirt instance !1 class [mscorlib]System.Func`2<int32, bool>::Invoke(!0)
	IL_024b:  brtrue.s IL_0255

	IL_024d:  ldloc.s 5
	IL_024f:  ldloc.3 
	IL_0250:  callvirt instance void class [mscorlib]System.Action`1<int32>::Invoke(!0)
	IL_0255:  ldloc.2 
	IL_0256:  ldloc.1 
	IL_0257:  ldfld unsigned int32 MadCat.DevProfile::RamMode
	IL_025c:  callvirt instance !1 class [mscorlib]System.Func`2<unsigned int32, unsigned int32>::Invoke(!0)
	IL_0261:  ldc.i4 255
	IL_0266:  and 
	IL_0267:  conv.u8 
	IL_0268:  ldloc.3 
	IL_0269:  conv.i8 
	IL_026a:  beq.s IL_0272

	IL_026c:  ldstr bytearray (
	61 00 20 00 44 00 41 00 43 00 20 00 6e 00 e3 00  // a. .D.A.C. .n...
	6f 00 20 00 66 00 69 00 63 00 6f 00 75 00 20 00  // o. .f.i.c.o.u. .
	6e 00 6f 00 20 00 73 00 6c 00 6f 00 74 00 20 00  // n.o. .s.l.o.t. .
	63 00 65 00 72 00 74 00 6f 00 3b 00 20 00 6e 00  // c.e.r.t.o.;. .n.
	61 00 64 00 61 00 20 00 66 00 6f 00 69 00 20 00  // a.d.a. .f.o.i. .
	67 00 72 00 61 00 76 00 61 00 64 00 6f 00 01 )   // g.r.a.v.a.d.o..
		  call string class MadCat.X::T(string)
	
	IL_0271:  ret 
	IL_0272:  ldloc.2 
	IL_0273:  ldloc.1 
	IL_0274:  ldfld unsigned int32 MadCat.DevProfile::RamGt
	IL_0279:  callvirt instance !1 class [mscorlib]System.Func`2<unsigned int32, unsigned int32>::Invoke(!0)
	IL_027e:  stloc.s 7
	IL_0280:  ldc.i4.0 
	IL_0281:  stloc.s 13
	IL_0283:  br.s IL_02b7

	IL_0285:  ldloc.s 7
	IL_0287:  ldc.i4.8 
	IL_0288:  ldloc.s 13
	IL_028a:  mul 
	IL_028b:  ldc.i4.s 0x1f
	IL_028d:  and 
	IL_028e:  shr.un 
	IL_028f:  ldc.i4 255
	IL_0294:  and 
	IL_0295:  ldloc.0 
	IL_0296:  ldfld unsigned int32 MadCat.MainForm/'<>c__DisplayClass73_0'::sgt
	IL_029b:  ldc.i4.8 
	IL_029c:  ldloc.s 13
	IL_029e:  mul 
	IL_029f:  ldc.i4.s 0x1f
	IL_02a1:  and 
	IL_02a2:  shr.un 
	IL_02a3:  ldc.i4 255
	IL_02a8:  and 
	IL_02a9:  beq.s IL_02b1

	IL_02ab:  ldstr bytearray (
	61 00 20 00 6d 00 65 00 6d 00 f3 00 72 00 69 00  // a. .m.e.m...r.i.
	61 00 20 00 64 00 61 00 20 00 44 00 41 00 43 00  // a. .d.a. .D.A.C.
	20 00 6e 00 e3 00 6f 00 20 00 62 00 61 00 74 00  //  .n...o. .b.a.t.
	65 00 75 00 3b 00 20 00 6e 00 61 00 64 00 61 00  // e.u.;. .n.a.d.a.
	20 00 66 00 6f 00 69 00 20 00 67 00 72 00 61 00  //  .f.o.i. .g.r.a.
	76 00 61 00 64 00 6f 00 01 )                     // v.a.d.o..
		  call string class MadCat.X::T(string)
	
	IL_02b0:  ret 
	IL_02b1:  ldloc.s 13
	IL_02b3:  ldc.i4.1 
	IL_02b4:  add 
	IL_02b5:  stloc.s 13
	IL_02b7:  ldloc.s 13
	IL_02b9:  ldc.i4.4 
	IL_02ba:  blt.s IL_0285

	IL_02bc:  ldc.i4.0 
	IL_02bd:  stloc.s 14
	IL_02bf:  br.s IL_02e9

	IL_02c1:  ldloc.2 
	IL_02c2:  ldloc.1 
	IL_02c3:  ldfld unsigned int32 MadCat.DevProfile::RamPre
	IL_02c8:  ldc.i4.4 
	IL_02c9:  ldloc.s 14
	IL_02cb:  mul 
	IL_02cc:  add 
	IL_02cd:  callvirt instance !1 class [mscorlib]System.Func`2<unsigned int32, unsigned int32>::Invoke(!0)
	IL_02d2:  ldloc.0 
	IL_02d3:  ldfld unsigned int32[] MadCat.MainForm/'<>c__DisplayClass73_0'::sw
	IL_02d8:  ldloc.s 14
	IL_02da:  ldelem.u4 
	IL_02db:  beq.s IL_02e3

	IL_02dd:  ldstr bytearray (
	61 00 20 00 6d 00 65 00 6d 00 f3 00 72 00 69 00  // a. .m.e.m...r.i.
	61 00 20 00 64 00 61 00 20 00 44 00 41 00 43 00  // a. .d.a. .D.A.C.
	20 00 6e 00 e3 00 6f 00 20 00 62 00 61 00 74 00  //  .n...o. .b.a.t.
	65 00 75 00 3b 00 20 00 6e 00 61 00 64 00 61 00  // e.u.;. .n.a.d.a.
	20 00 66 00 6f 00 69 00 20 00 67 00 72 00 61 00  //  .f.o.i. .g.r.a.
	76 00 61 00 64 00 6f 00 01 )                     // v.a.d.o..
		  call string class MadCat.X::T(string)
	
	IL_02e2:  ret 
	IL_02e3:  ldloc.s 14
	IL_02e5:  ldc.i4.1 
	IL_02e6:  add 
	IL_02e7:  stloc.s 14
	IL_02e9:  ldloc.s 14
	IL_02eb:  ldc.i4.s 0x28
	IL_02ed:  blt.un.s IL_02c1

	IL_02ef:  nop 
	.try { // 0
	  IL_02f0:  ldarg.0 
	  IL_02f1:  ldfld class MadCat.Dac MadCat.MainForm::dac
	  IL_02f6:  ldc.i4.0 
	  IL_02f7:  ldc.i4.s 0x53
	  IL_02f9:  ldc.i4.0 
	  IL_02fa:  callvirt instance unsigned int32 class MadCat.Dac::Xfer(unsigned int32, unsigned int8, unsigned int32)
	  IL_02ff:  pop 
	  IL_0300:  leave.s IL_0305

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_0302:  pop 
	  IL_0303:  leave.s IL_0305

	} // end handler 0
	IL_0305:  ldarg.0 
	IL_0306:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_030b:  ldloc.3 
	IL_030c:  stfld int32 MadCat.Config::Boot
	IL_0311:  ldarg.0 
	IL_0312:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_0317:  callvirt instance void class MadCat.Config::Save()
	IL_031c:  ldarg.0 
	IL_031d:  ldfld class MadCat.Dac MadCat.MainForm::dac
	IL_0322:  callvirt instance void class MadCat.Dac::Close()
	IL_0327:  ldnull 
	IL_0328:  ret 
    } // end of method MainForm::SetBoot

    // method line 116
    .method family virtual hidebysig 
           instance default void OnFormClosing (class [System.Windows.Forms]System.Windows.Forms.FormClosingEventArgs e)  cil managed 
    {
        	// Code size 179 (0xb3)
	.maxstack 5
	.locals init (
		valuetype [System.Drawing]System.Drawing.Point	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld bool MadCat.MainForm::exiting
	IL_0006:  brtrue.s IL_0049

	IL_0008:  ldarg.1 
	IL_0009:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.CloseReason class [System.Windows.Forms]System.Windows.Forms.FormClosingEventArgs::get_CloseReason()
	IL_000e:  ldc.i4.3 
	IL_000f:  bne.un.s IL_0049

	IL_0011:  ldarg.1 
	IL_0012:  ldc.i4.1 
	IL_0013:  callvirt instance void class [System]System.ComponentModel.CancelEventArgs::set_Cancel(bool)
	IL_0018:  ldarg.0 
	IL_0019:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Hide()
	IL_001e:  ldarg.0 
	IL_001f:  ldfld bool MadCat.MainForm::hideNoticeShown
	IL_0024:  brtrue.s IL_0048

	IL_0026:  ldarg.0 
	IL_0027:  ldc.i4.1 
	IL_0028:  stfld bool MadCat.MainForm::hideNoticeShown
	IL_002d:  ldarg.0 
	IL_002e:  ldfld class [System.Windows.Forms]System.Windows.Forms.NotifyIcon MadCat.MainForm::tray
	IL_0033:  ldc.i4 2500
	IL_0038:  ldstr "MadCatEQ Seletor de Slots"
		  call string class MadCat.X::T(string)
	IL_003d:  ldstr "Continua na bandeja. Os atalhos seguem ativos."
		  call string class MadCat.X::T(string)
	IL_0042:  ldc.i4.1 
	IL_0043:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.NotifyIcon::ShowBalloonTip(int32, string, string, valuetype [System.Windows.Forms]System.Windows.Forms.ToolTipIcon)
	IL_0048:  ret 
	IL_0049:  ldarg.0 
	IL_004a:  call instance valuetype [System.Windows.Forms]System.Windows.Forms.FormWindowState class [System.Windows.Forms]System.Windows.Forms.Form::get_WindowState()
	IL_004f:  brtrue.s IL_0083

	IL_0051:  ldarg.0 
	IL_0052:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_0057:  ldarg.0 
	IL_0058:  call instance valuetype [System.Drawing]System.Drawing.Point class [System.Windows.Forms]System.Windows.Forms.Form::get_Location()
	IL_005d:  stloc.0 
	IL_005e:  ldloca.s 0
	IL_0060:  call instance int32 valuetype [System.Drawing]System.Drawing.Point::get_X()
	IL_0065:  stfld int32 MadCat.Config::X
	IL_006a:  ldarg.0 
	IL_006b:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_0070:  ldarg.0 
	IL_0071:  call instance valuetype [System.Drawing]System.Drawing.Point class [System.Windows.Forms]System.Windows.Forms.Form::get_Location()
	IL_0076:  stloc.0 
	IL_0077:  ldloca.s 0
	IL_0079:  call instance int32 valuetype [System.Drawing]System.Drawing.Point::get_Y()
	IL_007e:  stfld int32 MadCat.Config::Y
	IL_0083:  ldarg.0 
	IL_0084:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_0089:  callvirt instance void class MadCat.Config::Save()
	IL_008e:  ldarg.0 
	IL_008f:  call instance void class MadCat.MainForm::UnregisterAll()
	IL_0094:  ldarg.0 
	IL_0095:  ldfld class [System.Windows.Forms]System.Windows.Forms.NotifyIcon MadCat.MainForm::tray
	IL_009a:  ldc.i4.0 
	IL_009b:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.NotifyIcon::set_Visible(bool)
	IL_00a0:  ldarg.0 
	IL_00a1:  ldfld class MadCat.Dac MadCat.MainForm::dac
	IL_00a6:  callvirt instance void class MadCat.Dac::Close()
	IL_00ab:  ldarg.0 
	IL_00ac:  ldarg.1 
	IL_00ad:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::OnFormClosing(class [System.Windows.Forms]System.Windows.Forms.FormClosingEventArgs)
	IL_00b2:  ret 
    } // end of method MainForm::OnFormClosing

    // method line 117
    .method family virtual hidebysig 
           instance default void OnLocationChanged (class [mscorlib]System.EventArgs e)  cil managed 
    {
        	// Code size 74 (0x4a)
	.maxstack 2
	.locals init (
		valuetype [System.Drawing]System.Drawing.Point	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::OnLocationChanged(class [mscorlib]System.EventArgs)
	IL_0007:  ldarg.0 
	IL_0008:  call instance bool class [System.Windows.Forms]System.Windows.Forms.Control::get_Visible()
	IL_000d:  brfalse.s IL_0049

	IL_000f:  ldarg.0 
	IL_0010:  call instance valuetype [System.Windows.Forms]System.Windows.Forms.FormWindowState class [System.Windows.Forms]System.Windows.Forms.Form::get_WindowState()
	IL_0015:  brtrue.s IL_0049

	IL_0017:  ldarg.0 
	IL_0018:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_001d:  ldarg.0 
	IL_001e:  call instance valuetype [System.Drawing]System.Drawing.Point class [System.Windows.Forms]System.Windows.Forms.Form::get_Location()
	IL_0023:  stloc.0 
	IL_0024:  ldloca.s 0
	IL_0026:  call instance int32 valuetype [System.Drawing]System.Drawing.Point::get_X()
	IL_002b:  stfld int32 MadCat.Config::X
	IL_0030:  ldarg.0 
	IL_0031:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_0036:  ldarg.0 
	IL_0037:  call instance valuetype [System.Drawing]System.Drawing.Point class [System.Windows.Forms]System.Windows.Forms.Form::get_Location()
	IL_003c:  stloc.0 
	IL_003d:  ldloca.s 0
	IL_003f:  call instance int32 valuetype [System.Drawing]System.Drawing.Point::get_Y()
	IL_0044:  stfld int32 MadCat.Config::Y
	IL_0049:  ret 
    } // end of method MainForm::OnLocationChanged

    // method line 118
    .method private hidebysig 
           instance default int32 HitTest (valuetype [System.Drawing]System.Drawing.Point p)  cil managed 
    {
        	// Code size 177 (0xb1)
	.maxstack 4
	.locals init (
		int32	V_0,
		valuetype [System.Drawing]System.Drawing.RectangleF	V_1)
	IL_0000:  ldc.i4.0 
	IL_0001:  stloc.0 
	IL_0002:  br.s IL_0023

	IL_0004:  ldarg.0 
	IL_0005:  ldfld valuetype [System.Drawing]System.Drawing.RectangleF[] MadCat.MainForm::rRow
	IL_000a:  ldloc.0 
	IL_000b:  ldelema [System.Drawing]System.Drawing.RectangleF
	IL_0010:  ldarg.1 
	IL_0011:  call valuetype [System.Drawing]System.Drawing.PointF valuetype [System.Drawing]System.Drawing.Point::op_Implicit(valuetype [System.Drawing]System.Drawing.Point)
	IL_0016:  call instance bool valuetype [System.Drawing]System.Drawing.RectangleF::Contains(valuetype [System.Drawing]System.Drawing.PointF)
	IL_001b:  brfalse.s IL_001f

	IL_001d:  ldloc.0 
	IL_001e:  ret 
	IL_001f:  ldloc.0 
	IL_0020:  ldc.i4.1 
	IL_0021:  add 
	IL_0022:  stloc.0 
	IL_0023:  ldloc.0 
	IL_0024:  ldc.i4.4 
	IL_0025:  blt.s IL_0004

	IL_0027:  ldarg.0 
	IL_0028:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rSun
	IL_002d:  ldarg.1 
	IL_002e:  call valuetype [System.Drawing]System.Drawing.PointF valuetype [System.Drawing]System.Drawing.Point::op_Implicit(valuetype [System.Drawing]System.Drawing.Point)
	IL_0033:  call instance bool valuetype [System.Drawing]System.Drawing.RectangleF::Contains(valuetype [System.Drawing]System.Drawing.PointF)
	IL_0038:  brfalse.s IL_003d

	IL_003a:  ldc.i4.s 0x0a
	IL_003c:  ret 
	IL_003d:  ldarg.0 
	IL_003e:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rMoon
	IL_0043:  ldarg.1 
	IL_0044:  call valuetype [System.Drawing]System.Drawing.PointF valuetype [System.Drawing]System.Drawing.Point::op_Implicit(valuetype [System.Drawing]System.Drawing.Point)
	IL_0049:  call instance bool valuetype [System.Drawing]System.Drawing.RectangleF::Contains(valuetype [System.Drawing]System.Drawing.PointF)
	IL_004e:  brfalse.s IL_0053

	IL_0050:  ldc.i4.s 0x0b
	IL_0052:  ret 
	IL_0053:  ldarg.0 
	IL_0054:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rGear
	IL_0059:  ldarg.1 
	IL_005a:  call valuetype [System.Drawing]System.Drawing.PointF valuetype [System.Drawing]System.Drawing.Point::op_Implicit(valuetype [System.Drawing]System.Drawing.Point)
	IL_005f:  call instance bool valuetype [System.Drawing]System.Drawing.RectangleF::Contains(valuetype [System.Drawing]System.Drawing.PointF)
	IL_0064:  brfalse.s IL_0069

	IL_0066:  ldc.i4.s 0x0c
	IL_0068:  ret 
	IL_0069:  ldarg.0 
	IL_006a:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rCat
	IL_006f:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_0074:  ldarg.0 
	IL_0075:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rCat
	IL_007a:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_007f:  ldc.r4 170.
	IL_0084:  ldarg.0 
	IL_0085:  ldfld float32 MadCat.MainForm::S
	IL_008a:  mul 
	IL_008b:  ldarg.0 
	IL_008c:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rCat
	IL_0091:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Height()
	IL_0096:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_009b:  stloc.1 
	IL_009c:  ldloca.s 1
	IL_009e:  ldarg.1 
	IL_009f:  call valuetype [System.Drawing]System.Drawing.PointF valuetype [System.Drawing]System.Drawing.Point::op_Implicit(valuetype [System.Drawing]System.Drawing.Point)
	IL_00a4:  call instance bool valuetype [System.Drawing]System.Drawing.RectangleF::Contains(valuetype [System.Drawing]System.Drawing.PointF)
	IL_00a9:  brfalse.s IL_00ae

	IL_00ab:  ldc.i4.s 0x0d
	IL_00ad:  ret 
	IL_00ae:  ldc.i4.s 0xffffff9d
	IL_00b0:  ret 
    } // end of method MainForm::HitTest

    // method line 119
    .method family virtual hidebysig 
           instance default void OnMouseMove (class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e)  cil managed 
    {
        	// Code size 267 (0x10b)
	.maxstack 7
	.locals init (
		int32	V_0,
		string	V_1)
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  callvirt instance valuetype [System.Drawing]System.Drawing.Point class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs::get_Location()
	IL_0007:  call instance int32 class MadCat.MainForm::HitTest(valuetype [System.Drawing]System.Drawing.Point)
	IL_000c:  stloc.0 
	IL_000d:  ldloc.0 
	IL_000e:  ldarg.0 
	IL_000f:  ldfld int32 MadCat.MainForm::hover
	IL_0014:  bne.un.s IL_0017

	IL_0016:  ret 
	IL_0017:  ldarg.0 
	IL_0018:  ldloc.0 
	IL_0019:  stfld int32 MadCat.MainForm::hover
	IL_001e:  ldarg.0 
	IL_001f:  ldloc.0 
	IL_0020:  ldc.i4.s 0xffffff9d
	IL_0022:  bne.un.s IL_002b

	IL_0024:  call class [System.Windows.Forms]System.Windows.Forms.Cursor class [System.Windows.Forms]System.Windows.Forms.Cursors::get_Default()
	IL_0029:  br.s IL_0030

	IL_002b:  call class [System.Windows.Forms]System.Windows.Forms.Cursor class [System.Windows.Forms]System.Windows.Forms.Cursors::get_Hand()
	IL_0030:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Cursor(class [System.Windows.Forms]System.Windows.Forms.Cursor)
	IL_0035:  ldarg.0 
	IL_0036:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_003b:  ldnull 
	IL_003c:  stloc.1 
	IL_003d:  ldloc.0 
	IL_003e:  ldc.i4.0 
	IL_003f:  blt IL_00c4

	IL_0044:  ldloc.0 
	IL_0045:  ldc.i4.4 
	IL_0046:  bge.s IL_00c4

	IL_0048:  ldc.i4.6 
	IL_0049:  newarr [mscorlib]System.String
	IL_004e:  dup 
	IL_004f:  ldc.i4.0 
	IL_0050:  ldstr "Ativar o slot "
		  call string class MadCat.X::T(string)
	IL_0055:  stelem.ref 
	IL_0056:  dup 
	IL_0057:  ldc.i4.1 
	IL_0058:  ldsfld string[] MadCat.K::SK
	IL_005d:  ldloc.0 
	IL_005e:  ldelem.ref 
	IL_005f:  stelem.ref 
	IL_0060:  dup 
	IL_0061:  ldc.i4.2 
	IL_0062:  ldstr " ("
	IL_0067:  stelem.ref 
	IL_0068:  dup 
	IL_0069:  ldc.i4.3 
	IL_006a:  ldsfld string[] MadCat.K::SN
	IL_006f:  ldloc.0 
	IL_0070:  ldelem.ref 
		  call string class MadCat.X::T(string)
	IL_0071:  stelem.ref 
	IL_0072:  dup 
	IL_0073:  ldc.i4.4 
	IL_0074:  ldstr ")"
	IL_0079:  stelem.ref 
	IL_007a:  dup 
	IL_007b:  ldc.i4.5 
	IL_007c:  ldarg.0 
	IL_007d:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_0082:  ldfld int32[] MadCat.Config::Vks
	IL_0087:  ldloc.0 
	IL_0088:  ldelem.i4 
	IL_0089:  brfalse.s IL_00b6

	IL_008b:  ldstr "\nAtalho: "
		  call string class MadCat.X::T(string)
	IL_0090:  ldarg.0 
	IL_0091:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_0096:  ldfld int32[] MadCat.Config::Mods
	IL_009b:  ldloc.0 
	IL_009c:  ldelem.i4 
	IL_009d:  ldarg.0 
	IL_009e:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_00a3:  ldfld int32[] MadCat.Config::Vks
	IL_00a8:  ldloc.0 
	IL_00a9:  ldelem.i4 
	IL_00aa:  call string class MadCat.Config::KeyText(int32, int32)
	IL_00af:  call string string::Concat(string, string)
	IL_00b4:  br.s IL_00bb

	IL_00b6:  ldsfld string [mscorlib]System.String::Empty
	IL_00bb:  stelem.ref 
	IL_00bc:  call string string::Concat(string[])
	IL_00c1:  stloc.1 
	IL_00c2:  br.s IL_00fd

	IL_00c4:  ldloc.0 
	IL_00c5:  ldc.i4.s 0x0a
	IL_00c7:  sub 
	IL_00c8:  switch (
	  IL_00df,
	  IL_00e7,
	  IL_00ef,
	  IL_00f7)
	IL_00dd:  br.s IL_00fd

	IL_00df:  ldstr "Modo claro"
		  call string class MadCat.X::T(string)
	IL_00e4:  stloc.1 
	IL_00e5:  br.s IL_00fd

	IL_00e7:  ldstr "Modo escuro"
		  call string class MadCat.X::T(string)
	IL_00ec:  stloc.1 
	IL_00ed:  br.s IL_00fd

	IL_00ef:  ldstr bytearray (
	43 00 6f 00 6e 00 66 00 69 00 67 00 75 00 72 00  // C.o.n.f.i.g.u.r.
	61 00 e7 00 f5 00 65 00 73 00 20 00 28 00 61 00  // a.....e.s. .(.a.
	74 00 61 00 6c 00 68 00 6f 00 73 00 20 00 65 00  // t.a.l.h.o.s. .e.
	20 00 61 00 6f 00 20 00 73 00 61 00 69 00 72 00  //  .a.o. .s.a.i.r.
	29 00 01 )                                       // )..
		  call string class MadCat.X::T(string)
	
	IL_00f4:  stloc.1 
	IL_00f5:  br.s IL_00fd

	IL_00f7:  ldstr "Abrir o MadCatEQ para editar os presets"
		  call string class MadCat.X::T(string)
	IL_00fc:  stloc.1 
	IL_00fd:  ldarg.0 
	IL_00fe:  ldfld class [System.Windows.Forms]System.Windows.Forms.ToolTip MadCat.MainForm::tip
	IL_0103:  ldarg.0 
	IL_0104:  ldloc.1 
	IL_0105:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::SetToolTip(class [System.Windows.Forms]System.Windows.Forms.Control, string)
	IL_010a:  ret 
    } // end of method MainForm::OnMouseMove

    // method line 120
    .method family virtual hidebysig 
           instance default void OnMouseLeave (class [mscorlib]System.EventArgs e)  cil managed 
    {
        	// Code size 46 (0x2e)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::OnMouseLeave(class [mscorlib]System.EventArgs)
	IL_0007:  ldarg.0 
	IL_0008:  ldc.i4.s 0xffffff9d
	IL_000a:  stfld int32 MadCat.MainForm::hover
	IL_000f:  ldarg.0 
	IL_0010:  call class [System.Windows.Forms]System.Windows.Forms.Cursor class [System.Windows.Forms]System.Windows.Forms.Cursors::get_Default()
	IL_0015:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Cursor(class [System.Windows.Forms]System.Windows.Forms.Cursor)
	IL_001a:  ldarg.0 
	IL_001b:  ldfld class [System.Windows.Forms]System.Windows.Forms.ToolTip MadCat.MainForm::tip
	IL_0020:  ldarg.0 
	IL_0021:  ldnull 
	IL_0022:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::SetToolTip(class [System.Windows.Forms]System.Windows.Forms.Control, string)
	IL_0027:  ldarg.0 
	IL_0028:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_002d:  ret 
    } // end of method MainForm::OnMouseLeave

    // method line 121
    .method family virtual hidebysig 
           instance default void OnMouseClick (class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e)  cil managed 
    {
        	// Code size 152 (0x98)
	.maxstack 3
	.locals init (
		int32	V_0)
	IL_0000:  ldarg.1 
	IL_0001:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.MouseButtons class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs::get_Button()
	IL_0006:  ldc.i4 1048576
	IL_000b:  beq.s IL_000e

	IL_000d:  ret 
	IL_000e:  ldarg.0 
	IL_000f:  ldarg.1 
	IL_0010:  callvirt instance valuetype [System.Drawing]System.Drawing.Point class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs::get_Location()
	IL_0015:  call instance int32 class MadCat.MainForm::HitTest(valuetype [System.Drawing]System.Drawing.Point)
	IL_001a:  stloc.0 
	IL_001b:  ldloc.0 
	IL_001c:  ldc.i4.0 
	IL_001d:  blt.s IL_002c

	IL_001f:  ldloc.0 
	IL_0020:  ldc.i4.4 
	IL_0021:  bge.s IL_002c

	IL_0023:  ldarg.0 
	IL_0024:  ldloc.0 
	IL_0025:  ldc.i4.0 
	IL_0026:  call instance void class MadCat.MainForm::Select(int32, bool)
	IL_002b:  ret 
	IL_002c:  ldloc.0 
	IL_002d:  ldc.i4.s 0x0a
	IL_002f:  sub 
	IL_0030:  switch (
	  IL_0046,
	  IL_0068,
	  IL_008a,
	  IL_0091)
	IL_0045:  ret 
	IL_0046:  ldarg.0 
	IL_0047:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_004c:  ldstr "light"
	IL_0051:  stfld string MadCat.Config::Theme
	IL_0056:  ldarg.0 
	IL_0057:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_005c:  callvirt instance void class MadCat.Config::Save()
	IL_0061:  ldarg.0 
	IL_0062:  call instance void class MadCat.MainForm::ApplyTheme()
	IL_0067:  ret 
	IL_0068:  ldarg.0 
	IL_0069:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_006e:  ldstr "dark"
	IL_0073:  stfld string MadCat.Config::Theme
	IL_0078:  ldarg.0 
	IL_0079:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_007e:  callvirt instance void class MadCat.Config::Save()
	IL_0083:  ldarg.0 
	IL_0084:  call instance void class MadCat.MainForm::ApplyTheme()
	IL_0089:  ret 
	IL_008a:  ldarg.0 
	IL_008b:  call instance void class MadCat.MainForm::EditHotkeys()
	IL_0090:  ret 
	IL_0091:  ldarg.0 
	IL_0092:  call instance void class MadCat.MainForm::OpenApp()
	IL_0097:  ret 
    } // end of method MainForm::OnMouseClick

    // method line 122
    .method family virtual hidebysig 
           instance default void OnPaint (class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        	// Code size 2282 (0x8ea)
	.maxstack 9
	.locals init (
		class [System.Drawing]System.Drawing.Graphics	V_0,
		bool	V_1,
		bool	V_2,
		valuetype [System.Drawing]System.Drawing.RectangleF	V_3,
		float32	V_4,
		float32	V_5,
		float32	V_6,
		string	V_7,
		bool	V_8,
		float32	V_9,
		float32	V_10,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_11,
		float32	V_12,
		float32	V_13,
		class [System.Drawing]System.Drawing.Imaging.ColorMatrix	V_14,
		class [System.Drawing]System.Drawing.Imaging.ImageAttributes	V_15,
		valuetype [System.Drawing]System.Drawing.Size	V_16,
		int32	V_17,
		valuetype [System.Drawing]System.Drawing.RectangleF	V_18,
		float32	V_19,
		float32	V_20,
		float32	V_21,
		bool	V_22,
		string	V_23,
		class [System.Drawing]System.Drawing.SolidBrush	V_24,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_25,
		class [System.Drawing]System.Drawing.SolidBrush	V_26,
		class [System.Drawing]System.Drawing.SolidBrush	V_27,
		class [System.Drawing]System.Drawing.Pen	V_28,
		class [System.Drawing]System.Drawing.SolidBrush	V_29,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_30,
		int32	V_31)
	IL_0000:  ldarg.1 
	IL_0001:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs::get_Graphics()
	IL_0006:  stloc.0 
	IL_0007:  ldloc.0 
	IL_0008:  ldc.i4.4 
	IL_0009:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_SmoothingMode(valuetype [System.Drawing]System.Drawing.Drawing2D.SmoothingMode)
	IL_000e:  ldloc.0 
	IL_000f:  ldc.i4.2 
	IL_0010:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_PixelOffsetMode(valuetype [System.Drawing]System.Drawing.Drawing2D.PixelOffsetMode)
	IL_0015:  ldloc.0 
	IL_0016:  ldarg.0 
	IL_0017:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_001c:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Bg
	IL_0021:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::Clear(valuetype [System.Drawing]System.Drawing.Color)
	IL_0026:  ldarg.0 
	IL_0027:  ldfld class [System.Drawing]System.Drawing.Image MadCat.MainForm::catImg
	IL_002c:  brfalse IL_01d8

	IL_0031:  ldarg.0 
	IL_0032:  call instance valuetype [System.Drawing]System.Drawing.Size class [System.Windows.Forms]System.Windows.Forms.Form::get_ClientSize()
	IL_0037:  stloc.s 16
	IL_0039:  ldloca.s 16
	IL_003b:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	IL_0040:  conv.r4 
	IL_0041:  ldc.r4 0.86000001430511475
	IL_0046:  mul 
	IL_0047:  stloc.s 9
	IL_0049:  ldloc.s 9
	IL_004b:  ldarg.0 
	IL_004c:  ldfld class [System.Drawing]System.Drawing.Image MadCat.MainForm::catImg
	IL_0051:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	IL_0056:  conv.r4 
	IL_0057:  mul 
	IL_0058:  ldarg.0 
	IL_0059:  ldfld class [System.Drawing]System.Drawing.Image MadCat.MainForm::catImg
	IL_005e:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	IL_0063:  conv.r4 
	IL_0064:  div 
	IL_0065:  stloc.s 10
	IL_0067:  ldloc.s 10
	IL_0069:  ldarg.0 
	IL_006a:  call instance valuetype [System.Drawing]System.Drawing.Size class [System.Windows.Forms]System.Windows.Forms.Form::get_ClientSize()
	IL_006f:  stloc.s 16
	IL_0071:  ldloca.s 16
	IL_0073:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Height()
	IL_0078:  conv.r4 
	IL_0079:  ldc.r4 0.80000001192092896
	IL_007e:  mul 
	IL_007f:  ble.un.s IL_00b7

	IL_0081:  ldarg.0 
	IL_0082:  call instance valuetype [System.Drawing]System.Drawing.Size class [System.Windows.Forms]System.Windows.Forms.Form::get_ClientSize()
	IL_0087:  stloc.s 16
	IL_0089:  ldloca.s 16
	IL_008b:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Height()
	IL_0090:  conv.r4 
	IL_0091:  ldc.r4 0.80000001192092896
	IL_0096:  mul 
	IL_0097:  stloc.s 10
	IL_0099:  ldloc.s 10
	IL_009b:  ldarg.0 
	IL_009c:  ldfld class [System.Drawing]System.Drawing.Image MadCat.MainForm::catImg
	IL_00a1:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	IL_00a6:  conv.r4 
	IL_00a7:  mul 
	IL_00a8:  ldarg.0 
	IL_00a9:  ldfld class [System.Drawing]System.Drawing.Image MadCat.MainForm::catImg
	IL_00ae:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	IL_00b3:  conv.r4 
	IL_00b4:  div 
	IL_00b5:  stloc.s 9
	IL_00b7:  ldloca.s 11
	IL_00b9:  ldarg.0 
	IL_00ba:  call instance valuetype [System.Drawing]System.Drawing.Size class [System.Windows.Forms]System.Windows.Forms.Form::get_ClientSize()
	IL_00bf:  stloc.s 16
	IL_00c1:  ldloca.s 16
	IL_00c3:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	IL_00c8:  conv.r4 
	IL_00c9:  ldloc.s 9
	IL_00cb:  sub 
	IL_00cc:  ldc.r4 2.
	IL_00d1:  div 
	IL_00d2:  conv.i4 
	IL_00d3:  ldarg.0 
	IL_00d4:  call instance valuetype [System.Drawing]System.Drawing.Size class [System.Windows.Forms]System.Windows.Forms.Form::get_ClientSize()
	IL_00d9:  stloc.s 16
	IL_00db:  ldloca.s 16
	IL_00dd:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Height()
	IL_00e2:  conv.r4 
	IL_00e3:  ldloc.s 10
	IL_00e5:  sub 
	IL_00e6:  ldc.r4 2.
	IL_00eb:  div 
	IL_00ec:  ldc.r4 14.
	IL_00f1:  ldarg.0 
	IL_00f2:  ldfld float32 MadCat.MainForm::S
	IL_00f7:  mul 
	IL_00f8:  add 
	IL_00f9:  conv.i4 
	IL_00fa:  ldloc.s 9
	IL_00fc:  conv.i4 
	IL_00fd:  ldloc.s 10
	IL_00ff:  conv.i4 
	IL_0100:  call instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_0105:  ldarg.0 
	IL_0106:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_010b:  ldfld bool MadCat.Theme::Dark
	IL_0110:  brfalse.s IL_0119

	IL_0112:  ldc.r4 1.
	IL_0117:  br.s IL_011e

	IL_0119:  ldc.r4 0.
	IL_011e:  stloc.s 12
	IL_0120:  ldarg.0 
	IL_0121:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_0126:  ldfld bool MadCat.Theme::Dark
	IL_012b:  brfalse.s IL_0134

	IL_012d:  ldc.r4 0.10000000149011612
	IL_0132:  br.s IL_0139

	IL_0134:  ldc.r4 0.10999999940395355
	IL_0139:  stloc.s 13
	IL_013b:  ldc.i4.5 
	IL_013c:  newarr float32[]
	IL_0141:  dup 
	IL_0142:  ldc.i4.0 
	IL_0143:  ldc.i4.5 
	IL_0144:  newarr [mscorlib]System.Single
	IL_0149:  stelem.ref 
	IL_014a:  dup 
	IL_014b:  ldc.i4.1 
	IL_014c:  ldc.i4.5 
	IL_014d:  newarr [mscorlib]System.Single
	IL_0152:  stelem.ref 
	IL_0153:  dup 
	IL_0154:  ldc.i4.2 
	IL_0155:  ldc.i4.5 
	IL_0156:  newarr [mscorlib]System.Single
	IL_015b:  stelem.ref 
	IL_015c:  dup 
	IL_015d:  ldc.i4.3 
	IL_015e:  ldc.i4.5 
	IL_015f:  newarr [mscorlib]System.Single
	IL_0164:  dup 
	IL_0165:  ldc.i4.3 
	IL_0166:  ldloc.s 13
	IL_0168:  stelem.r4 
	IL_0169:  stelem.ref 
	IL_016a:  dup 
	IL_016b:  ldc.i4.4 
	IL_016c:  ldc.i4.5 
	IL_016d:  newarr [mscorlib]System.Single
	IL_0172:  dup 
	IL_0173:  ldc.i4.0 
	IL_0174:  ldloc.s 12
	IL_0176:  stelem.r4 
	IL_0177:  dup 
	IL_0178:  ldc.i4.1 
	IL_0179:  ldloc.s 12
	IL_017b:  stelem.r4 
	IL_017c:  dup 
	IL_017d:  ldc.i4.2 
	IL_017e:  ldloc.s 12
	IL_0180:  stelem.r4 
	IL_0181:  dup 
	IL_0182:  ldc.i4.4 
	IL_0183:  ldc.r4 1.
	IL_0188:  stelem.r4 
	IL_0189:  stelem.ref 
	IL_018a:  newobj instance void class [System.Drawing]System.Drawing.Imaging.ColorMatrix::'.ctor'(float32[][])
	IL_018f:  stloc.s 14
	IL_0191:  newobj instance void class [System.Drawing]System.Drawing.Imaging.ImageAttributes::'.ctor'()
	IL_0196:  stloc.s 15
	.try { // 0
	  IL_0198:  ldloc.s 15
	  IL_019a:  ldloc.s 14
	  IL_019c:  callvirt instance void class [System.Drawing]System.Drawing.Imaging.ImageAttributes::SetColorMatrix(class [System.Drawing]System.Drawing.Imaging.ColorMatrix)
	  IL_01a1:  ldloc.0 
	  IL_01a2:  ldarg.0 
	  IL_01a3:  ldfld class [System.Drawing]System.Drawing.Image MadCat.MainForm::catImg
	  IL_01a8:  ldloc.s 11
	  IL_01aa:  ldc.i4.0 
	  IL_01ab:  ldc.i4.0 
	  IL_01ac:  ldarg.0 
	  IL_01ad:  ldfld class [System.Drawing]System.Drawing.Image MadCat.MainForm::catImg
	  IL_01b2:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	  IL_01b7:  ldarg.0 
	  IL_01b8:  ldfld class [System.Drawing]System.Drawing.Image MadCat.MainForm::catImg
	  IL_01bd:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	  IL_01c2:  ldc.i4.2 
	  IL_01c3:  ldloc.s 15
	  IL_01c5:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawImage(class [System.Drawing]System.Drawing.Image, valuetype [System.Drawing]System.Drawing.Rectangle, int32, int32, int32, int32, valuetype [System.Drawing]System.Drawing.GraphicsUnit, class [System.Drawing]System.Drawing.Imaging.ImageAttributes)
	  IL_01ca:  leave.s IL_01d8

	} // end .try 0
	finally  { // 0
	  IL_01cc:  ldloc.s 15
	  IL_01ce:  brfalse.s IL_01d7

	  IL_01d0:  ldloc.s 15
	  IL_01d2:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_01d7:  endfinally 
	} // end handler 0
	IL_01d8:  ldloc.0 
	IL_01d9:  ldstr "MadCatEQ"
	IL_01de:  ldarg.0 
	IL_01df:  ldfld class [System.Drawing]System.Drawing.Font MadCat.MainForm::fTitle
	IL_01e4:  ldc.r4 16.
	IL_01e9:  ldarg.0 
	IL_01ea:  ldfld float32 MadCat.MainForm::S
	IL_01ef:  mul 
	IL_01f0:  conv.i4 
	IL_01f1:  ldc.r4 16.
	IL_01f6:  ldarg.0 
	IL_01f7:  ldfld float32 MadCat.MainForm::S
	IL_01fc:  mul 
	IL_01fd:  conv.i4 
	IL_01fe:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	IL_0203:  ldarg.0 
	IL_0204:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_0209:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Fg
	IL_020e:  ldc.i4 2048
	IL_0213:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Point, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	IL_0218:  ldarg.0 
	IL_0219:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_021e:  ldfld bool MadCat.Theme::Dark
	IL_0223:  stloc.1 
	IL_0224:  ldarg.0 
	IL_0225:  ldloc.0 
	IL_0226:  ldarg.0 
	IL_0227:  ldfld valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rSun
	IL_022c:  ldloc.1 
	IL_022d:  ldc.i4.0 
	IL_022e:  ceq 
	IL_0230:  ldarg.0 
	IL_0231:  ldfld int32 MadCat.MainForm::hover
	IL_0236:  ldc.i4.s 0x0a
	IL_0238:  ceq 
	IL_023a:  call instance void class MadCat.MainForm::DrawRoundBtn(class [System.Drawing]System.Drawing.Graphics, valuetype [System.Drawing]System.Drawing.RectangleF, bool, bool)
	IL_023f:  ldloc.0 
	IL_0240:  ldarg.0 
	IL_0241:  ldfld valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rSun
	IL_0246:  ldc.r4 6.
	IL_024b:  ldarg.0 
	IL_024c:  ldfld float32 MadCat.MainForm::S
	IL_0251:  mul 
	IL_0252:  call valuetype [System.Drawing]System.Drawing.RectangleF class MadCat.MainForm::Inset(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	IL_0257:  ldloc.1 
	IL_0258:  brtrue.s IL_0267

	IL_025a:  ldarg.0 
	IL_025b:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_0260:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Acf
	IL_0265:  br.s IL_0272

	IL_0267:  ldarg.0 
	IL_0268:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_026d:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Fg
	IL_0272:  ldc.r4 1.7999999523162842
	IL_0277:  ldarg.0 
	IL_0278:  ldfld float32 MadCat.MainForm::S
	IL_027d:  mul 
	IL_027e:  call void class MadCat.Art::Sun(class [System.Drawing]System.Drawing.Graphics, valuetype [System.Drawing]System.Drawing.RectangleF, valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_0283:  ldarg.0 
	IL_0284:  ldloc.0 
	IL_0285:  ldarg.0 
	IL_0286:  ldfld valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rMoon
	IL_028b:  ldloc.1 
	IL_028c:  ldarg.0 
	IL_028d:  ldfld int32 MadCat.MainForm::hover
	IL_0292:  ldc.i4.s 0x0b
	IL_0294:  ceq 
	IL_0296:  call instance void class MadCat.MainForm::DrawRoundBtn(class [System.Drawing]System.Drawing.Graphics, valuetype [System.Drawing]System.Drawing.RectangleF, bool, bool)
	IL_029b:  ldloc.0 
	IL_029c:  ldarg.0 
	IL_029d:  ldfld valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rMoon
	IL_02a2:  ldc.r4 6.
	IL_02a7:  ldarg.0 
	IL_02a8:  ldfld float32 MadCat.MainForm::S
	IL_02ad:  mul 
	IL_02ae:  call valuetype [System.Drawing]System.Drawing.RectangleF class MadCat.MainForm::Inset(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	IL_02b3:  ldloc.1 
	IL_02b4:  brfalse.s IL_02c3

	IL_02b6:  ldarg.0 
	IL_02b7:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_02bc:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Acf
	IL_02c1:  br.s IL_02ce

	IL_02c3:  ldarg.0 
	IL_02c4:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_02c9:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Fg
	IL_02ce:  ldc.r4 1.7999999523162842
	IL_02d3:  ldarg.0 
	IL_02d4:  ldfld float32 MadCat.MainForm::S
	IL_02d9:  mul 
	IL_02da:  call void class MadCat.Art::Moon(class [System.Drawing]System.Drawing.Graphics, valuetype [System.Drawing]System.Drawing.RectangleF, valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_02df:  ldarg.0 
	IL_02e0:  ldloc.0 
	IL_02e1:  ldarg.0 
	IL_02e2:  ldfld valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rGear
	IL_02e7:  ldc.i4.0 
	IL_02e8:  ldarg.0 
	IL_02e9:  ldfld int32 MadCat.MainForm::hover
	IL_02ee:  ldc.i4.s 0x0c
	IL_02f0:  ceq 
	IL_02f2:  call instance void class MadCat.MainForm::DrawRoundBtn(class [System.Drawing]System.Drawing.Graphics, valuetype [System.Drawing]System.Drawing.RectangleF, bool, bool)
	IL_02f7:  ldloc.0 
	IL_02f8:  ldarg.0 
	IL_02f9:  ldfld valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rGear
	IL_02fe:  ldc.r4 5.5
	IL_0303:  ldarg.0 
	IL_0304:  ldfld float32 MadCat.MainForm::S
	IL_0309:  mul 
	IL_030a:  call valuetype [System.Drawing]System.Drawing.RectangleF class MadCat.MainForm::Inset(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	IL_030f:  ldarg.0 
	IL_0310:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_0315:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Fg
	IL_031a:  ldc.r4 1.6000000238418579
	IL_031f:  ldarg.0 
	IL_0320:  ldfld float32 MadCat.MainForm::S
	IL_0325:  mul 
	IL_0326:  call void class MadCat.Art::Gear(class [System.Drawing]System.Drawing.Graphics, valuetype [System.Drawing]System.Drawing.RectangleF, valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_032b:  ldarg.0 
	IL_032c:  volatile. 
	IL_032e:  ldfld bool modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::connected
	IL_0333:  brtrue.s IL_033d

	IL_0335:  ldarg.0 
	IL_0336:  call instance bool class MadCat.MainForm::get_PageOwns()
	IL_033b:  br.s IL_033e

	IL_033d:  ldc.i4.1 
	IL_033e:  stloc.2 
	IL_033f:  ldc.i4.0 
	IL_0340:  stloc.s 17
	IL_0342:  br IL_060b

	IL_0347:  ldarg.0 
	IL_0348:  ldfld valuetype [System.Drawing]System.Drawing.RectangleF[] MadCat.MainForm::rRow
	IL_034d:  ldloc.s 17
	IL_034f:  ldelem [System.Drawing]System.Drawing.RectangleF
	IL_0354:  stloc.s 18
	IL_0356:  ldarg.0 
	IL_0357:  ldfld int32 MadCat.MainForm::hover
	IL_035c:  ldloc.s 17
	IL_035e:  bne.un.s IL_03ab

	IL_0360:  ldarg.0 
	IL_0361:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_0366:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Gr
	IL_036b:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_0370:  stloc.s 24
	.try { // 2
	  IL_0372:  ldloc.s 18
	  IL_0374:  ldc.r4 10.
	  IL_0379:  ldarg.0 
	  IL_037a:  ldfld float32 MadCat.MainForm::S
	  IL_037f:  mul 
	  IL_0380:  call class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath class MadCat.Art::Round(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	  IL_0385:  stloc.s 25
	  .try { // 1
	    IL_0387:  ldloc.0 
	    IL_0388:  ldloc.s 24
	    IL_038a:  ldloc.s 25
	    IL_038c:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillPath(class [System.Drawing]System.Drawing.Brush, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_0391:  leave.s IL_03ab

	  } // end .try 1
	  finally  { // 1
	    IL_0393:  ldloc.s 25
	    IL_0395:  brfalse.s IL_039e

	    IL_0397:  ldloc.s 25
	    IL_0399:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_039e:  endfinally 
	  } // end handler 1
	} // end .try 2
	finally  { // 2
	  IL_039f:  ldloc.s 24
	  IL_03a1:  brfalse.s IL_03aa

	  IL_03a3:  ldloc.s 24
	  IL_03a5:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_03aa:  endfinally 
	} // end handler 2
	IL_03ab:  ldc.r4 26.
	IL_03b0:  ldarg.0 
	IL_03b1:  ldfld float32 MadCat.MainForm::S
	IL_03b6:  mul 
	IL_03b7:  stloc.s 19
	IL_03b9:  ldloca.s 18
	IL_03bb:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_03c0:  ldc.r4 8.
	IL_03c5:  ldarg.0 
	IL_03c6:  ldfld float32 MadCat.MainForm::S
	IL_03cb:  mul 
	IL_03cc:  add 
	IL_03cd:  ldloc.s 19
	IL_03cf:  ldc.r4 2.
	IL_03d4:  div 
	IL_03d5:  add 
	IL_03d6:  stloc.s 20
	IL_03d8:  ldloca.s 18
	IL_03da:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_03df:  ldloca.s 18
	IL_03e1:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Height()
	IL_03e6:  ldc.r4 2.
	IL_03eb:  div 
	IL_03ec:  add 
	IL_03ed:  stloc.s 21
	IL_03ef:  ldloc.2 
	IL_03f0:  brfalse.s IL_0400

	IL_03f2:  ldarg.0 
	IL_03f3:  volatile. 
	IL_03f5:  ldfld int32 modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::mode
	IL_03fa:  ldloc.s 17
	IL_03fc:  ceq 
	IL_03fe:  br.s IL_0401

	IL_0400:  ldc.i4.0 
	IL_0401:  stloc.s 22
	IL_0403:  ldloc.s 22
	IL_0405:  brfalse IL_04ce

	IL_040a:  ldc.i4.s 0x3c
	IL_040c:  ldsfld valuetype [System.Drawing]System.Drawing.Color[] MadCat.K::SC
	IL_0411:  ldloc.s 17
	IL_0413:  ldelem [System.Drawing]System.Drawing.Color
	IL_0418:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, valuetype [System.Drawing]System.Drawing.Color)
	IL_041d:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_0422:  stloc.s 27
	.try { // 3
	  IL_0424:  ldloc.0 
	  IL_0425:  ldloc.s 27
	  IL_0427:  ldloc.s 20
	  IL_0429:  ldloc.s 19
	  IL_042b:  ldc.r4 2.
	  IL_0430:  div 
	  IL_0431:  sub 
	  IL_0432:  ldc.r4 4.
	  IL_0437:  ldarg.0 
	  IL_0438:  ldfld float32 MadCat.MainForm::S
	  IL_043d:  mul 
	  IL_043e:  sub 
	  IL_043f:  ldloc.s 21
	  IL_0441:  ldloc.s 19
	  IL_0443:  ldc.r4 2.
	  IL_0448:  div 
	  IL_0449:  sub 
	  IL_044a:  ldc.r4 4.
	  IL_044f:  ldarg.0 
	  IL_0450:  ldfld float32 MadCat.MainForm::S
	  IL_0455:  mul 
	  IL_0456:  sub 
	  IL_0457:  ldloc.s 19
	  IL_0459:  ldc.r4 8.
	  IL_045e:  ldarg.0 
	  IL_045f:  ldfld float32 MadCat.MainForm::S
	  IL_0464:  mul 
	  IL_0465:  add 
	  IL_0466:  ldloc.s 19
	  IL_0468:  ldc.r4 8.
	  IL_046d:  ldarg.0 
	  IL_046e:  ldfld float32 MadCat.MainForm::S
	  IL_0473:  mul 
	  IL_0474:  add 
	  IL_0475:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillEllipse(class [System.Drawing]System.Drawing.Brush, float32, float32, float32, float32)
	  IL_047a:  leave.s IL_0488

	} // end .try 3
	finally  { // 3
	  IL_047c:  ldloc.s 27
	  IL_047e:  brfalse.s IL_0487

	  IL_0480:  ldloc.s 27
	  IL_0482:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0487:  endfinally 
	} // end handler 3
	IL_0488:  ldsfld valuetype [System.Drawing]System.Drawing.Color[] MadCat.K::SC
	IL_048d:  ldloc.s 17
	IL_048f:  ldelem [System.Drawing]System.Drawing.Color
	IL_0494:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_0499:  stloc.s 26
	.try { // 4
	  IL_049b:  ldloc.0 
	  IL_049c:  ldloc.s 26
	  IL_049e:  ldloc.s 20
	  IL_04a0:  ldloc.s 19
	  IL_04a2:  ldc.r4 2.
	  IL_04a7:  div 
	  IL_04a8:  sub 
	  IL_04a9:  ldloc.s 21
	  IL_04ab:  ldloc.s 19
	  IL_04ad:  ldc.r4 2.
	  IL_04b2:  div 
	  IL_04b3:  sub 
	  IL_04b4:  ldloc.s 19
	  IL_04b6:  ldloc.s 19
	  IL_04b8:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillEllipse(class [System.Drawing]System.Drawing.Brush, float32, float32, float32, float32)
	  IL_04bd:  leave IL_0551

	} // end .try 4
	finally  { // 4
	  IL_04c2:  ldloc.s 26
	  IL_04c4:  brfalse.s IL_04cd

	  IL_04c6:  ldloc.s 26
	  IL_04c8:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_04cd:  endfinally 
	} // end handler 4
	IL_04ce:  ldsfld valuetype [System.Drawing]System.Drawing.Color[] MadCat.K::SC
	IL_04d3:  ldloc.s 17
	IL_04d5:  ldelem [System.Drawing]System.Drawing.Color
	IL_04da:  ldc.r4 2.4000000953674316
	IL_04df:  ldarg.0 
	IL_04e0:  ldfld float32 MadCat.MainForm::S
	IL_04e5:  mul 
	IL_04e6:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_04eb:  stloc.s 28
	.try { // 5
	  IL_04ed:  ldloc.0 
	  IL_04ee:  ldloc.s 28
	  IL_04f0:  ldloc.s 20
	  IL_04f2:  ldloc.s 19
	  IL_04f4:  ldc.r4 2.
	  IL_04f9:  div 
	  IL_04fa:  sub 
	  IL_04fb:  ldc.r4 1.2000000476837158
	  IL_0500:  ldarg.0 
	  IL_0501:  ldfld float32 MadCat.MainForm::S
	  IL_0506:  mul 
	  IL_0507:  add 
	  IL_0508:  ldloc.s 21
	  IL_050a:  ldloc.s 19
	  IL_050c:  ldc.r4 2.
	  IL_0511:  div 
	  IL_0512:  sub 
	  IL_0513:  ldc.r4 1.2000000476837158
	  IL_0518:  ldarg.0 
	  IL_0519:  ldfld float32 MadCat.MainForm::S
	  IL_051e:  mul 
	  IL_051f:  add 
	  IL_0520:  ldloc.s 19
	  IL_0522:  ldc.r4 2.4000000953674316
	  IL_0527:  ldarg.0 
	  IL_0528:  ldfld float32 MadCat.MainForm::S
	  IL_052d:  mul 
	  IL_052e:  sub 
	  IL_052f:  ldloc.s 19
	  IL_0531:  ldc.r4 2.4000000953674316
	  IL_0536:  ldarg.0 
	  IL_0537:  ldfld float32 MadCat.MainForm::S
	  IL_053c:  mul 
	  IL_053d:  sub 
	  IL_053e:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawEllipse(class [System.Drawing]System.Drawing.Pen, float32, float32, float32, float32)
	  IL_0543:  leave.s IL_0551

	} // end .try 5
	finally  { // 5
	  IL_0545:  ldloc.s 28
	  IL_0547:  brfalse.s IL_0550

	  IL_0549:  ldloc.s 28
	  IL_054b:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0550:  endfinally 
	} // end handler 5
	IL_0551:  ldarg.0 
	IL_0552:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_0557:  ldfld int32[] MadCat.Config::Mods
	IL_055c:  ldloc.s 17
	IL_055e:  ldelem.i4 
	IL_055f:  ldarg.0 
	IL_0560:  ldfld class MadCat.Config MadCat.MainForm::cfg
	IL_0565:  ldfld int32[] MadCat.Config::Vks
	IL_056a:  ldloc.s 17
	IL_056c:  ldelem.i4 
	IL_056d:  call string class MadCat.Config::KeyText(int32, int32)
	IL_0572:  stloc.s 23
	IL_0574:  ldloc.0 
	IL_0575:  ldloc.s 23
	IL_0577:  ldloc.s 22
	IL_0579:  brtrue.s IL_0583

	IL_057b:  ldarg.0 
	IL_057c:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_0581:  br.s IL_0589

	IL_0583:  ldarg.0 
	IL_0584:  ldfld class [System.Drawing]System.Drawing.Font MadCat.MainForm::fName
	IL_0589:  ldloca.s 18
	IL_058b:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_0590:  ldc.r4 46.
	IL_0595:  ldarg.0 
	IL_0596:  ldfld float32 MadCat.MainForm::S
	IL_059b:  mul 
	IL_059c:  add 
	IL_059d:  conv.i4 
	IL_059e:  ldloca.s 18
	IL_05a0:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_05a5:  conv.i4 
	IL_05a6:  ldloca.s 18
	IL_05a8:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Right()
	IL_05ad:  ldc.r4 8.
	IL_05b2:  ldarg.0 
	IL_05b3:  ldfld float32 MadCat.MainForm::S
	IL_05b8:  mul 
	IL_05b9:  sub 
	IL_05ba:  conv.i4 
	IL_05bb:  ldloca.s 18
	IL_05bd:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_05c2:  ldc.r4 46.
	IL_05c7:  ldarg.0 
	IL_05c8:  ldfld float32 MadCat.MainForm::S
	IL_05cd:  mul 
	IL_05ce:  add 
	IL_05cf:  conv.i4 
	IL_05d0:  sub 
	IL_05d1:  ldloca.s 18
	IL_05d3:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Height()
	IL_05d8:  conv.i4 
	IL_05d9:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_05de:  ldloc.s 22
	IL_05e0:  brtrue.s IL_05ef

	IL_05e2:  ldarg.0 
	IL_05e3:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_05e8:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Mut
	IL_05ed:  br.s IL_05fb

	IL_05ef:  ldsfld valuetype [System.Drawing]System.Drawing.Color[] MadCat.K::SC
	IL_05f4:  ldloc.s 17
	IL_05f6:  ldelem [System.Drawing]System.Drawing.Color
	IL_05fb:  ldc.i4 34852
	IL_0600:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	IL_0605:  ldloc.s 17
	IL_0607:  ldc.i4.1 
	IL_0608:  add 
	IL_0609:  stloc.s 17
	IL_060b:  ldloc.s 17
	IL_060d:  ldc.i4.4 
	IL_060e:  blt IL_0347

	IL_0613:  ldarg.0 
	IL_0614:  ldfld valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rCat
	IL_0619:  stloc.3 
	IL_061a:  ldc.r4 30.
	IL_061f:  ldarg.0 
	IL_0620:  ldfld float32 MadCat.MainForm::S
	IL_0625:  mul 
	IL_0626:  stloc.s 4
	IL_0628:  ldloca.s 3
	IL_062a:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_062f:  ldc.r4 8.
	IL_0634:  ldarg.0 
	IL_0635:  ldfld float32 MadCat.MainForm::S
	IL_063a:  mul 
	IL_063b:  add 
	IL_063c:  ldc.r4 13.
	IL_0641:  ldarg.0 
	IL_0642:  ldfld float32 MadCat.MainForm::S
	IL_0647:  mul 
	IL_0648:  add 
	IL_0649:  stloc.s 5
	IL_064b:  ldloca.s 3
	IL_064d:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_0652:  ldloca.s 3
	IL_0654:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Height()
	IL_0659:  ldc.r4 2.
	IL_065e:  div 
	IL_065f:  add 
	IL_0660:  stloc.s 6
	IL_0662:  ldarg.0 
	IL_0663:  ldfld int32 MadCat.MainForm::hover
	IL_0668:  ldc.i4.s 0x0d
	IL_066a:  bne.un.s IL_06db

	IL_066c:  ldarg.0 
	IL_066d:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_0672:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Gr
	IL_0677:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_067c:  stloc.s 29
	.try { // 7
	  IL_067e:  ldloca.s 3
	  IL_0680:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	  IL_0685:  ldloca.s 3
	  IL_0687:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	  IL_068c:  ldc.r4 170.
	  IL_0691:  ldarg.0 
	  IL_0692:  ldfld float32 MadCat.MainForm::S
	  IL_0697:  mul 
	  IL_0698:  ldloca.s 3
	  IL_069a:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Height()
	  IL_069f:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	  IL_06a4:  ldc.r4 10.
	  IL_06a9:  ldarg.0 
	  IL_06aa:  ldfld float32 MadCat.MainForm::S
	  IL_06af:  mul 
	  IL_06b0:  call class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath class MadCat.Art::Round(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	  IL_06b5:  stloc.s 30
	  .try { // 6
	    IL_06b7:  ldloc.0 
	    IL_06b8:  ldloc.s 29
	    IL_06ba:  ldloc.s 30
	    IL_06bc:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillPath(class [System.Drawing]System.Drawing.Brush, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_06c1:  leave.s IL_06db

	  } // end .try 6
	  finally  { // 6
	    IL_06c3:  ldloc.s 30
	    IL_06c5:  brfalse.s IL_06ce

	    IL_06c7:  ldloc.s 30
	    IL_06c9:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_06ce:  endfinally 
	  } // end handler 6
	} // end .try 7
	finally  { // 7
	  IL_06cf:  ldloc.s 29
	  IL_06d1:  brfalse.s IL_06da

	  IL_06d3:  ldloc.s 29
	  IL_06d5:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_06da:  endfinally 
	} // end handler 7
	IL_06db:  ldloc.0 
	IL_06dc:  ldloc.s 5
	IL_06de:  ldloc.s 4
	IL_06e0:  ldc.r4 2.
	IL_06e5:  div 
	IL_06e6:  sub 
	IL_06e7:  ldloc.s 6
	IL_06e9:  ldloc.s 4
	IL_06eb:  ldc.r4 2.
	IL_06f0:  div 
	IL_06f1:  sub 
	IL_06f2:  ldloc.s 4
	IL_06f4:  ldloc.s 4
	IL_06f6:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_06fb:  ldarg.0 
	IL_06fc:  ldfld int32 MadCat.MainForm::hover
	IL_0701:  ldc.i4.s 0x0d
	IL_0703:  bne.un.s IL_0712

	IL_0705:  ldarg.0 
	IL_0706:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_070b:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Fg
	IL_0710:  br.s IL_071d

	IL_0712:  ldarg.0 
	IL_0713:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_0718:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Mut
	IL_071d:  ldc.r4 1.7000000476837158
	IL_0722:  ldarg.0 
	IL_0723:  ldfld float32 MadCat.MainForm::S
	IL_0728:  mul 
	IL_0729:  call void class MadCat.Art::Cat(class [System.Drawing]System.Drawing.Graphics, valuetype [System.Drawing]System.Drawing.RectangleF, valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_072e:  ldloc.0 
	IL_072f:  ldstr "Editar no app"
		  call string class MadCat.X::T(string)
	IL_0734:  ldarg.0 
	IL_0735:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_073a:  ldloca.s 3
	IL_073c:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_0741:  ldc.r4 46.
	IL_0746:  ldarg.0 
	IL_0747:  ldfld float32 MadCat.MainForm::S
	IL_074c:  mul 
	IL_074d:  add 
	IL_074e:  conv.i4 
	IL_074f:  ldloca.s 3
	IL_0751:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_0756:  conv.i4 
	IL_0757:  ldc.r4 130.
	IL_075c:  ldarg.0 
	IL_075d:  ldfld float32 MadCat.MainForm::S
	IL_0762:  mul 
	IL_0763:  conv.i4 
	IL_0764:  ldloca.s 3
	IL_0766:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Height()
	IL_076b:  conv.i4 
	IL_076c:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_0771:  ldarg.0 
	IL_0772:  ldfld int32 MadCat.MainForm::hover
	IL_0777:  ldc.i4.s 0x0d
	IL_0779:  bne.un.s IL_0788

	IL_077b:  ldarg.0 
	IL_077c:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_0781:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Fg
	IL_0786:  br.s IL_0793

	IL_0788:  ldarg.0 
	IL_0789:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_078e:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Mut
	IL_0793:  ldc.i4 2052
	IL_0798:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	IL_079d:  ldarg.0 
	IL_079e:  ldfld string MadCat.MainForm::httpErr
	IL_07a3:  ldsfld string [mscorlib]System.String::Empty
	IL_07a8:  call bool string::op_Inequality(string, string)
	IL_07ad:  brtrue.s IL_081f

	IL_07af:  ldarg.0 
	IL_07b0:  ldfld string MadCat.MainForm::hkErr
	IL_07b5:  ldsfld string [mscorlib]System.String::Empty
	IL_07ba:  call bool string::op_Inequality(string, string)
	IL_07bf:  brtrue.s IL_0817

	IL_07c1:  ldarg.0 
	IL_07c2:  call instance bool class MadCat.MainForm::get_PageOwns()
	IL_07c7:  brtrue.s IL_07e2

	IL_07c9:  ldarg.0 
	IL_07ca:  volatile. 
	IL_07cc:  ldfld bool modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::connected
	IL_07d1:  brfalse.s IL_07db

	IL_07d3:  ldarg.0 
	IL_07d4:  ldfld string MadCat.MainForm::devName
	IL_07d9:  br.s IL_083c

	IL_07db:  ldstr "DAC desconectada"
		  call string class MadCat.X::T(string)
	IL_07e0:  br.s IL_083c

	IL_07e2:  ldstr "Editando no app"
		  call string class MadCat.X::T(string)
	IL_07e7:  ldarg.0 
	IL_07e8:  ldfld string MadCat.MainForm::devName
	IL_07ed:  ldsfld string [mscorlib]System.String::Empty
	IL_07f2:  call bool string::op_Inequality(string, string)
	IL_07f7:  brfalse.s IL_080b

	IL_07f9:  ldstr bytearray (
	20 00 b7 00 20 00 01 )                           //  ... ..
	
	IL_07fe:  ldarg.0 
	IL_07ff:  ldfld string MadCat.MainForm::devName
	IL_0804:  call string string::Concat(string, string)
	IL_0809:  br.s IL_0810

	IL_080b:  ldsfld string [mscorlib]System.String::Empty
	IL_0810:  call string string::Concat(string, string)
	IL_0815:  br.s IL_083c

	IL_0817:  ldarg.0 
	IL_0818:  ldfld string MadCat.MainForm::hkErr
	IL_081d:  br.s IL_083c

	IL_081f:  ldstr "Porta "
		  call string class MadCat.X::T(string)
	IL_0824:  ldc.i4 47123
	IL_0829:  stloc.s 31
	IL_082b:  ldloca.s 31
	IL_082d:  call instance string int32::ToString()
	IL_0832:  ldstr bytearray (
	20 00 6f 00 63 00 75 00 70 00 61 00 64 00 61 00  //  .o.c.u.p.a.d.a.
	3a 00 20 00 6f 00 20 00 67 00 61 00 74 00 69 00  // :. .o. .g.a.t.i.
	6e 00 68 00 6f 00 20 00 6e 00 e3 00 6f 00 20 00  // n.h.o. .n...o. .
	61 00 62 00 72 00 65 00 20 00 6f 00 20 00 61 00  // a.b.r.e. .o. .a.
	70 00 70 00 2e 00 01 )                           // p.p....
		  call string class MadCat.X::T(string)
	
	IL_0837:  call string string::Concat(string, string, string)
	IL_083c:  stloc.s 7
	IL_083e:  ldarg.0 
	IL_083f:  ldfld string MadCat.MainForm::httpErr
	IL_0844:  ldsfld string [mscorlib]System.String::Empty
	IL_0849:  call bool string::op_Inequality(string, string)
	IL_084e:  brtrue.s IL_0862

	IL_0850:  ldarg.0 
	IL_0851:  ldfld string MadCat.MainForm::hkErr
	IL_0856:  ldsfld string [mscorlib]System.String::Empty
	IL_085b:  call bool string::op_Inequality(string, string)
	IL_0860:  br.s IL_0863

	IL_0862:  ldc.i4.1 
	IL_0863:  stloc.s 8
	IL_0865:  ldloc.0 
	IL_0866:  ldloc.s 7
	IL_0868:  ldarg.0 
	IL_0869:  ldfld class [System.Drawing]System.Drawing.Font MadCat.MainForm::fSmall
	IL_086e:  ldc.r4 16.
	IL_0873:  ldarg.0 
	IL_0874:  ldfld float32 MadCat.MainForm::S
	IL_0879:  mul 
	IL_087a:  conv.i4 
	IL_087b:  ldarg.0 
	IL_087c:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF MadCat.MainForm::rCat
	IL_0881:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Bottom()
	IL_0886:  ldc.r4 4.
	IL_088b:  ldarg.0 
	IL_088c:  ldfld float32 MadCat.MainForm::S
	IL_0891:  mul 
	IL_0892:  add 
	IL_0893:  conv.i4 
	IL_0894:  ldarg.0 
	IL_0895:  call instance valuetype [System.Drawing]System.Drawing.Size class [System.Windows.Forms]System.Windows.Forms.Form::get_ClientSize()
	IL_089a:  stloc.s 16
	IL_089c:  ldloca.s 16
	IL_089e:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	IL_08a3:  ldc.r4 32.
	IL_08a8:  ldarg.0 
	IL_08a9:  ldfld float32 MadCat.MainForm::S
	IL_08ae:  mul 
	IL_08af:  conv.i4 
	IL_08b0:  sub 
	IL_08b1:  ldc.r4 26.
	IL_08b6:  ldarg.0 
	IL_08b7:  ldfld float32 MadCat.MainForm::S
	IL_08bc:  mul 
	IL_08bd:  conv.i4 
	IL_08be:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_08c3:  ldloc.s 8
	IL_08c5:  brfalse.s IL_08d4

	IL_08c7:  ldsfld valuetype [System.Drawing]System.Drawing.Color[] MadCat.K::SC
	IL_08cc:  ldc.i4.3 
	IL_08cd:  ldelem [System.Drawing]System.Drawing.Color
	IL_08d2:  br.s IL_08df

	IL_08d4:  ldarg.0 
	IL_08d5:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_08da:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Mut
	IL_08df:  ldc.i4 34852
	IL_08e4:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	IL_08e9:  ret 
    } // end of method MainForm::OnPaint

    // method line 123
    .method private static hidebysig 
           default valuetype [System.Drawing]System.Drawing.RectangleF Inset (valuetype [System.Drawing]System.Drawing.RectangleF r, float32 d)  cil managed 
    {
        	// Code size 54 (0x36)
	.maxstack 8
	IL_0000:  ldarga.s 0
	IL_0002:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_0007:  ldarg.1 
	IL_0008:  add 
	IL_0009:  ldarga.s 0
	IL_000b:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_0010:  ldarg.1 
	IL_0011:  add 
	IL_0012:  ldarga.s 0
	IL_0014:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Width()
	IL_0019:  ldc.r4 2.
	IL_001e:  ldarg.1 
	IL_001f:  mul 
	IL_0020:  sub 
	IL_0021:  ldarga.s 0
	IL_0023:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Height()
	IL_0028:  ldc.r4 2.
	IL_002d:  ldarg.1 
	IL_002e:  mul 
	IL_002f:  sub 
	IL_0030:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_0035:  ret 
    } // end of method MainForm::Inset

    // method line 124
    .method private hidebysig 
           instance default void DrawRoundBtn (class [System.Drawing]System.Drawing.Graphics g, valuetype [System.Drawing]System.Drawing.RectangleF r, bool 'on', bool hov)  cil managed 
    {
        	// Code size 150 (0x96)
	.maxstack 3
	.locals init (
		valuetype [System.Drawing]System.Drawing.RectangleF	V_0,
		class [System.Drawing]System.Drawing.Pen	V_1,
		class [System.Drawing]System.Drawing.SolidBrush	V_2,
		class [System.Drawing]System.Drawing.SolidBrush	V_3)
	IL_0000:  ldarg.2 
	IL_0001:  ldc.r4 0.5
	IL_0006:  ldarg.0 
	IL_0007:  ldfld float32 MadCat.MainForm::S
	IL_000c:  mul 
	IL_000d:  call valuetype [System.Drawing]System.Drawing.RectangleF class MadCat.MainForm::Inset(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	IL_0012:  stloc.0 
	IL_0013:  ldarg.3 
	IL_0014:  brfalse.s IL_003b

	IL_0016:  ldarg.0 
	IL_0017:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_001c:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Ac
	IL_0021:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_0026:  stloc.2 
	.try { // 0
	  IL_0027:  ldarg.1 
	  IL_0028:  ldloc.2 
	  IL_0029:  ldloc.0 
	  IL_002a:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillEllipse(class [System.Drawing]System.Drawing.Brush, valuetype [System.Drawing]System.Drawing.RectangleF)
	  IL_002f:  leave.s IL_0095

	} // end .try 0
	finally  { // 0
	  IL_0031:  ldloc.2 
	  IL_0032:  brfalse.s IL_003a

	  IL_0034:  ldloc.2 
	  IL_0035:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_003a:  endfinally 
	} // end handler 0
	IL_003b:  ldarg.s 4
	IL_003d:  brfalse.s IL_0064

	IL_003f:  ldarg.0 
	IL_0040:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_0045:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Gr
	IL_004a:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_004f:  stloc.3 
	.try { // 1
	  IL_0050:  ldarg.1 
	  IL_0051:  ldloc.3 
	  IL_0052:  ldloc.0 
	  IL_0053:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillEllipse(class [System.Drawing]System.Drawing.Brush, valuetype [System.Drawing]System.Drawing.RectangleF)
	  IL_0058:  leave.s IL_0064

	} // end .try 1
	finally  { // 1
	  IL_005a:  ldloc.3 
	  IL_005b:  brfalse.s IL_0063

	  IL_005d:  ldloc.3 
	  IL_005e:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0063:  endfinally 
	} // end handler 1
	IL_0064:  ldarg.0 
	IL_0065:  ldfld class MadCat.Theme MadCat.MainForm::th
	IL_006a:  ldfld valuetype [System.Drawing]System.Drawing.Color MadCat.Theme::Bd
	IL_006f:  ldc.r4 1.
	IL_0074:  ldarg.0 
	IL_0075:  ldfld float32 MadCat.MainForm::S
	IL_007a:  mul 
	IL_007b:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_0080:  stloc.1 
	.try { // 2
	  IL_0081:  ldarg.1 
	  IL_0082:  ldloc.1 
	  IL_0083:  ldloc.0 
	  IL_0084:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawEllipse(class [System.Drawing]System.Drawing.Pen, valuetype [System.Drawing]System.Drawing.RectangleF)
	  IL_0089:  leave.s IL_0095

	} // end .try 2
	finally  { // 2
	  IL_008b:  ldloc.1 
	  IL_008c:  brfalse.s IL_0094

	  IL_008e:  ldloc.1 
	  IL_008f:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0094:  endfinally 
	} // end handler 2
	IL_0095:  ret 
    } // end of method MainForm::DrawRoundBtn

    // method line 125
    .method private hidebysig 
           instance default void '<Ui>b__59_0' ()  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        	// Code size 13 (0xd)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class MadCat.MainForm::UpdateTray()
	IL_0006:  ldarg.0 
	IL_0007:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_000c:  ret 
    } // end of method MainForm::<Ui>b__59_0

	.property instance bool PageOpen ()
	{
		.get instance default bool MadCat.MainForm::get_PageOpen () 
	}
	.property instance bool PageOwns ()
	{
		.get instance default bool MadCat.MainForm::get_PageOwns () 
	}
	.property instance bool PageFresh ()
	{
		.get instance default bool MadCat.MainForm::get_PageFresh () 
	}
  .class nested private auto ansi sealed serializable beforefieldinit '<>c'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public static initonly  class MadCat.MainForm/'<>c' '<>9'
    .field  public static  class [mscorlib]System.EventHandler '<>9__44_3'

    // method line 144
    .method private static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        	// Code size 11 (0xb)
	.maxstack 8
	IL_0000:  newobj instance void class MadCat.MainForm/'<>c'::'.ctor'()
	IL_0005:  stsfld class MadCat.MainForm/'<>c' MadCat.MainForm/'<>c'::'<>9'
	IL_000a:  ret 
    } // end of method <>c::.cctor

    // method line 145
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c::.ctor

    // method line 146
    .method assembly hidebysig 
           instance default void '<.ctor>b__44_3' (object '<p0>', class [mscorlib]System.EventArgs '<p1>')  cil managed 
    {
        	// Code size 37 (0x25)
	.maxstack 4
	.try { // 0
	  IL_0000:  ldstr "notepad.exe"
	  IL_0005:  ldstr "\""
	  IL_000a:  call string class MadCat.Log::get_FilePath()
	  IL_000f:  ldstr "\""
	  IL_0014:  call string string::Concat(string, string, string)
	  IL_0019:  call class [System]System.Diagnostics.Process class [System]System.Diagnostics.Process::Start(string, string)
	  IL_001e:  pop 
	  IL_001f:  leave.s IL_0024

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_0021:  pop 
	  IL_0022:  leave.s IL_0024

	} // end handler 0
	IL_0024:  ret 
    } // end of method <>c::<.ctor>b__44_3

  } // end of class <>c

  .class nested private auto ansi sealed beforefieldinit '<>c__DisplayClass44_0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class MadCat.MainForm mainForm
    .field  public  class [System.Windows.Forms]System.Windows.Forms.ContextMenuStrip menu

    // method line 147
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass44_0::.ctor

    // method line 148
    .method assembly hidebysig 
           instance default void '<.ctor>b__0' (object '<p0>', class [mscorlib]System.EventArgs '<p1>')  cil managed 
    {
        	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_0006:  callvirt instance void class MadCat.MainForm::ShowMain()
	IL_000b:  ret 
    } // end of method <>c__DisplayClass44_0::<.ctor>b__0

    // method line 149
    .method assembly hidebysig 
           instance default void '<.ctor>b__1' (object '<p0>', class [mscorlib]System.EventArgs '<p1>')  cil managed 
    {
        	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_0006:  callvirt instance void class MadCat.MainForm::OpenApp()
	IL_000b:  ret 
    } // end of method <>c__DisplayClass44_0::<.ctor>b__1

    // method line 150
    .method assembly hidebysig 
           instance default void '<.ctor>b__2' (object '<p0>', class [mscorlib]System.EventArgs '<p1>')  cil managed 
    {
        	// Code size 23 (0x17)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_0006:  callvirt instance void class MadCat.MainForm::ShowMain()
	IL_000b:  ldarg.0 
	IL_000c:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_0011:  callvirt instance void class MadCat.MainForm::EditHotkeys()
	IL_0016:  ret 
    } // end of method <>c__DisplayClass44_0::<.ctor>b__2

    // method line 151
    .method assembly hidebysig 
           instance default void '<.ctor>b__4' (object '<p0>', class [mscorlib]System.EventArgs '<p1>')  cil managed 
    {
        	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_0006:  callvirt instance void class MadCat.MainForm::ExitApp()
	IL_000b:  ret 
    } // end of method <>c__DisplayClass44_0::<.ctor>b__4

    // method line 152
    .method assembly hidebysig 
           instance default void '<.ctor>b__5' (object '<p0>', class [System]System.ComponentModel.CancelEventArgs '<p1>')  cil managed 
    {
        	// Code size 94 (0x5e)
	.maxstack 6
	.locals init (
		int32	V_0)
	IL_0000:  ldc.i4.0 
	IL_0001:  stloc.0 
	IL_0002:  br.s IL_0059

	IL_0004:  ldarg.0 
	IL_0005:  ldfld class [System.Windows.Forms]System.Windows.Forms.ContextMenuStrip MadCat.MainForm/'<>c__DisplayClass44_0'::menu
	IL_000a:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection class [System.Windows.Forms]System.Windows.Forms.ToolStrip::get_Items()
	IL_000f:  ldc.i4.4 
	IL_0010:  ldloc.0 
	IL_0011:  add 
	IL_0012:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ToolStripItem class [System.Windows.Forms]System.Windows.Forms.ToolStripItemCollection::get_Item(int32)
	IL_0017:  ldsfld string[] MadCat.K::SK
	IL_001c:  ldloc.0 
	IL_001d:  ldelem.ref 
	IL_001e:  ldstr bytearray (
	20 00 b7 00 20 00 01 )                           //  ... ..
	
	IL_0023:  ldarg.0 
	IL_0024:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_0029:  ldloc.0 
	IL_002a:  callvirt instance string class MadCat.MainForm::SlotName(int32)
	IL_002f:  ldarg.0 
	IL_0030:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_0035:  volatile. 
	IL_0037:  ldfld int32 modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::mode
	IL_003c:  ldloc.0 
	IL_003d:  bne.un.s IL_0046

	IL_003f:  ldstr bytearray (
	20 00 20 00 13 27 01 )                           //  . ..'.
	
	IL_0044:  br.s IL_004b

	IL_0046:  ldsfld string [mscorlib]System.String::Empty
	IL_004b:  call string string::Concat(string, string, string, string)
	IL_0050:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolStripItem::set_Text(string)
	IL_0055:  ldloc.0 
	IL_0056:  ldc.i4.1 
	IL_0057:  add 
	IL_0058:  stloc.0 
	IL_0059:  ldloc.0 
	IL_005a:  ldc.i4.4 
	IL_005b:  blt.s IL_0004

	IL_005d:  ret 
    } // end of method <>c__DisplayClass44_0::<.ctor>b__5

    // method line 153
    .method assembly hidebysig 
           instance default void '<.ctor>b__6' (object a, class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e)  cil managed 
    {
        	// Code size 64 (0x40)
	.maxstack 2
	IL_0000:  ldarg.2 
	IL_0001:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.MouseButtons class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs::get_Button()
	IL_0006:  ldc.i4 1048576
	IL_000b:  bne.un.s IL_003f

	IL_000d:  ldarg.0 
	IL_000e:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_0013:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.Control::get_Visible()
	IL_0018:  brfalse.s IL_0034

	IL_001a:  ldarg.0 
	IL_001b:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_0020:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.FormWindowState class [System.Windows.Forms]System.Windows.Forms.Form::get_WindowState()
	IL_0025:  ldc.i4.1 
	IL_0026:  beq.s IL_0034

	IL_0028:  ldarg.0 
	IL_0029:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_002e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::Hide()
	IL_0033:  ret 
	IL_0034:  ldarg.0 
	IL_0035:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_003a:  callvirt instance void class MadCat.MainForm::ShowMain()
	IL_003f:  ret 
    } // end of method <>c__DisplayClass44_0::<.ctor>b__6

    // method line 154
    .method assembly hidebysig 
           instance default void '<.ctor>b__7' (object '<p0>', class [mscorlib]System.EventArgs '<p1>')  cil managed 
    {
        	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_0006:  callvirt instance void class MadCat.MainForm::Tick()
	IL_000b:  ret 
    } // end of method <>c__DisplayClass44_0::<.ctor>b__7

    // method line 155
    .method assembly hidebysig 
           instance default void '<.ctor>b__8' ()  cil managed 
    {
        	// Code size 24 (0x18)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_0006:  callvirt instance bool class MadCat.MainForm::OpenFresh()
	IL_000b:  pop 
	IL_000c:  ldarg.0 
	IL_000d:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_0012:  callvirt instance void class MadCat.MainForm::Ui()
	IL_0017:  ret 
    } // end of method <>c__DisplayClass44_0::<.ctor>b__8

    // method line 156
    .method assembly hidebysig 
           instance default void '<.ctor>b__9' (object '<p0>', class [mscorlib]System.EventArgs '<p1>')  cil managed 
    {
        	// Code size 36 (0x24)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_0006:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::Hide()
	IL_000b:  ldarg.0 
	IL_000c:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_0011:  ldc.i4.0 
	IL_0012:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_WindowState(valuetype [System.Windows.Forms]System.Windows.Forms.FormWindowState)
	IL_0017:  ldarg.0 
	IL_0018:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_001d:  ldc.i4.1 
	IL_001e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_ShowInTaskbar(bool)
	IL_0023:  ret 
    } // end of method <>c__DisplayClass44_0::<.ctor>b__9

  } // end of class <>c__DisplayClass44_0

  .class nested private auto ansi sealed beforefieldinit '<>c__DisplayClass44_1'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  int32 i
    .field  public  class MadCat.MainForm/'<>c__DisplayClass44_0' 'CS$<>8__locals1'

    // method line 157
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass44_1::.ctor

    // method line 158
    .method assembly hidebysig 
           instance default void '<.ctor>b__10' (object '<p0>', class [mscorlib]System.EventArgs '<p1>')  cil managed 
    {
        	// Code size 24 (0x18)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.MainForm/'<>c__DisplayClass44_0' MadCat.MainForm/'<>c__DisplayClass44_1'::'CS$<>8__locals1'
	IL_0006:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass44_0'::mainForm
	IL_000b:  ldarg.0 
	IL_000c:  ldfld int32 MadCat.MainForm/'<>c__DisplayClass44_1'::i
	IL_0011:  ldc.i4.0 
	IL_0012:  callvirt instance void class MadCat.MainForm::Select(int32, bool)
	IL_0017:  ret 
    } // end of method <>c__DisplayClass44_1::<.ctor>b__10

  } // end of class <>c__DisplayClass44_1

  .class nested private auto ansi sealed beforefieldinit '<>c__DisplayClass54_0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class MadCat.MainForm '<>4__this'
    .field  public  int32 m

    // method line 159
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass54_0::.ctor

    // method line 160
    .method assembly hidebysig 
           instance default void '<Select>b__0' ()  cil managed 
    {
        	// Code size 18 (0x12)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass54_0'::'<>4__this'
	IL_0006:  ldarg.0 
	IL_0007:  ldfld int32 MadCat.MainForm/'<>c__DisplayClass54_0'::m
	IL_000c:  call instance void class MadCat.MainForm::DoSelect(int32)
	IL_0011:  ret 
    } // end of method <>c__DisplayClass54_0::<Select>b__0

  } // end of class <>c__DisplayClass54_0

  .class nested private auto ansi sealed beforefieldinit '<>c__DisplayClass58_0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class MadCat.MainForm '<>4__this'
    .field  public  int32 late

    // method line 161
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass58_0::.ctor

    // method line 162
    .method assembly hidebysig 
           instance default void '<Tick>b__0' ()  cil managed 
    {
        	// Code size 18 (0x12)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass58_0'::'<>4__this'
	IL_0006:  ldarg.0 
	IL_0007:  ldfld int32 MadCat.MainForm/'<>c__DisplayClass58_0'::late
	IL_000c:  call instance void class MadCat.MainForm::DoSelect(int32)
	IL_0011:  ret 
    } // end of method <>c__DisplayClass58_0::<Tick>b__0

    // method line 163
    .method assembly hidebysig 
           instance default void '<Tick>b__1' ()  cil managed 
    {
        	// Code size 109 (0x6d)
	.maxstack 2
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass58_0'::'<>4__this'
	IL_0006:  ldfld class MadCat.Dac MadCat.MainForm::dac
	IL_000b:  callvirt instance bool class MadCat.Dac::get_IsOpen()
	IL_0010:  brtrue.s IL_0056

	IL_0012:  call int64 class MadCat.K::get_Now()
	IL_0017:  ldarg.0 
	IL_0018:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass58_0'::'<>4__this'
	IL_001d:  ldfld int64 MadCat.MainForm::lastOpenTry
	IL_0022:  sub 
	IL_0023:  ldc.i4 2500
	IL_0028:  conv.i8 
	IL_0029:  ble.s IL_0056

	IL_002b:  ldarg.0 
	IL_002c:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass58_0'::'<>4__this'
	IL_0031:  call int64 class MadCat.K::get_Now()
	IL_0036:  stfld int64 MadCat.MainForm::lastOpenTry
	IL_003b:  ldarg.0 
	IL_003c:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass58_0'::'<>4__this'
	IL_0041:  call instance bool class MadCat.MainForm::OpenFresh()
	IL_0046:  brtrue.s IL_0056

	IL_0048:  ldarg.0 
	IL_0049:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass58_0'::'<>4__this'
	IL_004e:  ldc.i4.0 
	IL_004f:  volatile. 
	IL_0051:  stfld bool modreq ([mscorlib]System.Runtime.CompilerServices.IsVolatile) MadCat.MainForm::connected
	IL_0056:  ldarg.0 
	IL_0057:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass58_0'::'<>4__this'
	IL_005c:  call instance void class MadCat.MainForm::PollMode()
	IL_0061:  ldarg.0 
	IL_0062:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass58_0'::'<>4__this'
	IL_0067:  call instance void class MadCat.MainForm::Ui()
	IL_006c:  ret 
    } // end of method <>c__DisplayClass58_0::<Tick>b__1

  } // end of class <>c__DisplayClass58_0

  .class nested private auto ansi sealed beforefieldinit '<>c__DisplayClass63_0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class [System]System.Net.Sockets.TcpClient c
    .field  public  class MadCat.MainForm '<>4__this'

    // method line 164
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass63_0::.ctor

    // method line 165
    .method assembly hidebysig 
           instance default void '<Serve>b__0' (object '<p0>')  cil managed 
    {
        	// Code size 18 (0x12)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass63_0'::'<>4__this'
	IL_0006:  ldarg.0 
	IL_0007:  ldfld class [System]System.Net.Sockets.TcpClient MadCat.MainForm/'<>c__DisplayClass63_0'::c
	IL_000c:  call instance void class MadCat.MainForm::HandleHttp(class [System]System.Net.Sockets.TcpClient)
	IL_0011:  ret 
    } // end of method <>c__DisplayClass63_0::<Serve>b__0

  } // end of class <>c__DisplayClass63_0

  .class nested private auto ansi sealed beforefieldinit '<>c__DisplayClass72_0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class MadCat.MainForm '<>4__this'
    .field  public  string err
    .field  public  class [mscorlib]System.Threading.ManualResetEvent done

    // method line 166
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass72_0::.ctor

    // method line 167
    .method assembly hidebysig 
           instance default void '<ExitApp>b__0' ()  cil managed 
    {
        	// Code size 48 (0x30)
	.maxstack 2
	.locals init (
		class [mscorlib]System.Exception	V_0)
	.try { // 1
	  .try { // 0
	    IL_0000:  ldarg.0 
	    IL_0001:  ldarg.0 
	    IL_0002:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass72_0'::'<>4__this'
	    IL_0007:  call instance string class MadCat.MainForm::SetBoot()
	    IL_000c:  stfld string MadCat.MainForm/'<>c__DisplayClass72_0'::err
	    IL_0011:  leave.s IL_002f

	  } // end .try 0
	  catch class [mscorlib]System.Exception { // 0
	    IL_0013:  stloc.0 
	    IL_0014:  ldarg.0 
	    IL_0015:  ldloc.0 
	    IL_0016:  callvirt instance string class [mscorlib]System.Exception::get_Message()
	    IL_001b:  stfld string MadCat.MainForm/'<>c__DisplayClass72_0'::err
	    IL_0020:  leave.s IL_002f

	  } // end handler 0
	} // end .try 1
	finally  { // 1
	  IL_0022:  ldarg.0 
	  IL_0023:  ldfld class [mscorlib]System.Threading.ManualResetEvent MadCat.MainForm/'<>c__DisplayClass72_0'::done
	  IL_0028:  callvirt instance bool class [mscorlib]System.Threading.EventWaitHandle::Set()
	  IL_002d:  pop 
	  IL_002e:  endfinally 
	} // end handler 1
	IL_002f:  ret 
    } // end of method <>c__DisplayClass72_0::<ExitApp>b__0

  } // end of class <>c__DisplayClass72_0

  .class nested private auto ansi sealed beforefieldinit '<>c__DisplayClass73_0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class MadCat.MainForm '<>4__this'
    .field  public  unsigned int32 gt
    .field  public  unsigned int32 sgt
    .field  public  unsigned int32[] rw
    .field  public  unsigned int32[] sw
    .field  public  bool enOk
    .field  public  class [mscorlib]System.Func`2<unsigned int32,unsigned int32> rd
    .field  public  class [mscorlib]System.Action`2<unsigned int32,unsigned int32> wr

    // method line 168
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass73_0::.ctor

    // method line 169
    .method assembly hidebysig 
           instance default unsigned int32 '<SetBoot>b__0' (unsigned int32 a)  cil managed 
    {
        	// Code size 20 (0x14)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass73_0'::'<>4__this'
	IL_0006:  ldfld class MadCat.Dac MadCat.MainForm::dac
	IL_000b:  ldarg.1 
	IL_000c:  ldc.i4.8 
	IL_000d:  ldc.i4.0 
	IL_000e:  callvirt instance unsigned int32 class MadCat.Dac::Xfer(unsigned int32, unsigned int8, unsigned int32)
	IL_0013:  ret 
    } // end of method <>c__DisplayClass73_0::<SetBoot>b__0

    // method line 170
    .method assembly hidebysig 
           instance default unsigned int32 '<SetBoot>b__1' (unsigned int32 r)  cil managed 
    {
        	// Code size 21 (0x15)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass73_0'::'<>4__this'
	IL_0006:  ldfld class MadCat.Dac MadCat.MainForm::dac
	IL_000b:  ldarg.1 
	IL_000c:  ldc.i4.s 0x52
	IL_000e:  ldc.i4.0 
	IL_000f:  callvirt instance unsigned int32 class MadCat.Dac::Xfer(unsigned int32, unsigned int8, unsigned int32)
	IL_0014:  ret 
    } // end of method <>c__DisplayClass73_0::<SetBoot>b__1

    // method line 171
    .method assembly hidebysig 
           instance default void '<SetBoot>b__2' (unsigned int32 r, unsigned int32 v)  cil managed 
    {
        	// Code size 22 (0x16)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class MadCat.MainForm MadCat.MainForm/'<>c__DisplayClass73_0'::'<>4__this'
	IL_0006:  ldfld class MadCat.Dac MadCat.MainForm::dac
	IL_000b:  ldarg.1 
	IL_000c:  ldc.i4.s 0x57
	IL_000e:  ldarg.2 
	IL_000f:  callvirt instance unsigned int32 class MadCat.Dac::Xfer(unsigned int32, unsigned int8, unsigned int32)
	IL_0014:  pop 
	IL_0015:  ret 
    } // end of method <>c__DisplayClass73_0::<SetBoot>b__2

    // method line 172
    .method assembly hidebysig 
           instance default bool '<SetBoot>b__3' (int32 o)  cil managed 
    {
        	// Code size 87 (0x57)
	.maxstack 4
	.locals init (
		int32	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld unsigned int32 MadCat.MainForm/'<>c__DisplayClass73_0'::gt
	IL_0006:  ldc.i4.8 
	IL_0007:  ldarg.1 
	IL_0008:  mul 
	IL_0009:  ldc.i4.s 0x1f
	IL_000b:  and 
	IL_000c:  shr.un 
	IL_000d:  ldc.i4 255
	IL_0012:  and 
	IL_0013:  ldarg.0 
	IL_0014:  ldfld unsigned int32 MadCat.MainForm/'<>c__DisplayClass73_0'::sgt
	IL_0019:  ldc.i4.8 
	IL_001a:  ldarg.1 
	IL_001b:  mul 
	IL_001c:  ldc.i4.s 0x1f
	IL_001e:  and 
	IL_001f:  shr.un 
	IL_0020:  ldc.i4 255
	IL_0025:  and 
	IL_0026:  beq.s IL_002a

	IL_0028:  ldc.i4.0 
	IL_0029:  ret 
	IL_002a:  ldc.i4.0 
	IL_002b:  stloc.0 
	IL_002c:  br.s IL_0050

	IL_002e:  ldarg.0 
	IL_002f:  ldfld unsigned int32[] MadCat.MainForm/'<>c__DisplayClass73_0'::rw
	IL_0034:  ldc.i4.s 0x0a
	IL_0036:  ldarg.1 
	IL_0037:  mul 
	IL_0038:  ldloc.0 
	IL_0039:  add 
	IL_003a:  ldelem.u4 
	IL_003b:  ldarg.0 
	IL_003c:  ldfld unsigned int32[] MadCat.MainForm/'<>c__DisplayClass73_0'::sw
	IL_0041:  ldc.i4.s 0x0a
	IL_0043:  ldarg.1 
	IL_0044:  mul 
	IL_0045:  ldloc.0 
	IL_0046:  add 
	IL_0047:  ldelem.u4 
	IL_0048:  beq.s IL_004c

	IL_004a:  ldc.i4.0 
	IL_004b:  ret 
	IL_004c:  ldloc.0 
	IL_004d:  ldc.i4.1 
	IL_004e:  add 
	IL_004f:  stloc.0 
	IL_0050:  ldloc.0 
	IL_0051:  ldc.i4.s 0x0a
	IL_0053:  blt.s IL_002e

	IL_0055:  ldc.i4.1 
	IL_0056:  ret 
    } // end of method <>c__DisplayClass73_0::<SetBoot>b__3

    // method line 173
    .method assembly hidebysig 
           instance default void '<SetBoot>b__4' (int32 o)  cil managed 
    {
        	// Code size 271 (0x10f)
	.maxstack 5
	.locals init (
		unsigned int32	V_0,
		int32	V_1,
		unsigned int32	V_2,
		unsigned int32	V_3)
	IL_0000:  ldc.i4.0 
	IL_0001:  stloc.1 
	IL_0002:  br IL_008f

	IL_0007:  ldarg.0 
	IL_0008:  ldfld unsigned int32[] MadCat.MainForm/'<>c__DisplayClass73_0'::rw
	IL_000d:  ldc.i4.s 0x0a
	IL_000f:  ldarg.1 
	IL_0010:  mul 
	IL_0011:  ldloc.1 
	IL_0012:  add 
	IL_0013:  ldelem.u4 
	IL_0014:  ldarg.0 
	IL_0015:  ldfld unsigned int32[] MadCat.MainForm/'<>c__DisplayClass73_0'::sw
	IL_001a:  ldc.i4.s 0x0a
	IL_001c:  ldarg.1 
	IL_001d:  mul 
	IL_001e:  ldloc.1 
	IL_001f:  add 
	IL_0020:  ldelem.u4 
	IL_0021:  beq.s IL_008b

	IL_0023:  ldarg.0 
	IL_0024:  ldfld bool MadCat.MainForm/'<>c__DisplayClass73_0'::enOk
	IL_0029:  brtrue.s IL_0055

	IL_002b:  ldarg.0 
	IL_002c:  ldfld class [mscorlib]System.Func`2<unsigned int32,unsigned int32> MadCat.MainForm/'<>c__DisplayClass73_0'::rd
	IL_0031:  ldc.i4.s 0x24
	IL_0033:  callvirt instance !1 class [mscorlib]System.Func`2<unsigned int32, unsigned int32>::Invoke(!0)
	IL_0038:  stloc.2 
	IL_0039:  ldloc.2 
	IL_003a:  ldc.i4.1 
	IL_003b:  and 
	IL_003c:  brtrue.s IL_004e

	IL_003e:  ldarg.0 
	IL_003f:  ldfld class [mscorlib]System.Action`2<unsigned int32,unsigned int32> MadCat.MainForm/'<>c__DisplayClass73_0'::wr
	IL_0044:  ldc.i4.s 0x24
	IL_0046:  ldloc.2 
	IL_0047:  ldc.i4.1 
	IL_0048:  or 
	IL_0049:  callvirt instance void class [mscorlib]System.Action`2<unsigned int32, unsigned int32>::Invoke(!0, !1)
	IL_004e:  ldarg.0 
	IL_004f:  ldc.i4.1 
	IL_0050:  stfld bool MadCat.MainForm/'<>c__DisplayClass73_0'::enOk
	IL_0055:  ldarg.0 
	IL_0056:  ldfld class [mscorlib]System.Action`2<unsigned int32,unsigned int32> MadCat.MainForm/'<>c__DisplayClass73_0'::wr
	IL_005b:  ldc.i4.s 0x26
	IL_005d:  ldloc.1 
	IL_005e:  add 
	IL_005f:  ldarg.0 
	IL_0060:  ldfld unsigned int32[] MadCat.MainForm/'<>c__DisplayClass73_0'::sw
	IL_0065:  ldc.i4.s 0x0a
	IL_0067:  ldarg.1 
	IL_0068:  mul 
	IL_0069:  ldloc.1 
	IL_006a:  add 
	IL_006b:  ldelem.u4 
	IL_006c:  callvirt instance void class [mscorlib]System.Action`2<unsigned int32, unsigned int32>::Invoke(!0, !1)
	IL_0071:  ldarg.0 
	IL_0072:  ldfld unsigned int32[] MadCat.MainForm/'<>c__DisplayClass73_0'::rw
	IL_0077:  ldc.i4.s 0x0a
	IL_0079:  ldarg.1 
	IL_007a:  mul 
	IL_007b:  ldloc.1 
	IL_007c:  add 
	IL_007d:  ldarg.0 
	IL_007e:  ldfld unsigned int32[] MadCat.MainForm/'<>c__DisplayClass73_0'::sw
	IL_0083:  ldc.i4.s 0x0a
	IL_0085:  ldarg.1 
	IL_0086:  mul 
	IL_0087:  ldloc.1 
	IL_0088:  add 
	IL_0089:  ldelem.u4 
	IL_008a:  stelem.i4 
	IL_008b:  ldloc.1 
	IL_008c:  ldc.i4.1 
	IL_008d:  add 
	IL_008e:  stloc.1 
	IL_008f:  ldloc.1 
	IL_0090:  ldc.i4.s 0x0a
	IL_0092:  blt IL_0007

	IL_0097:  ldarg.0 
	IL_0098:  ldfld unsigned int32 MadCat.MainForm/'<>c__DisplayClass73_0'::sgt
	IL_009d:  ldc.i4.8 
	IL_009e:  ldarg.1 
	IL_009f:  mul 
	IL_00a0:  ldc.i4.s 0x1f
	IL_00a2:  and 
	IL_00a3:  shr.un 
	IL_00a4:  ldc.i4 255
	IL_00a9:  and 
	IL_00aa:  stloc.0 
	IL_00ab:  ldarg.0 
	IL_00ac:  ldfld unsigned int32 MadCat.MainForm/'<>c__DisplayClass73_0'::gt
	IL_00b1:  ldc.i4.8 
	IL_00b2:  ldarg.1 
	IL_00b3:  mul 
	IL_00b4:  ldc.i4.s 0x1f
	IL_00b6:  and 
	IL_00b7:  shr.un 
	IL_00b8:  ldc.i4 255
	IL_00bd:  and 
	IL_00be:  ldloc.0 
	IL_00bf:  beq.s IL_010e

	IL_00c1:  ldarg.0 
	IL_00c2:  ldfld class [mscorlib]System.Func`2<unsigned int32,unsigned int32> MadCat.MainForm/'<>c__DisplayClass73_0'::rd
	IL_00c7:  ldc.i4.s 0x66
	IL_00c9:  callvirt instance !1 class [mscorlib]System.Func`2<unsigned int32, unsigned int32>::Invoke(!0)
	IL_00ce:  stloc.3 
	IL_00cf:  ldarg.0 
	IL_00d0:  ldfld class [mscorlib]System.Action`2<unsigned int32,unsigned int32> MadCat.MainForm/'<>c__DisplayClass73_0'::wr
	IL_00d5:  ldc.i4.s 0x66
	IL_00d7:  ldloc.3 
	IL_00d8:  ldc.i4 -65536
	IL_00dd:  and 
	IL_00de:  ldc.i4 512
	IL_00e3:  or 
	IL_00e4:  ldloc.0 
	IL_00e5:  or 
	IL_00e6:  callvirt instance void class [mscorlib]System.Action`2<unsigned int32, unsigned int32>::Invoke(!0, !1)
	IL_00eb:  ldarg.0 
	IL_00ec:  ldarg.0 
	IL_00ed:  ldfld unsigned int32 MadCat.MainForm/'<>c__DisplayClass73_0'::gt
	IL_00f2:  ldc.i4 255
	IL_00f7:  ldc.i4.8 
	IL_00f8:  ldarg.1 
	IL_00f9:  mul 
	IL_00fa:  ldc.i4.s 0x1f
	IL_00fc:  and 
	IL_00fd:  shl 
	IL_00fe:  not 
	IL_00ff:  and 
	IL_0100:  ldloc.0 
	IL_0101:  ldc.i4.8 
	IL_0102:  ldarg.1 
	IL_0103:  mul 
	IL_0104:  ldc.i4.s 0x1f
	IL_0106:  and 
	IL_0107:  shl 
	IL_0108:  or 
	IL_0109:  stfld unsigned int32 MadCat.MainForm/'<>c__DisplayClass73_0'::gt
	IL_010e:  ret 
    } // end of method <>c__DisplayClass73_0::<SetBoot>b__4

  } // end of class <>c__DisplayClass73_0

  } // end of class MadCat.MainForm
}

.namespace MadCat
{
  .class private auto ansi abstract sealed beforefieldinit Program
  	extends [mscorlib]System.Object
  {

    // method line 126
    .method private static hidebysig 
           default void Main (string[] args)  cil managed 
    {
        .custom instance void class [mscorlib]System.STAThreadAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        	.entrypoint
	// Code size 299 (0x12b)
	.maxstack 4
	.locals init (
		bool	V_0,
		class [mscorlib]System.Threading.Mutex	V_1)
	IL_0000:  ldc.i4.1 
	IL_0001:  ldstr "MadCatEQSeletor.SingleInstance"
	IL_0006:  ldloca.s 0
	IL_0008:  newobj instance void class [mscorlib]System.Threading.Mutex::'.ctor'(bool, string, [out] bool&)
	IL_000d:  stloc.1 
	.try { // 2
	  IL_000e:  ldloc.0 
	  IL_000f:  brtrue.s IL_0040

	  .try { // 0
	    IL_0011:  ldc.i4 65535
	    IL_0016:  newobj instance void native int::'.ctor'(int32)
	    IL_001b:  ldstr "MadCatEQSeletor.Show"
	    IL_0020:  call int32 class MadCat.Native::RegisterWindowMessage(string)
	    IL_0025:  ldsfld native int [mscorlib]System.IntPtr::Zero
	    IL_002a:  ldsfld native int [mscorlib]System.IntPtr::Zero
	    IL_002f:  call bool class MadCat.Native::PostMessage(native int, int32, native int, native int)
	    IL_0034:  pop 
	    IL_0035:  leave IL_012a

	  } // end .try 0
	  catch class [mscorlib]System.Object { // 0
	    IL_003a:  pop 
	    IL_003b:  leave IL_012a

	  } // end handler 0
	  IL_0040:  ldc.i4.5 
	  IL_0041:  newarr [mscorlib]System.Object
	  IL_0046:  dup 
	  IL_0047:  ldc.i4.0 
	  IL_0048:  ldstr bytearray (
	69 00 6e 00 ed 00 63 00 69 00 6f 00 2c 00 20 00  // i.n...c.i.o.,. .
	01 )                                             // .
	
	  IL_004d:  stelem.ref 
	  IL_004e:  dup 
	  IL_004f:  ldc.i4.1 
	  IL_0050:  call class [mscorlib]System.OperatingSystem class [mscorlib]System.Environment::get_OSVersion()
	  IL_0055:  stelem.ref 
	  IL_0056:  dup 
	  IL_0057:  ldc.i4.2 
	  IL_0058:  ldstr ", .NET "
	  IL_005d:  stelem.ref 
	  IL_005e:  dup 
	  IL_005f:  ldc.i4.3 
	  IL_0060:  call class [mscorlib]System.Version class [mscorlib]System.Environment::get_Version()
	  IL_0065:  stelem.ref 
	  IL_0066:  dup 
	  IL_0067:  ldc.i4.4 
	  IL_0068:  call bool class [mscorlib]System.Environment::get_Is64BitProcess()
	  IL_006d:  brfalse.s IL_0076

	  IL_006f:  ldstr ", 64 bits"
	  IL_0074:  br.s IL_007b

	  IL_0076:  ldstr ", 32 bits"
	  IL_007b:  stelem.ref 
	  IL_007c:  call string string::Concat(object[])
	  IL_0081:  call void class MadCat.Log::W(string)
	  IL_0086:  ldc.i4.2 
	  IL_0087:  call void class [System.Windows.Forms]System.Windows.Forms.Application::SetUnhandledExceptionMode(valuetype [System.Windows.Forms]System.Windows.Forms.UnhandledExceptionMode)
	  IL_008c:  ldsfld class [System]System.Threading.ThreadExceptionEventHandler MadCat.Program/'<>c'::'<>9__0_0'
	  IL_0091:  dup 
	  IL_0092:  brtrue.s IL_00ab

	  IL_0094:  pop 
	  IL_0095:  ldsfld class MadCat.Program/'<>c' MadCat.Program/'<>c'::'<>9'
	  IL_009a:  ldftn instance void class MadCat.Program/'<>c'::'<Main>b__0_0'(object, class [System]System.Threading.ThreadExceptionEventArgs)
	  IL_00a0:  newobj instance void class [System]System.Threading.ThreadExceptionEventHandler::'.ctor'(object, native int)
	  IL_00a5:  dup 
	  IL_00a6:  stsfld class [System]System.Threading.ThreadExceptionEventHandler MadCat.Program/'<>c'::'<>9__0_0'
	  IL_00ab:  call void class [System.Windows.Forms]System.Windows.Forms.Application::add_ThreadException(class [System]System.Threading.ThreadExceptionEventHandler)
	  IL_00b0:  call class [mscorlib]System.AppDomain class [mscorlib]System.AppDomain::get_CurrentDomain()
	  IL_00b5:  ldsfld class [mscorlib]System.UnhandledExceptionEventHandler MadCat.Program/'<>c'::'<>9__0_1'
	  IL_00ba:  dup 
	  IL_00bb:  brtrue.s IL_00d4

	  IL_00bd:  pop 
	  IL_00be:  ldsfld class MadCat.Program/'<>c' MadCat.Program/'<>c'::'<>9'
	  IL_00c3:  ldftn instance void class MadCat.Program/'<>c'::'<Main>b__0_1'(object, class [mscorlib]System.UnhandledExceptionEventArgs)
	  IL_00c9:  newobj instance void class [mscorlib]System.UnhandledExceptionEventHandler::'.ctor'(object, native int)
	  IL_00ce:  dup 
	  IL_00cf:  stsfld class [mscorlib]System.UnhandledExceptionEventHandler MadCat.Program/'<>c'::'<>9__0_1'
	  IL_00d4:  callvirt instance void class [mscorlib]System.AppDomain::add_UnhandledException(class [mscorlib]System.UnhandledExceptionEventHandler)
	  .try { // 1
	    IL_00d9:  call bool class MadCat.Native::SetProcessDPIAware()
	    IL_00de:  pop 
	    IL_00df:  leave.s IL_00e4

	  } // end .try 1
	  catch class [mscorlib]System.Object { // 1
	    IL_00e1:  pop 
	    IL_00e2:  leave.s IL_00e4

	  } // end handler 1
	  IL_00e4:  call void class [System.Windows.Forms]System.Windows.Forms.Application::EnableVisualStyles()
	  IL_00e9:  ldc.i4.0 
	  IL_00ea:  call void class [System.Windows.Forms]System.Windows.Forms.Application::SetCompatibleTextRenderingDefault(bool)
	  IL_00ef:  ldarg.0 
	  IL_00f0:  ldsfld class [mscorlib]System.Predicate`1<string> MadCat.Program/'<>c'::'<>9__0_2'
	  IL_00f5:  dup 
	  IL_00f6:  brtrue.s IL_010f

	  IL_00f8:  pop 
	  IL_00f9:  ldsfld class MadCat.Program/'<>c' MadCat.Program/'<>c'::'<>9'
	  IL_00fe:  ldftn instance bool class MadCat.Program/'<>c'::'<Main>b__0_2'(string)
	  IL_0104:  newobj instance void class [mscorlib]System.Predicate`1<string>::'.ctor'(object, native int)
	  IL_0109:  dup 
	  IL_010a:  stsfld class [mscorlib]System.Predicate`1<string> MadCat.Program/'<>c'::'<>9__0_2'
	  IL_010f:  call bool class [mscorlib]System.Array::Exists<string> (!!0[], class [mscorlib]System.Predicate`1<!!0>)
	  IL_0114:  newobj instance void class MadCat.MainForm::'.ctor'(bool)
	  IL_0119:  call void class [System.Windows.Forms]System.Windows.Forms.Application::Run(class [System.Windows.Forms]System.Windows.Forms.Form)
	  IL_011e:  leave.s IL_012a

	} // end .try 2
	finally  { // 2
	  IL_0120:  ldloc.1 
	  IL_0121:  brfalse.s IL_0129

	  IL_0123:  ldloc.1 
	  IL_0124:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0129:  endfinally 
	} // end handler 2
	IL_012a:  ret 
    } // end of method Program::Main

  .class nested private auto ansi sealed serializable beforefieldinit '<>c'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public static initonly  class MadCat.Program/'<>c' '<>9'
    .field  public static  class [System]System.Threading.ThreadExceptionEventHandler '<>9__0_0'
    .field  public static  class [mscorlib]System.UnhandledExceptionEventHandler '<>9__0_1'
    .field  public static  class [mscorlib]System.Predicate`1<string> '<>9__0_2'

    // method line 174
    .method private static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        	// Code size 11 (0xb)
	.maxstack 8
	IL_0000:  newobj instance void class MadCat.Program/'<>c'::'.ctor'()
	IL_0005:  stsfld class MadCat.Program/'<>c' MadCat.Program/'<>c'::'<>9'
	IL_000a:  ret 
    } // end of method <>c::.cctor

    // method line 175
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c::.ctor

    // method line 176
    .method assembly hidebysig 
           instance default void '<Main>b__0_0' (object a, class [System]System.Threading.ThreadExceptionEventArgs e)  cil managed 
    {
        	// Code size 79 (0x4f)
	.maxstack 4
	IL_0000:  ldstr "ERRO: "
	IL_0005:  ldarg.2 
	IL_0006:  callvirt instance class [mscorlib]System.Exception class [System]System.Threading.ThreadExceptionEventArgs::get_Exception()
	IL_000b:  dup 
	IL_000c:  brtrue.s IL_0012

	IL_000e:  pop 
	IL_000f:  ldnull 
	IL_0010:  br.s IL_0017

	IL_0012:  callvirt instance string object::ToString()
	IL_0017:  call string string::Concat(string, string)
	IL_001c:  call void class MadCat.Log::W(string)
	IL_0021:  ldstr "Erro: "
		  call string class MadCat.X::T(string)
	IL_0026:  ldarg.2 
	IL_0027:  callvirt instance class [mscorlib]System.Exception class [System]System.Threading.ThreadExceptionEventArgs::get_Exception()
	IL_002c:  callvirt instance string class [mscorlib]System.Exception::get_Message()
	IL_0031:  ldstr "\n\nDetalhes em "
		  call string class MadCat.X::T(string)
	IL_0036:  call string class MadCat.Log::get_FilePath()
	IL_003b:  call string string::Concat(string, string, string, string)
	IL_0040:  ldstr "MadCatEQ Seletor de Slots"
		  call string class MadCat.X::T(string)
	IL_0045:  ldc.i4.0 
	IL_0046:  ldc.i4.s 0x10
	IL_0048:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(string, string, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxButtons, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxIcon)
	IL_004d:  pop 
	IL_004e:  ret 
    } // end of method <>c::<Main>b__0_0

    // method line 177
    .method assembly hidebysig 
           instance default void '<Main>b__0_1' (object a, class [mscorlib]System.UnhandledExceptionEventArgs e)  cil managed 
    {
        	// Code size 94 (0x5e)
	.maxstack 4
	IL_0000:  ldstr "ERRO FATAL: "
	IL_0005:  ldarg.2 
	IL_0006:  callvirt instance object class [mscorlib]System.UnhandledExceptionEventArgs::get_ExceptionObject()
	IL_000b:  dup 
	IL_000c:  brtrue.s IL_0012

	IL_000e:  pop 
	IL_000f:  ldnull 
	IL_0010:  br.s IL_0017

	IL_0012:  callvirt instance string object::ToString()
	IL_0017:  call string string::Concat(string, string)
	IL_001c:  call void class MadCat.Log::W(string)
	.try { // 0
	  IL_0021:  ldc.i4.4 
	  IL_0022:  newarr [mscorlib]System.Object
	  IL_0027:  dup 
	  IL_0028:  ldc.i4.0 
	  IL_0029:  ldstr "Erro: "
		  call string class MadCat.X::T(string)
	  IL_002e:  stelem.ref 
	  IL_002f:  dup 
	  IL_0030:  ldc.i4.1 
	  IL_0031:  ldarg.2 
	  IL_0032:  callvirt instance object class [mscorlib]System.UnhandledExceptionEventArgs::get_ExceptionObject()
	  IL_0037:  stelem.ref 
	  IL_0038:  dup 
	  IL_0039:  ldc.i4.2 
	  IL_003a:  ldstr "\n\nDetalhes em "
		  call string class MadCat.X::T(string)
	  IL_003f:  stelem.ref 
	  IL_0040:  dup 
	  IL_0041:  ldc.i4.3 
	  IL_0042:  call string class MadCat.Log::get_FilePath()
	  IL_0047:  stelem.ref 
	  IL_0048:  call string string::Concat(object[])
	  IL_004d:  ldstr "MadCatEQ Seletor de Slots"
		  call string class MadCat.X::T(string)
	  IL_0052:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(string, string)
	  IL_0057:  pop 
	  IL_0058:  leave.s IL_005d

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_005a:  pop 
	  IL_005b:  leave.s IL_005d

	} // end handler 0
	IL_005d:  ret 
    } // end of method <>c::<Main>b__0_1

    // method line 178
    .method assembly hidebysig 
           instance default bool '<Main>b__0_2' (string a)  cil managed 
    {
        	// Code size 13 (0xd)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldstr "--tray"
	IL_0006:  ldc.i4.5 
	IL_0007:  callvirt instance bool string::Equals(string, valuetype [mscorlib]System.StringComparison)
	IL_000c:  ret 
    } // end of method <>c::<Main>b__0_2

  } // end of class <>c

  } // end of class MadCat.Program
}

// @@X@@ (código de X.cs, enxertado pelo build.py)
