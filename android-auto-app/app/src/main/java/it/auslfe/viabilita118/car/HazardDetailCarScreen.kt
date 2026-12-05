package it.auslfe.viabilita118.car

import android.content.Intent
import android.net.Uri
import androidx.car.app.CarContext
import androidx.car.app.CarToast
import androidx.car.app.Screen
import androidx.car.app.model.Action
import androidx.car.app.model.CarColor
import androidx.car.app.model.Pane
import androidx.car.app.model.PaneTemplate
import androidx.car.app.model.Row
import androidx.car.app.model.Template
import it.auslfe.viabilita118.audio.DucatoVoiceEngine
import it.auslfe.viabilita118.data.ActiveHazard
import it.auslfe.viabilita118.data.GeoMath

/**
 * Dettaglio di una singola criticità stradale 118 sullo schermo del Fiat Ducato:
 * consente di rileggere l'avviso vocale sulle casse o aprire la posizione nel navigatore Android Auto.
 */
class HazardDetailCarScreen(
    carContext: CarContext,
    private val hazard: ActiveHazard
) : Screen(carContext) {

    override fun onGetTemplate(): Template {
        val paneBuilder = Pane.Builder()

        paneBuilder.addRow(
            Row.Builder()
                .setTitle(hazard.street.ifBlank { "Posizione segnalata" })
                .addText("Distanza attuale: ${GeoMath.formatDistanceLabel(hazard.distanceMeters)}")
                .build()
        )

        if (hazard.note.isNotBlank()) {
            paneBuilder.addRow(
                Row.Builder()
                    .setTitle("Note viabilità 118")
                    .addText(hazard.note)
                    .build()
            )
        }

        paneBuilder.addAction(
            Action.Builder()
                .setTitle("🔊 Leggi Avviso")
                .setBackgroundColor(if (hazard.critical) CarColor.RED else CarColor.BLUE)
                .setOnClickListener {
                    DucatoVoiceEngine.speak(
                        GeoMath.buildSpokenHazardText(hazard, closeReminder = false),
                        isCritical = hazard.critical
                    )
                    CarToast.makeText(carContext, "Lettura vocale in corso...", CarToast.LENGTH_SHORT).show()
                }
                .build()
        )

        paneBuilder.addAction(
            Action.Builder()
                .setTitle("🧭 Naviga")
                .setOnClickListener {
                    val navIntent = Intent(
                        CarContext.ACTION_NAVIGATE,
                        Uri.parse("geo:${hazard.lat},${hazard.lng}")
                    )
                    try {
                        carContext.startCarApp(navIntent)
                    } catch (_: Exception) {
                        CarToast.makeText(
                            carContext,
                            "Nessun navigatore Android Auto disponibile",
                            CarToast.LENGTH_SHORT
                        ).show()
                    }
                }
                .build()
        )

        return PaneTemplate.Builder(paneBuilder.build())
            .setTitle("${hazard.icon} ${hazard.typeLabel}")
            .setHeaderAction(Action.BACK)
            .build()
    }
}
