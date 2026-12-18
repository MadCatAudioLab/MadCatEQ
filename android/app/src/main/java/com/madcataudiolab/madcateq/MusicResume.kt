package com.madcataudiolab.madcateq

import android.content.Context
import android.media.AudioDeviceCallback
import android.media.AudioDeviceInfo
import android.media.AudioManager
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.view.KeyEvent

/**
 * Retomar a música depois do Salvar (18/12).
 * As DACs que reiniciam ao gravar (KT) somem do USB por um instante e o Android pausa o player
 * (a saída de áudio sumiu). O index.html chama arm() logo antes de gravar; se havia música tocando,
 * esperamos a saída USB sair e voltar e mandamos KEYCODE_MEDIA_PLAY ao player da sessão de mídia ativa
 * (Spotify, YouTube Music, Deezer, Poweramp…), como o botão de play de um fone.
 * Só vale para o reinício causado pelo app: tirar a DAC do USB não arma nada.
 */
class MusicResume(ctx: Context) {
    private val am = ctx.getSystemService(Context.AUDIO_SERVICE) as AudioManager
    private val h = Handler(Looper.getMainLooper())
    private var armedAt = 0L
    private var gone = false
    private var listening = false

    private fun usb(d: AudioDeviceInfo) = d.isSink && (d.type == AudioDeviceInfo.TYPE_USB_DEVICE ||
        d.type == AudioDeviceInfo.TYPE_USB_HEADSET || d.type == AudioDeviceInfo.TYPE_USB_ACCESSORY)

    private val cb = object : AudioDeviceCallback() {
        override fun onAudioDevicesRemoved(r: Array<out AudioDeviceInfo>) {
            if (armed() && r.any(::usb)) gone = true
        }
        override fun onAudioDevicesAdded(a: Array<out AudioDeviceInfo>) {
            if (!armed() || !gone || !a.any(::usb)) return
            disarm()
            // dá tempo de o Android passar o áudio para a DAC antes do play
            h.postDelayed({ if (!am.isMusicActive) play() }, 1200)
        }
    }

    private fun armed() = armedAt != 0L && SystemClock.elapsedRealtime() - armedAt < WINDOW

    fun arm() = h.post {
        if (!am.isMusicActive) { disarm(); return@post }   // música pausada ao gravar: continua pausada
        armedAt = SystemClock.elapsedRealtime(); gone = false
        if (!listening) { am.registerAudioDeviceCallback(cb, h); listening = true }
        h.removeCallbacksAndMessages(TOKEN)
        h.postAtTime({ disarm() }, TOKEN, SystemClock.uptimeMillis() + WINDOW)
    }

    private fun disarm() {
        armedAt = 0L; gone = false
        h.removeCallbacksAndMessages(TOKEN)
        if (listening) { am.unregisterAudioDeviceCallback(cb); listening = false }
    }

    private fun play() {
        val t = SystemClock.uptimeMillis()
        am.dispatchMediaKeyEvent(KeyEvent(t, t, KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_MEDIA_PLAY, 0))
        am.dispatchMediaKeyEvent(KeyEvent(t, t, KeyEvent.ACTION_UP, KeyEvent.KEYCODE_MEDIA_PLAY, 0))
    }

    fun release() = h.post { disarm() }

    private companion object {
        const val WINDOW = 30_000L      // a DAC tem até 30 s para sair e voltar
        val TOKEN = Any()
    }
}
