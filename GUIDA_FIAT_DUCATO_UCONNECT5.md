# Guida Integrazione Fiat Ducato (Uconnect 5) — Viabilità 118 Ferrara (v3.9.37)

Questa guida spiega passo-passo come usare **gratuitamente (0 €)** la nuova integrazione per l'ultima serie del **Fiat Ducato con sistema Uconnect 5** (display 7" o 10"), sia tramite la **PWA aggiornata** sia tramite l'**App Nativa Android Auto** creata nella cartella `android-auto-app/`.

---

## PARTE 1 — Aggiornamento PWA v3.9.37 (Subito operativa su tutti i dispositivi — 0 €)

### Cosa è stato migliorato nella PWA
* **Motore Audio Uconnect 5 anti-taglio:** genera un pre-chime WAV tramite `<audio>` HTML5 con ritardo di aggancio calibrato (`850 ms` nel profilo `🚐 Uconnect 5`) per svegliare il collegamento wireless/Bluetooth del Ducato senza tagliare le prime parole.
* **Integrazione Display & Comandi al Volante (`MediaSession`):** mostra la criticità attiva (es. `⛔ STRADA CHIUSA (320 m) — Via ...`) nel riquadro Media di Uconnect 5 e sul quadro strumenti digitale del Ducato. Premendo **Play / Traccia Avanti** al volante si ripete subito l'ultimo avviso vocale; **Pausa** interrompe la voce.
* **Orientamento libero (`orientation: any`) + Modalità `🖥️ Display`:** trasforma l'interfaccia in un cruscotto ad alto contrasto a tutto schermo, ideale per **tablet in cabina** o **AI Box Android** sul display 10" del Ducato.
* **Riconoscimento automatico navigatore:** il tasto `🧭 Auto` apre **Apple Mappe** su iPhone (CarPlay) e **Google Maps** su Android (Android Auto).
* **Notifiche di paracadute in background:** se l'app finisce in background, invia una notifica di sistema per comparire come banner.

### Come pubblicare subito la PWA v3.9.37
1. Esegui `git add .`, `git commit -m "v3.9.37 Integrazione Fiat Ducato Uconnect 5 + Android Auto"` e `git push origin main` (oppure usa il tuo script di deploy su Vercel).
2. Sui telefoni/tablet dei mezzi 118, ricarica l'app e verifica in alto che compaia **`v. 3.9.37`**.

### Impostazione rapida sui diversi dispositivi (0 €)

#### A) Smartphone Android + Bluetooth / Android Auto (con la sola PWA)
1. Apri l'app, accedi e tocca il pulsante verde **🚗 Modalità Guida**.
2. Nel cruscotto in basso verifica che il selettore audio sia su **`🚐 Uconnect 5`**.
3. Su Uconnect 5 assicurati che il telefono sia collegato (Android Auto o sorgente Media Bluetooth) e premi **`🔊 Voce`** per il test audio.
4. *(Se vuoi gli avvisi anche a schermo spento o sopra la Radio FM/DAB, installa l'App Nativa nella Parte 2).*

#### B) iPhone + Apple CarPlay (100% gratuito, senza costi Apple Developer)
1. Collega l'iPhone a Uconnect 5 tramite **Apple CarPlay** (cavo o wireless).
2. Su iPhone vai in **Impostazioni → Notifiche → Leggi notifiche → CarPlay** e attiva **"Leggi notifiche"** (in questo modo Siri legge le notifiche urgenti anche sopra la radio).
3. Apri **DA CHI A L'App v3.9.37**, tocca **🚗 Modalità Guida** e lascia il profilo **`🚐 Uconnect 5`**.
4. Gli avvisi escono sulle casse del Ducato, il testo compare nel widget Media di CarPlay / quadro strumenti, i comandi al volante ripetono l'avviso e il tasto `🧭 Auto` apre direttamente **Apple Mappe su CarPlay**.

#### C) Tablet in cabina o AI Box Android sul display 7"/10" del Fiat Ducato
1. Apri nel browser del tablet o dell'AI Box l'indirizzo della web app aggiungendo **`?ducato=1`** alla fine (es. `https://tuo-dominio/index.html?ducato=1`) e salvalo sulla schermata Home.
2. All'attivazione della Modalità Guida si attiva automaticamente la vista **`🖥️ Display`** a tutto schermo orizzontale con caratteri grandi ad alto contrasto.

---

## PARTE 2 — App Nativa Android Auto per Fiat Ducato (100% Gratuita — 0 €)

Nella cartella `android-auto-app/` è pronto il progetto nativo Android (Kotlin + *Android for Cars App Library*), già configurato sullo stesso Firebase Realtime Database (`viabilita-ferrarese-a7b75`).

### Vantaggi rispetto alla PWA su Android
* **Compare direttamente sullo schermo Uconnect 5 del Fiat Ducato** dentro **Android Auto** (mappa nativa con pin rossi/gialli delle criticità 118 + elenco ordinato per distanza + tasto `🔊 Voce` e `🧭 Naviga`).
* **Funziona a schermo spento e con Google Maps / Waze aperti** grazie al servizio in background (`DriveMonitorService`).
* **Abbassa automaticamente Radio FM/DAB e musica del Ducato** perché usa il canale audio nativo di navigazione (`USAGE_ASSISTANCE_NAVIGATION_GUIDANCE` + `MAY_DUCK`).

### Download immediato dell'APK già compilato nel cloud (Consigliato — 0 €, senza Android Studio!)
L'APK viene compilato automaticamente da **GitHub Actions** (gratuito) ed è già disponibile su GitHub Releases:
* **Download diretto APK:** https://github.com/stefanobalboni70-1180/viabilitaferrarese/releases/download/android-auto-v3.9.37/Viabilita118-AndroidAuto-v3.9.37.apk
* **Pagina Release GitHub:** https://github.com/stefanobalboni70-1180/viabilitaferrarese/releases/tag/android-auto-v3.9.37

### In alternativa: come compilare l'APK in locale gratis (Windows / Mac / Linux)
1. Scarica e installa **Android Studio** (gratuito: https://developer.android.com/studio).
2. Apri Android Studio → **Open** → seleziona la cartella `android-auto-app` dentro questo progetto.
3. Attendi il completamento di **Gradle Sync** (scarica automaticamente Android for Cars, Firebase e Play Services Location).
4. Per generare l'APK da installare sui telefoni Android dei mezzi 118:
   * Menu in alto: **Build → Build Bundle(s) / APK(s) → Build APK(s)**.
   * Troverai il file pronto in: `android-auto-app/app/build/outputs/apk/debug/app-debug.apk`.
   * *(In alternativa, collega lo smartphone Android al PC via USB con Debug USB attivo e premi il tasto verde **▶ Run** in Android Studio).*

### Come far comparire l'app su Android Auto del Ducato SENZA pagare Google Play (0 €)
Poiché Android Auto di default nasconde le app non installate da Google Play Store, basta abilitare una volta sola l'opzione sviluppatore sullo smartphone Android:
1. Installa `app-debug.apk` sullo smartphone Android.
2. Apri l'app **Viabilità 118 Auto**, effettua il **login 118** una volta e concedi i permessi **Posizione ("Consenti sempre" o "Mentre usi l'app")** e **Notifiche**.
3. Su Android vai in **Impostazioni → App → Viabilità 118 Auto → Batteria** e imposta **"Senza restrizioni"** (evita che Android spenga il GPS in background).
4. Apri **Impostazioni → Dispositivi connessi → Preferenze di connessione → Android Auto** (oppure cerca *Android Auto* nelle Impostazioni del telefono).
5. Scorri in fondo fino a **Versione** e toccala **10 volte di fila** finché compare il messaggio *"Attiva impostazioni sviluppatore"*.
6. Tocca i **3 puntini (⋮)** in alto a destra → **Impostazioni sviluppatore** → metti la spunta su **"Origini sconosciute"**.
7. Collega lo smartphone al **Fiat Ducato Uconnect 5** (cavo USB o Android Auto wireless): nel menu app di Android Auto comparirà **`Viabilità 118 FE`**!

> **Nota (se in futuro vorrete distribuirla su decine di telefoni senza "Origini sconosciute"):** basterà caricare l'AAB firmato su Google Play Console in **Traccia di Test Interno** (privata solo per gli indirizzi email degli operatori 118, senza pubblicazione pubblica; quota una tantum Google di 25 $).

---

## Risoluzione Problemi Rapidi su Fiat Ducato Uconnect 5
* **La PWA non si sente mentre ascolto la Radio FM/DAB:** sui browser l'audio esce sul canale *Media*. Seleziona sorgente **CarPlay / Android Auto / Bluetooth** su Uconnect 5, oppure usa l'**App Nativa Android** (Parte 2) che usa il canale Navigazione e abbassa la radio in automatico.
* **Le prime sillabe vengono tagliate:** nella PWA verifica che il selettore audio in Modalità Guida sia su **`🚐 Uconnect 5`** (850 ms).
* **Il telefono Android smette di parlare a schermo spento:** usa l'**App Nativa Android** con il pulsante verde **"🚗 AVVIA CO-PILOTA DUCATO 118"** e batteria su *"Senza restrizioni"*.
