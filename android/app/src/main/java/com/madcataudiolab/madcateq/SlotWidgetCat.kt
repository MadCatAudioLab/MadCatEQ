package com.madcataudiolab.madcateq

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.SystemClock
import android.widget.RemoteViews

/**
 * Widget do gatinho que estende (1×4): recolhido, só o gatinho no topo; o 1º toque estende e mostra as 4 bolinhas
 * (trocam o slot, como no SlotWidget) e uma seta para recolher. Estendido, tocar no gatinho abre o app.
 * Recolhe sozinho depois de RECOLHER ms sem toques (bolinhas ou gatinho). O toque longo é da tela inicial (mover o
 * widget), por isso não abre o app.
 *
 * Abre para cima ou para baixo sozinho: a cada toque no gatinho recolhido, a posição dele na tela (sourceBounds, que a
 * tela inicial põe no Intent do toque) e a altura do widget dão a área ocupada; se ela está na metade de baixo da tela,
 * o gatinho fica no pé da área e a barra abre para cima (lilás junto do gatinho), senão no topo e abre para baixo.
 *
 * O widget não muda de tamanho (o Android não deixa): recolhido, o resto da área fica transparente.
 */
class SlotWidgetCat : AppWidgetProvider() {

    override fun onUpdate(ctx: Context, awm: AppWidgetManager, ids: IntArray) = paint(ctx)

    override fun onDeleted(ctx: Context, ids: IntArray) {
        val e = sp(ctx).edit()
        ids.forEach { e.remove(KEY_OPEN + it); e.remove(KEY_UP + it) }
        e.apply()
    }

    override fun onReceive(ctx: Context, i: Intent) {
        val id = i.getIntExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, AppWidgetManager.INVALID_APPWIDGET_ID)
        when (i.action) {
            ACT_OPEN -> {
                val e = sp(ctx).edit().putBoolean(KEY_OPEN + id, true)
                upOf(ctx, id, i)?.let { e.putBoolean(KEY_UP + id, it) }
                e.apply(); touch(ctx); paint(ctx)
            }
            ACT_CLOSE -> { sp(ctx).edit().putBoolean(KEY_OPEN + id, false).apply(); paint(ctx) }
            ACT_CHECK -> check(ctx)
            else -> super.onReceive(ctx, i)
        }
    }

    companion object {
        const val ACT_OPEN = "com.madcataudiolab.madcateq.CAT_OPEN"
        const val ACT_CLOSE = "com.madcataudiolab.madcateq.CAT_CLOSE"
        const val ACT_CHECK = "com.madcataudiolab.madcateq.CAT_CHECK"
        private const val KEY_OPEN = "catOpen_"
        private const val KEY_LAST = "catLast"
        private const val KEY_UP = "catUp_"
        /** Tempo sem toques até recolher sozinho. */
        const val RECOLHER = 4000L

        private fun sp(ctx: Context) = ctx.getSharedPreferences(SlotWidget.PREFS, Context.MODE_PRIVATE)

        private fun ids(ctx: Context) =
            AppWidgetManager.getInstance(ctx).getAppWidgetIds(ComponentName(ctx, SlotWidgetCat::class.java))

        /** Houve toque: recomeça a contagem para recolher (só importa se algum estiver estendido). */
        fun touch(ctx: Context) {
            val app = ctx.applicationContext
            val ids = ids(app)
            if (ids.none { sp(app).getBoolean(KEY_OPEN + it, false) }) return
            sp(app).edit().putLong(KEY_LAST, SystemClock.elapsedRealtime()).apply()
            // caminho rápido no próprio processo; o alarme cobre o caso de o Android encerrar o processo antes
            SlotWidget.main.postDelayed({ check(app) }, RECOLHER + 100)
            try {
                val am = app.getSystemService(Context.ALARM_SERVICE) as AlarmManager
                val pi = PendingIntent.getBroadcast(app, 30, Intent(app, SlotWidgetCat::class.java).setAction(ACT_CHECK),
                    PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT)
                am.set(AlarmManager.ELAPSED_REALTIME, SystemClock.elapsedRealtime() + RECOLHER + 500, pi)
            } catch (_: Exception) {}
        }

        /** Recolhe os que estão estendidos se já passou o tempo desde o último toque. */
        private fun check(ctx: Context) {
            val s = sp(ctx)
            if (SystemClock.elapsedRealtime() - s.getLong(KEY_LAST, 0) < RECOLHER) return
            val e = s.edit()
            var any = false
            for (id in ids(ctx)) if (s.getBoolean(KEY_OPEN + id, false)) { e.putBoolean(KEY_OPEN + id, false); any = true }
            if (!any) return
            e.apply()
            paint(ctx)
        }

        /**
         * Área do widget na metade de baixo da tela? (null = a tela inicial não informou a posição do toque)
         * A posição vem do retângulo do gatinho na tela; a altura da área, das opções do widget (dp, retrato).
         */
        private fun upOf(ctx: Context, id: Int, i: Intent): Boolean? {
            val b = i.sourceBounds ?: return null
            val dm = ctx.resources.displayMetrics
            val o = AppWidgetManager.getInstance(ctx).getAppWidgetOptions(id)
            val hDp = maxOf(o.getInt(AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT), o.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_HEIGHT))
            val h = if (hDp > 0) hDp * dm.density else 4 * 80 * dm.density
            val wasUp = sp(ctx).getBoolean(KEY_UP + id, false)
            val top = if (wasUp) b.bottom - h else b.top.toFloat()   // gatinho no pé (para cima) ou no topo da área
            val mid = top + h / 2
            return mid > dm.heightPixels / 2f
        }

        /** Toque no gatinho recolhido: mutável para a tela inicial preencher a posição do toque (sourceBounds). */
        private fun openIntent(ctx: Context, id: Int): PendingIntent =
            PendingIntent.getBroadcast(ctx, 5000 + id,   // código novo: o antigo era imutável
                Intent(ctx, SlotWidgetCat::class.java).setAction(ACT_OPEN).putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, id),
                PendingIntent.FLAG_UPDATE_CURRENT or (if (Build.VERSION.SDK_INT >= 31) PendingIntent.FLAG_MUTABLE else 0))

        private fun own(ctx: Context, action: String, id: Int, code: Int): PendingIntent =
            PendingIntent.getBroadcast(ctx, code,
                Intent(ctx, SlotWidgetCat::class.java).setAction(action).putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, id),
                PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT)

        fun paint(ctx: Context) {
            val awm = AppWidgetManager.getInstance(ctx)
            val s = sp(ctx)
            val m = s.getInt("mode", -1)
            for (id in ids(ctx)) {
                val open = s.getBoolean(KEY_OPEN + id, false)
                val up = s.getBoolean(KEY_UP + id, false)
                val lay = when {
                    open && up -> R.layout.widget_slots_cat_open_up
                    open -> R.layout.widget_slots_cat_open
                    up -> R.layout.widget_slots_cat_closed_up
                    else -> R.layout.widget_slots_cat_closed
                }
                val v = RemoteViews(ctx.packageName, lay)
                if (!open) {
                    v.setOnClickPendingIntent(R.id.cat, openIntent(ctx, id))
                } else {
                    val app = Intent(ctx, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                    v.setOnClickPendingIntent(R.id.cat, PendingIntent.getActivity(ctx, 1, app, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT))
                    v.setOnClickPendingIntent(R.id.collapse, own(ctx, ACT_CLOSE, id, 1001 + 2 * id))
                    for (k in 0 until 4) {
                        v.setImageViewResource(SlotWidget.DOT[k], if (m < 0) SlotWidget.OFF[k] else if (k == m) SlotWidget.ON[k] else SlotWidget.PLAIN[k])
                        v.setOnClickPendingIntent(SlotWidget.DOT[k], PendingIntent.getBroadcast(ctx, 10 + k, SlotWidget.slotIntent(ctx, k), PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT))
                    }
                }
                awm.updateAppWidget(id, v)
            }
        }
    }
}
