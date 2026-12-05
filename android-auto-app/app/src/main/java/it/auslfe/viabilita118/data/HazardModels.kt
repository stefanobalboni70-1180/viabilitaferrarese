package it.auslfe.viabilita118.data

import kotlin.math.atan2
import kotlin.math.cos
import kotlin.math.max
import kotlin.math.min
import kotlin.math.roundToInt
import kotlin.math.sin
import kotlin.math.sqrt

data class VehicleLocation(
    val lat: Double,
    val lng: Double,
    val speedMps: Float = 0f,
    val accuracyMeters: Float = 0f,
    val timestampMs: Long = System.currentTimeMillis()
)

data class ActiveHazard(
    val key: String,
    val lat: Double,
    val lng: Double,
    val distanceMeters: Double,
    val type: String,
    val icon: String,
    val typeLabel: String,
    val critical: Boolean,
    val street: String,
    val note: String
)

data class UrgentNewsItem(
    val id: String,
    val text: String,
    val timestamp: Long
)

data class HazardMeta(
    val icon: String,
    val label: String,
    val critical: Boolean
)

object GeoMath {
    private const val EARTH_RADIUS_M = 6371000.0

    fun haversineMeters(lat1: Double, lng1: Double, lat2: Double, lng2: Double): Double {
        val toRad = Math.PI / 180.0
        val dLat = (lat2 - lat1) * toRad
        val dLng = (lng2 - lng1) * toRad
        val a = sin(dLat / 2.0) * sin(dLat / 2.0) +
            cos(lat1 * toRad) * cos(lat2 * toRad) *
            sin(dLng / 2.0) * sin(dLng / 2.0)
        return 2.0 * EARTH_RADIUS_M * atan2(sqrt(a), sqrt(max(0.0, 1.0 - a)))
    }

    data class ProjectionResult(val distMeters: Double, val lat: Double, val lng: Double)

    fun pointToPolylineMeters(
        pLat: Double,
        pLng: Double,
        points: List<Pair<Double, Double>>
    ): ProjectionResult? {
        if (points.isEmpty()) return null
        if (points.size == 1) {
            val pt = points[0]
            return ProjectionResult(haversineMeters(pLat, pLng, pt.first, pt.second), pt.first, pt.second)
        }
        var best: ProjectionResult? = null
        for (i in 0 until points.size - 1) {
            val a = points[i]
            val b = points[i + 1]
            val res = pointToSegmentMeters(pLat, pLng, a.first, a.second, b.first, b.second)
            if (best == null || res.distMeters < best.distMeters) {
                best = res
            }
        }
        return best
    }

    private fun pointToSegmentMeters(
        pLat: Double,
        pLng: Double,
        aLat: Double,
        aLng: Double,
        bLat: Double,
        bLng: Double
    ): ProjectionResult {
        val latScale = 111320.0
        val lngScale = 111320.0 * cos(pLat * Math.PI / 180.0)
        val ax = (aLng - pLng) * lngScale
        val ay = (aLat - pLat) * latScale
        val bx = (bLng - pLng) * lngScale
        val by = (bLat - pLat) * latScale
        val dx = bx - ax
        val dy = by - ay
        val lenSq = dx * dx + dy * dy
        val t = if (lenSq > 0.0001) {
            max(0.0, min(1.0, -(ax * dx + ay * dy) / lenSq))
        } else {
            0.0
        }
        val cx = ax + t * dx
        val cy = ay + t * dy
        return ProjectionResult(
            distMeters = sqrt(cx * cx + cy * cy),
            lat = aLat + t * (bLat - aLat),
            lng = aLng + t * (bLng - aLng)
        )
    }

    fun formatDistanceLabel(meters: Double): String {
        return when {
            meters < 50.0 -> "${max(5, ((meters / 5.0).roundToInt() * 5))} m"
            meters < 1000.0 -> "${(meters / 10.0).roundToInt() * 10} m"
            else -> String.format("%.1f km", meters / 1000.0).replace('.', ',')
        }
    }

    fun formatDistanceSpoken(meters: Double): String {
        return when {
            meters < 50.0 -> "${max(10, ((meters / 5.0).roundToInt() * 5))} metri"
            meters < 1000.0 -> "${(meters / 10.0).roundToInt() * 10} metri"
            else -> {
                val km = String.format("%.1f", meters / 1000.0).replace(".", " virgola ")
                "$km chilometri"
            }
        }
    }

    fun hazardMeta(type: String): HazardMeta {
        return when (type) {
            "chiusa" -> HazardMeta("⛔", "Strada chiusa", true)
            "ponte" -> HazardMeta("🌉", "Ponte interrotto", true)
            "incidente" -> HazardMeta("🚨", "Incidente stradale", true)
            "semaforo" -> HazardMeta("🚦", "Senso unico alternato", false)
            "lavori" -> HazardMeta("🚧", "Lavori in corso", false)
            "mercato" -> HazardMeta("🛒", "Mercato attivo su strada", false)
            "sagra" -> HazardMeta("🎪", "Manifestazione o sagra", false)
            "evento_percorso" -> HazardMeta("🚩", "Evento o corteo su strada", true)
            else -> HazardMeta("⚠️", "Segnalazione viabilità", false)
        }
    }

    fun buildSpokenHazardText(hazard: ActiveHazard, closeReminder: Boolean = false): String {
        val prefix = if (closeReminder) "Attenzione ravvicinata: " else "Attenzione 118: "
        val dist = formatDistanceSpoken(hazard.distanceMeters)
        val streetPart = if (hazard.street.isNotBlank()) " in ${hazard.street}" else ""
        val noteClean = hazard.note.replace(Regex("\\s+"), " ").trim()
        val notePart = if (noteClean.isNotEmpty()) {
            val trimmed = if (noteClean.length > 105) noteClean.take(102) + "..." else noteClean
            ". $trimmed"
        } else {
            ""
        }
        return "$prefix${hazard.typeLabel} a $dist$streetPart$notePart."
    }
}
