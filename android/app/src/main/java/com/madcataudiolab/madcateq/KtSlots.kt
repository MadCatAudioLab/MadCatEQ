package com.madcataudiolab.madcateq

import android.hardware.usb.UsbConstants
import android.hardware.usb.UsbDevice
import android.hardware.usb.UsbDeviceConnection
import android.hardware.usb.UsbEndpoint
import android.hardware.usb.UsbInterface
import android.hardware.usb.UsbManager
import android.os.SystemClock

/**
 * Troca de slot das DACs KT de 4 slots (firmware MadCat) direto pelo USB, sem o WebView: usada pelo widget quando o
 * app não está com a DAC aberta. Mesmo protocolo e mesmos endereços do driver multiBase do index.html (e do Seletor
 * de Slots do Windows): relatório 0x4B = endereço (4 bytes LE), comando, 0, valor (4 bytes LE).
 *   0x52 = ler registrador, 0x57 = escrever registrador, 0x08 = ler memória (4 primeiros bytes da resposta).
 * Antes de qualquer escrita confere o firmware MadCat (hash no r 0x10 e o patch gravado em CAVE); senão não envia nada.
 */
object KtSlots {

    /**
     * sig: valor exigido em [cave] (0 = qualquer valor ≠ FFFFFFFF). pal[m] = cor do modo m na ordem do widget
     * (0 lilás, 1 azul, 2 verde, 3 vermelho); o widget guarda e envia sempre o índice da cor. mask: bits do modo na RAM.
     */
    class Prof(val vid: Int, val pid: Int, val hash: Long, val cave: Int, val ramMode: Int,
               val sig: Long = 0L, val pal: IntArray = intArrayOf(0, 1, 2, 3), val mask: Long = 0xFFFFL)

    /** Mesmos valores de KZC04, JM12 (0x2003 e 0x0111), MT5M, TCMM e KZM2 no index.html. */
    val PROFS = listOf(
        // a KZ AM02 nova de fábrica (V01.0, hash "33e2") tem o mesmo VID:PID: o hash a separa (NotMadCat)
        Prof(0x31B2, 0x0313, 0x65663837L, 0x8F850, 0x41504),   // KZ AM02 MadCat
        Prof(0x31B2, 0x2003, 0x32373734L, 0x8F540, 0x4FBA4),   // JCALLY JM12 MadCat até a v12
        // JCALLY JM12 MadCat v13: mesmo VID:PID da JM12 de fábrica (e da QKZ TC Max/Soundbrenner de fábrica); o hash "4772" e a cave separam
        Prof(0x31B2, 0x0111, 0x32373734L, 0x8F540, 0x4FBA4),
        // TRN MT5 MadCat: mesmo VID:PID e hash da MT5/TC Max de fábrica; assinatura "MT5M" em 0x8ED60
        Prof(0x31B2, 0x0111, 0x30633731L, 0x8ED60, 0x426B4, sig = 0x4D35544DL, pal = intArrayOf(0, 2, 3, 1)),
        // QKZ TC Max MadCat: mesmo firmware, hash e endereços da MT5 MadCat; só a assinatura muda, "TCMM"
        Prof(0x31B2, 0x0111, 0x30633731L, 0x8ED60, 0x426B4, sig = 0x4D4D4354L, pal = intArrayOf(0, 2, 3, 1)),
        // KZ M2 MadCat: mesmo VID:PID da M2 de fábrica; assinatura "KZM2" em 0x8F9C4; modo em u8; modos 0..3 = lilás, verde, vermelho, azul
        Prof(0x31B2, 0x0331, 0x36363538L, 0x8F9C4, 0x41508, sig = 0x324D5A4BL, pal = intArrayOf(0, 2, 3, 1), mask = 0xFFL),
    )
    private const val RID = 0x4B
    private const val R_HASH = 0x10
    private const val R_MODE = 0xF0
    private const val SETTLE = 400L
    private const val MEM_GAP = 20L

    class NotMadCat : Exception("firmware de fábrica")

    fun find(um: UsbManager): Pair<UsbDevice, Prof>? {
        for (d in um.deviceList.values) {
            val p = PROFS.firstOrNull { it.vid == d.vendorId && it.pid == d.productId } ?: continue
            return d to p
        }
        return null
    }

    private class Sess(
        val c: UsbDeviceConnection, val intf: UsbInterface, val num: Int,
        val epIn: UsbEndpoint, val epOut: UsbEndpoint?, val outLen: Int, val ids: Boolean
    )

    /** Lê o slot ou troca para o slot c e devolve o slot lido depois (sempre como índice da cor do widget). */
    fun run(um: UsbManager, d: UsbDevice, p0: Prof, setTo: Int?): Int {
        val c = um.openDevice(d) ?: throw Exception("não foi possível abrir a DAC")
        var s: Sess? = null
        try {
            s = claim(d, c) ?: throw Exception("interface 0x4B não encontrada")
            // mais de uma MadCat no mesmo VID:PID (JM12, MT5 e TC Max em 0x0111): vale o perfil do hash lido e, com o mesmo
            // hash (MT5 e TC Max, mesmos endereços), o da assinatura
            val h = xfer(s, R_HASH, 0x52, 0) and 0xFFFFFFFFL
            val ps = PROFS.filter { it.vid == p0.vid && it.pid == p0.pid && it.hash == h }
            if (ps.isEmpty()) throw NotMadCat()
            val cv = mem32(s, ps[0].cave)
            if (cv == 0xFFFFFFFFL) throw NotMadCat()   // sem o patch: troca de slot não é segura
            val p = ps.firstOrNull { it.sig == 0L || it.sig == cv } ?: throw NotMadCat()
            if (setTo != null && setTo in 0..3) {
                val mode = p.pal.indexOf(setTo)
                if (mode in 0..3) {
                    xfer(s, R_MODE, 0x57, mode.toLong())   // mesmo efeito do botão físico
                    SystemClock.sleep(SETTLE)
                }
            }
            val m = (mem32(s, p.ramMode) and p.mask).toInt()
            if (m !in 0..3) throw Exception("modo inválido na RAM")
            return p.pal[m]
        } finally {
            if (s != null) try { c.releaseInterface(s.intf) } catch (_: Exception) {}
            try { c.close() } catch (_: Exception) {}
        }
    }

    // ---------------------------------------------------------------- interface com o relatório 0x4B

    private fun claim(d: UsbDevice, c: UsbDeviceConnection): Sess? {
        for (k in 0 until d.interfaceCount) {
            val intf = d.getInterface(k)
            if (intf.interfaceClass != UsbConstants.USB_CLASS_HID || intf.alternateSetting != 0) continue
            if (!c.claimInterface(intf, true)) continue
            val desc = descriptor(c, intf.id)
            val out = outputBits(desc)
            var epIn: UsbEndpoint? = null
            var epOut: UsbEndpoint? = null
            for (e in 0 until intf.endpointCount) {
                val ep = intf.getEndpoint(e)
                if (ep.type != UsbConstants.USB_ENDPOINT_XFER_INT) continue
                if (ep.direction == UsbConstants.USB_DIR_IN) { if (epIn == null) epIn = ep } else if (epOut == null) epOut = ep
            }
            val bits = out.first[RID]
            if (bits != null && epIn != null) return Sess(c, intf, intf.id, epIn, epOut, maxOf((bits + 7) / 8, 10), out.second)
            try { c.releaseInterface(intf) } catch (_: Exception) {}
        }
        return null
    }

    private fun descriptor(c: UsbDeviceConnection, n: Int): ByteArray {
        for (t in 0 until 3) {
            val buf = ByteArray(4096)
            val r = c.controlTransfer(0x81, 0x06, 0x2200, n, buf, buf.size, 1000)   // GET_DESCRIPTOR (relatório HID)
            if (r > 0) return buf.copyOf(r)
            SystemClock.sleep(50)
        }
        return ByteArray(0)
    }

    /** Bits de cada relatório de saída (por ID) e se o descritor usa IDs. */
    private fun outputBits(b: ByteArray): Pair<Map<Int, Int>, Boolean> {
        val out = HashMap<Int, Int>()
        var size = 0; var count = 0; var id = 0; var ids = false
        var i = 0
        while (i < b.size) {
            val p = b[i].toInt() and 0xFF
            if (p == 0xFE) { i += 3 + (if (i + 1 < b.size) b[i + 1].toInt() and 0xFF else 0); continue }   // item longo
            val n = intArrayOf(0, 1, 2, 4)[p and 3]
            var v = 0
            for (k in 0 until n) if (i + 1 + k < b.size) v = v or ((b[i + 1 + k].toInt() and 0xFF) shl (8 * k))
            when (p and 0xFC) {
                0x74 -> size = v                                   // Report Size
                0x94 -> count = v                                  // Report Count
                0x84 -> { id = v; ids = true }                     // Report ID
                0x90 -> out[id] = (out[id] ?: 0) + size * count    // Output
            }
            i += 1 + n
        }
        return out to ids
    }

    // ---------------------------------------------------------------- comandos KT

    private fun mem32(s: Sess, a: Int): Long {
        SystemClock.sleep(MEM_GAP)
        return xfer(s, a, 0x08, 0)
    }

    /** Envia um comando e espera a resposta (0x08: 4 primeiros bytes; 0x52/0x57: valor da resposta de mesmo endereço). */
    private fun xfer(s: Sess, addr: Int, cmd: Int, v: Long): Long {
        val buf = ByteArray(maxOf(s.epIn.maxPacketSize, 64))
        for (k in 0 until 4) if (s.c.bulkTransfer(s.epIn, buf, buf.size, 5) <= 0) break   // descarta relatórios velhos
        val pl = byteArrayOf(
            addr.toByte(), (addr shr 8).toByte(), (addr shr 16).toByte(), (addr ushr 24).toByte(), cmd.toByte(), 0,
            v.toByte(), (v shr 8).toByte(), (v shr 16).toByte(), (v shr 24).toByte()
        )
        val pre = if (s.ids) 1 else 0
        val f = ByteArray(pre + s.outLen)
        if (s.ids) f[0] = RID.toByte()
        pl.copyInto(f, pre)
        val w = if (s.epOut != null) s.c.bulkTransfer(s.epOut, f, f.size, 1000)
        else s.c.controlTransfer(0x21, 0x09, 0x0200 or RID, s.num, f, f.size, 1000)   // SET_REPORT (saída)
        if (w < 0) throw Exception("falha no envio USB")
        val end = SystemClock.uptimeMillis() + 1500
        while (SystemClock.uptimeMillis() < end) {
            val r = s.c.bulkTransfer(s.epIn, buf, buf.size, 200)
            if (r <= 0) continue
            val o = if (s.ids) 1 else 0
            if (s.ids && (buf[0].toInt() and 0xFF) != RID) continue
            if (r - o < 10) continue
            fun u(k: Int) = (buf[o + k].toLong() and 0xFF)
            if (cmd == 0x08) return u(0) or (u(1) shl 8) or (u(2) shl 16) or (u(3) shl 24)
            val a = u(0) or (u(1) shl 8) or (u(2) shl 16) or (u(3) shl 24)
            if (u(4).toInt() == cmd && a == (addr.toLong() and 0xFFFFFFFFL)) return u(6) or (u(7) shl 8) or (u(8) shl 16) or (u(9) shl 24)
        }
        throw Exception("sem resposta da DAC")
    }
}
