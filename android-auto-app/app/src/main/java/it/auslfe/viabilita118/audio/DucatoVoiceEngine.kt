package it.auslfe.viabilita118.audio

import android.content.Context
import android.media.AudioAttributes
import android.media.AudioFocusRequest
import android.media.AudioManager
import android.media.ToneGenerator
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.speech.tts.TextToSpeech
import android.speech.tts.UtteranceProgressListener
import java.util.Locale
import java.util.UUID

/**
 * Motore vocale nativo ottimizzato per Fiat Ducato Uconnect 5:
 * usa USAGE_ASSISTANCE_NAVIGATION_GUIDANCE + AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK
 * per abbassare automaticamente radio/musica su Android Auto e Bluetooth,
 * con breve tono di pre-aggancio anti-taglio.
 */
object DucatoVoiceEngine {

    private var tts: TextToSpeech? = null
    private var isReady = false
    private var audioManager: AudioManager? = null
    private var focusRequest: AudioFocusRequest? = null
    private val mainHandler = Handler(Looper.getMainLooper())
    private var pendingText: Pair<String, Boolean>? = null

    private val navAudioAttributes: AudioAttributes by lazy {
        AudioAttributes.Builder()
            .setUsage(AudioAttributes.USAGE_ASSISTANCE_NAVIGATION_GUIDANCE)
            .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH)
            .build()
    }

    fun init(context: Context) {
        if (tts != null) return
        val appCtx = context.applicationContext
        audioManager = appCtx.getSystemService(Context.AUDIO_SERVICE) as? AudioManager

        tts = TextToSpeech(appCtx) { status ->
            if (status == TextToSpeech.SUCCESS) {
                tts?.let { engine ->
                    engine.language = Locale.ITALIAN
                    engine.setAudioAttributes(navAudioAttributes)
                    engine.setSpeechRate(1.0f)
                    engine.setPitch(1.0f)
                    engine.setOnUtteranceProgressListener(object : UtteranceProgressListener() {
                        override fun onStart(utteranceId: String?) {}
                        override fun onDone(utteranceId: String?) {
                            abandonAudioFocus()
                        }

                        @Deprecated("Deprecated in Java")
                        override fun onError(utteranceId: String?) {
                            abandonAudioFocus()
                        }
                    })
                }
                isReady = true
                pendingText?.let { (txt, crit) ->
                    pendingText = null
                    speak(txt, crit)
                }
            }
        }
    }

    fun speak(text: String, isCritical: Boolean = false) {
        if (text.isBlank()) return
        if (!isReady) {
            pendingText = text to isCritical
            return
        }

        mainHandler.post {
            requestNavigationAudioFocus()
            playShortPreTone(isCritical)

            // 420ms di respiro dopo il tono di aggancio per svegliare anche Bluetooth A2DP/Uconnect 5
            mainHandler.postDelayed({
                val utteranceId = "v118_${UUID.randomUUID()}"
                tts?.speak(text, TextToSpeech.QUEUE_FLUSH, null, utteranceId)
            }, 420L)
        }
    }

    fun stop() {
        mainHandler.post {
            tts?.stop()
            abandonAudioFocus()
        }
    }

    private fun playShortPreTone(isCritical: Boolean) {
        try {
            val toneType = if (isCritical) ToneGenerator.TONE_PROP_BEEP2 else ToneGenerator.TONE_PROP_BEEP
            val tg = ToneGenerator(AudioManager.STREAM_NOTIFICATION, 75)
            tg.startTone(toneType, 180)
            mainHandler.postDelayed({
                try { tg.release() } catch (_: Exception) {}
            }, 260L)
        } catch (_: Exception) {
        }
    }

    private fun requestNavigationAudioFocus() {
        val am = audioManager ?: return
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val req = AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK)
                .setAudioAttributes(navAudioAttributes)
                .setAcceptsDelayedFocusGain(false)
                .setOnAudioFocusChangeListener { }
                .build()
            focusRequest = req
            am.requestAudioFocus(req)
        } else {
            @Suppress("DEPRECATION")
            am.requestAudioFocus(
                null,
                AudioManager.STREAM_MUSIC,
                AudioManager.AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK
            )
        }
    }

    private fun abandonAudioFocus() {
        val am = audioManager ?: return
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            focusRequest?.let { am.abandonAudioFocusRequest(it) }
            focusRequest = null
        } else {
            @Suppress("DEPRECATION")
            am.abandonAudioFocus(null)
        }
    }
}
