package com.madcataudiolab.madcateq

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.hardware.usb.UsbManager
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.view.View
import android.widget.RemoteViews
import android.widget.Toast
import java.util.concurrent.Executors

/**
 * Widget de slots (tela inicial), em pílula como a barra do Google: gatinho à esquerda (abre o app) + 4 bolinhas nas cores dos slots (lilás, azul, verde,
 * vermelho). Tocar numa bolinha troca o slot da DAC de 4 slots com firmware MadCat; a do slot ativo tem um anel.
 *
 * Há também o vertical (SlotWidgetV, gatinho no topo) e o do gatinho 1×1 (SlotWidgetCat), cuja bandeja
 * (CatTrayActivity) manda os toques das bolinhas para cá.
 *
 * Quem faz a troca:
 *  - app aberto e conectado à DAC: o próprio index.html (MCWidgetSlot → pickSlot), para a tela acompanhar;
 *  - senão: KtSlots, direto pelo USB, e a interface HID é solta logo depois.
 * O app informa o slot ativo ao widget (MCAndroid.slotState) sempre que ele muda, inclusive pelo botão físico.
 */
open class SlotWidget : AppWidgetProvider() {

    override fun onUpdate(ctx: Context, awm: AppWidgetManager, ids: IntArray) = paint(ctx)

    override fun onReceive(ctx: Context, i: Intent) {
        when (i.action) {
            ACT_SLOT -> {
                // volta do pedido de permissão USB: só repete o toque se o usuário tocou em OK
                if (i.hasExtra(UsbManager.EXTRA_PERMISSION_GRANTED) && !i.getBooleanExtra(UsbManager.EXTRA_PERMISSION_GRANTED, false)) return
                slot(ctx, i.getIntExtra(EXTRA_M, -1))
            }
            ACT_REFRESH -> refresh(ctx, i.getLongExtra(EXTRA_WAIT, 0))
            UsbManager.ACTION_USB_DEVICE_DETACHED -> { if (KtSlots.find(um(ctx)) == null) setMode(ctx, -1) }
            else -> super.onReceive(ctx, i)
        }
    }

    private fun slot(ctx: Context, m: Int) {
        if (m !in 0..3) return
        val app = ctx.applicationContext
        val pr = goAsync()
        val a = MainActivity.live?.get()
        if (a != null) {
            // app aberto: se ele estiver com a DAC, ele troca (e a tela acompanha); se não, solta a DAC e troca direto
            a.widgetSlot(m) { done ->
                if (done) pr.finish()
                else { a.releaseUsb(); direct(app, m, pr) }
            }
        } else direct(app, m, pr)
    }

    private fun direct(ctx: Context, m: Int, pr: PendingResult) = io.execute {
        try {
            val um = um(ctx)
            val f = KtSlots.find(um)
            if (f == null) { setMode(ctx, -1); toast(ctx, ctx.getString(R.string.w_no_dac)); return@execute }
            val (d, p) = f
            if (!um.hasPermission(d)) {
                // permissão USB: pede e repete este mesmo toque quando o usuário tocar em OK
                val flags = PendingIntent.FLAG_UPDATE_CURRENT or (if (Build.VERSION.SDK_INT >= 31) PendingIntent.FLAG_MUTABLE else 0)
                val pi = PendingIntent.getBroadcast(ctx, 100 + m, slotIntent(ctx, m), flags)
                main.post { um.requestPermission(d, pi) }
                return@execute
            }
            setMode(ctx, KtSlots.run(um, d, p, m))
        } catch (e: KtSlots.NotMadCat) {
            setMode(ctx, NO_SLOTS); toast(ctx, ctx.getString(R.string.w_stock))
        } catch (e: Exception) {
            toast(ctx, ctx.getString(R.string.w_fail, e.message ?: ""))
        } finally { pr.finish() }
    }

    /** Lê o slot ativo (DAC acabou de ser ligada). Com o app aberto, quem informa é ele. */
    private fun refresh(ctx: Context, wait: Long) {
        val app = ctx.applicationContext
        val pr = goAsync()
        io.execute {
            try {
                if (wait > 0) SystemClock.sleep(wait)
                if (MainActivity.live?.get() != null) return@execute
                val um = um(app)
                val f = KtSlots.find(um)
                if (f == null) { setMode(app, -1); return@execute }
                if (!um.hasPermission(f.first)) return@execute
                setMode(app, KtSlots.run(um, f.first, f.second, null))
            } catch (e: KtSlots.NotMadCat) {
                setMode(app, NO_SLOTS)
            } catch (e: Exception) {
                setMode(app, -1)
            } finally { pr.finish() }
        }
    }

    companion object {
        const val ACT_SLOT = "com.madcataudiolab.madcateq.WIDGET_SLOT"
        const val ACT_REFRESH = "com.madcataudiolab.madcateq.WIDGET_REFRESH"
        const val EXTRA_M = "m"
        const val EXTRA_WAIT = "wait"
        internal const val PREFS = "slotWidget"
        /** Valor de "mode": DAC ligada que não troca slot (firmware de fábrica ou DAC sem slots). -1 = sem DAC/não lido. */
        const val NO_SLOTS = -2

        internal val io = Executors.newSingleThreadExecutor()   // um comando USB por vez
        internal val main = Handler(Looper.getMainLooper())
        internal val DOT = intArrayOf(R.id.dot_a, R.id.dot_b, R.id.dot_c, R.id.dot_d)
        internal val PLAIN = intArrayOf(R.drawable.wdot_a, R.drawable.wdot_b, R.drawable.wdot_c, R.drawable.wdot_d)
        internal val ON = intArrayOf(R.drawable.wdot_a_on, R.drawable.wdot_b_on, R.drawable.wdot_c_on, R.drawable.wdot_d_on)
        internal val OFF = intArrayOf(R.drawable.wdot_a_off, R.drawable.wdot_b_off, R.drawable.wdot_c_off, R.drawable.wdot_d_off)

        // JCALLY JM98 Max MadCat ("mode" 10..12): 3 slots, amarelo, ciano e rosa; a 4ª bolinha some
        private val JM_PLAIN = intArrayOf(R.drawable.wdot_y, R.drawable.wdot_n, R.drawable.wdot_p)
        private val JM_ON = intArrayOf(R.drawable.wdot_y_on, R.drawable.wdot_n_on, R.drawable.wdot_p_on)

        /** Desenho da bolinha k com o "mode" m; 0 = bolinha que esta DAC não tem. */
        internal fun dotRes(m: Int, k: Int): Int = when {
            m >= KtSlots.WKIT -> if (k > 2) 0 else if (k == m - KtSlots.WKIT) JM_ON[k] else JM_PLAIN[k]
            m < 0 -> OFF[k]
            k == m -> ON[k]
            else -> PLAIN[k]
        }
        internal fun isSlot(m: Int) = m in 0..3 || m in KtSlots.WKIT..KtSlots.WKIT + 2

        internal fun um(ctx: Context) = ctx.getSystemService(Context.USB_SERVICE) as UsbManager

        private fun toast(ctx: Context, s: String) = main.post { Toast.makeText(ctx.applicationContext, s, Toast.LENGTH_LONG).show() }

        internal fun slotIntent(ctx: Context, m: Int) =
            Intent(ctx, SlotWidget::class.java).setAction(ACT_SLOT).putExtra(EXTRA_M, m)

        /** Slot ativo (0..3; 10..12 = slots 1..3 da JM98 Max), -1 (sem DAC de 4 slots / ainda não lida) ou NO_SLOTS (a DAC ligada não troca slot). */
        fun setMode(ctx: Context, m: Int) {
            val sp = ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
            if (sp.getInt("mode", -1) != m || !sp.contains("mode")) sp.edit().putInt("mode", m).apply()
            paint(ctx)
        }

        /**
         * O gatinho 1×1 deve abrir a bandeja? true = DAC de 4 slots com firmware MadCat (ou ainda não dá para saber
         * sem pedir permissão USB: a bandeja abre e o toque na bolinha pede); false = nenhuma DAC de 4 slots ligada ou
         * a DAC ligada não troca slot (firmware de fábrica, DAC sem slots). Roda fora da thread principal.
         */
        fun trayOk(ctx: Context): Boolean {
            val app = ctx.applicationContext
            val m = app.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getInt("mode", -1)
            val f = KtSlots.find(um(app)) ?: return false
            if (isSlot(m)) return true
            if (m == NO_SLOTS) return false
            if (MainActivity.live?.get() != null || !um(app).hasPermission(f.first)) return true
            return try {
                io.submit<Int> { KtSlots.run(um(app), f.first, f.second, null) }.get().also { setMode(app, it) }; true
            } catch (e: Exception) {
                if (e.cause is KtSlots.NotMadCat) { setMode(app, NO_SLOTS); false } else true
            }
        }

        /** Os dois widgets: horizontal e vertical (gatinho no topo). */
        private val KINDS = listOf(SlotWidget::class.java to R.layout.widget_slots, SlotWidgetV::class.java to R.layout.widget_slots_v)

        fun paint(ctx: Context) {
            val awm = AppWidgetManager.getInstance(ctx)
            val m = ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getInt("mode", -1)
            for ((cls, layout) in KINDS) {
                val ids = awm.getAppWidgetIds(ComponentName(ctx, cls))
                if (ids.isEmpty()) continue
                val v = RemoteViews(ctx.packageName, layout)
                val open = Intent(ctx, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                v.setOnClickPendingIntent(R.id.cat, PendingIntent.getActivity(ctx, 1, open, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT))
                for (k in 0 until 4) {
                    val res = dotRes(m, k)
                    v.setViewVisibility(DOT[k], if (res == 0) View.GONE else View.VISIBLE)
                    if (res != 0) v.setImageViewResource(DOT[k], res)
                    v.setOnClickPendingIntent(DOT[k], PendingIntent.getBroadcast(ctx, 10 + k, slotIntent(ctx, k), PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT))
                }
                awm.updateAppWidget(ids, v)
            }
            SlotWidgetCat.paint(ctx)
        }
    }
}

/** Widget de slots vertical: gatinho no topo e as 4 bolinhas embaixo (toques tratados pelo SlotWidget). */
class SlotWidgetV : SlotWidget()
