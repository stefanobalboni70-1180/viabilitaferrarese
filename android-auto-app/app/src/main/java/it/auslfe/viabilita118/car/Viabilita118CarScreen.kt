package it.auslfe.viabilita118.car

import android.text.SpannableString
import android.text.Spanned
import androidx.car.app.CarContext
import androidx.car.app.CarToast
import androidx.car.app.Screen
import androidx.car.app.model.Action
import androidx.car.app.model.ActionStrip
import androidx.car.app.model.CarColor
import androidx.car.app.model.CarLocation
import androidx.car.app.model.Distance
import androidx.car.app.model.DistanceSpan
import androidx.car.app.model.ItemList
import androidx.car.app.model.MessageTemplate
import androidx.car.app.model.Metadata
import androidx.car.app.model.Place
import androidx.car.app.model.PlaceListMapTemplate
import androidx.car.app.model.PlaceMarker
import androidx.car.app.model.Row
import androidx.car.app.model.Template
import androidx.lifecycle.DefaultLifecycleObserver
import androidx.lifecycle.LifecycleOwner
import it.auslfe.viabilita118.audio.DucatoVoiceEngine
import it.auslfe.viabilita118.data.ActiveHazard
import it.auslfe.viabilita118.data.GeoMath
import it.auslfe.viabilita118.data.ViabilitaRepository
import it.auslfe.viabilita118.service.DriveMonitorService
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.flow.combine
import kotlinx.coroutines.launch

/**
 * Schermata principale su display Fiat Ducato Uconnect 5 (Android Auto):
 * mostra la mappa nativa con i pin colorati delle criticità 118 attive ordinate per distanza.
 */
class Viabilita118CarScreen(carContext: CarContext) : Screen(carContext) {

    private val screenScope = CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate)

    init {
        lifecycle.addObserver(object : DefaultLifecycleObserver {
            override fun onCreate(owner: LifecycleOwner) {
                // Se l'utente è già autenticato e ha concesso il GPS, avvia subito il Co-Pilota in background
                if (ViabilitaRepository.currentUser.value != null &&
                    DriveMonitorService.hasLocationPermission(carContext) &&
                    !DriveMonitorService.isRunning.value
                ) {
                    DriveMonitorService.start(carContext)
                }

                screenScope.launch {
                    combine(
                        ViabilitaRepository.currentUser,
                        ViabilitaRepository.dataRevision,
                        DriveMonitorService.vehicleLocation,
                        DriveMonitorService.alertRadiusMeters,
                        ViabilitaRepository.latestUrgentNews
                    ) { _, _, _, _, _ -> Unit }.collect {
                        invalidate()
                    }
                }
            }

            override fun onDestroy(owner: LifecycleOwner) {
                screenScope.cancel()
            }
        })
    }

    override fun onGetTemplate(): Template {
        if (ViabilitaRepository.currentUser.value == null) {
            return MessageTemplate.Builder(
                "Apri l'app 'Viabilità 118 Auto' sullo smartphone ed effettua il login una volta con le tue credenziali 118."
            )
                .setTitle("Viabilità 118 Ferrara")
                .setHeaderAction(Action.APP_ICON)
                .addAction(
                    Action.Builder()
                        .setTitle("Aggiorna")
                        .setOnClickListener { invalidate() }
                        .build()
                )
                .build()
        }

        val vLoc = DriveMonitorService.vehicleLocation.value
        val refLat = vLoc?.lat ?: ViabilitaRepository.FERRARA_DEFAULT_LAT
        val refLng = vLoc?.lng ?: ViabilitaRepository.FERRARA_DEFAULT_LNG
        val hazards = ViabilitaRepository.collectActiveHazardsNear(refLat, refLng)
        val radiusM = DriveMonitorService.alertRadiusMeters.value
        val urgentNews = ViabilitaRepository.latestUrgentNews.value

        val listBuilder = ItemList.Builder()
            .setNoItemsMessage("🟢 Nessuna criticità viabilistica attiva nel database 118.")

        // Android Auto consente fino a 6 elementi in movimento su PlaceListMapTemplate
        hazards.take(6).forEach { hazard ->
            listBuilder.addItem(buildHazardRow(hazard))
        }

        // Android Auto consente al massimo 2 pulsanti nell'ActionStrip di PlaceListMapTemplate
        val primaryAction = if (urgentNews != null) {
            Action.Builder()
                .setTitle("🚨 News")
                .setOnClickListener {
                    DucatoVoiceEngine.speak("Comunicazione urgente 118: ${urgentNews.text}", isCritical = true)
                    CarToast.makeText(carContext, urgentNews.text, CarToast.LENGTH_LONG).show()
                }
                .build()
        } else {
            Action.Builder()
                .setTitle("🔊 Voce")
                .setOnClickListener {
                    DriveMonitorService.speakCurrentStatus()
                    CarToast.makeText(carContext, "Lettura stato viabilità 118...", CarToast.LENGTH_SHORT).show()
                }
                .build()
        }

        val actionStripBuilder = ActionStrip.Builder()
            .addAction(primaryAction)
            .addAction(
                Action.Builder()
                    .setTitle("🔔 ${GeoMath.formatDistanceLabel(radiusM.toDouble())}")
                    .setOnClickListener {
                        val next = DriveMonitorService.cycleAlertRadius()
                        DucatoVoiceEngine.speak(
                            "Preavviso impostato a ${GeoMath.formatDistanceSpoken(next.toDouble())}.",
                            isCritical = false
                        )
                        invalidate()
                    }
                    .build()
            )

        val anchorPlace = Place.Builder(CarLocation.create(refLat, refLng)).build()

        val templateBuilder = PlaceListMapTemplate.Builder()
            .setTitle("Viabilità 118 FE (${hazards.size} attive)")
            .setHeaderAction(Action.APP_ICON)
            .setItemList(listBuilder.build())
            .setActionStrip(actionStripBuilder.build())
            .setAnchor(anchorPlace)

        if (DriveMonitorService.hasLocationPermission(carContext)) {
            templateBuilder.setCurrentLocationEnabled(true)
        }

        return templateBuilder.build()
    }

    private fun buildHazardRow(hazard: ActiveHazard): Row {
        val titleText = "${hazard.icon} ${hazard.typeLabel}"
        val placeDetails = buildString {
            if (hazard.street.isNotBlank()) append(hazard.street)
            if (hazard.note.isNotBlank()) {
                if (isNotEmpty()) append(" • ")
                append(hazard.note)
            }
            if (isEmpty()) append("Segnalazione 118 attiva")
        }

        val carDistance = if (hazard.distanceMeters < 1000.0) {
            Distance.create(hazard.distanceMeters, Distance.UNIT_METERS)
        } else {
            Distance.create(hazard.distanceMeters / 1000.0, Distance.UNIT_KILOMETERS_P1)
        }

        val distanceLine = SpannableString("  • $placeDetails").apply {
            setSpan(DistanceSpan.create(carDistance), 0, 1, Spanned.SPAN_INCLUSIVE_INCLUSIVE)
        }

        val markerColor = if (hazard.critical) CarColor.RED else CarColor.YELLOW
        val place = Place.Builder(CarLocation.create(hazard.lat, hazard.lng))
            .setMarker(PlaceMarker.Builder().setColor(markerColor).build())
            .build()

        return Row.Builder()
            .setTitle(titleText)
            .addText(distanceLine)
            .setBrowsable(true)
            .setMetadata(Metadata.Builder().setPlace(place).build())
            .setOnClickListener {
                screenManager.push(HazardDetailCarScreen(carContext, hazard))
            }
            .build()
    }
}
