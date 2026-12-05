package it.auslfe.viabilita118.data

import android.content.Context
import com.google.firebase.auth.FirebaseAuth
import com.google.firebase.auth.FirebaseUser
import com.google.firebase.database.DataSnapshot
import com.google.firebase.database.DatabaseError
import com.google.firebase.database.DatabaseReference
import com.google.firebase.database.FirebaseDatabase
import com.google.firebase.database.ValueEventListener
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Date
import java.util.Locale
import java.util.TimeZone

/**
 * Sincronizzazione in tempo reale con Firebase Realtime Database di Viabilità 118 Ferrara.
 * Usa gli stessi nodi e regole temporali della PWA (markers, deleted_markers, custom_routes, urgent_news).
 */
object ViabilitaRepository {

    private const val DEFAULT_AUTH_DOMAIN = "@118fe.it"
    private const val ADMIN_EMAIL = "admin@viabilitaferrara.it"

    // Centro di Ferrara come fallback se il GPS non ha ancora agganciato i satelliti
    const val FERRARA_DEFAULT_LAT = 44.8381237
    const val FERRARA_DEFAULT_LNG = 11.6197870

    private lateinit var auth: FirebaseAuth
    private lateinit var db: FirebaseDatabase

    private val _currentUser = MutableStateFlow<FirebaseUser?>(null)
    val currentUser: StateFlow<FirebaseUser?> = _currentUser.asStateFlow()

    private val _dataRevision = MutableStateFlow(0L)
    val dataRevision: StateFlow<Long> = _dataRevision.asStateFlow()

    private val _latestUrgentNews = MutableStateFlow<UrgentNewsItem?>(null)
    val latestUrgentNews: StateFlow<UrgentNewsItem?> = _latestUrgentNews.asStateFlow()

    private val rawMarkers = mutableListOf<RawMarker>()
    private val rawRoutes = mutableListOf<RawRoute>()
    private val deletedIds = mutableSetOf<String>()
    private var listenersAttached = false

    private val authStateListener = FirebaseAuth.AuthStateListener { firebaseAuth ->
        val user = firebaseAuth.currentUser
        _currentUser.value = user
        if (user != null) {
            attachRealtimeListeners()
        } else {
            detachRealtimeListeners()
        }
    }

    private var markersRef: DatabaseReference? = null
    private var deletedRef: DatabaseReference? = null
    private var routesRef: DatabaseReference? = null
    private var urgentNewsRef: DatabaseReference? = null

    private var markersListener: ValueEventListener? = null
    private var deletedListener: ValueEventListener? = null
    private var routesListener: ValueEventListener? = null
    private var newsListener: ValueEventListener? = null

    private data class RawMarker(
        val fbKey: String,
        val id: String,
        val lat: Double,
        val lng: Double,
        val type: String,
        val street: String,
        val note: String,
        val segmentId: String,
        val scheduleMode: String,
        val scheduleStart: String?,
        val scheduleEnd: String?,
        val scheduleDays: List<Int>,
        val timeStart: String?,
        val timeEnd: String?
    )

    private data class RawRoute(
        val id: String,
        val name: String,
        val description: String,
        val type: String,
        val active: Boolean,
        val scheduleMode: String,
        val schedStart: String?,
        val schedEnd: String?,
        val points: List<Pair<Double, Double>>
    )

    fun init(@Suppress("UNUSED_PARAMETER") context: Context) {
        if (::auth.isInitialized) return
        auth = FirebaseAuth.getInstance()
        db = FirebaseDatabase.getInstance("https://viabilita-ferrarese-a7b75-default-rtdb.europe-west1.firebasedatabase.app")
        _currentUser.value = auth.currentUser
        auth.addAuthStateListener(authStateListener)
        if (auth.currentUser != null) {
            attachRealtimeListeners()
        }
    }

    fun normalizeAuthEmail(input: String): String {
        val clean = input.trim().lowercase(Locale.ROOT)
        if (clean.contains("@")) return clean
        if (clean == "admin") return ADMIN_EMAIL
        val sanitized = clean.replace(Regex("[^a-z0-9._-]"), "")
        return "$sanitized$DEFAULT_AUTH_DOMAIN"
    }

    fun signIn(
        rawUsername: String,
        password: String,
        onSuccess: () -> Unit,
        onError: (String) -> Unit
    ) {
        val email = normalizeAuthEmail(rawUsername)
        auth.signInWithEmailAndPassword(email, password)
            .addOnSuccessListener { onSuccess() }
            .addOnFailureListener { ex ->
                onError(ex.localizedMessage ?: "Credenziali non valide o rete assente.")
            }
    }

    fun signOut() {
        auth.signOut()
    }

    private fun attachRealtimeListeners() {
        if (listenersAttached) return
        listenersAttached = true

        deletedRef = db.getReference("deleted_markers")
        deletedListener = object : ValueEventListener {
            override fun onDataChange(snapshot: DataSnapshot) {
                synchronized(deletedIds) {
                    deletedIds.clear()
                    snapshot.children.forEach { child ->
                        child.key?.let { deletedIds.add(it) }
                        child.getValue(String::class.java)?.let { deletedIds.add(it) }
                    }
                }
                bumpRevision()
            }

            override fun onCancelled(error: DatabaseError) {}
        }
        deletedRef?.addValueEventListener(deletedListener!!)

        markersRef = db.getReference("markers")
        markersListener = object : ValueEventListener {
            override fun onDataChange(snapshot: DataSnapshot) {
                val parsed = mutableListOf<RawMarker>()
                snapshot.children.forEach { child ->
                    val lat = child.child("lat").asDoubleOrNull() ?: return@forEach
                    val lng = child.child("lng").asDoubleOrNull() ?: return@forEach
                    val type = child.child("type").asStringOrEmpty()
                    if (type == "eliporto" || type == "elisoccorso") return@forEach

                    val schedSnap = child.child("schedule")
                    val days = mutableListOf<Int>()
                    schedSnap.child("days").children.forEach { d ->
                        d.asIntOrNull()?.let { days.add(it) }
                    }

                    parsed.add(
                        RawMarker(
                            fbKey = child.key.orEmpty(),
                            id = child.child("id").asStringOrEmpty().ifBlank { child.key.orEmpty() },
                            lat = lat,
                            lng = lng,
                            type = type,
                            street = child.child("street").asStringOrEmpty().trim(),
                            note = child.child("note").asStringOrEmpty().trim(),
                            segmentId = child.child("segmentId").asStringOrEmpty(),
                            scheduleMode = schedSnap.child("mode").asStringOrEmpty().ifBlank { "always" },
                            scheduleStart = schedSnap.child("start").asStringOrNull(),
                            scheduleEnd = schedSnap.child("end").asStringOrNull(),
                            scheduleDays = days,
                            timeStart = schedSnap.child("timeStart").asStringOrNull(),
                            timeEnd = schedSnap.child("timeEnd").asStringOrNull()
                        )
                    )
                }
                synchronized(rawMarkers) {
                    rawMarkers.clear()
                    rawMarkers.addAll(parsed)
                }
                bumpRevision()
            }

            override fun onCancelled(error: DatabaseError) {}
        }
        markersRef?.addValueEventListener(markersListener!!)

        routesRef = db.getReference("custom_routes")
        routesListener = object : ValueEventListener {
            override fun onDataChange(snapshot: DataSnapshot) {
                val parsed = mutableListOf<RawRoute>()
                snapshot.children.forEach { child ->
                    val pts = mutableListOf<Pair<Double, Double>>()
                    child.child("points").children.forEach { ptSnap ->
                        val lat = ptSnap.child("lat").asDoubleOrNull()
                            ?: ptSnap.child("0").asDoubleOrNull()
                        val lng = ptSnap.child("lng").asDoubleOrNull()
                            ?: ptSnap.child("1").asDoubleOrNull()
                        if (lat != null && lng != null) {
                            pts.add(lat to lng)
                        }
                    }
                    if (pts.size < 2) return@forEach
                    val activeVal = child.child("active").getValue(Boolean::class.java) ?: true
                    parsed.add(
                        RawRoute(
                            id = child.child("id").asStringOrEmpty().ifBlank { child.key.orEmpty() },
                            name = child.child("name").asStringOrEmpty().trim(),
                            description = child.child("description").asStringOrEmpty().trim(),
                            type = child.child("type").asStringOrEmpty().ifBlank { "corteo" },
                            active = activeVal,
                            scheduleMode = child.child("scheduleMode").asStringOrEmpty().ifBlank { "manual" },
                            schedStart = child.child("schedStart").asStringOrNull(),
                            schedEnd = child.child("schedEnd").asStringOrNull(),
                            points = pts
                        )
                    )
                }
                synchronized(rawRoutes) {
                    rawRoutes.clear()
                    rawRoutes.addAll(parsed)
                }
                bumpRevision()
            }

            override fun onCancelled(error: DatabaseError) {}
        }
        routesRef?.addValueEventListener(routesListener!!)

        urgentNewsRef = db.getReference("urgent_news")
        newsListener = object : ValueEventListener {
            override fun onDataChange(snapshot: DataSnapshot) {
                val now = System.currentTimeMillis()
                var newest: UrgentNewsItem? = null
                snapshot.children.forEach { child ->
                    val active = child.child("active").getValue(Boolean::class.java) ?: true
                    if (!active) return@forEach
                    val expiresAt = child.child("expiresAt").asLongOrNull()
                    if (expiresAt != null && expiresAt > 0 && now > expiresAt) return@forEach
                    val text = child.child("text").asStringOrEmpty().trim()
                    if (text.isEmpty()) return@forEach
                    val ts = child.child("timestamp").asLongOrNull() ?: 0L
                    if (newest == null || ts > newest!!.timestamp) {
                        newest = UrgentNewsItem(child.key.orEmpty(), text, ts)
                    }
                }
                _latestUrgentNews.value = newest
                bumpRevision()
            }

            override fun onCancelled(error: DatabaseError) {}
        }
        urgentNewsRef?.addValueEventListener(newsListener!!)
    }

    private fun detachRealtimeListeners() {
        if (!listenersAttached) return
        listenersAttached = false
        markersListener?.let { markersRef?.removeEventListener(it) }
        deletedListener?.let { deletedRef?.removeEventListener(it) }
        routesListener?.let { routesRef?.removeEventListener(it) }
        newsListener?.let { urgentNewsRef?.removeEventListener(it) }
        synchronized(rawMarkers) { rawMarkers.clear() }
        synchronized(rawRoutes) { rawRoutes.clear() }
        synchronized(deletedIds) { deletedIds.clear() }
        _latestUrgentNews.value = null
        bumpRevision()
    }

    private fun bumpRevision() {
        _dataRevision.value = System.currentTimeMillis()
    }

    fun collectActiveHazardsNear(lat: Double, lng: Double, now: Date = Date()): List<ActiveHazard> {
        val grouped = LinkedHashMap<String, ActiveHazard>()

        val markersCopy = synchronized(rawMarkers) { rawMarkers.toList() }
        val deletedCopy = synchronized(deletedIds) { deletedIds.toSet() }
        val routesCopy = synchronized(rawRoutes) { rawRoutes.toList() }

        for (m in markersCopy) {
            if (isDeletedMarker(m, deletedCopy)) continue
            if (!isMarkerActiveNow(m, now)) continue

            val dist = GeoMath.haversineMeters(lat, lng, m.lat, m.lng)
            val streetNorm = m.street.lowercase(Locale.ROOT).replace(Regex("\\s+"), " ")
            val key = when {
                m.segmentId.isNotBlank() -> "seg_${m.type}_${m.segmentId}"
                streetNorm.isNotBlank() -> "mk_${m.type}_$streetNorm"
                else -> "mk_${m.id}"
            }
            val meta = GeoMath.hazardMeta(m.type)
            val existing = grouped[key]
            if (existing == null || dist < existing.distanceMeters) {
                grouped[key] = ActiveHazard(
                    key = key,
                    lat = m.lat,
                    lng = m.lng,
                    distanceMeters = dist,
                    type = m.type,
                    icon = meta.icon,
                    typeLabel = meta.label,
                    critical = meta.critical,
                    street = m.street.ifBlank { existing?.street.orEmpty() },
                    note = m.note.ifBlank { existing?.note.orEmpty() }
                )
            }
        }

        for (r in routesCopy) {
            if (!isRouteActiveNow(r, now)) continue
            val proj = GeoMath.pointToPolylineMeters(lat, lng, r.points) ?: continue
            val meta = GeoMath.hazardMeta("evento_percorso")
            val key = "rt_${r.id}"
            grouped[key] = ActiveHazard(
                key = key,
                lat = proj.lat,
                lng = proj.lng,
                distanceMeters = proj.distMeters,
                type = "evento_percorso",
                icon = meta.icon,
                typeLabel = meta.label,
                critical = true,
                street = r.name,
                note = r.description
            )
        }

        return grouped.values.sortedBy { it.distanceMeters }
    }

    private fun isDeletedMarker(m: RawMarker, deleted: Set<String>): Boolean {
        if (deleted.contains(m.id) || deleted.contains(m.fbKey) ||
            (m.segmentId.isNotBlank() && deleted.contains(m.segmentId))
        ) {
            return true
        }
        val idLow = m.id.lowercase(Locale.ROOT)
        if (idLow.startsWith("mkt_fe_lun") || idLow.startsWith("mkt_fe_baluardi") ||
            idLow.startsWith("mkt_baluardi") || idLow.startsWith("mkt_fe_ven")
        ) {
            return true
        }
        if (m.type == "mercato") {
            val s = (m.street + " " + m.note).lowercase(Locale.ROOT)
            if (s.contains("baluardi") || s.contains("chiozziole") || s.contains("pallone") ||
                s.contains("travaglio") || s.contains("kennedy")
            ) {
                return true
            }
        }
        return false
    }

    private fun isMarkerActiveNow(m: RawMarker, now: Date): Boolean {
        return when (m.scheduleMode) {
            "window" -> {
                val start = parseIsoDate(m.scheduleStart)
                val end = parseIsoDate(m.scheduleEnd)
                if (start != null && now.before(start)) return false
                if (end != null && now.after(end)) return false
                true
            }

            "recurring" -> {
                val cal = Calendar.getInstance().apply { time = now }
                // JS Date.getDay(): 0 = Domenica ... 6 = Sabato
                val jsDay = cal.get(Calendar.DAY_OF_WEEK) - 1
                if (m.scheduleDays.isNotEmpty() && !m.scheduleDays.contains(jsDay)) return false
                val nowMin = cal.get(Calendar.HOUR_OF_DAY) * 60 + cal.get(Calendar.MINUTE)
                val startMin = parseMinutes(m.timeStart, 0)
                val endMin = parseMinutes(m.timeEnd, 24 * 60 - 1)
                nowMin in startMin..endMin
            }

            else -> true
        }
    }

    private fun isRouteActiveNow(r: RawRoute, now: Date): Boolean {
        if (!r.active) return false
        if (r.scheduleMode == "window") {
            val start = parseIsoDate(r.schedStart)
            val end = parseIsoDate(r.schedEnd)
            if (start != null && now.before(start)) return false
            if (end != null && now.after(end)) return false
        }
        return true
    }

    private fun parseMinutes(hhmm: String?, fallback: Int): Int {
        if (hhmm.isNullOrBlank()) return fallback
        val parts = hhmm.split(":")
        val h = parts.getOrNull(0)?.toIntOrNull() ?: return fallback
        val m = parts.getOrNull(1)?.toIntOrNull() ?: 0
        return h * 60 + m
    }

    private fun parseIsoDate(raw: String?): Date? {
        if (raw.isNullOrBlank()) return null
        val patterns = listOf(
            "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'",
            "yyyy-MM-dd'T'HH:mm:ss'Z'",
            "yyyy-MM-dd'T'HH:mm:ss",
            "yyyy-MM-dd'T'HH:mm",
            "yyyy-MM-dd HH:mm",
            "yyyy-MM-dd"
        )
        for (p in patterns) {
            try {
                val sdf = SimpleDateFormat(p, Locale.ROOT)
                if (p.endsWith("'Z'")) {
                    sdf.timeZone = TimeZone.getTimeZone("UTC")
                }
                val parsed = sdf.parse(raw)
                if (parsed != null) return parsed
            } catch (_: Exception) {
            }
        }
        return null
    }

    private fun DataSnapshot.asStringOrEmpty(): String = value?.toString().orEmpty()
    private fun DataSnapshot.asStringOrNull(): String? = value?.toString()?.takeIf { it.isNotBlank() }
    private fun DataSnapshot.asDoubleOrNull(): Double? = when (val v = value) {
        is Number -> v.toDouble()
        is String -> v.toDoubleOrNull()
        else -> null
    }
    private fun DataSnapshot.asLongOrNull(): Long? = when (val v = value) {
        is Number -> v.toLong()
        is String -> v.toLongOrNull()
        else -> null
    }
    private fun DataSnapshot.asIntOrNull(): Int? = when (val v = value) {
        is Number -> v.toInt()
        is String -> v.toIntOrNull()
        else -> null
    }
}
