package it.auslfe.viabilita118.car

import android.content.Intent
import androidx.car.app.CarAppService
import androidx.car.app.Screen
import androidx.car.app.Session
import androidx.car.app.validation.HostValidator

/**
 * Entry point Android Auto per Fiat Ducato Uconnect 5 (display 7" e 10").
 */
class Viabilita118CarAppService : CarAppService() {

    override fun createHostValidator(): HostValidator {
        // Consente l'esecuzione sia su Uconnect 5 reale sia su Desktop Head Unit (test gratuito)
        return HostValidator.ALLOW_ALL_HOSTS_VALIDATOR
    }

    override fun onCreateSession(): Session {
        return Viabilita118Session()
    }
}

class Viabilita118Session : Session() {
    override fun onCreateScreen(intent: Intent): Screen {
        return Viabilita118CarScreen(carContext)
    }
}
