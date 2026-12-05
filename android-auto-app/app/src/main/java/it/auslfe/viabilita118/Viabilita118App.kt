package it.auslfe.viabilita118

import android.app.Application
import android.app.NotificationChannel
import android.app.NotificationManager
import android.os.Build
import com.google.firebase.FirebaseApp
import com.google.firebase.FirebaseOptions
import it.auslfe.viabilita118.audio.DucatoVoiceEngine
import it.auslfe.viabilita118.data.ViabilitaRepository

class Viabilita118App : Application() {

    override fun onCreate() {
        super.onCreate()
        initFirebaseIfNeeded()
        createNotificationChannels()
        DucatoVoiceEngine.init(this)
        ViabilitaRepository.init(this)
    }

    private fun initFirebaseIfNeeded() {
        if (FirebaseApp.getApps(this).isNotEmpty()) return
        val options = FirebaseOptions.Builder()
            .setApiKey("AIzaSyDRUq7PoqE2GxlZhui3Gm_305t5V-7ibpI")
            .setApplicationId("1:470647422268:web:0d9286b851d14473007239")
            .setProjectId("viabilita-ferrarese-a7b75")
            .setDatabaseUrl("https://viabilita-ferrarese-a7b75-default-rtdb.europe-west1.firebasedatabase.app")
            .setStorageBucket("viabilita-ferrarese-a7b75.firebasestorage.app")
            .setGcmSenderId("470647422268")
            .build()
        FirebaseApp.initializeApp(this, options)
    }

    private fun createNotificationChannels() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val nm = getSystemService(NotificationManager::class.java) ?: return

        val monitorChannel = NotificationChannel(
            CHANNEL_DRIVE_MONITOR,
            "Co-Pilota Guida 118 (GPS attivo)",
            NotificationManager.IMPORTANCE_LOW
        ).apply {
            description = "Mantiene attivi GPS e avvisi vocali su Fiat Ducato Uconnect 5 anche a schermo spento."
            setShowBadge(false)
        }

        val alertsChannel = NotificationChannel(
            CHANNEL_URGENT_ALERTS,
            "Allerte Viabilità 118 Ferrara",
            NotificationManager.IMPORTANCE_HIGH
        ).apply {
            description = "Avvisi critici di strade chiuse, incidenti e comunicazioni urgenti 118."
            enableVibration(true)
        }

        nm.createNotificationChannel(monitorChannel)
        nm.createNotificationChannel(alertsChannel)
    }

    companion object {
        const val CHANNEL_DRIVE_MONITOR = "viabilita118_drive_monitor"
        const val CHANNEL_URGENT_ALERTS = "viabilita118_urgent_alerts"
    }
}
