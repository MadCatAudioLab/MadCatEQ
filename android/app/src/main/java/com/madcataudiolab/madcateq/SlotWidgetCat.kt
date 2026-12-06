package com.madcataudiolab.madcateq

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.Build
import android.widget.RemoteViews

/**
 * Widget do gatinho (1×1): só o gatinho. O toque abre a bandeja dos slots (CatTrayActivity), uma janela flutuante
 * por cima da tela inicial: o widget não muda de tamanho nem empurra os outros ícones.
 * O PendingIntent é mutável para a tela inicial preencher sourceBounds (posição do gatinho na tela), que a bandeja
 * usa para se posicionar e escolher a direção.
 */
class SlotWidgetCat : AppWidgetProvider() {

    override fun onUpdate(ctx: Context, awm: AppWidgetManager, ids: IntArray) = paint(ctx)

    override fun onDeleted(ctx: Context, ids: IntArray) {
        val e = ctx.getSharedPreferences(SlotWidget.PREFS, Context.MODE_PRIVATE).edit()
        ids.forEach { e.remove(CatTrayActivity.KEY_AXIS + it) }
        e.apply()
    }

    companion object {
        fun paint(ctx: Context) {
            val awm = AppWidgetManager.getInstance(ctx)
            for (id in awm.getAppWidgetIds(ComponentName(ctx, SlotWidgetCat::class.java))) {
                val v = RemoteViews(ctx.packageName, R.layout.widget_slots_cat)
                val i = Intent(ctx, CatTrayActivity::class.java)
                    .putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, id)
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_NO_ANIMATION)
                val f = PendingIntent.FLAG_UPDATE_CURRENT or (if (Build.VERSION.SDK_INT >= 31) PendingIntent.FLAG_MUTABLE else 0)
                v.setOnClickPendingIntent(R.id.cat, PendingIntent.getActivity(ctx, 7000 + id, i, f))
                awm.updateAppWidget(id, v)
            }
        }
    }
}
