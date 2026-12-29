package com.madcataudiolab.madcateq

import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.hardware.usb.UsbConstants
import android.hardware.usb.UsbDevice
import android.hardware.usb.UsbDeviceConnection
import android.hardware.usb.UsbEndpoint
import android.hardware.usb.UsbInterface
import android.hardware.usb.UsbManager
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import androidx.core.content.ContextCompat
import org.json.JSONArray
import org.json.JSONObject
import java.util.concurrent.ExecutorService
import java.util.concurrent.Executors

/**
 * Ponte USB HID para o navigator.hid do hid-android.js (sem root: API UsbManager do Android).
 *
 * Só as interfaces HID (classe 3) das DACs que o usuário autorizou são tocadas. Ao descrever uma interface, o app
 * a assume (claimInterface) e lê o descritor de relatórios; as interfaces de áudio ficam com o sistema, então o som
 * continua normalmente. Enquanto o app estiver com a DAC, os botões HID dela (se houver) podem não responder.
 *
 * Identificador de cada interface: "<deviceName>#<número da interface>", ex.: "/dev/bus/usb/001/005#3".
 * Respostas assíncronas voltam ao JS por __mcHid.cb(id, erro, carga); relatórios de entrada por __mcHid.input.
 */
class UsbHid(private val ctx: Context, private val js: (String) -> Unit) {

    private val um = ctx.getSystemService(Context.USB_SERVICE) as UsbManager
    private val main = Handler(Looper.getMainLooper())
    private val lock = Any()

    private class Iface(
        val id: String, val num: Int, val intf: UsbInterface,
        val epIn: UsbEndpoint?, val epOut: UsbEndpoint?, val desc: ByteArray
    ) {
        @Volatile var reading = false
        var reader: Thread? = null
    }

    private class Conn(val dev: UsbDevice, val c: UsbDeviceConnection) {
        val ifaces = LinkedHashMap<Int, Iface>()
        val io: ExecutorService = Executors.newSingleThreadExecutor()   // envios em fila, um por vez
    }

    private val conns = HashMap<String, Conn>()                 // por deviceName
    private val wanted = HashSet<String>()                      // "vid:pid" usados nesta sessão: ao religar, pede a permissão de novo
    private val permWait = HashMap<String, MutableList<(Boolean) -> Unit>>()

    private val permAction = ctx.packageName + ".USB_PERMISSION"

    private val receiver = object : BroadcastReceiver() {
        override fun onReceive(c: Context, i: Intent) {
            val dev = usbDeviceOf(i) ?: return
            when (i.action) {
                permAction -> {
                    val ok = i.getBooleanExtra(UsbManager.EXTRA_PERMISSION_GRANTED, false) || um.hasPermission(dev)
                    val L = synchronized(lock) { permWait.remove(dev.deviceName) } ?: return
                    L.forEach { it(ok) }
                }
                UsbManager.ACTION_USB_DEVICE_ATTACHED -> onAttach(dev)
                UsbManager.ACTION_USB_DEVICE_DETACHED -> onDetach(dev)
            }
        }
    }

    init {
        val f = IntentFilter().apply {
            addAction(permAction)
            addAction(UsbManager.ACTION_USB_DEVICE_ATTACHED)
            addAction(UsbManager.ACTION_USB_DEVICE_DETACHED)
        }
        ContextCompat.registerReceiver(ctx, receiver, f, ContextCompat.RECEIVER_NOT_EXPORTED)
    }

    @Suppress("DEPRECATION")
    private fun usbDeviceOf(i: Intent): UsbDevice? =
        if (Build.VERSION.SDK_INT >= 33) i.getParcelableExtra(UsbManager.EXTRA_DEVICE, UsbDevice::class.java)
        else i.getParcelableExtra(UsbManager.EXTRA_DEVICE)

    private fun key(d: UsbDevice) = "${d.vendorId}:${d.productId}"

    private fun hidNums(d: UsbDevice): List<Int> =
        (0 until d.interfaceCount).map { d.getInterface(it) }
            .filter { it.interfaceClass == UsbConstants.USB_CLASS_HID }
            .map { it.id }.distinct()

    // ---------------------------------------------------------------- permissão

    private fun withPermission(d: UsbDevice, done: (Boolean) -> Unit) {
        if (um.hasPermission(d)) { done(true); return }
        val first = synchronized(lock) {
            val L = permWait.getOrPut(d.deviceName) { mutableListOf() }
            L.add(done)
            L.size == 1
        }
        if (!first) return
        val flags = if (Build.VERSION.SDK_INT >= 31) PendingIntent.FLAG_MUTABLE else 0
        val pi = PendingIntent.getBroadcast(ctx, 0, Intent(permAction).setPackage(ctx.packageName), flags)
        main.post { um.requestPermission(d, pi) }
    }

    // ---------------------------------------------------------------- descrição (assume a interface e lê o descritor HID)

    private fun conn(d: UsbDevice): Conn? = synchronized(lock) {
        conns[d.deviceName] ?: um.openDevice(d)?.let { Conn(d, it).also { c -> conns[d.deviceName] = c } }
    }

    private fun describe(d: UsbDevice): List<Iface> {
        val c = conn(d) ?: return emptyList()
        return synchronized(lock) {
            for (n in hidNums(d)) {
                if (c.ifaces.containsKey(n)) continue
                val intf = (0 until d.interfaceCount).map { d.getInterface(it) }.first { it.id == n && it.interfaceClass == UsbConstants.USB_CLASS_HID }
                if (!c.c.claimInterface(intf, true)) continue
                var epIn: UsbEndpoint? = null
                var epOut: UsbEndpoint? = null
                for (k in 0 until intf.endpointCount) {
                    val e = intf.getEndpoint(k)
                    if (e.type != UsbConstants.USB_ENDPOINT_XFER_INT) continue
                    if (e.direction == UsbConstants.USB_DIR_IN) { if (epIn == null) epIn = e } else if (epOut == null) epOut = e
                }
                val desc = reportDescriptor(c.c, n)
                c.ifaces[n] = Iface("${d.deviceName}#$n", n, intf, epIn, epOut, desc)
            }
            c.ifaces.values.toList()
        }
    }

    private fun reportDescriptor(c: UsbDeviceConnection, n: Int): ByteArray {
        val want = hidDescLen(c.rawDescriptors ?: ByteArray(0), n).takeIf { it > 0 } ?: 4096
        for (t in 0 until 3) {
            val buf = ByteArray(want)
            val r = c.controlTransfer(0x81, 0x06, 0x2200, n, buf, buf.size, 1000)   // GET_DESCRIPTOR (relatório HID)
            if (r > 0) return buf.copyOf(r)
            SystemClock.sleep(50)
        }
        return ByteArray(0)
    }

    /** Tamanho do descritor de relatórios no descritor HID (0x21) da interface n. */
    private fun hidDescLen(raw: ByteArray, n: Int): Int {
        fun u(i: Int) = raw[i].toInt() and 0xFF
        var i = 0
        var cur = -1
        while (i + 1 < raw.size) {
            val len = u(i)
            if (len < 2) break
            val type = u(i + 1)
            if (type == 0x04 && i + 2 < raw.size) cur = u(i + 2)
            else if (type == 0x21 && cur == n && len >= 9 && i + 8 < raw.size) {
                val cnt = u(i + 5)
                for (k in 0 until cnt) {
                    val o = i + 6 + 3 * k
                    if (o + 2 < raw.size && u(o) == 0x22) return u(o + 1) or (u(o + 2) shl 8)
                }
            }
            i += len
        }
        return 0
    }

    private fun info(d: UsbDevice, f: Iface) = JSONObject()
        .put("id", f.id).put("vendorId", d.vendorId).put("productId", d.productId)
        .put("productName", d.productName ?: "").put("desc", hex(f.desc))

    private fun iface(id: String): Pair<Conn, Iface>? {
        val name = id.substringBeforeLast('#')
        val n = id.substringAfterLast('#').toIntOrNull() ?: return null
        synchronized(lock) {
            val c = conns[name] ?: return null
            val f = c.ifaces[n] ?: return null
            return c to f
        }
    }

    // ---------------------------------------------------------------- chamadas do JS (thread da ponte)

    /** navigator.hid.getDevices(): interfaces HID das DACs já autorizadas. */
    fun list(): String {
        val out = JSONArray()
        for (d in um.deviceList.values) {
            if (!um.hasPermission(d) || hidNums(d).isEmpty()) continue
            synchronized(lock) { wanted.add(key(d)) }
            describe(d).forEach { out.put(info(d, it)) }
        }
        return out.toString()
    }

    /** Ao abrir o app (18/12): DAC suportada ligada sem permissão USB -> pede a permissão sozinho (um OK) e avisa a página. */
    fun autoAsk(filtersJson: String) {
        val fs = try { JSONArray(filtersJson) } catch (e: Exception) { return }
        fun ok(d: UsbDevice): Boolean {
            if (hidNums(d).isEmpty()) return false
            for (k in 0 until fs.length()) {
                val f = fs.optJSONObject(k) ?: continue
                if (f.optInt("vendorId", -1) == d.vendorId && f.optInt("productId", -1) == d.productId) return true
            }
            return false
        }
        val d = um.deviceList.values.filter(::ok).minByOrNull { it.deviceName } ?: return
        withPermission(d) { granted ->
            if (!granted) return@withPermission
            synchronized(lock) { wanted.add(key(d)) }
            js("__mcHid.attach()")
        }
    }

    /** navigator.hid.requestDevice(): escolhe a DAC (lista, se houver mais de uma), pede a permissão e descreve. */
    fun choose(filtersJson: String, cb: Int, pick: (List<UsbDevice>, (UsbDevice?) -> Unit) -> Unit) {
        val fs = try { JSONArray(filtersJson) } catch (e: Exception) { JSONArray() }
        fun ok(d: UsbDevice): Boolean {
            if (hidNums(d).isEmpty()) return false
            if (fs.length() == 0) return true
            for (k in 0 until fs.length()) {
                val f = fs.optJSONObject(k) ?: continue
                if (f.has("vendorId") && f.optInt("vendorId") != d.vendorId) continue
                if (f.has("productId") && f.optInt("productId") != d.productId) continue
                return true
            }
            return false
        }
        val L = um.deviceList.values.filter(::ok).sortedBy { it.deviceName }
        pick(L) sel@{ d ->
            if (d == null) { reply(cb, "", "[]"); return@sel }
            withPermission(d) { granted ->
                Thread {
                    if (!granted) { reply(cb, "", "[]"); return@Thread }
                    synchronized(lock) { wanted.add(key(d)) }
                    val out = JSONArray()
                    describe(d).forEach { out.put(info(d, it)) }
                    reply(cb, "", out.toString())
                }.start()
            }
        }
    }

    fun open(id: String): String {
        val (c, f) = iface(id) ?: return "dispositivo não encontrado"
        synchronized(lock) {
            if (f.reading) return ""
            val ep = f.epIn ?: return ""   // sem endpoint de entrada: só envia
            f.reading = true
            f.reader = Thread({
                val buf = ByteArray(maxOf(ep.maxPacketSize, 8))   // um relatório por pacote (os das DACs cabem em 64 bytes)
                while (f.reading) {
                    val t0 = SystemClock.uptimeMillis()
                    val r = c.c.bulkTransfer(ep, buf, buf.size, 250)
                    if (r > 0) js("__mcHid.input('${f.id}','${hex(buf, r)}')")
                    else if (SystemClock.uptimeMillis() - t0 < 5) SystemClock.sleep(20)   // erro imediato (DAC saindo): não gira em falso
                }
            }, "hid-in ${f.id}").apply { isDaemon = true; start() }
        }
        return ""
    }

    fun close(id: String) {
        val (_, f) = iface(id) ?: return
        f.reading = false
    }

    fun send(id: String, rid: Int, h: String, cb: Int) = io(id, cb) { c, f ->
        val b = unhex(h)
        val r = if (f.epOut != null) c.c.bulkTransfer(f.epOut, b, b.size, 1000)
        else c.c.controlTransfer(0x21, 0x09, 0x0200 or (rid and 0xFF), f.num, b, b.size, 1000)   // SET_REPORT (saída)
        if (r < 0) throw Exception("falha no envio USB") else ""
    }

    fun sendFeature(id: String, rid: Int, h: String, cb: Int) = io(id, cb) { c, f ->
        val b = unhex(h)
        val r = c.c.controlTransfer(0x21, 0x09, 0x0300 or (rid and 0xFF), f.num, b, b.size, 1000)   // SET_REPORT (feature)
        if (r < 0) throw Exception("falha no envio USB") else ""
    }

    fun recvFeature(id: String, rid: Int, len: Int, cb: Int) = io(id, cb) { c, f ->
        val b = ByteArray(maxOf(len, 1))
        val r = c.c.controlTransfer(0xA1, 0x01, 0x0300 or (rid and 0xFF), f.num, b, b.size, 1000)   // GET_REPORT (feature)
        if (r < 0) throw Exception("falha na leitura USB") else hex(b, r)
    }

    private fun io(id: String, cb: Int, fn: (Conn, Iface) -> String) {
        val p = iface(id)
        if (p == null) { reply(cb, "dispositivo não encontrado", ""); return }
        try {
            p.first.io.execute {
                try { reply(cb, "", fn(p.first, p.second)) } catch (e: Exception) { reply(cb, e.message ?: "erro USB", "") }
            }
        } catch (e: Exception) { reply(cb, "dispositivo fechado", "") }
    }

    // ---------------------------------------------------------------- ligar e desligar a DAC

    private fun onAttach(d: UsbDevice) {
        if (hidNums(d).isEmpty()) return
        if (um.hasPermission(d)) { js("__mcHid.attach()"); return }
        // DAC do filtro USB (res/xml/usb_slots.xml): quem pergunta é a caixa do próprio Android ("Abrir o app MadCatEQ…",
        // com "Sempre"); o OK abre o UsbAttachActivity, que chama permitted(). Pedir aqui também empilhava duas caixas.
        if (inFilter(d)) return
        // DAC usada nesta sessão que voltou (ex.: reiniciou depois do Salvar): o Android esquece a permissão; pede de novo
        if (synchronized(lock) { key(d) in wanted }) {
            main.postDelayed({
                if (um.deviceList.values.any { it.deviceName == d.deviceName })
                    withPermission(d) { if (it) js("__mcHid.attach()") }
            }, 600)
        }
    }

    /** A caixa do Android liberou uma DAC (UsbAttachActivity): avisa a página. */
    fun permitted() {
        if (um.deviceList.values.any { um.hasPermission(it) && hidNums(it).isNotEmpty() }) js("__mcHid.attach()")
    }

    private fun onDetach(d: UsbDevice) {
        drop(d.deviceName)
        js("__mcHid.detach(${q(d.deviceName)})")
    }

    private fun drop(name: String) {
        val c = synchronized(lock) { conns.remove(name) } ?: return
        c.ifaces.values.forEach { it.reading = false }
        c.io.shutdownNow()
        Thread {
            c.ifaces.values.forEach { it.reader?.join(500); try { c.c.releaseInterface(it.intf) } catch (_: Exception) {} }
            try { c.c.close() } catch (_: Exception) {}
        }.start()
    }

    /** Solta as DACs de 4 slots (o widget vai usá-las direto); o index.html vê a desconexão e reconecta depois. */
    fun releaseSlotDacs() {
        val names = synchronized(lock) {
            conns.values.filter { c -> KtSlots.PROFS.any { it.vid == c.dev.vendorId && it.pid == c.dev.productId } }.map { it.dev.deviceName }
        }
        names.forEach(::drop)
    }

    fun closeAll() {
        try { ctx.unregisterReceiver(receiver) } catch (_: Exception) {}
        synchronized(lock) { conns.keys.toList() }.forEach(::drop)
    }

    // ---------------------------------------------------------------- utilidades

    private fun reply(cb: Int, err: String, payload: String) = js("__mcHid.cb($cb,${q(err)},${q(payload)})")

    companion object {
        private val HEX = "0123456789abcdef".toCharArray()
        /** As mesmas DACs de res/xml/usb_slots.xml (vid, pid). */
        private val FILTER = setOf(0x31B2 to 0x0313, 0x31B2 to 0x2003, 0x31B2 to 0x0111, 0x31B2 to 0x1132, 0x31B2 to 0x0331, 0x31B2 to 0x1112, 0x2972 to 0x0102)
        fun inFilter(d: UsbDevice) = (d.vendorId to d.productId) in FILTER
        /** DAC com entrada de áudio (microfone): o Android só oferece "Sempre" se o app tiver a permissão de microfone. */
        fun hasMic(d: UsbDevice): Boolean = (0 until d.interfaceCount).map { d.getInterface(it) }.any { f ->
            f.interfaceClass == UsbConstants.USB_CLASS_AUDIO &&
                (0 until f.endpointCount).any { f.getEndpoint(it).direction == UsbConstants.USB_DIR_IN && f.getEndpoint(it).type == UsbConstants.USB_ENDPOINT_XFER_ISOC }
        }
        fun hex(b: ByteArray, n: Int = b.size): String {
            val o = CharArray(2 * n)
            for (i in 0 until n) { val v = b[i].toInt() and 0xFF; o[2 * i] = HEX[v ushr 4]; o[2 * i + 1] = HEX[v and 15] }
            return String(o)
        }
        fun unhex(s: String): ByteArray = ByteArray(s.length / 2) { ((Character.digit(s[2 * it], 16) shl 4) or Character.digit(s[2 * it + 1], 16)).toByte() }
        /** String JS entre aspas (JSON). */
        fun q(s: String): String = JSONObject.quote(s)
    }
}
