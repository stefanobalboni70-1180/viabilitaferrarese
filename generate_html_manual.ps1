# ==============================================================================
# Generatore HTML Standalone Manuale Operativo - Viabilita Ferrara 118
# Con icone incorporate in Base64 (100% portabile, funziona ovunque offline)
# ==============================================================================

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$desktopDir = [System.Environment]::GetFolderPath("Desktop")
if (-not (Test-Path $desktopDir)) { $desktopDir = "C:\Users\acer\Desktop" }

$iconsDir = Join-Path $PSScriptRoot "icons_manuale"
$logoFile = Join-Path $PSScriptRoot "logo_118.png"

function Get-Base64Image([string]$filePath) {
    if (Test-Path $filePath) {
        $bytes = [System.IO.File]::ReadAllBytes($filePath)
        $b64 = [System.Convert]::ToBase64String($bytes)
        $ext = [System.IO.Path]::GetExtension($filePath).TrimStart('.').ToLower()
        if ($ext -eq "jpg" -or $ext -eq "jpeg") { $mime = "image/jpeg" } else { $mime = "image/png" }
        return "data:$mime;base64,$b64"
    }
    return ""
}

$logoB64 = Get-Base64Image $logoFile

# Dizionario icone base64
$icons = @{}
Get-ChildItem $iconsDir -Filter "*.png" | ForEach-Object {
    $icons[$_.Name] = Get-Base64Image $_.FullName
}

function Icon([string]$name, [int]$size = 24, [string]$extraStyle = "") {
    if ($icons.ContainsKey($name)) {
        $src = $icons[$name]
        return "<img src='$src' width='$size' height='$size' style='vertical-align:middle; object-fit:contain; display:inline-block; $extraStyle' alt='$name' />"
    }
    return ""
}

$html = @"
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manuale Operativo - Viabilità Ferrara 118 v3.9.23</title>
    <style>
        :root {
            --navy: #0f172a;
            --blue118: #2563eb;
            --blue-light: #eff6ff;
            --red118: #dc2626;
            --red-light: #fef2f2;
            --green118: #10b981;
            --green-light: #ecfdf5;
            --amber118: #d97706;
            --gray-dark: #334155;
            --gray-light: #f8fafc;
            --gray-border: #cbd5e1;
        }
        * { box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', -apple-system, BlinkMacSystemFont, Roboto, sans-serif;
            background: #f1f5f9;
            color: var(--navy);
            line-height: 1.6;
            margin: 0;
            padding: 24px;
        }
        .container {
            max-width: 960px;
            margin: 0 auto;
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
            padding: 40px;
        }
        .cover-header {
            text-align: center;
            border-bottom: 2px solid var(--blue118);
            padding-bottom: 28px;
            margin-bottom: 30px;
        }
        .logo-118 {
            max-width: 160px;
            height: auto;
            margin-bottom: 16px;
        }
        h1.main-title {
            color: var(--navy);
            font-size: 1.8rem;
            margin: 0 0 6px 0;
            letter-spacing: -0.5px;
        }
        h2.sub-title {
            color: var(--blue118);
            font-size: 1.4rem;
            margin: 0 0 8px 0;
            font-weight: 700;
        }
        .desc-title {
            color: var(--gray-dark);
            font-size: 1.05rem;
            margin: 0 0 10px 0;
        }
        .badge-version {
            display: inline-block;
            background: var(--red-light);
            color: var(--red118);
            padding: 4px 14px;
            border-radius: 20px;
            font-weight: 700;
            font-size: 0.9rem;
            border: 1px solid #fecaca;
        }
        .meta-table {
            width: 100%;
            border-collapse: collapse;
            margin: 24px 0;
            font-size: 0.9rem;
        }
        .meta-table td {
            padding: 10px 14px;
            border: 1px solid var(--gray-border);
        }
        .meta-table td:first-child {
            width: 25%;
            font-weight: 700;
            background: #f8fafc;
            color: var(--navy);
        }
        .toc-box {
            background: #f8fafc;
            border: 1px solid var(--gray-border);
            border-left: 4px solid var(--blue118);
            border-radius: 8px;
            padding: 20px 24px;
            margin: 30px 0;
        }
        .toc-box h3 {
            margin-top: 0;
            color: var(--navy);
        }
        .toc-box ul {
            list-style: none;
            padding-left: 0;
            margin: 0;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 8px 24px;
        }
        .toc-box a {
            color: var(--blue118);
            text-decoration: none;
            font-weight: 600;
            font-size: 0.92rem;
        }
        .toc-box a:hover {
            text-decoration: underline;
        }
        h2.section-title {
            color: var(--navy);
            font-size: 1.35rem;
            margin-top: 40px;
            padding-bottom: 8px;
            border-bottom: 2px solid #e2e8f0;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        h3.sub-section-title {
            color: var(--blue118);
            font-size: 1.1rem;
            margin-top: 24px;
            margin-bottom: 12px;
        }
        .callout {
            background: var(--blue-light);
            border-left: 4px solid var(--blue118);
            padding: 14px 18px;
            border-radius: 6px;
            margin: 18px 0;
            font-size: 0.95rem;
        }
        .callout-title {
            font-weight: 700;
            color: var(--blue118);
            margin-bottom: 4px;
        }
        .styled-table {
            width: 100%;
            border-collapse: collapse;
            margin: 18px 0;
            font-size: 0.92rem;
        }
        .styled-table th {
            background: var(--navy);
            color: #ffffff;
            padding: 10px 12px;
            text-align: left;
            font-weight: 600;
            border: 1px solid #1e293b;
        }
        .styled-table td {
            padding: 10px 12px;
            border: 1px solid var(--gray-border);
            vertical-align: middle;
        }
        .styled-table tr:nth-child(even) td {
            background: #f8fafc;
        }
        .center-cell {
            text-align: center;
        }
        .pill-verde {
            display: inline-block;
            background: var(--green-light);
            color: #047857;
            font-weight: 700;
            padding: 3px 10px;
            border-radius: 12px;
            font-size: 0.82rem;
            border: 1px solid #a7f3d0;
        }
        .pill-rosso {
            display: inline-block;
            background: var(--red-light);
            color: #b91c1c;
            font-weight: 700;
            padding: 3px 10px;
            border-radius: 12px;
            font-size: 0.82rem;
            border: 1px solid #fecaca;
        }
        .bullet-item {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            margin-bottom: 10px;
            font-size: 0.95rem;
        }
        .bullet-icon {
            flex-shrink: 0;
            margin-top: 2px;
        }
        .bullet-content strong {
            color: var(--blue118);
        }
        .step-card {
            display: flex;
            align-items: flex-start;
            gap: 14px;
            background: #f8fafc;
            border: 1px solid var(--gray-border);
            border-radius: 8px;
            padding: 14px 18px;
            margin-bottom: 12px;
        }
        .step-num {
            background: var(--blue118);
            color: white;
            font-weight: 700;
            font-size: 0.9rem;
            width: 28px;
            height: 28px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        .footer-note {
            text-align: center;
            color: #64748b;
            font-size: 0.85rem;
            margin-top: 50px;
            padding-top: 20px;
            border-top: 1px solid #e2e8f0;
        }
        .btn-print {
            position: fixed;
            bottom: 24px;
            right: 24px;
            background: var(--blue118);
            color: white;
            border: none;
            padding: 12px 20px;
            border-radius: 30px;
            font-weight: 700;
            box-shadow: 0 4px 14px rgba(37,99,235,0.4);
            cursor: pointer;
            z-index: 1000;
            font-size: 0.95rem;
        }
        .btn-print:hover { background: #1d4ed8; }
        @media print {
            body { background: white; padding: 0; }
            .container { box-shadow: none; padding: 0; max-width: 100%; }
            .btn-print { display: none; }
            .toc-box { break-inside: avoid; }
            h2.section-title { break-after: avoid; }
        }
        @media (max-width: 768px) {
            body { padding: 10px; }
            .container { padding: 20px; }
            .toc-box ul { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

<button class="btn-print" onclick="window.print()">🖨️ Stampa / Salva in PDF</button>

<div class="container">

    <!-- COPERTINA -->
    <div class="cover-header">
        <img class="logo-118" src="$logoB64" alt="Logo 118 Emilia-Romagna" />
        <h1 class="main-title">SERVIZIO SANITARIO 118 FERRARA</h1>
        <h2 class="sub-title">MANUALE OPERATIVO D'USO DELL'APPLICAZIONE</h2>
        <div class="desc-title">Piattaforma Web & PWA per la Gestione della Viabilità e Criticità Stradali</div>
        <div class="badge-version">Versione Applicazione: v3.9.23 • Guida Ufficiale per gli Operatori</div>
    </div>

    <!-- METADATI -->
    <table class="meta-table">
        <tr><td>Destinatari:</td><td>Equipaggi 118, Autisti Soccorritori, Medici, Infermieri, Centrali Operative ed Enti Convenzionati</td></tr>
        <tr><td>Ambito Operativo:</td><td>Provincia di Ferrara e raccordi viabilistici interprovinciali</td></tr>
        <tr><td>Portale Web:</td><td><a href="https://viabilita118fe.vercel.app/" target="_blank">https://viabilita118fe.vercel.app/</a> (Installabile come PWA su Tablet e Smartphone)</td></tr>
        <tr><td>Canale Notifiche:</td><td>Notifiche Push Progressive (PWA) e Bot Telegram @viabilita118_bot</td></tr>
        <tr><td>Data di Emissione:</td><td>Ottobre 2026</td></tr>
    </table>

    <!-- SOMMARIO -->
    <div class="toc-box">
        <h3>SOMMARIO GENERALE</h3>
        <ul>
            <li><a href="#sec-1">1. Finalità e Panoramica dell'Applicazione</a></li>
            <li><a href="#sec-2">2. Accesso al Sistema e Gatekeeper</a></li>
            <li><a href="#sec-3">3. Guida ai Tasti Verdi e Rossi</a></li>
            <li><a href="#sec-4">4. Repertorio Completo delle Icone</a></li>
            <li><a href="#sec-5">5. Come Effettuare una Segnalazione</a></li>
            <li><a href="#sec-6">6. Notizie Straordinarie e Allarmi 118</a></li>
            <li><a href="#sec-7">7. Navigazione GPS e Mappa</a></li>
            <li><a href="#sec-8">8. Gestione Profilo e Cambio Password</a></li>
            <li><a href="#sec-9">9. Modulo per Amministratori (Admin)</a></li>
            <li><a href="#sec-10">10. Risoluzione dei Problemi (FAQ)</a></li>
        </ul>
    </div>

    <!-- SEZIONE 1 -->
    <h2 class="section-title" id="sec-1">1. FINALITÀ E PANORAMICA DELL'APPLICAZIONE</h2>
    <p>L'applicazione <strong>'Viabilità Ferrara 118' (versione 3.9.23)</strong> è lo strumento digitale operativo dedicato al monitoraggio in tempo reale della rete stradale e delle criticità viabilistiche della provincia di Ferrara. La piattaforma è stata progettata specificamente per supportare il personale sanitario del 118 (autisti soccorritori, soccorritori, infermieri e medici di automedica ed elisoccorso), consentendo di:</p>

    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_strada_chiusa.png" 18)</div>
        <div class="bullet-content"><strong>Prevenire rallentamenti ed errori di percorso:</strong> Visualizzare in anticipo strade chiuse, cantieri, ponti inagibili, mercati rionali e manifestazioni per scegliere l'itinerario più celere verso il target o l'ospedale di riferimento (Cona, Delta, Cento, Argenta, ecc.).</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_news_urgenti.png" 18)</div>
        <div class="bullet-content"><strong>Ricevere allarmi istantanei:</strong> Essere avvisati tempestivamente di blocchi stradali straordinari e deviazioni critiche mediante avvisi visivi all'avvio, notifiche push e messaggi su canale Telegram dedicato.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_segnalazioni.png" 18)</div>
        <div class="bullet-content"><strong>Condividere informazioni dal campo:</strong> Permettere agli equipaggi in transito di trasmettere immediatamente alla centrale e a tutte le altre postazioni eventuali ostacoli riscontrati sul territorio provinciale.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_gmaps.png" 18)</div>
        <div class="bullet-content"><strong>Navigazione satellitare integrata:</strong> Collegare direttamente ogni punto critico a Google Maps per impostare la navigazione assistita con un solo tocco sul display del tablet o dello smartphone di servizio.</div>
    </div>

    <div class="callout">
        <div class="callout-title">NATURA PWA (PROGRESSIVE WEB APP)</div>
        L'applicazione funziona sia da computer desktop in postazione, sia su tablet di bordo e smartphone (Android e iOS). Può essere installata sulla schermata home del dispositivo tramite la funzione 'Aggiungi a schermata Home' del browser, comportandosi come un'app nativa senza occupare memoria pesante.
    </div>

    <!-- SEZIONE 2 -->
    <h2 class="section-title" id="sec-2">2. ACCESSO AL SISTEMA (GATEKEEPER & AUTENTICAZIONE)</h2>
    <p>Per garantire la riservatezza e la sicurezza operativa del servizio sanitario di emergenza 118, l'applicazione adotta una schermata di blocco iniziale obbligatoria denominata 'Gatekeeper'. Fino a quando l'utente non inserisce credenziali valide, la mappa, i percorsi e le comunicazioni interne restano protetti e oscurati.</p>

    <h3 class="sub-section-title">2.1 Procedura di Log-in</h3>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_profilo.png" 16)</div>
        <div class="bullet-content"><strong>Passo 1 - Username o Email:</strong> Digitare il proprio nome utente (es. 'postazione1', 'mirabello1') oppure il proprio indirizzo email autorizzato (es. 'mario.rossi@118fe.it').</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_lucchetto.png" 16)</div>
        <div class="bullet-content"><strong>Passo 2 - Password:</strong> Digitare la password personale o provvisoria assegnata.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_occhio.png" 16)</div>
        <div class="bullet-content"><strong>Icona Occhio:</strong> A destra del campo password è presente l'icona dell'occhio: cliccandola o toccandola è possibile visualizzare i caratteri in chiaro per verificare di non aver commesso errori di digitazione su tastiere touch.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_lucchetto.png" 16)</div>
        <div class="bullet-content"><strong>Pulsante 'Accedi al Sistema 118':</strong> Premere il pulsante blu per convalidare l'accesso. Il sistema verificherà l'autorizzazione nel database cloud protetto e sbloccherà immediatamente la mappa interattiva.</div>
    </div>

    <h3 class="sub-section-title">2.2 Primo Accesso: Cambio Password Obbligatorio</h3>
    <p>Se l'amministratore ha creato l'account con una password provvisoria e ha impostato il vincolo di sicurezza, al primo log-in apparirà automaticamente la finestra modale 'Primo Accesso: Imposta Password':</p>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_chiave.png" 16)</div>
        <div class="bullet-content"><strong>Avviso di sicurezza:</strong> Viene ricordato che la password provvisoria deve essere sostituita prima di poter consultare la mappa.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_chiave.png" 16)</div>
        <div class="bullet-content"><strong>Inserimento nuova password:</strong> Inserire la propria nuova password personale (lunghezza minima obbligatoria: 6 caratteri).</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_chiave.png" 16)</div>
        <div class="bullet-content"><strong>Conferma password:</strong> Digitare nuovamente la password nel campo di conferma per escludere refusi.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_spunta_verde.png" 16)</div>
        <div class="bullet-content"><strong>Salva Password e Accedi:</strong> Premere il pulsante verde 'Salva Password e Accedi'. La password personale viene cifrata nel sistema e l'operatore entra direttamente nell'applicazione.</div>
    </div>

    <h3 class="sub-section-title">2.3 Recupero Credenziali ('Hai dimenticato la password?')</h3>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_cerca.png" 16)</div>
        <div class="bullet-content"><strong>Richiesta di ripristino:</strong> Nella schermata iniziale di login, toccare il link 'Hai dimenticato la password?'.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_profilo.png" 16)</div>
        <div class="bullet-content"><strong>Inserimento identificativo:</strong> Inserire l'indirizzo email o il proprio username registrato.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_telegram.png" 16)</div>
        <div class="bullet-content"><strong>Invio link:</strong> Premere 'Invia Link di Ripristino'. Il sistema invierà automaticamente una comunicazione email contenente il link sicuro per impostare una nuova password.</div>
    </div>

    <!-- SEZIONE 3 -->
    <h2 class="section-title" id="sec-3">3. GUIDA AI TASTI COLORATI (VERDI E ROSSI)</h2>
    <p>L'interfaccia di 'Viabilità Ferrara 118' fa largo uso di un codice colore ergonomico per consentire decisioni immediate e ridurre a zero le possibilità di errore durante il servizio di emergenza. I tasti verdi identificano azioni di conferma, riapertura, approvazione e stato attivo, mentre i tasti rossi segnalano rimozioni definitive, scarti, disabilitazioni o disconnessioni di sicurezza.</p>

    <h3 class="sub-section-title">3.1 Dettaglio dei Tasti Verdi</h3>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_risolto.png" 16)</div>
        <div class="bullet-content"><strong>'Segnala come risolto' (scheda cantiere/ostacolo):</strong> Presente all'interno del riquadro informativo (popup) che si apre toccando un'icona sulla mappa. Quando un equipaggio in transito constata che un cantiere è stato smontato, un incidente è stato rimosso o una strada è tornata transitabile, preme questo tasto verde. Il sistema avvisa l'amministratore che la criticità è rientrata e può essere rimossa.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_tasto_verde.png" 16)</div>
        <div class="bullet-content"><strong>'Inserisci nella Mappa' (Pannello Segnalazioni):</strong> Pulsante verde utilizzato dall'amministratore o capoturno per convalidare una segnalazione inviata da un autista sul territorio, trasformandola all'istante in un marker ufficiale visibile su tutte le mappe della provincia.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_tasto_verde.png" 16)</div>
        <div class="bullet-content"><strong>'Riabilita' (Pannello Gestione Utenti):</strong> Pulsante verde presente accanto agli utenti o postazioni che erano stati temporaneamente sospesi. Consente di ripristinare all'istante l'autorizzazione all'accesso.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_filtro_attivi.png" 16)</div>
        <div class="bullet-content"><strong>Filtro 'Attivi' (Barra superiore):</strong> Pulsante filtro posizionato in alto sotto la barra di ricerca. Quando è attivo (evidenziato in verde), la mappa mostra esclusivamente gli eventi e le chiusure stradali attualmente in corso, nascondendo gli eventi futuri o già scaduti.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_tasto_verde.png" 16)</div>
        <div class="bullet-content"><strong>'Visibile subito al pubblico' (Interruttore Percorsi):</strong> Interruttore a cursore verde per attivare all'istante la visibilità di un tracciato di gara o corteo sulla mappa di tutti gli utenti senza attendere la programmazione oraria.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_spunta_verde.png" 16)</div>
        <div class="bullet-content"><strong>'Ho letto / Chiudi' (Notizie Straordinarie):</strong> Pulsante verde con timer di sicurezza che permette all'operatore di confermare la presa visione di una comunicazione urgente e chiudere la finestra modale.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_salva.png" 16)</div>
        <div class="bullet-content"><strong>'Salva Percorso' (Toolbar Tracciamento):</strong> Pulsante verde posizionato nella barra superiore di disegno per memorizzare i punti tracciati di un evento e aprire la maschera di configurazione.</div>
    </div>

    <h3 class="sub-section-title">3.2 Dettaglio dei Tasti Rossi</h3>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_tasto_rosso.png" 16)</div>
        <div class="bullet-content"><strong>'Risolto / Rimuovi' (scheda evento Admin):</strong> Pulsante rosso presente nel popup dell'icona riservato all'Amministratore. Elimina definitivamente l'evento dalla mappa e dal database cloud, registrando l'ID nel registro degli eventi rimossi in modo che non riappaia mai più.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_cestino.png" 16)</div>
        <div class="bullet-content"><strong>'Scarta' (Revisione Segnalazioni):</strong> Pulsante rosso per rigettare ed eliminare una segnalazione inviata da un utente che si rivela non veritiera, duplicata o superata.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_divieto.png" 16)</div>
        <div class="bullet-content"><strong>'Disabilita' (Gestione Utenti Admin):</strong> Pulsante rosso per revocare all'istante l'accesso a un utente o a un tablet smarrito/compromesso, congelando l'account senza cancellarne lo storico.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_cestino.png" 16)</div>
        <div class="bullet-content"><strong>'Elimina' (Gestione Utenti Admin):</strong> Pulsante rosso per cancellare definitivamente un account utente o postazione non più attiva.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_disconnetti.png" 16)</div>
        <div class="bullet-content"><strong>'Disconnetti Account' (Profilo Utente):</strong> Pulsante rosso posizionato in fondo alla scheda del profilo personale. Esegue il logout sicuro, cancellando la sessione memorizzata sul browser.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_chiudi.png" 16)</div>
        <div class="bullet-content"><strong>'Chiudi / Annulla' (Barra Tracciamento):</strong> Pulsante rosso per interrompere la modalità di disegno del percorso sulla mappa scartando i punti battuti a vuoto.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_news_urgenti.png" 16)</div>
        <div class="bullet-content"><strong>'Overlay Lampeggiante Emergenza' (Centrale 118):</strong> Schermata visiva ad alto impatto con lampeggio alternato nero e rosso della durata di 10 secondi, attivata automaticamente per comunicazioni critiche di massima urgenza inviate dalla Centrale.</div>
    </div>

    <h3 class="sub-section-title">3.3 Tabella Sinottica delle Azioni Rapide con Codice Colore</h3>
    <table class="styled-table">
        <thead>
            <tr>
                <th style="width: 14%; text-align:center;">Colore</th>
                <th style="width: 28%;">Nome / Icona Pulsante</th>
                <th style="width: 25%;">Dove si Trova</th>
                <th>Funzione Operativa Principale</th>
            </tr>
        </thead>
        <tbody>
            <tr><td class="center-cell"><span class="pill-verde">VERDE</span></td><td>$(Icon "icon_risolto.png" 16) <strong>Segnala come risolto</strong></td><td>Popup Marker (Mappa)</td><td>Comunica che la strada è libera e l'ostacolo è rimosso</td></tr>
            <tr><td class="center-cell"><span class="pill-verde">VERDE</span></td><td>$(Icon "icon_tasto_verde.png" 16) <strong>Inserisci nella Mappa</strong></td><td>Modulo Segnalazioni</td><td>Approva la segnalazione e la rende pubblica sulla mappa</td></tr>
            <tr><td class="center-cell"><span class="pill-verde">VERDE</span></td><td>$(Icon "icon_tasto_verde.png" 16) <strong>Riabilita</strong></td><td>Gestione Utenti (Admin)</td><td>Sblocca l'account operatore precedentemente sospeso</td></tr>
            <tr><td class="center-cell"><span class="pill-verde">VERDE</span></td><td>$(Icon "icon_filtro_attivi.png" 16) <strong>Filtro 'Attivi'</strong></td><td>Barra Filtri Superiore</td><td>Mostra solo i cantieri e le chiusure in corso adesso</td></tr>
            <tr><td class="center-cell"><span class="pill-verde">VERDE</span></td><td>$(Icon "icon_spunta_verde.png" 16) <strong>Ho letto / Chiudi</strong></td><td>Popup Notizie Urgenti</td><td>Conferma la presa visione della notizia urgente 118</td></tr>
            <tr><td class="center-cell"><span class="pill-verde">VERDE</span></td><td>$(Icon "icon_salva.png" 16) <strong>Salva Percorso</strong></td><td>Barra Tracciamento</td><td>Salva i punti battuti sulla mappa per un evento speciale</td></tr>
            <tr><td class="center-cell"><span class="pill-rosso">ROSSO</span></td><td>$(Icon "icon_tasto_rosso.png" 16) <strong>Risolto / Rimuovi</strong></td><td>Popup Marker (Admin)</td><td>Cancella definitivamente la chiusura dalla mappa</td></tr>
            <tr><td class="center-cell"><span class="pill-rosso">ROSSO</span></td><td>$(Icon "icon_cestino.png" 16) <strong>Scarta</strong></td><td>Revisione Segnalazioni</td><td>Elimina e rigetta una segnalazione non idonea</td></tr>
            <tr><td class="center-cell"><span class="pill-rosso">ROSSO</span></td><td>$(Icon "icon_divieto.png" 16) <strong>Disabilita</strong></td><td>Gestione Utenti (Admin)</td><td>Sospende all'istante l'accesso dell'operatore selezionato</td></tr>
            <tr><td class="center-cell"><span class="pill-rosso">ROSSO</span></td><td>$(Icon "icon_cestino.png" 16) <strong>Elimina</strong></td><td>Gestione Utenti (Admin)</td><td>Elimina definitivamente l'account utente dal sistema</td></tr>
            <tr><td class="center-cell"><span class="pill-rosso">ROSSO</span></td><td>$(Icon "icon_disconnetti.png" 16) <strong>Disconnetti</strong></td><td>Scheda Profilo Utente</td><td>Effettua il logout sicuro dal dispositivo a fine turno</td></tr>
            <tr><td class="center-cell"><span class="pill-rosso">ROSSO</span></td><td>$(Icon "icon_chiudi.png" 16) <strong>Chiudi / Annulla</strong></td><td>Barra Tracciamento</td><td>Interrompe e cancella il disegno del tracciato su mappa</td></tr>
        </tbody>
    </table>

    <!-- SEZIONE 4 -->
    <h2 class="section-title" id="sec-4">4. REPERTORIO COMPLETO DELLE ICONE DELLA MAPPA E DELL'INTERFACCIA</h2>
    <p>Ogni tipologia di ostacolo stradale e strumento operativo è contraddistinto da un'icona grafica intuitiva, visibile sia sulla mappa geografica Leaflet, sia nei pulsanti di scelta rapida dei moduli di segnalazione e navigazione. Tutte le icone riportate sono immagini ad alta definizione incorporate:</p>

    <h3 class="sub-section-title">4.1 Icone delle Criticità Stradali sulla Mappa</h3>
    <table class="styled-table">
        <thead>
            <tr>
                <th style="width: 12%; text-align:center;">Icona</th>
                <th style="width: 30%;">Tipologia Criticità</th>
                <th>Significato Operativo per i Mezzi 118</th>
            </tr>
        </thead>
        <tbody>
            <tr><td class="center-cell">$(Icon "icon_lavori.png" 30)</td><td><strong>Lavori in corso</strong></td><td>Cantiere stradale, asfaltatura o scavi. Carreggiata ridotta o deviazioni su percorsi secondari.</td></tr>
            <tr><td class="center-cell">$(Icon "icon_strada_chiusa.png" 30)</td><td><strong>Strada chiusa (Mano Sbarrata)</strong></td><td>BLOCCO TOTALE. Cartello circolare bianco con bordo rosso e mano sbarrata. Transito rigorosamente vietato anche alle ambulanze.</td></tr>
            <tr><td class="center-cell">$(Icon "icon_ponte.png" 30)</td><td><strong>Ponte interrotto</strong></td><td>Ponte impraticabile o chiuso su Po, Reno o canali di bonifica per manutenzione, lesioni strutturali o allerta piena.</td></tr>
            <tr><td class="center-cell">$(Icon "icon_incidente.png" 30)</td><td><strong>Incidente stradale</strong></td><td>Incidente in atto. Rallentamenti, corsie ostruite dai veicoli incidentati e presenza sul posto di forze dell'ordine e vigili del fuoco.</td></tr>
            <tr><td class="center-cell">$(Icon "icon_mercato.png" 30)</td><td><strong>Mercato settimanale (Carrello)</strong></td><td>Piazze e strade del centro occupate da banchi di vendita e flusso pedonale negli orari prefissati (es. 06:00 - 14:00).</td></tr>
            <tr><td class="center-cell">$(Icon "icon_semaforo.png" 30)</td><td><strong>Senso unico alternato</strong></td><td>Corsia singola regolata da semaforo temporaneo o movieri. Possibili tempi di attesa al semaforo rosso.</td></tr>
            <tr><td class="center-cell">$(Icon "icon_sagra.png" 30)</td><td><strong>Sagra / Manifestazione</strong></td><td>Festa paesana, stand gastronomici, fiere con deviazioni e forte affluenza di persone nelle ore serali o nei weekend.</td></tr>
            <tr><td class="center-cell">$(Icon "icon_eliporto.png" 30)</td><td><strong>Elisoccorso / Eliporto (H)</strong></td><td>Piazzola autorizzata per atterraggio elicottero 118 (H rossa su superficie con elicottero 118 in fase di atterraggio).</td></tr>
            <tr><td class="center-cell">$(Icon "icon_percorsi.png" 30)</td><td><strong>Percorsi ed Eventi Speciali</strong></td><td>Gare podistiche (Maratona di Ferrara), ciclismo, cortei, sfilate di Carnevale o processioni. Tracciati evidenziati con linee colorate.</td></tr>
        </tbody>
    </table>

    <h3 class="sub-section-title">4.2 Icone dell'Interfaccia e Strumenti di Navigazione</h3>
    <table class="styled-table">
        <thead>
            <tr>
                <th style="width: 12%; text-align:center;">Comando</th>
                <th style="width: 30%;">Nome Funzione / Strumento</th>
                <th>A Cosa Serve e Azione Corrispondente</th>
            </tr>
        </thead>
        <tbody>
            <tr><td class="center-cell">$(Icon "icon_news_urgenti.png" 26)</td><td><strong>News Urgenti (Sirena 118)</strong></td><td>Pulsante in alto a destra. Se compare un numero nel badge (es. '1'), indica comunicazioni straordinarie attive emesse dalla centrale 118. Cliccandolo si apre il pannello avvisi.</td></tr>
            <tr><td class="center-cell">$(Icon "icon_segnalazioni.png" 26)</td><td><strong>Segnalazioni (Megafono)</strong></td><td>Pulsante con megafono per aprire la maschera di invio segnalazione ostacolo da parte degli equipaggi in servizio sul territorio.</td></tr>
            <tr><td class="center-cell">$(Icon "icon_cerca.png" 26)</td><td><strong>Cerca una via (Lente)</strong></td><td>Barra di ricerca con lente d'ingrandimento per digitare qualsiasi strada provinciale (es. 'Via Bologna, Ferrara') e visualizzare la mappa centrata esattamente su quel punto.</td></tr>
            <tr><td class="center-cell">$(Icon "icon_profilo.png" 26)</td><td><strong>Profilo Operatore</strong></td><td>Apre la scheda dell'account personale con i dati della postazione, il ruolo operativo e la funzione per modificare autonomamente la propria password.</td></tr>
            <tr><td class="center-cell">$(Icon "icon_gps.png" 26)</td><td><strong>GPS / Posizione Mezzo</strong></td><td>Toccando il pulsante circolare con mirino in basso a destra, l'applicazione interroga il GPS del tablet e centra istantaneamente la mappa sull'esatta posizione dell'ambulanza.</td></tr>
            <tr><td class="center-cell">$(Icon "icon_gmaps.png" 26)</td><td><strong>Naviga con Google Maps</strong></td><td>Pulsante con bussola azzurra presente nella scheda di ogni via. Avvia l'app Google Maps impostando automaticamente le coordinate del luogo come destinazione per il percorso ottimale.</td></tr>
            <tr><td class="center-cell">$(Icon "icon_gestione_utenti.png" 26)</td><td><strong>Gestione Utenti (Admin)</strong></td><td>Riservata all'Amministratore. Consente di creare nuovi account per le postazioni, revocare accessi e generare password temporanee.</td></tr>
            <tr><td class="center-cell">$(Icon "icon_percorsi.png" 26)</td><td><strong>Percorsi Speciali (Admin)</strong></td><td>Riservata all'Amministratore. Permette di consultare l'elenco dei percorsi salvati e di avviare il tracciamento a mano punto per punto sulla mappa.</td></tr>
            <tr><td class="center-cell">$(Icon "icon_notifiche.png" 26)</td><td><strong>Notifiche Push (Campanella)</strong></td><td>Permette di abilitare la ricezione degli avvisi visivi e acustici istantanei su smartphone e tablet anche con schermo bloccato.</td></tr>
            <tr><td class="center-cell">$(Icon "icon_telegram.png" 26)</td><td><strong>Bot Telegram (@viabilita118_bot)</strong></td><td>Canale per la trasmissione immediata di tutte le comunicazioni urgenti con segnale acustico prioritario sui telefoni degli equipaggi anche ad applicazione chiusa.</td></tr>
        </tbody>
    </table>

    <!-- SEZIONE 5 -->
    <h2 class="section-title" id="sec-5">5. COME EFFETTUARE UNA SEGNALAZIONE DI VIABILITÀ (PROCEDURA PASSO-PASSO)</h2>
    <p>La collaborazione attiva degli equipaggi in servizio è fondamentale per mantenere aggiornata la situazione provinciale. Qualsiasi autista o soccorritore che individui un ostacolo imprevisto può segnalarlo in meno di 30 secondi seguendo questa procedura:</p>

    <div class="step-card">
        <div class="step-num">1</div>
        <div>
            <strong>Apertura della Maschera di Segnalazione $(Icon "icon_segnalazioni.png" 18):</strong>
            <div>Toccando il pulsante arancione 'Segnalazioni' nella barra superiore dell'applicazione, si apre la finestra 'Invia Segnalazione Viabilità'.</div>
        </div>
    </div>
    <div class="step-card">
        <div class="step-num">2</div>
        <div>
            <strong>Selezione del Punto Geografico Interessato $(Icon "icon_gps.png" 18):</strong>
            <div>L'applicazione mette a disposizione 3 modalità semplici: <em>Metodo A</em> 'Posizione attuale (GPS)' se sei già sul posto; <em>Metodo B</em> 'Scegli sulla mappa' toccando direttamente la strada sul display; <em>Metodo C</em> 'Cerca una via' digitando il nome della via.</div>
        </div>
    </div>
    <div class="step-card">
        <div class="step-num">3</div>
        <div>
            <strong>Scelta della Tipologia di Problema $(Icon "icon_lavori.png" 18):</strong>
            <div>Selezionare una delle pillole corrispondenti alla natura del problema: 🚧 Lavori | ⛔ Strada chiusa | 🌉 Ponte interrotto | ⚠️ Incidente | 🛒 Mercato | 🚦 Senso alternato | 🎪 Sagra | 🚁 Elisoccorso.</div>
        </div>
    </div>
    <div class="step-card">
        <div class="step-num">4</div>
        <div>
            <strong>Dettagli e Note Aggiuntive (Opzionale):</strong>
            <div>Inserire brevi informazioni utili per i colleghi, ad esempio: 'corsia verso centro allagata', 'albero caduto sulla carreggiata', 'lavori previsti fino alle 18:00'.</div>
        </div>
    </div>
    <div class="step-card">
        <div class="step-num">5</div>
        <div>
            <strong>Dati del Segnalatore (Obbligatorio) $(Icon "icon_profilo.png" 18):</strong>
            <div>Inserire il proprio nominativo e la sigla del mezzo/postazione (es. 'Marco Bianchi - Ambulanza Bondeno'). Questo dato garantisce trasparenza ed evita segnalazioni anonime.</div>
        </div>
    </div>
    <div class="step-card">
        <div class="step-num">6</div>
        <div>
            <strong>Invio della Segnalazione $(Icon "icon_spunta_verde.png" 18):</strong>
            <div>Premere il pulsante blu 'Invia Segnalazione'. Sullo schermo comparirà una notifica verde di conferma ('Segnalazione inviata con successo!'). L'avviso viene inoltrato istantaneamente al pannello dell'Amministratore per la convalida ufficiale.</div>
        </div>
    </div>

    <!-- SEZIONE 6 -->
    <h2 class="section-title" id="sec-6">6. NOTIZIE STRAORDINARIE E ALLARMI URGENTI 118</h2>
    <p>In presenza di allerte meteo di rilievo, emergenze idrauliche o blocchi viabilistici maggiori (es. chiusura del ponte sul Po o deviazioni straordinarie verso Cona), la Centrale attiva il canale delle 'News Urgenti':</p>

    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_news_urgenti.png" 16)</div>
        <div class="bullet-content"><strong>Popup Automatico all'Avvio (Flash News 20s):</strong> All'apertura dell'app appare in primo piano una finestra rossa lampeggiante che mostra fino a 3 comunicazioni urgenti attive. Una barra di avanzamento scorre da 20 a 0 secondi, trascorsi i quali la finestra si chiude automaticamente, oppure l'operatore può premere 'Ho letto / Chiudi' per chiuderla in anticipo.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_news_urgenti.png" 16)</div>
        <div class="bullet-content"><strong>Consultazione Continua dal Tasto 'News Urgenti':</strong> Anche dopo la chiusura automatica, le notizie rimangono sempre accessibili premendo il pulsante con la sirena in alto a destra.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_notifiche.png" 16)</div>
        <div class="bullet-content"><strong>Notifiche Push Progressive (PWA):</strong> Se l'utente accetta l'attivazione dal banner 'Ricevi allarmi urgenti 118', il dispositivo riceverà la notifica visiva e sonora anche quando l'applicazione non è aperta.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_telegram.png" 16)</div>
        <div class="bullet-content"><strong>Bot Telegram @viabilita118_bot (100% Gratuito):</strong> Tutte le comunicazioni urgenti vengono trasmesse istantaneamente sul canale Telegram configurato, assicurando un segnale sonoro prioritario sui telefoni degli equipaggi anche a schermo spento.</div>
    </div>

    <!-- SEZIONE 7 -->
    <h2 class="section-title" id="sec-7">7. NAVIGAZIONE GPS, CENTRATURA E INTERAZIONE CON LA MAPPA</h2>
    <h3 class="sub-section-title">7.1 Consultazione e Zoom sulla Mappa</h3>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_mappa.png" 16)</div>
        <div class="bullet-content"><strong>Esplorazione Territoriale:</strong> È possibile scorrere la cartina toccando e trascinando con un dito su tablet/smartphone, o usando la rotellina del mouse su PC.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_cerca.png" 16)</div>
        <div class="bullet-content"><strong>Doppio tocco rapido:</strong> Toccando due volte rapidamente un'icona sulla mappa, la visuale si ingrandisce al massimo livello di dettaglio (zoom 17) centrando la via.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_occhio.png" 16)</div>
        <div class="bullet-content"><strong>Tooltip informativo al passaggio:</strong> Passando con il cursore del mouse sopra un'icona (su computer), appare un'anteprima rapida con la via, il tipo di problema, gli orari e la data di segnalazione.</div>
    </div>

    <h3 class="sub-section-title">7.2 Scheda Dettaglio (Popup) e Navigazione Google Maps</h3>
    <p>Toccando una volta qualsiasi icona sulla mappa, si apre la scheda descrittiva completa contenente:</p>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_lavori.png" 16)</div>
        <div class="bullet-content"><strong>Intestazione e Categoria:</strong> Titolo dell'evento con icona grafica di categoria e data/ora di pubblicazione.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_filtro_programmati.png" 16)</div>
        <div class="bullet-content"><strong>Orario e Programmazione:</strong> Fascia oraria di vigenza (es. 'Tutti i martedì dalle 06:00 alle 14:00' oppure 'Sempre attivo').</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_cerca.png" 16)</div>
        <div class="bullet-content"><strong>Nome della Via:</strong> Indirizzo esatto rilevato automaticamente.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_profilo.png" 16)</div>
        <div class="bullet-content"><strong>Note Operative:</strong> Dettagli specifici inseriti dall'equipaggio o dall'amministratore.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_gmaps.png" 16)</div>
        <div class="bullet-content"><strong>Pulsante 'Naviga con Google Maps':</strong> Premendo questo pulsante azzurro, si apre istantaneamente l'app Google Maps con le coordinate del punto già impostate come destinazione di soccorso, permettendo all'autista di avviare la guida turn-by-turn.</div>
    </div>

    <h3 class="sub-section-title">7.3 Barra dei Filtri Temporali</h3>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_filtro_attivi.png" 16)</div>
        <div class="bullet-content"><strong>Filtro 'Attivi' (Verde):</strong> Mostra solo le criticità in vigore in questo istante (impostazione consigliata durante i turni di soccorso).</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_filtro_programmati.png" 16)</div>
        <div class="bullet-content"><strong>Filtro 'Programmati' (Ambra):</strong> Mostra gli eventi futuri (es. mercati dei prossimi giorni o cantieri annunciati per la settimana successiva).</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_filtro_scaduti.png" 16)</div>
        <div class="bullet-content"><strong>Filtro 'Scaduti' (Grigio):</strong> Mostra lo storico degli eventi archiviati o terminati.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_filtro_tutti.png" 16)</div>
        <div class="bullet-content"><strong>Filtro 'Tutti':</strong> Mostra la totalità degli elementi registrati nel database.</div>
    </div>

    <!-- SEZIONE 8 -->
    <h2 class="section-title" id="sec-8">8. GESTIONE DEL PROFILO PERSONALE E CAMBIO PASSWORD</h2>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_profilo.png" 16)</div>
        <div class="bullet-content"><strong>Riepilogo Dati Personali:</strong> Visualizza il Nome o Sigla Postazione assegnata, l'Email/Username di accesso e il Ruolo attribuito (es. 'Ambulanza 118', 'Forze di Polizia', 'Amministratore').</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_chiave.png" 16)</div>
        <div class="bullet-content"><strong>Cambio Password Autonomo:</strong> Se l'operatore desidera aggiornare la propria password per motivi di sicurezza o rotazione periodica, può inserire la nuova password (minimo 6 caratteri), ripeterla nel campo di conferma e premere 'Aggiorna la mia Password'. La modifica ha effetto immediato.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_disconnetti.png" 16)</div>
        <div class="bullet-content"><strong>Disconnessione di Sicurezza (Logout):</strong> Premere il pulsante rosso 'Disconnetti Account da questo dispositivo' prima di lasciare un tablet condiviso o al termine del proprio turno di servizio per evitare accessi non autorizzati.</div>
    </div>

    <!-- SEZIONE 9 -->
    <h2 class="section-title" id="sec-9">9. MODULO AMMINISTRATORI DI SISTEMA (PANNELLO ADMIN)</h2>
    <p>Gli utenti con ruolo 'Amministratore' visualizzano una serie di pulsanti e strumenti esclusivi per la gestione del sistema:</p>

    <h3 class="sub-section-title">9.1 Inserimento Diretto Eventi e Programmazione Temporale</h3>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_admin.png" 16)</div>
        <div class="bullet-content"><strong>Inserimento rapido su mappa:</strong> Cliccando un punto qualsiasi della mappa geografica, si apre la maschera avanzata 'Nuova Segnalazione (Admin)'.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_filtro_attivi.png" 16)</div>
        <div class="bullet-content"><strong>Opzione 'Sempre Attivo':</strong> L'icona resta fissa e visibile sulla mappa fino a cancellazione manuale.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_filtro_programmati.png" 16)</div>
        <div class="bullet-content"><strong>Opzione 'Finestra Temporale':</strong> Definizione esatta di data/ora di inizio e data/ora di fine (l'icona appare e scompare da sola senza intervento manuale).</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_mercato.png" 16)</div>
        <div class="bullet-content"><strong>Opzione 'Ricorrente Settimanale':</strong> Scelta dei giorni della settimana (es. Lun, Mer, Ven) e fascia oraria (es. 06:00 - 14:00) ideale per i mercati rionali e le fiere cicliche.</div>
    </div>

    <h3 class="sub-section-title">9.2 Tracciamento Percorsi ed Eventi Speciali</h3>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_percorsi.png" 16)</div>
        <div class="bullet-content"><strong>Apertura modulo percorsi:</strong> Premendo il pulsante 'Percorsi' e poi 'Traccia Nuovo Percorso', compare la toolbar di disegno: basta toccare i bivi stradali sulla mappa per tracciare il tragitto della gara o del corteo.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_undo.png" 16)</div>
        <div class="bullet-content"><strong>Pulsanti della barra disegno:</strong> Pulsante 'Annulla punto' per rimuovere l'ultimo vertice, 'Pulisci' per azzerare, 'Salva Percorso' per completare.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_salva.png" 16)</div>
        <div class="bullet-content"><strong>Colori dedicati ad alta visibilità:</strong> Scelta del colore del tracciato (Viola, Blu, Arancione, Giallo, Verde, Fucsia, Ciano) e spessore linea per distinguere chiaramente gli eventi dalle normali chiusure stradali rosse.</div>
    </div>

    <h3 class="sub-section-title">9.3 Gestione Account Utenti ('Gestione Utenti')</h3>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_gestione_utenti.png" 16)</div>
        <div class="bullet-content"><strong>Creazione Postazioni e Utenti:</strong> Inserimento nome postazione, email o username (se privo di @ viene completato automaticamente con @118fe.it), generatore di password casuale sicura ('Genera') e selezione ruolo.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_dado.png" 16)</div>
        <div class="bullet-content"><strong>Generatore Password ('Genera'):</strong> Crea una password complessa casuale di 8 caratteri alfanumerici con un solo clic.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_copia.png" 16)</div>
        <div class="bullet-content"><strong>Copia Credenziali Rapida ('Copia'):</strong> Finestra automatica con riepilogo credenziali e pulsante di copia negli appunti per trasmetterle via WhatsApp o messaggio all'autista.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_divieto.png" 16)</div>
        <div class="bullet-content"><strong>Revoca e Riabilitazione Accessi:</strong> Tasti rapidi 'Disabilita' (rosso) per bloccare immediatamente l'accesso di un account e 'Riabilita' (verde) per ripristinarlo.</div>
    </div>

    <!-- SEZIONE 10 -->
    <h2 class="section-title" id="sec-10">10. RISOLUZIONE DEI PROBLEMI FREQUENTI (FAQ)</h2>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_gps.png" 16)</div>
        <div class="bullet-content"><strong>D: La mappa non rileva la mia posizione quando premo il mirino GPS?</strong><br>R: Verificare nelle impostazioni del browser (Chrome, Safari, Edge) che sia consentito l'accesso alla geolocalizzazione per il sito 'viabilita118fe.vercel.app'. Su smartphone, assicurarsi che il GPS del dispositivo sia attivo.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_lucchetto.png" 16)</div>
        <div class="bullet-content"><strong>D: Come posso installare l'icona dell'app sullo schermo del tablet di bordo?</strong><br>R: Aprire l'applicazione in Google Chrome o Safari, toccare il menu del browser (i 3 puntini in alto a destra su Chrome o l'icona Condividi su Safari/iPhone) e selezionare 'Aggiungi a schermata Home'. L'app verrà installata come applicazione a schermo intero.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_filtro_attivi.png" 16)</div>
        <div class="bullet-content"><strong>D: Cosa succede se perdo la connessione a internet in una zona senza campo?</strong><br>R: L'applicazione salva i marker e le vie nella memoria locale (cache offline). Sarà possibile consultare le chiusure già scaricate; non appena tornerà la connessione cellulare, la mappa si sincronizzerà automaticamente.</div>
    </div>
    <div class="bullet-item">
        <div class="bullet-icon">$(Icon "icon_segnalazioni.png" 16)</div>
        <div class="bullet-content"><strong>D: Ho inviato una segnalazione errata, come posso correggerla?</strong><br>R: È sufficiente inviare una nuova segnalazione indicando nelle note 'Errata corrige precedente' oppure avvisare telefonicamente l'amministratore che provvederà a scartarla dal pannello moderazione.</div>
    </div>

    <div class="footer-note">
        Servizio Sanitario 118 Ferrara • Viabilità Ferrara 118 v3.9.23 • Manuale Operativo Ufficiale ad Alta Definizione
    </div>

</div>

</body>
</html>
"@

$htmlLocal = Join-Path $PSScriptRoot "Manuale_Uso_Viabilita_118_Ferrara.html"
$htmlDesktop = Join-Path $desktopDir "Manuale_Uso_Viabilita_118_Ferrara.html"

[System.IO.File]::WriteAllText($htmlLocal, $html, [System.Text.Encoding]::UTF8)
[System.IO.File]::WriteAllText($htmlDesktop, $html, [System.Text.Encoding]::UTF8)

Write-Host "Generato manuale HTML standalone:"
Write-Host "Locale:  $htmlLocal"
Write-Host "Desktop: $htmlDesktop"
