package com.madcataudiolab.madcateq

import android.Manifest
import android.annotation.SuppressLint
import android.content.pm.PackageManager
import android.content.Intent
import android.content.res.Configuration
import android.net.Uri
import android.os.Bundle
import android.view.View
import android.webkit.JavascriptInterface
import android.webkit.ValueCallback
import android.webkit.WebChromeClient
import android.webkit.WebResourceRequest
import android.webkit.WebResourceResponse
import android.webkit.WebView
import android.webkit.WebViewClient
import android.widget.FrameLayout
import android.widget.Toast
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity
import androidx.core.content.FileProvider
import androidx.core.view.ViewCompat
import androidx.core.view.WindowCompat
import androidx.core.view.WindowInsetsCompat
import androidx.webkit.WebViewAssetLoader
import java.io.ByteArrayInputStream
import java.io.File
import java.lang.ref.WeakReference
import java.net.HttpURLConnection
import java.net.URL
import org.json.JSONObject
import kotlin.concurrent.thread

/**
 * MadCatEQ para Android: o mesmo index.html do site, num WebView, com o navigator.hid (WebHID) feito pela ponte USB.
 *
 * O HTML é servido sempre no mesmo endereço (https://appassets.androidplatform.net/app/index.html), venha ele de dentro
 * do APK ou de um arquivo aberto pelo usuário ("Abrir HTML no app…"): assim Customs, FR e presets (localStorage)
 * continuam valendo quando o HTML muda.
 */
class MainActivity : AppCompatActivity() {
    private lateinit var resume: MusicResume

    private lateinit var web: WebView
    private lateinit var hid: UsbHid
    private var fileCb: ValueCallback<Array<Uri>>? = null
    private var pendingSave: String? = null

    private val customHtml get() = File(filesDir, "custom.html")

    private val pickFiles = registerForActivityResult(ActivityResultContracts.StartActivityForResult()) { r ->
        val d = r.data
        val clip = d?.clipData
        val uris = when {
            r.resultCode != RESULT_OK || d == null -> null
            clip != null && clip.itemCount > 0 -> Array(clip.itemCount) { clip.getItemAt(it).uri }   // vários arquivos
            else -> WebChromeClient.FileChooserParams.parseResult(r.resultCode, d)
        }
        fileCb?.onReceiveValue(uris)
        fileCb = null
    }

    private var afterMic: (() -> Unit)? = null
    private val askMic = registerForActivityResult(ActivityResultContracts.RequestPermission()) { _ ->
        afterMic?.invoke(); afterMic = null   // negada ou não, a conexão segue (só a caixa "Sempre" depende dela)
    }

    private val createDoc = registerForActivityResult(ActivityResultContracts.StartActivityForResult()) { r ->
        val text = pendingSave
        pendingSave = null
        val uri = r.data?.data
        if (r.resultCode != RESULT_OK || uri == null || text == null) return@registerForActivityResult
        try {
            contentResolver.openOutputStream(uri, "wt")!!.use { it.write(text.toByteArray(Charsets.UTF_8)) }
            toast(getString(R.string.saved))
        } catch (e: Exception) {
            toast(getString(R.string.save_failed, e.message ?: ""))
        }
    }

    private val openHtmlDoc = registerForActivityResult(ActivityResultContracts.OpenDocument()) { uri ->
        if (uri == null) return@registerForActivityResult
        try {
            val t = contentResolver.openInputStream(uri)!!.use { it.readBytes().toString(Charsets.UTF_8) }
            if (!t.contains("MadCatEQ") || !t.contains("<html", ignoreCase = true)) {
                toast(getString(R.string.not_madcateq)); return@registerForActivityResult
            }
            customHtml.writeText(t, Charsets.UTF_8)
            web.reload()
            toast(getString(R.string.html_opened))
        } catch (e: Exception) {
            toast(getString(R.string.open_failed, e.message ?: ""))
        }
    }

    @SuppressLint("SetJavaScriptEnabled")
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        WindowCompat.setDecorFitsSystemWindows(window, false)
        val night = (resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES
        WindowCompat.getInsetsController(window, window.decorView).apply {
            isAppearanceLightStatusBars = !night
            isAppearanceLightNavigationBars = !night
        }

        val root = FrameLayout(this).apply { setBackgroundColor(getColor(R.color.page_bg)) }
        web = WebView(this)
        root.addView(web, FrameLayout.LayoutParams(-1, -1))
        setContentView(root)
        ViewCompat.setOnApplyWindowInsetsListener(root) { v, insets ->
            val b = insets.getInsets(WindowInsetsCompat.Type.systemBars() or WindowInsetsCompat.Type.ime() or WindowInsetsCompat.Type.displayCutout())
            v.setPadding(b.left, b.top, b.right, b.bottom)
            WindowInsetsCompat.CONSUMED
        }

        hid = UsbHid(this) { s -> web.post { web.evaluateJavascript(s, null) } }
        resume = MusicResume(applicationContext)

        web.settings.apply {
            javaScriptEnabled = true
            domStorageEnabled = true
            allowFileAccess = false
            allowContentAccess = false
            setSupportZoom(false)
            builtInZoomControls = false
            textZoom = 100   // a fonte do sistema não deforma o layout da página
        }
        web.overScrollMode = View.OVER_SCROLL_NEVER
        web.addJavascriptInterface(Bridge(), "MCAndroid")

        val loader = WebViewAssetLoader.Builder().addPathHandler("/app/") { path -> page(path) }.build()
        web.webViewClient = object : WebViewClient() {
            override fun shouldInterceptRequest(view: WebView, req: WebResourceRequest): WebResourceResponse? =
                loader.shouldInterceptRequest(req.url)

            override fun shouldOverrideUrlLoading(view: WebView, req: WebResourceRequest): Boolean {
                if (req.url.host == HOST) return false
                try { startActivity(Intent(Intent.ACTION_VIEW, req.url)) } catch (_: Exception) {}   // links externos: navegador
                return true
            }
        }
        web.webChromeClient = object : WebChromeClient() {   // também mostra os confirm() da página
            override fun onShowFileChooser(v: WebView, cb: ValueCallback<Array<Uri>>, p: FileChooserParams): Boolean {
                fileCb?.onReceiveValue(null)
                fileCb = cb
                // Intent próprio, sem p.createIntent(): o do WebView manda EXTRA_MIME_TYPES tirados do accept
                // (".txt,.csv,…") e o seletor do Android apagava todos os arquivos, inclusive os .csv.
                // .txt/.csv vêm com tipos variados conforme o gerenciador de arquivos: aceita qualquer um.
                val i = Intent(Intent.ACTION_GET_CONTENT).addCategory(Intent.CATEGORY_OPENABLE).setType("*/*").apply {
                    if (p.mode == FileChooserParams.MODE_OPEN_MULTIPLE) putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true)
                }
                return try { pickFiles.launch(i); true } catch (e: Exception) { fileCb = null; false }
            }
        }

        web.loadUrl("https://$HOST/app/index.html")
        live = WeakReference(this)
    }

    override fun onDestroy() {
        if (live?.get() === this) live = null
        hid.closeAll()
        web.destroy()
        super.onDestroy()
    }

    /** index.html (do APK ou o aberto pelo usuário) com o hid-android.js logo no início do <head>. */
    private fun page(path: String): WebResourceResponse? {
        if (path != "" && path != "index.html") return null
        val html = if (customHtml.exists()) customHtml.readText(Charsets.UTF_8)
        else assets.open("index.html").use { it.readBytes().toString(Charsets.UTF_8) }
        val shim = assets.open("hid-android.js").use { it.readBytes().toString(Charsets.UTF_8) }
        val tag = "<script>$shim</script>"
        val m = Regex("<head[^>]*>", RegexOption.IGNORE_CASE).find(html)
        val out = if (m != null) html.substring(0, m.range.last + 1) + tag + html.substring(m.range.last + 1) else tag + html
        return WebResourceResponse("text/html", "utf-8", ByteArrayInputStream(out.toByteArray(Charsets.UTF_8)))
    }

    /** Widget: o index.html troca o slot se estiver com uma DAC de 4 slots aberta (true); senão (false) o widget troca direto. */
    fun widgetSlot(m: Int, done: (Boolean) -> Unit) = runOnUiThread {
        try { web.evaluateJavascript("(window.MCWidgetSlot?MCWidgetSlot($m):false)") { r -> done(r == "true") } }
        catch (e: Exception) { done(false) }
    }

    /** Widget vai falar direto com a DAC: o app solta as interfaces HID dela (o index.html reconecta depois). */
    fun releaseUsb() = hid.releaseSlotDacs()

    private fun toast(s: String) = runOnUiThread { Toast.makeText(this, s, Toast.LENGTH_LONG).show() }

    /** UsbAttachActivity: a caixa do Android liberou a DAC com o app aberto. */
    fun usbAttached() { hid.permitted(); runOnUiThread { micCheck() } }

    /** Ao voltar ao app ou ao ligar a DAC: se há DAC do filtro com microfone ligada, pede a permissão (uma vez só). */
    private fun micCheck() {
        val um = getSystemService(USB_SERVICE) as android.hardware.usb.UsbManager
        val d = um.deviceList.values.firstOrNull { UsbHid.inFilter(it) && UsbHid.hasMic(it) } ?: return
        micThen(d) {}
    }

    override fun onResume() { super.onResume(); micCheck() }

    /**
     * DAC com microfone: sem a permissão de microfone o Android não mostra "Sempre" na permissão USB e volta a pedir a cada
     * religamento (cada Salvar reinicia as DACs KT). Explica e pede uma vez só; a resposta não impede a conexão.
     */
    private fun micThen(d: android.hardware.usb.UsbDevice, go: () -> Unit) {
        val sp = getSharedPreferences("app", MODE_PRIVATE)
        if (!UsbHid.hasMic(d) || checkSelfPermission(Manifest.permission.RECORD_AUDIO) == PackageManager.PERMISSION_GRANTED ||
            sp.getBoolean("micAsked", false)) { go(); return }
        sp.edit().putBoolean("micAsked", true).apply()
        AlertDialog.Builder(this)
            .setTitle(R.string.mic_title)
            .setMessage(R.string.mic_msg)
            .setPositiveButton(R.string.mic_ok) { _, _ -> afterMic = go; askMic.launch(Manifest.permission.RECORD_AUDIO) }
            .setNegativeButton(R.string.mic_no) { _, _ -> go() }
            .setCancelable(false)
            .show()
    }

    /** Escolha da DAC quando há mais de uma ligada (o seletor do Chrome no PC). */
    private fun pickDevice(L: List<android.hardware.usb.UsbDevice>, done0: (android.hardware.usb.UsbDevice?) -> Unit) {
        val done: (android.hardware.usb.UsbDevice?) -> Unit = { d -> if (d == null) done0(null) else micThen(d) { done0(d) } }
        runOnUiThread {
            when (L.size) {
                0 -> { toast(getString(R.string.no_dac)); done(null) }
                1 -> done(L[0])
                else -> {
                    var chosen = false
                    AlertDialog.Builder(this)
                        .setTitle(R.string.choose_dac)
                        .setItems(L.map { (it.productName ?: "USB") + String.format("  (%04X:%04X)", it.vendorId, it.productId) }.toTypedArray()) { _, i -> chosen = true; done(L[i]) }
                        .setOnDismissListener { if (!chosen) done(null) }
                        .show()
                }
            }
        }
    }

    /** Objeto MCAndroid da página. Os métodos rodam na thread da ponte do WebView, não na de interface. */
    inner class Bridge {
        /** Logo antes de gravar numa DAC que reinicia: se há música tocando, manda play quando a DAC voltar. */
        @JavascriptInterface fun armResume() = resume.arm()
        @JavascriptInterface fun hidList(): String = hid.list()
        @JavascriptInterface fun hidChoose(filters: String, cb: Int) = hid.choose(filters, cb, this@MainActivity::pickDevice)
        @JavascriptInterface fun hidOpen(id: String): String = hid.open(id)
        @JavascriptInterface fun hidClose(id: String) = hid.close(id)
        @JavascriptInterface fun hidAutoAsk(filters: String) = hid.autoAsk(filters)
        @JavascriptInterface fun hidSend(id: String, rid: Int, hex: String, cb: Int) = hid.send(id, rid, hex, cb)
        @JavascriptInterface fun hidSendFeature(id: String, rid: Int, hex: String, cb: Int) = hid.sendFeature(id, rid, hex, cb)
        @JavascriptInterface fun hidRecvFeature(id: String, rid: Int, len: Int, cb: Int) = hid.recvFeature(id, rid, len, cb)

        @JavascriptInterface fun saveFile(name: String, mime: String, text: String) = runOnUiThread {
            pendingSave = text
            val i = Intent(Intent.ACTION_CREATE_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType(mime).putExtra(Intent.EXTRA_TITLE, name)
            try { createDoc.launch(i) } catch (e: Exception) { pendingSave = null; toast(getString(R.string.save_failed, e.message ?: "")) }
        }

        @JavascriptInterface fun openHtml() = runOnUiThread { openHtmlDoc.launch(arrayOf("text/html", "application/octet-stream", "*/*")) }
        @JavascriptInterface fun useBundledHtml() = runOnUiThread { customHtml.delete(); web.reload(); toast(getString(R.string.html_bundled)) }
        @JavascriptInterface fun isCustomHtml(): Boolean = customHtml.exists()
        @JavascriptInterface fun appVersion(): String = BuildConfig.VERSION_NAME
        /** Slot ativo da DAC de 4 slots (0..3) ou -1, para o widget da tela inicial. */
        @JavascriptInterface fun slotState(m: Int) = SlotWidget.setMode(applicationContext, m)

        /** Consulta o último release no GitHub e responde em window.MCUpdResult({ok, newer, latest, current, url}). */
        @JavascriptInterface fun checkUpdate() { thread {
            val r = JSONObject().put("ok", false).put("current", BuildConfig.VERSION_NAME)
            try {
                // github.com/…/releases/latest redireciona para …/releases/tag/android-vX.
                // (A API api.github.com tem limite de consultas por IP e devolve 403 em redes de operadora compartilhadas.)
                val c = (URL(LATEST).openConnection() as HttpURLConnection).apply {
                    instanceFollowRedirects = false; connectTimeout = 10000; readTimeout = 10000
                    requestMethod = "HEAD"
                    setRequestProperty("User-Agent", "MadCatEQ-Android")
                }
                val code = c.responseCode
                val loc = c.getHeaderField("Location") ?: ""
                c.disconnect()
                val tag = Regex("/releases/tag/(android-v[0-9.]+)").find(loc)?.groupValues?.get(1)
                    ?: throw Exception("GitHub respondeu HTTP $code")
                val latest = tag.removePrefix("android-v")
                val url = "https://github.com/MadCatAudioLab/MadCatEQ/releases/download/$tag/MadCatEQ.apk"
                r.put("ok", true).put("latest", latest).put("url", url)
                    .put("newer", newer(latest, BuildConfig.VERSION_NAME))
            } catch (e: Exception) { r.put("err", e.toString()) }
            web.post { web.evaluateJavascript("window.MCUpdResult&&MCUpdResult($r)", null) }
        } }

        /** Baixa o APK do release e abre o instalador do Android (o usuário confirma em "Instalar"). */
        @JavascriptInterface fun installUpdate(url: String) {
            if (!url.startsWith("https://github.com/MadCatAudioLab/")) return
            toast(getString(R.string.upd_downloading))
            thread {
                try {
                    val dir = File(cacheDir, "update").apply { mkdirs() }
                    val f = File(dir, "MadCatEQ.apk")
                    var u = URL(url)
                    var c: HttpURLConnection
                    var hops = 0
                    while (true) {   // GitHub redireciona para outro host
                        c = (u.openConnection() as HttpURLConnection).apply {
                            instanceFollowRedirects = false; connectTimeout = 15000; readTimeout = 30000
                            setRequestProperty("User-Agent", "MadCatEQ-Android")
                        }
                        val code = c.responseCode
                        if (code in 300..399 && hops++ < 5) { u = URL(u, c.getHeaderField("Location")); c.disconnect(); continue }
                        if (code != 200) throw Exception("HTTP $code")
                        break
                    }
                    c.inputStream.use { i -> f.outputStream().use { o -> i.copyTo(o) } }
                    val uri = FileProvider.getUriForFile(this@MainActivity, "$packageName.files", f)
                    val i = Intent(Intent.ACTION_VIEW).setDataAndType(uri, "application/vnd.android.package-archive")
                        .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_ACTIVITY_NEW_TASK)
                    runOnUiThread { startActivity(i) }
                } catch (e: Exception) {
                    toast(getString(R.string.upd_failed, e.message ?: ""))
                }
            }
        }
    }

    companion object {
        const val HOST = "appassets.androidplatform.net"
        const val LATEST = "https://github.com/MadCatAudioLab/MadCatEQ/releases/latest"

        /** Activity viva (o widget pergunta ao index.html antes de falar direto com a DAC). */
        @Volatile var live: WeakReference<MainActivity>? = null

        /** "1.0.11" > "1.0.10"? (compara número a número) */
        fun newer(a: String, b: String): Boolean {
            val x = a.split('.').map { it.toIntOrNull() ?: 0 }
            val y = b.split('.').map { it.toIntOrNull() ?: 0 }
            for (i in 0 until maxOf(x.size, y.size)) {
                val d = x.getOrElse(i) { 0 } - y.getOrElse(i) { 0 }
                if (d != 0) return d > 0
            }
            return false
        }
    }
}
