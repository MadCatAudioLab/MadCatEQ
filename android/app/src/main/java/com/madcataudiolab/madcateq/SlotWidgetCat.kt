package com.madcataudiolab.madcateq

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.SystemClock
import android.widget.RemoteViews

/**
 * Widget do gatinho que estende (1×4): recolhido, só o gatinho no topo; o 1º toque estende e mostra as 4 bolinhas
 * (trocam o slot, como no SlotWidget) e uma seta para recolher. Estendido, tocar no gatinho abre o app.
 * Recolhe sozinho depois de RECOLHER ms sem toques (bolinhas ou gatinho). O toque longo é da tela inicial (mover o
 * widget), por isso não abre o app.
 *
 * O widget não muda de tamanho (o Android não deixa): recolhido, o resto da área fica transparente.
 */
class SlotWidgetCat : AppWidgetProvider() {

    override fun onUpdate(ctx: Context, awm: AppWidgetManager, ids: IntArray) = paint(ctx)

    override fun onDeleted(ctx: Context, ids: IntArray) {
        val e = sp(ctx).edit()
        ids.forEach { e.remove(KEY_OPEN + it) }
        e.apply()
    }

    override fun onReceive(ctx: Context, i: Intent) {
        val id = i.getIntExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, AppWidgetManager.INVALID_APPWIDGET_ID)
        when (i.action) {
            ACT_OPEN -> { sp(ctx).edit().putBoolean(KEY_OPEN + id, true).apply(); touch(ctx); paint(ctx) }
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
        /** Tempo sem toques até recolher sozinho. */
        const val RECOLHER = 5000L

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
                val v = RemoteViews(ctx.packageName, if (open) R.layout.widget_slots_cat_open else R.layout.widget_slots_cat_closed)
                if (!open) {
                    v.setOnClickPendingIntent(R.id.cat, own(ctx, ACT_OPEN, id, 1000 + 2 * id))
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
