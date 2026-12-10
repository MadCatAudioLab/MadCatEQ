#!/usr/bin/env python3
"""Monta o "MadCatEQ Seletor de Slots.exe".

Uso (na raiz do repositório):  python3 seletor-de-slots/src/build.py
Precisa do Mono (mcs, monodis, ilasm: pacotes mono-devel e mono-utils).

1. compila X.cs (idioma, HTML do app) e enxerta o IL dele no IL do programa;
2. embute o index.html atual do repositório como app.html (cópia usada sem internet);
3. monta com o ilasm e devolve ao exe o ícone e as informações de versão (win32res.bin).
"""
import os, re, shutil, struct, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, '..', '..'))
OUT = os.path.join(ROOT, 'seletor-de-slots', 'MadCatEQ Seletor de Slots.exe')
IL = os.path.join(HERE, 'MadCatEQ Seletor de Slots.il')


def run(*a, **k):
    print('+', ' '.join(a)); return subprocess.run(a, check=True, **k)


def al(x, a): return (x + a - 1) // a * a


def graft_rsrc(res, exe):
    """põe a seção .rsrc (ícone + versão) no exe gerado pelo ilasm, que sai sem recursos Win32"""
    rva0 = struct.unpack_from('<I', res, 0)[0]; raw = bytearray(res[4:])
    d = bytearray(open(exe, 'rb').read())
    pe = struct.unpack_from('<I', d, 0x3c)[0]; opt = pe + 24
    n = struct.unpack_from('<H', d, pe + 6)[0]; so = opt + struct.unpack_from('<H', d, pe + 20)[0]
    salign, falign = struct.unpack_from('<II', d, opt + 32)
    secs = [struct.unpack_from('<IIII', d, so + i * 40 + 8) for i in range(n)]
    nva = al(max(va + vs for vs, va, rs, rp in secs), salign); delta = nva - rva0

    def walk(off):
        nn, ni = struct.unpack_from('<HH', raw, off + 12)
        for k in range(nn + ni):
            ptr = struct.unpack_from('<I', raw, off + 16 + k * 8 + 4)[0]
            if ptr & 0x80000000: walk(ptr & 0x7fffffff)
            else: struct.pack_into('<I', raw, ptr, struct.unpack_from('<I', raw, ptr)[0] + delta)
    walk(0)
    if so + (n + 1) * 40 > struct.unpack_from('<I', d, opt + 60)[0]: sys.exit('sem espaço no cabeçalho para a seção .rsrc')
    rp = al(len(d), falign); d += b'\0' * (rp - len(d)); rs = al(len(raw), falign); d += raw + b'\0' * (rs - len(raw))
    struct.pack_into('<8sIIIIIIHHI', d, so + n * 40, b'.rsrc', len(raw), nva, rs, rp, 0, 0, 0, 0, 0x40000040)
    struct.pack_into('<H', d, pe + 6, n + 1)
    struct.pack_into('<I', d, opt + 56, al(nva + len(raw), salign))
    struct.pack_into('<I', d, opt + 8, struct.unpack_from('<I', d, opt + 8)[0] + rs)
    struct.pack_into('<II', d, opt + 96 + 2 * 8, nva, len(raw))
    struct.pack_into('<H', d, opt + 68, 2)      # GUI, sem console
    open(exe, 'wb').write(d)


def main():
    tmp = tempfile.mkdtemp()
    try:
        run('mcs', '-sdk:4', '-target:library', '-r:System.Windows.Forms', '-r:System.Drawing',
            '-out:' + os.path.join(tmp, 'X.dll'), os.path.join(HERE, 'X.cs'))
        xil = subprocess.run(['monodis', os.path.join(tmp, 'X.dll')], check=True, capture_output=True, text=True).stdout
        if '<PrivateImplementationDetails>' in xil: sys.exit('X.cs gerou <PrivateImplementationDetails>: evite switch em string e arrays de números com inicializador')
        a = xil.index('  .class private auto ansi abstract sealed X')
        b = xil.index('} // end of class MadCat.X') + len('} // end of class MadCat.X')
        body = '.namespace MadCat\n{\n' + re.sub(r'// Method begins at RVA 0x\w+\n', '', xil[a:b]) + '\n}\n'
        il = open(IL, encoding='utf-8').read().rstrip() + '\n' + body
        open(os.path.join(tmp, 'app.il'), 'w', encoding='utf-8').write(il)
        shutil.copy(os.path.join(ROOT, 'index.html'), os.path.join(tmp, 'app.html'))
        for f in ('cat.png', 'app.ico'): shutil.copy(os.path.join(HERE, f), tmp)
        exe = os.path.join(tmp, 'out.exe')
        r = subprocess.run(['ilasm', '/exe', '/output:' + exe, 'app.il'], cwd=tmp, capture_output=True, text=True)
        if r.returncode or not os.path.exists(exe): print(r.stdout, r.stderr); sys.exit('ilasm falhou')
        graft_rsrc(open(os.path.join(HERE, 'win32res.bin'), 'rb').read(), exe)
        shutil.copy(exe, OUT)
        print('ok:', OUT, os.path.getsize(OUT), 'bytes')
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


if __name__ == '__main__':
    main()
