package it.auslfe.viabilita118.ui

import android.Manifest
import android.content.pm.PackageManager
import android.os.Build
import android.os.Bundle
import android.view.View
import android.widget.Button
import android.widget.EditText
import android.widget.LinearLayout
import android.widget.TextView
import android.widget.Toast
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AppCompatActivity
import androidx.core.content.ContextCompat
import androidx.lifecycle.lifecycleScope
import it.auslfe.viabilita118.R
import it.auslfe.viabilita118.audio.DucatoVoiceEngine
import it.auslfe.viabilita118.data.GeoMath
import it.auslfe.viabilita118.data.ViabilitaRepository
import it.auslfe.viabilita118.service.DriveMonitorService
import kotlinx.coroutines.flow.combine
import kotlinx.coroutines.launch

/**
 * Schermata smartphone dell'app nativa Android Auto Viabilità 118 Ferrara:
 * gestisce il login 118, i permessi GPS/Notifiche e il servizio Co-Pilota in background.
 */
class MainActivity : AppCompatActivity() {

    private lateinit var loginCard: LinearLayout
    private lateinit var dashboardCard: LinearLayout
    private lateinit var etUsername: EditText
    private lateinit var etPassword: EditText
    private lateinit var tvLoginError: TextView
    private lateinit var btnLogin: Button

    private lateinit var tvOperatorBadge: TextView
    private lateinit var tvStatusSummary: TextView
    private lateinit var btnToggleDriveService: Button
    private lateinit var btnCycleRadius: Button
    private lateinit var btnTestVoice: Button
    private lateinit var tvNearestHazards: TextView
    private lateinit var btnLogout: Button

    private var pendingStartAfterPermission = false

    private val permissionLauncher = registerForActivityResult(
        ActivityResultContracts.RequestMultiplePermissions()
    ) { grants ->
        val fineGranted = grants[Manifest.permission.ACCESS_FINE_LOCATION] == true ||
            DriveMonitorService.hasLocationPermission(this)
        if (fineGranted && pendingStartAfterPermission) {
            pendingStartAfterPermission = false
            DriveMonitorService.start(this)
        } else if (!fineGranted) {
            Toast.makeText(
                this,
                "Permesso posizione GPS necessario per il Co-Pilota 118.",
                Toast.LENGTH_LONG
            ).show()
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)

        loginCard = findViewById(R.id.loginCard)
        dashboardCard = findViewById(R.id.dashboardCard)
        etUsername = findViewById(R.id.etUsername)
        etPassword = findViewById(R.id.etPassword)
        tvLoginError = findViewById(R.id.tvLoginError)
        btnLogin = findViewById(R.id.btnLogin)

        tvOperatorBadge = findViewById(R.id.tvOperatorBadge)
        tvStatusSummary = findViewById(R.id.tvStatusSummary)
        btnToggleDriveService = findViewById(R.id.btnToggleDriveService)
        btnCycleRadius = findViewById(R.id.btnCycleRadius)
        btnTestVoice = findViewById(R.id.btnTestVoice)
        tvNearestHazards = findViewById(R.id.tvNearestHazards)
        btnLogout = findViewById(R.id.btnLogout)

        btnLogin.setOnClickListener { performLogin() }

        btnToggleDriveService.setOnClickListener {
            if (DriveMonitorService.isRunning.value) {
                DriveMonitorService.stop(this)
            } else {
                requestPermissionsAndStart()
            }
        }

        btnCycleRadius.setOnClickListener {
            val next = DriveMonitorService.cycleAlertRadius()
            DucatoVoiceEngine.speak(
                "Preavviso vocale impostato a ${GeoMath.formatDistanceSpoken(next.toDouble())}.",
                isCritical = false
            )
        }

        btnTestVoice.setOnClickListener {
            DucatoVoiceEngine.speak(
                "Test audio Fiat Ducato Uconnect 5 riuscito. Viabilità 118 Ferrara pronta su canale navigazione.",
                isCritical = false
            )
        }

        btnLogout.setOnClickListener {
            DriveMonitorService.stop(this)
            ViabilitaRepository.signOut()
        }

        observeState()
    }

    private fun performLogin() {
        val user = etUsername.text.toString().trim()
        val pass = etPassword.text.toString()
        if (user.isEmpty() || pass.isEmpty()) {
            tvLoginError.text = "Inserisci username/email e password 118."
            tvLoginError.visibility = View.VISIBLE
            return
        }
        tvLoginError.visibility = View.GONE
        btnLogin.isEnabled = false
        btnLogin.text = "Accesso in corso..."

        ViabilitaRepository.signIn(
            rawUsername = user,
            password = pass,
            onSuccess = {
                btnLogin.isEnabled = true
                btnLogin.text = "Accedi al Sistema 118"
                etPassword.text.clear()
            },
            onError = { msg ->
                btnLogin.isEnabled = true
                btnLogin.text = "Accedi al Sistema 118"
                tvLoginError.text = msg
                tvLoginError.visibility = View.VISIBLE
            }
        )
    }

    private fun requestPermissionsAndStart() {
        val needed = mutableListOf<String>()
        if (!DriveMonitorService.hasLocationPermission(this)) {
            needed.add(Manifest.permission.ACCESS_FINE_LOCATION)
            needed.add(Manifest.permission.ACCESS_COARSE_LOCATION)
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU &&
            ContextCompat.checkSelfPermission(this, Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED
        ) {
            needed.add(Manifest.permission.POST_NOTIFICATIONS)
        }

        if (needed.isEmpty()) {
            DriveMonitorService.start(this)
        } else {
            pendingStartAfterPermission = true
            permissionLauncher.launch(needed.toTypedArray())
        }
    }

    private fun observeState() {
        lifecycleScope.launch {
            combine(
                ViabilitaRepository.currentUser,
                DriveMonitorService.isRunning,
                DriveMonitorService.alertRadiusMeters,
                DriveMonitorService.vehicleLocation,
                ViabilitaRepository.dataRevision
            ) { user, running, radius, vLoc, _ ->
                Tuple5(user, running, radius, vLoc, Unit)
            }.collect { (user, running, radius, vLoc, _) ->
                if (user == null) {
                    loginCard.visibility = View.VISIBLE
                    dashboardCard.visibility = View.GONE
                    return@collect
                }

                loginCard.visibility = View.GONE
                dashboardCard.visibility = View.VISIBLE
                tvOperatorBadge.text = "✅ Operatore: ${user.email ?: "118 Ferrara"}"
                btnCycleRadius.text = "🔔 Raggio: ${GeoMath.formatDistanceLabel(radius.toDouble())}"

                if (running) {
                    btnToggleDriveService.text = "🛑 DISATTIVA CO-PILOTA DUCATO"
                    btnToggleDriveService.backgroundTintList = android.content.res.ColorStateList.valueOf(0xFFDC2626.toInt())
                    val speedStr = if (vLoc != null) "${Math.round(vLoc.speedMps * 3.6)} km/h" else "Aggancio GPS..."
                    tvStatusSummary.text = "🟢 Co-Pilota attivo in background ($speedStr). Gli avvisi vocali interrompono radio/musica su Uconnect 5."
                } else {
                    btnToggleDriveService.text = "🚗 AVVIA CO-PILOTA DUCATO 118"
                    btnToggleDriveService.backgroundTintList = android.content.res.ColorStateList.valueOf(0xFF059669.toInt())
                    tvStatusSummary.text = "In pausa. Collega il telefono al Fiat Ducato (Android Auto o Bluetooth) e avvia il Co-Pilota."
                }

                val refLat = vLoc?.lat ?: ViabilitaRepository.FERRARA_DEFAULT_LAT
                val refLng = vLoc?.lng ?: ViabilitaRepository.FERRARA_DEFAULT_LNG
                val hazards = ViabilitaRepository.collectActiveHazardsNear(refLat, refLng)
                if (hazards.isEmpty()) {
                    tvNearestHazards.text = "🟢 Nessuna criticità attiva nel database Firebase."
                } else {
                    val sb = StringBuilder("📍 Criticità 118 più vicine (${hazards.size} attive):\n\n")
                    hazards.take(6).forEach { h ->
                        sb.append("${h.icon} ${h.typeLabel} — ${GeoMath.formatDistanceLabel(h.distanceMeters)}\n")
                        if (h.street.isNotBlank()) sb.append("   ${h.street}\n")
                        if (h.note.isNotBlank()) sb.append("   Note: ${h.note}\n")
                        sb.append("\n")
                    }
                    tvNearestHazards.text = sb.toString().trim()
                }
            }
        }
    }

    private data class Tuple5<A, B, C, D, E>(
        val first: A,
        val second: B,
        val third: C,
        val fourth: D,
        val fifth: E
    )
}
