package com.madcataudiolab.madcateq

import android.app.Activity
import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.graphics.Rect
import android.graphics.drawable.GradientDrawable
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.view.Gravity
import android.view.MotionEvent
import android.view.View
import android.view.WindowManager
import android.widget.FrameLayout
import android.widget.ImageView
import android.widget.LinearLayout

/**
 * Bandeja do widget do gatinho: janela transparente por cima da tela inicial, com a pílula dos slots saindo do lado
 * do gatinho (o gatinho da bandeja fica exatamente sobre o do widget).
 *
 * Direção (para longe da borda): coluna da esquerda abre para a direita, da direita para a esquerda; terço de cima
 * da tela abre para baixo, terço de baixo para cima. Num canto (as duas valem), mostra duas setinhas para escolher; a
 * escolha (horizontal ou vertical) fica guardada por widget (catAxis_<id>). Segurar o gatinho da bandeja mostra as
 * setinhas de novo (aqui o toque longo é do app, não da tela inicial).
 *
 * Toque no gatinho: abre o app. Bolinha: troca o slot (SlotWidget). Seta ou toque fora: fecha.
 * Sem DAC de 4 slots com firmware MadCat (nenhuma ligada, firmware de fábrica ou DAC sem slots), a bandeja não abre:
 * o toque no widget abre o app direto (SlotWidget.trayOk).
 * Fecha sozinha depois de RECOLHER ms sem toques.
 */
class CatTrayActivity : Activity() {

    private enum class Dir { UP, DOWN, LEFT, RIGHT }

    private val h = Handler(Looper.getMainLooper())
    private val close = Runnable { done() }
    private lateinit var root: FrameLayout
    private lateinit var sp: SharedPreferences
    private var wid = AppWidgetManager.INVALID_APPWIDGET_ID   // "id" seria confundido com View.id dentro dos apply { }
    private var cat: Rect? = null
    private val dots = arrayOfNulls<ImageView>(4)
    private val spl = SharedPreferences.OnSharedPreferenceChangeListener { _, k -> if (k == "mode") paintDots() }

    private fun dp(v: Float) = (v * resources.displayMetrics.density + 0.5f).toInt()

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        overridePendingTransition(0, 0)
        window.addFlags(WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS)
        sp = getSharedPreferences(SlotWidget.PREFS, Context.MODE_PRIVATE)
        root = FrameLayout(this).apply {
            setBackgroundColor(0x33000000)
            setOnClickListener { done() }
        }
        setContentView(root)
        start(intent)
    }

    override fun onNewIntent(i: Intent) {
        super.onNewIntent(i)
        start(i)
    }

    private fun start(i: Intent) {
        wid = i.getIntExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, AppWidgetManager.INVALID_APPWIDGET_ID)
        cat = i.sourceBounds
        // DAC que não troca slot (ou nenhuma DAC de 4 slots ligada): sem bandeja, o gatinho abre o app
        root.visibility = View.INVISIBLE
        Thread {
            val ok = SlotWidget.trayOk(this)
            runOnUiThread {
                if (isFinishing) return@runOnUiThread
                if (!ok) { openApp(); return@runOnUiThread }
                root.visibility = View.VISIBLE
                root.post { show(false) }
            }
        }.start()
    }

    override fun onResume() { super.onResume(); sp.registerOnSharedPreferenceChangeListener(spl); poke() }
    override fun onPause() { sp.unregisterOnSharedPreferenceChangeListener(spl); h.removeCallbacks(close); super.onPause() }
    override fun onStop() { super.onStop(); if (!isFinishing) done() }   // saiu da tela: a bandeja não fica pendurada

    private fun done() {
        if (isFinishing) return
        finish()
        overridePendingTransition(0, 0)
    }

    /** Toque: recomeça a contagem para fechar sozinha. */
    private fun poke() { h.removeCallbacks(close); h.postDelayed(close, RECOLHER) }

    override fun dispatchTouchEvent(ev: MotionEvent): Boolean {
        if (ev.actionMasked == MotionEvent.ACTION_DOWN) poke()
        return super.dispatchTouchEvent(ev)
    }

    // ---------------------------------------------------------------- posição

    /** Centro do gatinho em coordenadas da janela (sem sourceBounds: centro da tela). */
    private fun center(): Pair<Int, Int> {
        val o = IntArray(2)
        root.getLocationOnScreen(o)
        val c = cat ?: return root.width / 2 to root.height / 2
        return (c.centerX() - o[0]) to (c.centerY() - o[1])
    }

    private fun candidates(): Pair<Dir?, Dir?> {
        val (x, y) = center()
        val w = root.width.toFloat(); val hh = root.height.toFloat()
        val hor = when { x < w / 3 -> Dir.RIGHT; x > 2 * w / 3 -> Dir.LEFT; else -> null }
        val ver = when { y < hh / 3 -> Dir.DOWN; y > 2 * hh / 3 -> Dir.UP; else -> null }
        return hor to ver
    }

    /** Mostra a bandeja (ou as setinhas, num canto sem escolha guardada / quando o usuário pediu para escolher). */
    private fun show(ask: Boolean) {
        root.removeAllViews()
        val (hor, ver) = candidates()
        val dir: Dir = when {
            hor != null && ver != null -> {
                val ax = if (ask) null else sp.getString(KEY_AXIS + wid, null)
                when (ax) { "h" -> hor; "v" -> ver; else -> { arrows(hor, ver); return } }
            }
            hor != null -> hor
            ver != null -> ver
            else -> if (center().second > root.height / 2) Dir.UP else Dir.DOWN
        }
        tray(dir)
    }

    // ---------------------------------------------------------------- setinhas (canto)

    private fun arrows(hor: Dir, ver: Dir) {
        val (x, y) = center()
        val s = dp(THICK); val gap = dp(10f)
        addCat(x, y)
        for ((d, axis) in listOf(hor to "h", ver to "v")) {
            val b = ImageView(this).apply {
                background = pill().apply { setStroke(dp(1.5f), 0x40FFFFFF) }
                setImageResource(chevron(d, false))
                scaleType = ImageView.ScaleType.CENTER
                contentDescription = "Abrir para " + name(d)
                setOnClickListener { sp.edit().putString(KEY_AXIS + wid, axis).apply(); show(false) }
            }
            val lp = FrameLayout.LayoutParams(s, s)
            lp.leftMargin = x - s / 2 + when (d) { Dir.LEFT -> -(s + gap); Dir.RIGHT -> s + gap; else -> 0 }
            lp.topMargin = y - s / 2 + when (d) { Dir.UP -> -(s + gap); Dir.DOWN -> s + gap; else -> 0 }
            root.addView(b, lp)
        }
    }

    // ---------------------------------------------------------------- bandeja

    /**
     * Pílula do tamanho da barra do Google: 48 dp de espessura e comprimento = largura da tela menos 24 dp de cada
     * lado (a largura da barra do Google). Na horizontal ela ocupa exatamente o lugar da barra do Google na linha do
     * gatinho; o gatinho fica sobre o do widget (o espaço até a ponta vira margem interna). As bolinhas dividem o
     * resto por igual.
     */
    private fun tray(d: Dir) {
        val (x, y) = center()
        val thick = dp(THICK)
        val edge = dp(MARGIN)
        val vertical = d == Dir.UP || d == Dir.DOWN
        val box = LinearLayout(this).apply {
            orientation = if (vertical) LinearLayout.VERTICAL else LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            background = pill()
            isClickable = true   // toque na pílula (fora dos botões) não fecha
            elevation = dp(6f).toFloat()
        }
        // da ponta longe do gatinho até o gatinho
        val cells = ArrayList<View>()
        cells.add(ImageView(this).apply {
            setImageResource(chevron(d, true)); scaleType = ImageView.ScaleType.CENTER
            contentDescription = "Recolher"; setOnClickListener { done() }
        })
        for (k in 3 downTo 0) cells.add(ImageView(this).apply {
            scaleType = ImageView.ScaleType.CENTER
            contentDescription = "Slot " + "ABCD"[k]
            setOnClickListener { sendBroadcast(SlotWidget.slotIntent(this@CatTrayActivity, k)) }
            dots[k] = this
        })
        cells.add(View(this).apply { setBackgroundColor(0x26FFFFFF) })   // filete
        val catV = ImageView(this)
        cells.add(catV)
        val toCat = d == Dir.UP || d == Dir.LEFT
        val order = if (toCat) cells else cells.reversed()
        for (v in order) {
            val i = cells.indexOf(v)
            val lp = when (i) {
                0 -> if (vertical) LinearLayout.LayoutParams(thick, dp(44f)) else LinearLayout.LayoutParams(dp(44f), thick)   // seta
                5 -> (if (vertical) LinearLayout.LayoutParams(dp(28f), dp(1f)) else LinearLayout.LayoutParams(dp(1f), dp(28f))).apply {
                    if (vertical) { topMargin = dp(4f); bottomMargin = dp(4f) } else { leftMargin = dp(4f); rightMargin = dp(4f) }
                }
                6 -> LinearLayout.LayoutParams(thick, thick)   // gatinho
                else -> if (vertical) LinearLayout.LayoutParams(thick, 0, 1f) else LinearLayout.LayoutParams(0, thick, 1f)   // bolinhas
            }
            box.addView(v, lp)
        }
        catV.setImageResource(R.drawable.widget_cat)
        catV.scaleType = ImageView.ScaleType.CENTER
        catV.contentDescription = "Abrir o MadCatEQ"
        catV.setOnClickListener { openApp() }
        catV.setOnLongClickListener { show(true); true }   // escolher a direção de novo (só faz diferença num canto)
        paintDots()

        val len = maxOf(thick * 4, root.width - 2 * edge)   // comprimento da barra do Google
        val lp: FrameLayout.LayoutParams
        if (!vertical) {
            // mesma faixa da barra do Google; o gatinho continua sobre o do widget
            lp = FrameLayout.LayoutParams(len, thick)
            lp.leftMargin = edge
            lp.topMargin = (y - thick / 2).coerceIn(0, maxOf(0, root.height - thick))
            if (d == Dir.RIGHT) box.setPadding(maxOf(0, x - thick / 2 - edge), 0, 0, 0)
            else box.setPadding(0, 0, maxOf(0, edge + len - (x + thick / 2)), 0)
        } else {
            // mesmo comprimento, em pé, saindo do gatinho; se não couber, encolhe até a borda
            val room = if (d == Dir.UP) y + thick / 2 - edge else root.height - edge - (y - thick / 2)
            val hh = minOf(len, maxOf(thick * 4, room))
            lp = FrameLayout.LayoutParams(thick, hh)
            lp.leftMargin = (x - thick / 2).coerceIn(0, maxOf(0, root.width - thick))
            lp.topMargin = (if (d == Dir.UP) y + thick / 2 - hh else y - thick / 2).coerceIn(0, maxOf(0, root.height - hh))
        }
        root.addView(box, lp)
    }

    /** Gatinho solto (tela das setinhas), sobre o do widget. */
    private fun addCat(x: Int, y: Int) {
        val s = dp(THICK)
        val v = ImageView(this).apply {
            background = pill(); setImageResource(R.drawable.widget_cat); scaleType = ImageView.ScaleType.CENTER
            contentDescription = "Abrir o MadCatEQ"; setOnClickListener { openApp() }
        }
        val lp = FrameLayout.LayoutParams(s, s)
        lp.leftMargin = x - s / 2; lp.topMargin = y - s / 2
        root.addView(v, lp)
    }

    private fun paintDots() {
        val m = sp.getInt("mode", -1)
        for (k in 0 until 4) {
            val res = SlotWidget.dotRes(m, k)
            dots[k]?.visibility = if (res == 0) View.GONE else View.VISIBLE   // JM98 Max: só 3 slots
            if (res != 0) dots[k]?.setImageResource(res)
        }
    }

    private fun openApp() {
        startActivity(Intent(this, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
        done()
    }

    private fun pill() = GradientDrawable().apply { setColor(0xE61C1A26.toInt()); cornerRadius = dp(400f).toFloat() }

    /** Seta: na bandeja aponta de volta para o gatinho (recolher); nas setinhas do canto, para onde a bandeja vai abrir. */
    private fun chevron(d: Dir, back: Boolean): Int {
        val t = if (!back) d else when (d) { Dir.UP -> Dir.DOWN; Dir.DOWN -> Dir.UP; Dir.LEFT -> Dir.RIGHT; Dir.RIGHT -> Dir.LEFT }
        return when (t) {
            Dir.UP -> R.drawable.widget_chevron_up; Dir.DOWN -> R.drawable.widget_chevron_down
            Dir.LEFT -> R.drawable.widget_chevron_left; Dir.RIGHT -> R.drawable.widget_chevron_right
        }
    }

    private fun name(d: Dir) = when (d) { Dir.UP -> "cima"; Dir.DOWN -> "baixo"; Dir.LEFT -> "a esquerda"; Dir.RIGHT -> "a direita" }

    companion object {
        const val KEY_AXIS = "catAxis_"
        /** Tempo sem toques até a bandeja fechar sozinha. */
        const val RECOLHER = 4000L
        /** Espessura da barra do Google (e do círculo do widget) e margem dela até a borda da tela, em dp. */
        const val THICK = 48f
        const val MARGIN = 24f
    }
}
