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
        root.post { show(false) }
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
        val s = dp(56f); val gap = dp(10f)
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

    private fun tray(d: Dir) {
        val (x, y) = center()
        val thick = dp(56f)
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
        val lens = mapOf(0 to dp(40f), 5 to dp(1f))   // seta e filete; bolinhas 46 dp; gatinho 56 dp
        var len = 0
        for (v in order) {
            val i = cells.indexOf(v)
            val l = when (i) { 0 -> lens[0]!!; 5 -> lens[5]!!; 6 -> thick; else -> dp(46f) }
            val lp = if (vertical) LinearLayout.LayoutParams(if (i == 5) dp(32f) else thick, l)
            else LinearLayout.LayoutParams(l, if (i == 5) dp(32f) else thick)
            if (i == 5) { if (vertical) { lp.topMargin = dp(4f); lp.bottomMargin = dp(4f) } else { lp.leftMargin = dp(4f); lp.rightMargin = dp(4f) } }
            box.addView(v, lp)
            len += l + if (i == 5) dp(8f) else 0
        }
        catV.setImageResource(R.drawable.widget_cat)
        catV.scaleType = ImageView.ScaleType.CENTER
        catV.contentDescription = "Abrir o MadCatEQ"
        catV.setOnClickListener { openApp() }
        catV.setOnLongClickListener { show(true); true }   // escolher a direção de novo (só faz diferença num canto)
        paintDots()

        // posição: o gatinho da bandeja sobre o do widget; se faltar espaço, a pílula encosta na borda
        val w = if (vertical) thick else len
        val hh = if (vertical) len else thick
        var left = when (d) { Dir.LEFT -> x + thick / 2 - w; Dir.RIGHT -> x - thick / 2; else -> x - thick / 2 }
        var top = when (d) { Dir.UP -> y + thick / 2 - hh; Dir.DOWN -> y - thick / 2; else -> y - thick / 2 }
        left = left.coerceIn(0, maxOf(0, root.width - w))
        top = top.coerceIn(0, maxOf(0, root.height - hh))
        val lp = FrameLayout.LayoutParams(w, hh)
        lp.leftMargin = left; lp.topMargin = top
        root.addView(box, lp)
    }

    /** Gatinho solto (tela das setinhas), sobre o do widget. */
    private fun addCat(x: Int, y: Int) {
        val s = dp(56f)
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
        for (k in 0 until 4) dots[k]?.setImageResource(if (m < 0) SlotWidget.OFF[k] else if (k == m) SlotWidget.ON[k] else SlotWidget.PLAIN[k])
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
    }
}
