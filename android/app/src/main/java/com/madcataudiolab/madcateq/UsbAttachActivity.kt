package com.madcataudiolab.madcateq

import android.app.Activity
import android.content.Intent
import android.os.Bundle

/**
 * Aberta pelo Android quando uma DAC de 4 slots (res/xml/usb_slots.xml) é ligada. Não mostra nada: só existe para o
 * Android dar ao MadCatEQ a permissão USB da DAC (com "Sempre", isso passa a ser automático) e para o widget ler o
 * slot ativo. Se o app já está aberto, ele mesmo reconecta e informa o widget.
 */
class UsbAttachActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val app = MainActivity.live?.get()
        if (app != null) app.usbAttached()   // o OK desta caixa deu a permissão: o app reconecta (ex.: depois do Salvar)
        else sendBroadcast(Intent(this, SlotWidget::class.java).setAction(SlotWidget.ACT_REFRESH).putExtra(SlotWidget.EXTRA_WAIT, 800L))
        finish()
        overridePendingTransition(0, 0)
    }
}
