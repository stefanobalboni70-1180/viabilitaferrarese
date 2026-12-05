# Viabilità 118 Ferrara — App Nativa Android Auto (Fiat Ducato Uconnect 5)

Progetto Android nativo (Kotlin + Android for Cars App Library 1.4.0) collegato in tempo reale allo stesso Firebase Realtime Database della PWA **DA CHI A L'App** (`viabilita-ferrarese-a7b75`).

## Funzionalità incluse
- **Schermata nativa Android Auto (`PlaceListMapTemplate`):** mostra sulla plancia 7"/10" del Fiat Ducato Uconnect 5 la mappa con i pin delle criticità 118 attive ordinate per distanza reale dal mezzo.
- **Scheda dettaglio criticità (`PaneTemplate`):** via, distanza, note 118, lettura vocale immediata (`🔊 Leggi Avviso`) e invio al navigatore di bordo (`🧭 Naviga`).
- **Servizio Foreground in background (`DriveMonitorService`):** GPS attivo anche a schermo spento o mentre Google Maps / Waze è aperto su Android Auto.
- **Audio su canale Navigazione (`DucatoVoiceEngine`):** utilizza `USAGE_ASSISTANCE_NAVIGATION_GUIDANCE` + `AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK` per abbassare automaticamente la radio FM/DAB o la musica su Uconnect 5.
- **Zero configurazioni Firebase obbligatorie per compilare:** i parametri Firebase Realtime Database e Auth del progetto 118 Ferrara sono inizializzati direttamente in `Viabilita118App.kt`.

## Compilazione rapida (gratuita)
1. Apri questa cartella (`android-auto-app`) in **Android Studio**.
2. Attendi il completamento di **Gradle Sync**.
3. Menu **Build → Build Bundle(s) / APK(s) → Build APK(s)**.
4. Per le istruzioni complete di installazione su Android Auto senza costi Google Play, consulta [GUIDA_FIAT_DUCATO_UCONNECT5.md](../GUIDA_FIAT_DUCATO_UCONNECT5.md).
