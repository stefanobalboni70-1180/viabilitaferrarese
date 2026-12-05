package it.auslfe.viabilita118.service

import android.Manifest
import android.annotation.SuppressLint
import android.app.Notification
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.pm.ServiceInfo
import android.os.Build
import android.os.IBinder
import android.os.Looper
import androidx.core.app.NotificationCompat
import androidx.core.content.ContextCompat
import com.google.android.gms.location.FusedLocationProviderClient
import com.google.android.gms.location.LocationCallback
import com.google.android.gms.location.LocationRequest
import com.google.android.gms.location.LocationResult
import com.google.android.gms.location.LocationServices
import com.google.android.gms.location.Priority
import it.auslfe.viabilita118.R
import it.auslfe.viabilita118.Viabilita118App
import it.auslfe.viabilita118.audio.DucatoVoiceEngine
import it.auslfe.viabilita118.data.ActiveHazard
import it.auslfe.viabilita118.data.GeoMath
import it.auslfe.viabilita118.data.VehicleLocation
import it.auslfe.viabilita118.data.ViabilitaRepository
import it.auslfe.viabilita118.ui.MainActivity
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch

/**
 * Servizio Foreground GPS + Co-Pilota Vocale 118.
 * Resta attivo anche a schermo spento o mentre Google Maps / Waze è aperto sullo schermo del Fiat Ducato.
 */
class DriveMonitorService : Service() {

    private val serviceScope = CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate)
    private lateinit var fusedClient: FusedLocationProviderClient
    private var locationCallback: LocationCallback? = null

    private data class AnnouncedRecord(
        var announcedAtMs: Long,
        val firstDistMeters: Double,
        var closeWarned: Boolean
    )

    private val announcedHazards = HashMap<String, AnnouncedRecord>()
    private var lastAnnouncedNewsId: String? = null

    override fun onCreate() {
        super.onCreate()
        fusedClient = LocationServices.getFusedLocationProviderClient(this)
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent?.action == ACTION_STOP) {
            stopSelf()
            return START_NOT_STICKY
        }

        if (!hasLocationPermission(this)) {
            stopSelf()
            return START_NOT_STICKY
        }

        val notification = buildForegroundNotification("Co-pilota 118 attivo • In ascolto GPS e Firebase")
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            startForeground(
                FOREGROUND_NOTIF_ID,
                notification,
                ServiceInfo.FOREGROUND_SERVICE_TYPE_LOCATION
            )
        } else {
            startForeground(FOREGROUND_NOTIF_ID, notification)
        }

        _isRunning.value = true
        DucatoVoiceEngine.speak(
            "Co-pilota 118 attivato. Preavviso impostato a ${GeoMath.formatDistanceSpoken(_alertRadiusMeters.value.toDouble())}.",
            isCritical = false
        )

        startLocationUpdates()
        observeRepositoryUpdates()
        return START_STICKY
    }

    @SuppressLint("MissingPermission")
    private fun startLocationUpdates() {
        if (locationCallback != null) return
        val req = LocationRequest.Builder(Priority.PRIORITY_HIGH_ACCURACY, 2500L)
            .setMinUpdateIntervalMillis(1500L)
            .setMinUpdateDistanceMeters(5f)
            .build()

        val cb = object : LocationCallback() {
            override fun onLocationResult(result: LocationResult) {
                val loc = result.lastLocation ?: return
                val vLoc = VehicleLocation(
                    lat = loc.latitude,
                    lng = loc.longitude,
                    speedMps = if (loc.hasSpeed()) loc.speed else 0f,
                    accuracyMeters = if (loc.hasAccuracy()) loc.accuracy else 0f,
                    timestampMs = System.currentTimeMillis()
                )
                _vehicleLocation.value = vLoc
                evaluateProximity(vLoc.lat, vLoc.lng)
            }
        }
        locationCallback = cb
        fusedClient.requestLocationUpdates(req, cb, Looper.getMainLooper())
    }

    private fun observeRepositoryUpdates() {
        serviceScope.launch {
            ViabilitaRepository.dataRevision.collect {
                val loc = _vehicleLocation.value
                if (loc != null) {
                    evaluateProximity(loc.lat, loc.lng)
                } else {
                    _nearestHazards.value = ViabilitaRepository.collectActiveHazardsNear(
                        ViabilitaRepository.FERRARA_DEFAULT_LAT,
                        ViabilitaRepository.FERRARA_DEFAULT_LNG
                    )
                }
            }
        }

        serviceScope.launch {
            ViabilitaRepository.latestUrgentNews.collect { news ->
                if (news != null && news.id != lastAnnouncedNewsId) {
                    val isInitialLoad = (lastAnnouncedNewsId == null)
                    lastAnnouncedNewsId = news.id
                    if (!isInitialLoad) {
                        DucatoVoiceEngine.speak("Comunicazione urgente 118: ${news.text}", isCritical = true)
                    }
                }
            }
        }
    }

    private fun evaluateProximity(lat: Double, lng: Double) {
        val hazards = ViabilitaRepository.collectActiveHazardsNear(lat, lng)
        _nearestHazards.value = hazards

        val radius = _alertRadiusMeters.value.toDouble()
        val distByKey = hazards.associate { it.key to it.distanceMeters }

        // Ri-arma automaticamente gli avvisi quando il mezzo si allontana (+250m isteresi)
        val iter = announcedHazards.entries.iterator()
        while (iter.hasNext()) {
            val entry = iter.next()
            val curDist = distByKey[entry.key]
            if (curDist == null || curDist > radius + 250.0) {
                iter.remove()
            }
        }

        val nearestWithin = hazards.firstOrNull { it.distanceMeters <= radius } ?: return
        val nowMs = System.currentTimeMillis()
        val prev = announcedHazards[nearestWithin.key]

        if (prev == null) {
            announcedHazards[nearestWithin.key] = AnnouncedRecord(
                announcedAtMs = nowMs,
                firstDistMeters = nearestWithin.distanceMeters,
                closeWarned = nearestWithin.distanceMeters <= 165.0
            )
            DucatoVoiceEngine.speak(
                GeoMath.buildSpokenHazardText(nearestWithin, closeReminder = false),
                isCritical = nearestWithin.critical
            )
        } else if (
            nearestWithin.critical &&
            !prev.closeWarned &&
            prev.firstDistMeters > 230.0 &&
            nearestWithin.distanceMeters <= 150.0 &&
            nowMs - prev.announcedAtMs > 12_000L
        ) {
            prev.closeWarned = true
            prev.announcedAtMs = nowMs
            DucatoVoiceEngine.speak(
                GeoMath.buildSpokenHazardText(nearestWithin, closeReminder = true),
                isCritical = true
            )
        }
    }

    private fun buildForegroundNotification(contentText: String): Notification {
        val openIntent = Intent(this, MainActivity::class.java)
        val pendingOpen = PendingIntent.getActivity(
            this,
            0,
            openIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        val stopIntent = Intent(this, DriveMonitorService::class.java).apply {
            action = ACTION_STOP
        }
        val pendingStop = PendingIntent.getService(
            this,
            1,
            stopIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        return NotificationCompat.Builder(this, Viabilita118App.CHANNEL_DRIVE_MONITOR)
            .setSmallIcon(R.drawable.ic_viabilita_118)
            .setContentTitle("🚑 Guida 118 Ferrara attiva")
            .setContentText(contentText)
            .setOngoing(true)
            .setContentIntent(pendingOpen)
            .addAction(0, "Disattiva", pendingStop)
            .build()
    }

    override fun onDestroy() {
        _isRunning.value = false
        locationCallback?.let { fusedClient.removeLocationUpdates(it) }
        locationCallback = null
        announcedHazards.clear()
        DucatoVoiceEngine.stop()
        serviceScope.cancel()
        super.onDestroy()
    }

    override fun onBind(intent: Intent?): IBinder? = null

    companion object {
        const val ACTION_START = "it.auslfe.viabilita118.action.START_DRIVE"
        const val ACTION_STOP = "it.auslfe.viabilita118.action.STOP_DRIVE"
        private const val FOREGROUND_NOTIF_ID = 11801

        val RADIUS_OPTIONS = listOf(300, 500, 800, 1200)

        private val _isRunning = MutableStateFlow(false)
        val isRunning: StateFlow<Boolean> = _isRunning.asStateFlow()

        private val _vehicleLocation = MutableStateFlow<VehicleLocation?>(null)
        val vehicleLocation: StateFlow<VehicleLocation?> = _vehicleLocation.asStateFlow()

        private val _alertRadiusMeters = MutableStateFlow(500)
        val alertRadiusMeters: StateFlow<Int> = _alertRadiusMeters.asStateFlow()

        private val _nearestHazards = MutableStateFlow<List<ActiveHazard>>(emptyList())
        val nearestHazards: StateFlow<List<ActiveHazard>> = _nearestHazards.asStateFlow()

        fun cycleAlertRadius(): Int {
            val idx = RADIUS_OPTIONS.indexOf(_alertRadiusMeters.value)
            val next = RADIUS_OPTIONS[(idx + 1) % RADIUS_OPTIONS.size]
            _alertRadiusMeters.value = next
            return next
        }

        fun speakCurrentStatus() {
            val radius = _alertRadiusMeters.value.toDouble()
            val nearest = _nearestHazards.value.firstOrNull()
            when {
                nearest != null && nearest.distanceMeters <= radius -> {
                    DucatoVoiceEngine.speak(GeoMath.buildSpokenHazardText(nearest, false), nearest.critical)
                }

                nearest != null && nearest.distanceMeters < 8000.0 -> {
                    val where = if (nearest.street.isNotBlank()) " in ${nearest.street}" else ""
                    DucatoVoiceEngine.speak(
                        "Nessuna criticità entro ${GeoMath.formatDistanceSpoken(radius)}. Più vicina: ${nearest.typeLabel}$where, a ${GeoMath.formatDistanceSpoken(nearest.distanceMeters)}.",
                        isCritical = false
                    )
                }

                else -> {
                    DucatoVoiceEngine.speak(
                        "Viabilità libera entro ${GeoMath.formatDistanceSpoken(radius)}. Audio Uconnect 5 operativo.",
                        isCritical = false
                    )
                }
            }
        }

        fun hasLocationPermission(context: Context): Boolean {
            return ContextCompat.checkSelfPermission(
                context,
                Manifest.permission.ACCESS_FINE_LOCATION
            ) == PackageManager.PERMISSION_GRANTED
        }

        fun start(context: Context) {
            val intent = Intent(context, DriveMonitorService::class.java).apply {
                action = ACTION_START
            }
            ContextCompat.startForegroundService(context, intent)
        }

        fun stop(context: Context) {
            val intent = Intent(context, DriveMonitorService::class.java).apply {
                action = ACTION_STOP
            }
            context.startService(intent)
        }
    }
}
