# ==============================================================================
# Script di generazione Manuale Istruzioni Utente (Schematico) - Viabilita 118 Ferrara
# Compatibile al 100% con Microsoft Word 2010 e PDF (Icone grafiche PNG incorporate)
# Esclusivamente parte UTENTE (Nessuna istruzione o funzione Admin)
# ==============================================================================

Add-Type -AssemblyName System.Drawing

$desktopDir = [System.Environment]::GetFolderPath("Desktop")
if (-not (Test-Path $desktopDir)) {
    $desktopDir = "C:\Users\acer\Desktop"
}

$docxDesktop1 = Join-Path $desktopDir "Manuale_Istruzioni_Viabilita_118.docx"
$pdfDesktop1  = Join-Path $desktopDir "Manuale_Istruzioni_Viabilita_118.pdf"
$docxDesktop2 = Join-Path $desktopDir "Manuale_Uso_Viabilita_118_Ferrara.docx"
$pdfDesktop2  = Join-Path $desktopDir "Manuale_Uso_Viabilita_118_Ferrara.pdf"

$docxLocal = Join-Path $PSScriptRoot "Manuale_Istruzioni_Viabilita_118.docx"
$pdfLocal  = Join-Path $PSScriptRoot "Manuale_Istruzioni_Viabilita_118.pdf"

$logoPath = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot "logo_118.png"))
$iconsDir = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot "icons_manuale"))

Write-Host "Verifica cartella icone grafiche: $iconsDir"
if (-not (Test-Path $iconsDir)) {
    Write-Host "Generazione icone in corso..."
    & (Join-Path $PSScriptRoot "generate_icons.ps1")
}

Write-Host "Avvio Word COM (Word 2010 Engine)..."

$word = $null
$doc = $null

try {
    $word = New-Object -ComObject Word.Application
    $word.Visible = $false
    $word.DisplayAlerts = 0
    try { $word.NormalTemplate.Saved = $true } catch {}
    
    $doc = $word.Documents.Add()
    $selection = $word.Selection

    # Layout pagina
    $doc.PageSetup.TopMargin = 36
    $doc.PageSetup.BottomMargin = 36
    $doc.PageSetup.LeftMargin = 38
    $doc.PageSetup.RightMargin = 38

    function rgb([int]$r, [int]$g, [int]$b) {
        return [int]($r + ($g * 256) + ($b * 65536))
    }

    $cNavy = rgb 15 23 42
    $cBlue118 = rgb 37 99 235
    $cRed = rgb 220 38 38
    $cGreen = rgb 16 185 129
    $cAmber = rgb 217 119 6
    $cGrayDark = rgb 51 65 85
    $cGrayLight = rgb 248 250 252
    $cGrayBorder = rgb 203 213 225
    $cWhite = rgb 255 255 255
    $cRowAlt = rgb 248 250 252
    $cHeaderBg = rgb 30 41 59

    function Exit-Table($tbl) {
        $selection.EndKey(6) | Out-Null
        $selection.TypeParagraph()
    }

    function Add-H1([string]$txt) {
        $selection.ParagraphFormat.Alignment = 0
        $selection.ParagraphFormat.SpaceBefore = 14
        $selection.ParagraphFormat.SpaceAfter = 4
        $selection.ParagraphFormat.KeepWithNext = -1
        $selection.Font.Name = "Segoe UI"
        $selection.Font.Size = 13.5
        $selection.Font.Bold = 1
        $selection.Font.Color = $cNavy
        $selection.TypeText($txt)
        $selection.TypeParagraph()
    }

    function Add-H2([string]$txt) {
        $selection.ParagraphFormat.Alignment = 0
        $selection.ParagraphFormat.SpaceBefore = 9
        $selection.ParagraphFormat.SpaceAfter = 3
        $selection.ParagraphFormat.KeepWithNext = -1
        $selection.Font.Name = "Segoe UI"
        $selection.Font.Size = 11
        $selection.Font.Bold = 1
        $selection.Font.Color = $cBlue118
        $selection.TypeText($txt)
        $selection.TypeParagraph()
    }

    function Add-P([string]$txt, [int]$bold = 0, [int]$italic = 0, [int]$spaceAfter = 4) {
        $selection.ParagraphFormat.Alignment = 3
        $selection.ParagraphFormat.SpaceBefore = 0
        $selection.ParagraphFormat.SpaceAfter = $spaceAfter
        $selection.Font.Name = "Segoe UI"
        $selection.Font.Size = 9.5
        $selection.Font.Bold = $bold
        $selection.Font.Italic = $italic
        $selection.Font.Color = $cNavy
        $selection.TypeText($txt)
        $selection.TypeParagraph()
    }

    function Add-Bullet([string]$title, [string]$desc, [string]$iconFile = "") {
        $selection.ParagraphFormat.Alignment = 3
        $selection.ParagraphFormat.SpaceBefore = 1
        $selection.ParagraphFormat.SpaceAfter = 2.5
        $selection.ParagraphFormat.LeftIndent = 12
        
        if ($iconFile -ne "" -and (Test-Path (Join-Path $iconsDir $iconFile))) {
            $imgPath = Join-Path $iconsDir $iconFile
            $shape = $selection.InlineShapes.AddPicture($imgPath, $false, $true)
            $shape.Width = 12
            $shape.Height = 12
            $selection.TypeText(" ")
        }

        $selection.Font.Name = "Segoe UI"
        $selection.Font.Size = 9.5
        $selection.Font.Bold = 1
        $selection.Font.Color = $cBlue118
        $selection.TypeText("- " + $title + ": ")

        $selection.Font.Bold = 0
        $selection.Font.Color = $cNavy
        $selection.TypeText($desc)
        $selection.TypeParagraph()
        $selection.ParagraphFormat.LeftIndent = 0
    }

    function Add-Step([string]$stepNum, [string]$stepTitle, [string]$stepDesc, [string]$iconFile = "") {
        $selection.ParagraphFormat.Alignment = 3
        $selection.ParagraphFormat.SpaceBefore = 2
        $selection.ParagraphFormat.SpaceAfter = 3
        $selection.ParagraphFormat.LeftIndent = 12
        
        if ($iconFile -ne "" -and (Test-Path (Join-Path $iconsDir $iconFile))) {
            $imgPath = Join-Path $iconsDir $iconFile
            $shape = $selection.InlineShapes.AddPicture($imgPath, $false, $true)
            $shape.Width = 14
            $shape.Height = 14
            $selection.TypeText(" ")
        }

        $selection.Font.Name = "Segoe UI"
        $selection.Font.Size = 9.5
        $selection.Font.Bold = 1
        $selection.Font.Color = $cBlue118
        $selection.TypeText("PASSO " + $stepNum + ": " + $stepTitle + " - ")

        $selection.Font.Bold = 0
        $selection.Font.Color = $cNavy
        $selection.TypeText($stepDesc)
        $selection.TypeParagraph()
        $selection.ParagraphFormat.LeftIndent = 0
    }

    function Add-Callout([string]$title, [string]$desc, [int]$borderColor, [int]$bgColor) {
        $t = $doc.Tables.Add($selection.Range, 1, 1)
        $t.Borders.Enable = 1
        $t.Borders.OutsideColor = $borderColor
        $t.Borders.OutsideLineWidth = 18
        $t.Shading.BackgroundPatternColor = $bgColor
        $t.Columns.Item(1).Width = 480
        
        $c = $t.Cell(1, 1).Range
        $c.Font.Name = "Segoe UI"
        $c.Font.Size = 9.5
        $c.Text = $title + "`r`n" + $desc
        $c.Paragraphs.Item(1).Range.Font.Bold = 1
        $c.Paragraphs.Item(1).Range.Font.Color = $borderColor
        $c.Paragraphs.Item(2).Range.Font.Bold = 0
        $c.Paragraphs.Item(2).Range.Font.Color = $cNavy

        Exit-Table $t
    }

    function Add-IconTable($headers, $items, $colWidths) {
        $numRows = $items.Count + 1
        $numCols = 3
        $t = $doc.Tables.Add($selection.Range, $numRows, $numCols)
        $t.Borders.Enable = 1
        $t.Borders.OutsideColor = $cGrayBorder
        $t.Borders.InsideColor = $cGrayBorder
        $t.Rows.Item(1).HeadingFormat = -1

        for ($c = 1; $c -le 3; $c++) {
            $t.Columns.Item($c).Width = $colWidths[$c-1]
            $cell = $t.Cell(1, $c)
            $cell.Range.Text = $headers[$c-1]
            $cell.Range.Font.Name = "Segoe UI"
            $cell.Range.Font.Size = 9
            $cell.Range.Font.Bold = 1
            $cell.Range.Font.Color = $cWhite
            $cell.Shading.BackgroundPatternColor = $cHeaderBg
            $cell.VerticalAlignment = 1
            if ($c -eq 1) {
                $cell.Range.ParagraphFormat.Alignment = 1
            }
        }

        for ($r = 1; $r -le $items.Count; $r++) {
            $item = $items[$r-1]
            
            # Cella 1: Icona grafica PNG
            $cell1 = $t.Cell($r + 1, 1)
            $cell1.VerticalAlignment = 1
            $cell1.Range.ParagraphFormat.Alignment = 1
            $iconFile = $item.IconFile
            $imgPath = Join-Path $iconsDir $iconFile
            if (Test-Path $imgPath) {
                $shape = $cell1.Range.InlineShapes.AddPicture($imgPath, $false, $true)
                $shape.Width = 19
                $shape.Height = 19
            }
            if ($r % 2 -eq 0) {
                $cell1.Shading.BackgroundPatternColor = $cRowAlt
            }

            # Cella 2: Nome funzione / criticita
            $cell2 = $t.Cell($r + 1, 2)
            $cell2.VerticalAlignment = 1
            $cell2.Range.Text = $item.Name
            $cell2.Range.Font.Name = "Segoe UI"
            $cell2.Range.Font.Size = 8.5
            $cell2.Range.Font.Bold = 1
            $cell2.Range.Font.Color = $cNavy
            if ($r % 2 -eq 0) {
                $cell2.Shading.BackgroundPatternColor = $cRowAlt
            }

            # Cella 3: Descrizione operativa
            $cell3 = $t.Cell($r + 1, 3)
            $cell3.VerticalAlignment = 1
            $cell3.Range.Text = $item.Desc
            $cell3.Range.Font.Name = "Segoe UI"
            $cell3.Range.Font.Size = 8.5
            $cell3.Range.Font.Bold = 0
            $cell3.Range.Font.Color = $cNavy
            if ($r % 2 -eq 0) {
                $cell3.Shading.BackgroundPatternColor = $cRowAlt
            }
        }

        Exit-Table $t
    }

    # ========================================================
    # INTESTAZIONE DOCUMENTO
    # ========================================================
    $selection.ParagraphFormat.Alignment = 1
    $selection.ParagraphFormat.SpaceBefore = 4
    $selection.ParagraphFormat.SpaceAfter = 4

    if (Test-Path $logoPath) {
        $shape = $doc.InlineShapes.AddPicture($logoPath, $false, $true, $selection.Range)
        $shape.Width = 100
        $shape.Height = 62
        $selection.EndKey(6) | Out-Null
        $selection.TypeParagraph()
    }

    $selection.Font.Name = "Segoe UI"
    $selection.Font.Size = 16
    $selection.Font.Bold = 1
    $selection.Font.Color = $cNavy
    $selection.TypeText("SERVIZIO SANITARIO 118 FERRARA")
    $selection.TypeParagraph()

    $selection.Font.Size = 13.5
    $selection.Font.Bold = 1
    $selection.Font.Color = $cBlue118
    $selection.TypeText("MANUALE OPERATIVO ISTRUZIONI UTENTE")
    $selection.TypeParagraph()

    $selection.Font.Size = 10
    $selection.Font.Bold = 0
    $selection.Font.Color = $cGrayDark
    $selection.TypeText("Guida Schematica all'Uso dell'Applicazione di Viabilita e Criticita Stradali")
    $selection.TypeParagraph()

    $selection.Font.Size = 8.5
    $selection.Font.Bold = 1
    $selection.Font.Color = $cRed
    $selection.TypeText("Versione App: v3.9.23 - Documento Riservato agli Operatori ed Equipaggi 118 (Solo Parte Utente)")
    $selection.TypeParagraph()

    $selection.ParagraphFormat.SpaceBefore = 6
    $selection.ParagraphFormat.SpaceAfter = 4

    # Scheda dati sintetici
    $tMeta = $doc.Tables.Add($selection.Range, 4, 2)
    $tMeta.Borders.Enable = 1
    $tMeta.Borders.OutsideColor = $cGrayBorder
    $tMeta.Borders.InsideColor = $cGrayBorder
    $tMeta.Columns.Item(1).Width = 135
    $tMeta.Columns.Item(2).Width = 345
    
    $metaRows = @(
        @("Destinatari Operativi:", "Autisti Soccorritori, Soccorritori, Infermieri, Medici di Emergenza 118 ed Equipaggi Territoriali"),
        @("Dispositivi:", "Tablet di bordo delle ambulanze, Smartphone operativi (Android, iOS) e PC di postazione"),
        @("Portale Web e PWA:", "https://viabilita118fe.vercel.app/ (Installabile su Schermata Home come applicazione)"),
        @("Canali di Allerta Live:", "Notifiche Push Progressive (PWA) e Canale Telegram dedicato @viabilita118_bot")
    )
    for ($r = 1; $r -le 4; $r++) {
        $c1 = $tMeta.Cell($r, 1)
        $c1.Range.Text = $metaRows[$r-1][0]
        $c1.Range.Font.Name = "Segoe UI"
        $c1.Range.Font.Size = 8.5
        $c1.Range.Font.Bold = 1
        $c1.Range.Font.Color = $cNavy
        $c1.Shading.BackgroundPatternColor = rgb 241 245 249

        $c2 = $tMeta.Cell($r, 2)
        $c2.Range.Text = $metaRows[$r-1][1]
        $c2.Range.Font.Name = "Segoe UI"
        $c2.Range.Font.Size = 8.5
        $c2.Range.Font.Bold = 0
        $c2.Range.Font.Color = $cNavy
    }
    Exit-Table $tMeta

    # ========================================================
    # SEZIONE 1: A COSA SERVE L'APPLICAZIONE
    # ========================================================
    Add-H1("1. A COSA SERVE L'APPLICAZIONE")
    Add-P("L'applicazione 'Viabilita Ferrara 118' e' la piattaforma cartografica e informativa ufficiale progettata per supportare gli equipaggi di soccorso sanitario durante gli interventi urgenti nella provincia di Ferrara. La finalita principale e' prevenire ritardi, blocchi stradali ed errori di instradamento.")

    $calloutBg = rgb 239 246 255
    Add-Callout "FINALITA STRATEGICA PER IL SOCCORSO" "Fornire in tempo reale la situazione esatta di tutte le strade chiuse, ponti inagibili, cantieri attivi, mercati rionali e manifestazioni per scegliere l'itinerario piu rapido e sicuro verso il target o i Pronto Soccorso provinciali (Ospedale Sant'Anna di Cona, Ospedale del Delta di Lagosanto, Ospedale di Cento, Ospedale di Argenta)." $cBlue118 $calloutBg

    Add-Bullet "Visualizzazione Ostacoli in Tempo Reale" "Mappa interattiva sempre aggiornata con la posizione esatta delle criticita, orari, date e note operative per i mezzi."
    Add-Bullet "Allarmi Prioritari dalla Centrale" "Avviso visivo e sonoro immediato all'avvio dell'applicazione con 'Flash News 20s' per blocchi straordinari, piene o allerte meteo."
    Add-Bullet "Navigazione Satellitare con Google Maps" "Pulsante diretto per avviare il navigatore Google Maps su qualsiasi via o ostacolo con coordinate gia impostate come meta."
    Add-Bullet "Segnalazione Rapida dal Mezzo" "L'autista puo segnalare un nuovo ostacolo imprevisto sul territorio in meno di 30 secondi (via GPS, tocco su mappa o ricerca)."
    Add-Bullet "Segnalazione di Strada Riaperta" "Pulsante verde 'Segnala come risolto' per comunicare all'istante che un cantiere e smontato o un incidente e terminato."

    # ========================================================
    # SEZIONE 2: L'ACCESSO AL SISTEMA
    # ========================================================
    Add-H1("2. L'ACCESSO AL SISTEMA (GATEKEEPER E CREDENZIALI)")
    Add-P("Per tutelare la riservatezza operativa del servizio 118, l'applicazione si apre con una schermata di blocco obbligatoria denominata 'Gatekeeper'. La mappa e i dati restano protetti fino all'inserimento di credenziali autorizzate.")

    Add-H2("2.1 Procedura di Accesso (Log-in)")
    Add-Step "1" "Nome Utente o Email" "Digita il nome utente della tua postazione (es. 'mirabello1', 'ambulanza_cento') oppure l'indirizzo email di servizio autorizzato." "icon_profilo.png"
    Add-Step "2" "Password" "Digita la tua password riservata. Per verificare di non aver commesso errori su display touch, tocca l'icona dell'occhio a destra per vedere i caratteri." "icon_occhio.png"
    Add-Step "3" "Convalida Accesso" "Tocca il pulsante blu 'Accedi al Sistema 118'. Il sistema verifica l'autorizzazione e sblocca istantaneamente la mappa geografica." "icon_lucchetto.png"

    Add-H2("2.2 Primo Accesso: Cambio Password Obbligatorio")
    Add-P("Se accedi con una password provvisoria assegnata al tuo equipaggio, si apre automaticamente la finestra di sicurezza 'Primo Accesso: Imposta Password':")
    Add-Bullet "Nuova Password Personale" "Digita la tua nuova password personale (lunghezza minima: 6 caratteri)."
    Add-Bullet "Conferma Password" "Riscrivi la password nel campo di conferma per escludere refusi di digitazione."
    Add-Bullet "Salva e Accedi" "Premi il pulsante verde 'Salva Password e Accedi'. La password personale viene cifrata nel sistema ed entri direttamente nella mappa."

    Add-H2("2.3 Password Dimenticata")
    Add-P("Se l'operatore ha smarrito o dimenticato la password:")
    Add-Bullet "Link di Recupero" "Tocca 'Hai dimenticato la password?' sotto il pulsante di accesso."
    Add-Bullet "Richiesta Link" "Inserisci il tuo username o indirizzo email e tocca 'Invia Link di Ripristino'. Riceverai via email il collegamento per impostarne una nuova."

    # ========================================================
    # SEZIONE 3: REPERTORIO DELLE ICONE (Word 2010 & PDF)
    # ========================================================
    Add-H1("3. REPERTORIO DELLE ICONE (MAPPA E INTERFACCIA)")
    Add-P("Ogni tipologia di ostacolo stradale e ogni funzione dell'interfaccia e contraddistinta da un'icona grafica intuitiva. Tutte le icone riportate nelle tabelle sono immagini ad alta definizione visibili e conformi sia in Word 2010 che in formato PDF:")

    Add-H2("3.1 Icone delle Criticita Stradali sulla Mappa")

    $roadIcons = @(
        @{ IconFile = "icon_lavori.png"; Name = "Lavori in corso"; Desc = "Cantiere stradale, asfaltatura, scavi o posa sottoservizi. Carreggiata ridotta o deviazioni su vie laterali." },
        @{ IconFile = "icon_strada_chiusa.png"; Name = "Strada chiusa (Mano Sbarrata)"; Desc = "BLOCCO TOTALE. Cartello circolare bianco con bordo rosso e mano sbarrata. Transito rigorosamente vietato anche ai mezzi 118." },
        @{ IconFile = "icon_ponte.png"; Name = "Ponte interrotto"; Desc = "Ponte inagibile o chiuso su Po, Reno o canali per lavori, verifiche strutturali o allerta piena/idraulica." },
        @{ IconFile = "icon_incidente.png"; Name = "Incidente stradale"; Desc = "Incidente in atto. Carreggiata ostruita dai veicoli, presenza di mezzi di soccorso e forze dell'ordine, forti code." },
        @{ IconFile = "icon_mercato.png"; Name = "Mercato settimanale (Carrello Verde)"; Desc = "Strade e piazze del centro occupate da bancarelle e flusso pedonale negli orari prefissati (es. 06:00 - 14:00)." },
        @{ IconFile = "icon_semaforo.png"; Name = "Senso unico alternato"; Desc = "Corsia singola regolata da semaforo provvisorio o movieri. Rallentamenti certi e tempi di attesa al rosso." },
        @{ IconFile = "icon_sagra.png"; Name = "Sagra / Manifestazione"; Desc = "Feste di paese, fiere paesane, stand gastronomici con deviazioni temporanee e forte affluenza di persone." },
        @{ IconFile = "icon_eliporto.png"; Name = "Elisoccorso / Eliporto (H)"; Desc = "Piazzola autorizzata per atterraggio elicottero 118 (superficie con H rossa ed elicottero 118 in avvicinamento)." },
        @{ IconFile = "icon_percorsi.png"; Name = "Percorsi ed Eventi Speciali"; Desc = "Tracciati evidenziati con linee colorate sulla mappa per gare podistiche (Maratona), gare ciclistiche, cortei o processioni." }
    )
    Add-IconTable @("Icona", "Tipologia Criticita", "Significato Operativo per i Mezzi 118") $roadIcons @(46, 138, 296)

    Add-H2("3.2 Icone dei Pulsanti e Comandi dell'Interfaccia Utente")

    $uiIcons = @(
        @{ IconFile = "icon_news_urgenti.png"; Name = "News Urgenti (Sirena 118)"; Desc = "Pulsante in alto a destra. Se mostra un badge numerico (es. 1), indica comunicazioni straordinarie attive emesse dalla centrale." },
        @{ IconFile = "icon_segnalazioni.png"; Name = "Segnalazioni (Megafono)"; Desc = "Pulsante arancione per aprire la maschera di invio segnalazione ostacolo da parte dell'equipaggio in transito." },
        @{ IconFile = "icon_cerca.png"; Name = "Cerca una via (Lente)"; Desc = "Barra di ricerca per digitare qualsiasi strada o comune provinciale (es. 'Via Bologna') e centrare all'istante la mappa." },
        @{ IconFile = "icon_gps.png"; Name = "Mirino GPS (Posizione Mezzo)"; Desc = "Pulsante circolare in basso a destra. Interroga il GPS del tablet e centra subito la mappa sull'ambulanza in movimento." },
        @{ IconFile = "icon_gmaps.png"; Name = "Naviga con Google Maps"; Desc = "Pulsante azzurro nella scheda popup di ogni via: avvia l'app Google Maps con le coordinate gia impostate come meta." },
        @{ IconFile = "icon_risolto.png"; Name = "Segnala come risolto (Tasto Verde)"; Desc = "Pulsante verde nella scheda informativa dell'ostacolo: comunica che la strada e libera e l'ostacolo e stato rimosso." },
        @{ IconFile = "icon_profilo.png"; Name = "Profilo Operatore"; Desc = "Apre la scheda con la postazione associata, il ruolo e lo strumento per aggiornare autonomamente la propria password." },
        @{ IconFile = "icon_disconnetti.png"; Name = "Disconnetti (Tasto Rosso Logout)"; Desc = "Pulsante rosso nella scheda profilo: disconnette in sicurezza l'account dal tablet a fine turno." },
        @{ IconFile = "icon_filtro_attivi.png"; Name = "Filtro 'Attivi' (Pillola Verde)"; Desc = "Filtro rapido nella barra superiore: mostra solo le criticita in vigore in questo istante, nascondendo gli eventi futuri." },
        @{ IconFile = "icon_notifiche.png"; Name = "Notifiche Push (Campanella)"; Desc = "Consente di ricevere gli allarmi prioritari visivi e sonori sul dispositivo anche quando l'applicazione e chiusa." },
        @{ IconFile = "icon_telegram.png"; Name = "Bot Telegram (@viabilita118_bot)"; Desc = "Canale per la ricezione istantanea di tutti gli allarmi viabilistici con suono prioritario su smartphone anche a schermo spento." }
    )
    Add-IconTable @("Comando", "Nome Funzione", "A Cosa Serve e Azione Corrispondente") $uiIcons @(46, 138, 296)

    # ========================================================
    # SEZIONE 4: COME SI USA L'APPLICAZIONE (PROCEDURE SCHEMATICHE)
    # ========================================================
    Add-H1("4. COME SI USA L'APPLICAZIONE (PROCEDURE SCHEMATICHE)")
    
    Add-H2("4.1 Consultazione Mappa e Scheda Dettaglio (Popup)")
    Add-Bullet "Spostamento e Zoom" "Scorri la mappa trascinando con un dito su tablet/smartphone o con il mouse su PC per esplorare il territorio."
    Add-Bullet "Doppio Tocco Rapido" "Toccando due volte un'icona sulla mappa, la visuale si ingrandisce al massimo livello di dettaglio (zoom 17)."
    Add-Bullet "Apertura Scheda Dettagli (Tocco singolo)" "Toccando una volta qualsiasi icona, si apre la scheda informativa contenente:"
    Add-Bullet "  - Tipologia ostacolo" "Titolo della criticita e data/ora di registrazione."
    Add-Bullet "  - Orario di vigenza" "Fascia oraria attiva (es. 'Tutti i martedi 06:00 - 14:00' o 'Sempre attivo')."
    Add-Bullet "  - Nome della via" "Indirizzo esatto e comune identificato."
    Add-Bullet "  - Note operative" "Indicazioni pratiche per il soccorso inserite dalla postazione o dalla centrale."
    Add-Bullet "  - Tasto 'Naviga con Google Maps'" "Avvia il navigatore satellitare per aggirare l'ostacolo."

    Add-H2("4.2 Trovare una Via e Centrare la Propria Posizione GPS")
    Add-Step "A" "Centrare la Mappa sull'Ambulanza" "Tocca il pulsante circolare con il Mirino GPS in basso a destra dello schermo. La cartina si sposta all'istante sulla posizione reale del veicolo." "icon_gps.png"
    Add-Step "B" "Cercare un Indirizzo Specifico" "Digita il nome della strada (es. 'Via Bologna, Ferrara' oppure 'Via Garibaldi, Argenta') nella casella in alto e tocca 'Cerca'. La mappa mostra subito il punto esatto." "icon_cerca.png"

    Add-H2("4.3 Filtri Temporali della Viabilita")
    Add-P("Sotto la casella di ricerca e posizionata la barra dei filtri rapidi:")
    Add-Bullet "Verde 'Attivi'" "Mostra solo gli ostacoli e le chiusure in vigore adesso (impostazione di riferimento durante il servizio)."
    Add-Bullet "Programmati" "Mostra gli eventi futuri gia calendarizzati (es. mercati dei giorni seguenti o cantieri programmati)."
    Add-Bullet "Scaduti" "Mostra lo storico degli eventi archiviati o conclusi."
    Add-Bullet "Tutti" "Mostra la totalita delle segnalazioni presenti nel sistema."

    Add-H2("4.4 Come Effettuare una Segnalazione dal Mezzo (in 5 Passi)")
    Add-P("Se durante il servizio incontri un ostacolo imprevisto non censito (es. albero caduto, strada allagata, cantiere recente), puoi comunicarlo in meno di 30 secondi:")
    Add-Step "1" "Apri la Scheda Segnalazioni" "Tocca il pulsante arancione 'Segnalazioni' nella barra superiore dell'applicazione." "icon_segnalazioni.png"
    Add-Step "2" "Indica la Posizione dell'Ostacolo" "Scegli tra: 'Posizione attuale (GPS)' se sei gia sul posto; 'Scegli sulla mappa' toccando la strada sullo schermo; oppure scrivi il nome della via." "icon_gps.png"
    Add-Step "3" "Seleziona il Tipo di Problema" "Tocca una delle pillole rapide: Lavori, Chiusa, Ponte, Incidente, Mercato, Senso alternato o Sagra." "icon_lavori.png"
    Add-Step "4" "Aggiungi Note Rapide" "Inserisci una breve nota utile per i colleghi (es. 'corsia allagata', 'passaggio consentito solo a senso unico')." "icon_lavori.png"
    Add-Step "5" "Inserisci Postazione e Invia" "Digita la tua sigla (es. 'Ambulanza Mirabello') e tocca il pulsante blu 'Invia Segnalazione'. L'avviso e acquisito all'istante dal sistema." "icon_lucchetto.png"

    Add-H2("4.5 Segnalare un Problema Risolto ('Strada Libera')")
    Add-P("Quando un equipaggio in transito verifica che un cantiere e terminato o che una strada segnalata e tornata libera:")
    Add-Bullet "Tocco sul Marker" "Tocca l'icona dell'ostacolo sulla cartina per aprire la scheda informativa."
    Add-Bullet "Pulsante Verde" "Premi il tasto verde 'Segnala come risolto'."
    Add-Bullet "Conferma" "Conferma l'avviso a video. La segnalazione viene trasmessa per aggiornare la mappa e informare gli altri equipaggi."

    Add-H2("4.6 Gestione Allarmi Urgenti e Notizie Straordinarie 118")
    Add-P("In presenza di allerte meteo rilevanti, piene idrauliche o blocchi viabilistici maggiori comunicati dalla Centrale 118:")
    Add-Bullet "Avviso Automatico all'Avvio (Flash News 20s)" "All'apertura dell'applicazione appare in primo piano una finestra rossa con allerta e conto alla rovescia di 20 secondi."
    Add-Bullet "Chiusura Rapida" "Dopo aver letto la comunicazione, puoi premere il pulsante verde 'Ho letto / Chiudi' per accedere subito alla cartina."
    Add-Bullet "Rilettura Continua" "Puoi rileggere gli allarmi in ogni momento toccando il pulsante 'News Urgenti' in alto a destra."

    Add-H2("4.7 Profilo Personale e Logout di Fine Turno")
    Add-P("Toccando il pulsante 'Profilo' nella barra in alto e possibile:")
    Add-Bullet "Verificare i Dati" "Visualizza il nome della postazione, l'email/username di servizio e il ruolo attribuito."
    Add-Bullet "Aggiornare la Password" "Inserisci una nuova password personale (minimo 6 caratteri), confermala e tocca 'Aggiorna la mia Password'."
    Add-Bullet "Disconnessione a Fine Turno" "Sui tablet di bordo condivisi o computer di postazione, al termine del turno premi il pulsante rosso 'Disconnetti Account da questo dispositivo' per proteggere la sessione."

    # ========================================================
    # SEZIONE 5: SCHEDA RAPIDA DA CRUSCOTTO (PROMEMORIA COMPATTO)
    # ========================================================
    Add-H1("5. SCHEDA RAPIDA DA CRUSCOTTO (PROMEMORIA PER L'EQUIPAGGIO)")
    Add-P("Sintesi delle 6 azioni operative per l'utilizzo in emergenza a bordo dell'ambulanza:")

    $rulesTable = @(
        @{ IconFile = "icon_lucchetto.png"; Name = "1. Inizio Turno"; Desc = "Apri l'app dalla schermata home del tablet, esegui il log-in e tocca il mirino GPS per verificare la corretta geolocalizzazione del mezzo." },
        @{ IconFile = "icon_filtro_attivi.png"; Name = "2. Durante il Servizio"; Desc = "Mantieni selezionato il filtro verde 'Attivi' per visualizzare sulla cartina esclusivamente le strade attualmente bloccate o ridotte." },
        @{ IconFile = "icon_gmaps.png"; Name = "3. Se Incontri un Blocco"; Desc = "Tocca l'icona dell'ostacolo sulla mappa e premi 'Naviga con Google Maps' per impostare la deviazione assistita sul navigatore." },
        @{ IconFile = "icon_segnalazioni.png"; Name = "4. Se Rilevi un Nuovo Ostacolo"; Desc = "Premi 'Segnalazioni', tocca 'Posizione attuale (GPS)', seleziona il problema e tocca 'Invia Segnalazione' in meno di 30 secondi." },
        @{ IconFile = "icon_risolto.png"; Name = "5. Se la Strada e Riaperta"; Desc = "Tocca il marker sulla mappa e premi il tasto verde 'Segnala come risolto' per comunicare a tutti i colleghi che la via e libera." },
        @{ IconFile = "icon_disconnetti.png"; Name = "6. A Fine Turno"; Desc = "Apri 'Profilo' e tocca il pulsante rosso 'Disconnetti' se il tablet o PC viene utilizzato da altri equipaggi nel turno successivo." }
    )
    Add-IconTable @("Fase", "Momento Operativo", "Comportamento Corretto dell'Equipaggio 118") $rulesTable @(46, 126, 308)

    # Piede di pagina
    $section = $doc.Sections.Item(1)
    $footer = $section.Footers.Item(1)
    $footer.Range.Font.Name = "Segoe UI"
    $footer.Range.Font.Size = 8.5
    $footer.Range.Font.Color = $cGrayDark
    $footer.Range.Text = "Viabilita Ferrara 118 v3.9.23 - Manuale Operativo Utente (Word 2010 e PDF) - Riservato al Personale 118"
    $footer.Range.ParagraphFormat.Alignment = 1

    # Salvataggio nei percorsi richiesti (prima in locale, poi copia diretta su Desktop)
    Write-Host "Salvataggio locale documento Word ($docxLocal)..."
    $doc.SaveAs2($docxLocal, 16)
    Write-Host "Documento Word salvato con successo."
    
    Write-Host "Esportazione locale PDF ($pdfLocal)..."
    $doc.ExportAsFixedFormat($pdfLocal, 17)
    Write-Host "Documento PDF esportato con successo."

    try { $word.NormalTemplate.Saved = $true } catch {}
    $doc.Close(0)
    $word.Quit(0)
    $word = $null

    Write-Host "Copia dei file su Desktop..."
    Copy-Item $docxLocal $docxDesktop1 -Force
    Copy-Item $pdfLocal  $pdfDesktop1  -Force
    Copy-Item $docxLocal $docxDesktop2 -Force
    Copy-Item $pdfLocal  $pdfDesktop2  -Force

    Write-Host "Operazione completata con successo!"
    Write-Host "File Word su Desktop: $docxDesktop1 (Esiste: $(Test-Path $docxDesktop1))"
    Write-Host "File PDF su Desktop:  $pdfDesktop1 (Esiste: $(Test-Path $pdfDesktop1))"
} catch {
    Write-Host "Errore durante la creazione del manuale: $_"
    Write-Host "Dettagli errore: $($_.Exception.ToString())"
} finally {
    if ($word) {
        try { $word.Quit(0) } catch {}
        [System.Runtime.Interopservices.Marshal]::ReleaseComObject($word) | Out-Null
    }
}
