# ==============================================================================
# Script di generazione Manuale Operativo Ufficiale - Viabilità Ferrara 118
# Compatibile al 100% con Microsoft Word 2010 e PDF (Icone grafiche PNG incorporate)
# Include tutte le 10 Sezioni Operative (Operatori, Equipaggi Territoriali e Admin)
# ==============================================================================

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
Add-Type -AssemblyName System.Drawing

$desktopDir = [System.Environment]::GetFolderPath("Desktop")
if (-not (Test-Path $desktopDir)) {
    $desktopDir = "C:\Users\acer\Desktop"
}

$docxLocal = Join-Path $PSScriptRoot "Manuale_Uso_Viabilita_118_Ferrara.docx"
$pdfLocal  = Join-Path $PSScriptRoot "Manuale_Uso_Viabilita_118_Ferrara.pdf"
$htmlLocal = Join-Path $PSScriptRoot "Manuale_Uso_Viabilita_118_Ferrara.html"

$docxDesktop = Join-Path $desktopDir "Manuale_Uso_Viabilita_118_Ferrara.docx"
$pdfDesktop  = Join-Path $desktopDir "Manuale_Uso_Viabilita_118_Ferrara.pdf"
$htmlDesktop = Join-Path $desktopDir "Manuale_Uso_Viabilita_118_Ferrara.html"

$logoPath = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot "logo_118.png"))
$iconsDir = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot "icons_manuale"))

Write-Host "Verifica cartella icone: $iconsDir"
if (-not (Test-Path $iconsDir)) {
    Write-Host "Generazione icone grafiche PNG..."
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

    # Layout pagina A4 con margini ergonomici
    $doc.PageSetup.PaperSize = 7 # wdPaperA4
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

    function Add-H1([string]$txt) {
        $selection.EndKey(6) | Out-Null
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
        $selection.EndKey(6) | Out-Null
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
        $selection.EndKey(6) | Out-Null
        $selection.ParagraphFormat.Alignment = 3 # Giustificato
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
        $selection.EndKey(6) | Out-Null
        $selection.ParagraphFormat.Alignment = 3
        $selection.ParagraphFormat.SpaceBefore = 1.5
        $selection.ParagraphFormat.SpaceAfter = 2.5
        $selection.ParagraphFormat.LeftIndent = 14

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
        $selection.TypeText($title + ": ")

        $selection.Font.Bold = 0
        $selection.Font.Color = $cNavy
        $selection.TypeText($desc)
        $selection.TypeParagraph()
        $selection.ParagraphFormat.LeftIndent = 0
    }

    function Add-Step([string]$stepNum, [string]$stepTitle, [string]$stepDesc, [string]$iconFile = "") {
        $selection.EndKey(6) | Out-Null
        $selection.ParagraphFormat.Alignment = 3
        $selection.ParagraphFormat.SpaceBefore = 2
        $selection.ParagraphFormat.SpaceAfter = 3
        $selection.ParagraphFormat.LeftIndent = 14

        if ($iconFile -ne "" -and (Test-Path (Join-Path $iconsDir $iconFile))) {
            $imgPath = Join-Path $iconsDir $iconFile
            $shape = $selection.InlineShapes.AddPicture($imgPath, $false, $true)
            $shape.Width = 13
            $shape.Height = 13
            $selection.TypeText(" ")
        }

        $selection.Font.Name = "Segoe UI"
        $selection.Font.Size = 9.5
        $selection.Font.Bold = 1
        $selection.Font.Color = $cBlue118
        $selection.TypeText("PASSO " + $stepNum + " - " + $stepTitle + ": ")

        $selection.Font.Bold = 0
        $selection.Font.Color = $cNavy
        $selection.TypeText($stepDesc)
        $selection.TypeParagraph()
        $selection.ParagraphFormat.LeftIndent = 0
    }

    function Add-Callout([string]$title, [string]$desc, [int]$borderColor, [int]$bgColor) {
        $selection.EndKey(6) | Out-Null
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

        $selection.EndKey(6) | Out-Null
        $selection.TypeParagraph()
    }

    function Add-IconTable($headers, $items, $colWidths, [int]$iconSize = 22) {
        $selection.EndKey(6) | Out-Null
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
                $shape.Width = $iconSize
                $shape.Height = $iconSize
            }
            if ($r % 2 -eq 0) {
                $cell1.Shading.BackgroundPatternColor = $cRowAlt
            }

            # Cella 2: Nome / Categoria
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

            # Cella 3: Descrizione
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

        $selection.EndKey(6) | Out-Null
        $selection.TypeParagraph()
    }

    function Add-ColorButtonTable($headers, $items, $colWidths) {
        $selection.EndKey(6) | Out-Null
        $numRows = $items.Count + 1
        $numCols = 4
        $t = $doc.Tables.Add($selection.Range, $numRows, $numCols)
        $t.Borders.Enable = 1
        $t.Borders.OutsideColor = $cGrayBorder
        $t.Borders.InsideColor = $cGrayBorder
        $t.Rows.Item(1).HeadingFormat = -1

        for ($c = 1; $c -le 4; $c++) {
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
            $isGreen = ($item.Color -eq "VERDE")

            # Cella 1: Colore (VERDE / ROSSO) con pillola colorata
            $cell1 = $t.Cell($r + 1, 1)
            $cell1.VerticalAlignment = 1
            $cell1.Range.ParagraphFormat.Alignment = 1
            $cell1.Range.Text = $item.Color
            $cell1.Range.Font.Name = "Segoe UI"
            $cell1.Range.Font.Size = 8.5
            $cell1.Range.Font.Bold = 1
            if ($isGreen) {
                $cell1.Range.Font.Color = rgb 5 150 105
                $cell1.Shading.BackgroundPatternColor = rgb 236 253 245
            } else {
                $cell1.Range.Font.Color = rgb 220 38 38
                $cell1.Shading.BackgroundPatternColor = rgb 254 242 242
            }

            # Cella 2: Icona grafica PNG + Nome Pulsante
            $cell2 = $t.Cell($r + 1, 2)
            $cell2.VerticalAlignment = 1
            $cell2.Range.ParagraphFormat.Alignment = 0
            $iconFile = $item.IconFile
            $imgPath = Join-Path $iconsDir $iconFile
            if (Test-Path $imgPath) {
                $shape = $cell2.Range.InlineShapes.AddPicture($imgPath, $false, $true)
                $shape.Width = 13
                $shape.Height = 13
            }
            $cell2.Range.InsertAfter(" " + $item.Name)
            $cell2.Range.Font.Name = "Segoe UI"
            $cell2.Range.Font.Size = 8.5
            $cell2.Range.Font.Bold = 1
            $cell2.Range.Font.Color = $cNavy
            if ($r % 2 -eq 0) {
                $cell2.Shading.BackgroundPatternColor = $cRowAlt
            }

            # Cella 3: Dove si Trova
            $cell3 = $t.Cell($r + 1, 3)
            $cell3.VerticalAlignment = 1
            $cell3.Range.Text = $item.Location
            $cell3.Range.Font.Name = "Segoe UI"
            $cell3.Range.Font.Size = 8.5
            $cell3.Range.Font.Bold = 0
            $cell3.Range.Font.Color = $cGrayDark
            if ($r % 2 -eq 0) {
                $cell3.Shading.BackgroundPatternColor = $cRowAlt
            }

            # Cella 4: Funzione Operativa
            $cell4 = $t.Cell($r + 1, 4)
            $cell4.VerticalAlignment = 1
            $cell4.Range.Text = $item.Desc
            $cell4.Range.Font.Name = "Segoe UI"
            $cell4.Range.Font.Size = 8.5
            $cell4.Range.Font.Bold = 0
            $cell4.Range.Font.Color = $cNavy
            if ($r % 2 -eq 0) {
                $cell4.Shading.BackgroundPatternColor = $cRowAlt
            }
        }

        $selection.EndKey(6) | Out-Null
        $selection.TypeParagraph()
    }

    # ==========================================================================
    # COPERTINA UFFICIALE
    # ==========================================================================
    $selection.ParagraphFormat.Alignment = 1
    $selection.ParagraphFormat.SpaceBefore = 8
    $selection.ParagraphFormat.SpaceAfter = 6

    if (Test-Path $logoPath) {
        $shape = $doc.InlineShapes.AddPicture($logoPath, $false, $true, $selection.Range)
        $shape.Width = 140
        $shape.Height = 85
        $selection.EndKey(6) | Out-Null
        $selection.TypeParagraph()
    }

    $selection.Font.Name = "Segoe UI"
    $selection.Font.Size = 22
    $selection.Font.Bold = 1
    $selection.Font.Color = $cNavy
    $selection.TypeText("SERVIZIO SANITARIO 118 FERRARA")
    $selection.TypeParagraph()

    $selection.Font.Size = 17
    $selection.Font.Bold = 1
    $selection.Font.Color = $cBlue118
    $selection.TypeText("MANUALE OPERATIVO D'USO DELL'APPLICAZIONE")
    $selection.TypeParagraph()

    $selection.Font.Size = 12
    $selection.Font.Bold = 0
    $selection.Font.Color = $cGrayDark
    $selection.TypeText("Piattaforma Web & PWA per la Gestione della Viabilità e Criticità Stradali")
    $selection.TypeParagraph()

    $selection.Font.Size = 10.5
    $selection.Font.Bold = 1
    $selection.Font.Color = $cRed
    $selection.TypeText("Versione Applicazione: v3.9.23 • Guida Ufficiale per gli Operatori")
    $selection.TypeParagraph()

    $selection.ParagraphFormat.SpaceBefore = 14
    $selection.ParagraphFormat.SpaceAfter = 6

    # Scheda riepilogo metadati
    $tMeta = $doc.Tables.Add($selection.Range, 5, 2)
    $tMeta.Borders.Enable = 1
    $tMeta.Borders.OutsideColor = $cGrayBorder
    $tMeta.Borders.InsideColor = $cGrayBorder
    $tMeta.Columns.Item(1).Width = 140
    $tMeta.Columns.Item(2).Width = 340

    $metaRows = @(
        @("Destinatari:", "Equipaggi 118, Autisti Soccorritori, Medici, Infermieri, Centrali Operative ed Enti Convenzionati"),
        @("Ambito Operativo:", "Provincia di Ferrara e raccordi viabilistici interprovinciali"),
        @("Portale Web:", "https://viabilita118fe.vercel.app/ (Installabile su Tablet e Smartphone come PWA)"),
        @("Canale Notifiche:", "Notifiche Push Progressive (PWA) e Bot Telegram @viabilita118_bot"),
        @("Data di Emissione:", "Ottobre 2026")
    )

    for ($r = 1; $r -le 5; $r++) {
        $c1 = $tMeta.Cell($r, 1)
        $c1.Range.Text = $metaRows[$r-1][0]
        $c1.Range.Font.Name = "Segoe UI"
        $c1.Range.Font.Size = 9
        $c1.Range.Font.Bold = 1
        $c1.Range.Font.Color = $cNavy
        $c1.Shading.BackgroundPatternColor = rgb 241 245 249

        $c2 = $tMeta.Cell($r, 2)
        $c2.Range.Text = $metaRows[$r-1][1]
        $c2.Range.Font.Name = "Segoe UI"
        $c2.Range.Font.Size = 9
        $c2.Range.Font.Bold = 0
        $c2.Range.Font.Color = $cNavy
    }

    $selection.EndKey(6) | Out-Null
    $selection.InsertBreak(7) # Interruzione di pagina

    # ==========================================================================
    # SOMMARIO GENERALE
    # ==========================================================================
    Add-H1("SOMMARIO GENERALE")
    Add-P("Il presente manuale è strutturato nelle seguenti sezioni operative per guidare l'operatore dall'accesso all'utilizzo avanzato:", 0, 1, 6)

    $indexItems = @(
        "1. Finalità e Panoramica dell'Applicazione Viabilità 118",
        "2. Accesso al Sistema: Schermata di Login, Gatekeeper e Gestione Password",
        "3. Guida ai Tasti Verdi e Rossi: Significato e Azioni Rapide",
        "4. Repertorio Completo delle Icone della Mappa e dell'Interfaccia",
        "5. Come Effettuare una Segnalazione di Viabilità (Procedura Passo-Passo)",
        "6. Notizie Straordinarie e Allarmi Urgenti 118 (Flash News, Push e Telegram)",
        "7. Navigazione GPS, Centratura e Interazione con la Mappa",
        "8. Gestione del Profilo Personale e Cambio Password",
        "9. Modulo per Amministratori di Sistema (Funzioni di Gestione e Moderazione)",
        "10. Risoluzione dei Problemi Frequenti (FAQ)"
    )
    foreach ($item in $indexItems) {
        $dotIdx = $item.IndexOf(".")
        $num = $item.Substring(0, $dotIdx + 1)
        $text = $item.Substring($dotIdx + 2)
        Add-Bullet $num $text
    }

    $selection.EndKey(6) | Out-Null
    $selection.InsertBreak(7) # Interruzione di pagina

    # ==========================================================================
    # SEZIONE 1: FINALITÀ E PANORAMICA DELL'APPLICAZIONE
    # ==========================================================================
    Add-H1("1. FINALITÀ E PANORAMICA DELL'APPLICAZIONE")
    Add-P("L'applicazione 'Viabilità Ferrara 118' (versione 3.9.23) è uno strumento digitale operativo dedicato al monitoraggio in tempo reale della rete stradale e delle criticità viabilistiche della provincia di Ferrara. La piattaforma è stata progettata specificamente per supportare il personale sanitario del 118 (autisti soccorritori, soccorritori, infermieri e medici di automedica ed elisoccorso), consentendo di:")

    Add-Bullet "Prevenire rallentamenti ed errori di percorso" "Visualizzare in anticipo strade chiuse, cantieri, ponti inagibili, mercati rionali e manifestazioni per scegliere l'itinerario più celere verso il target o l'ospedale di riferimento (Cona, Delta, Cento, Argenta, ecc.)." "icon_strada_chiusa.png"
    Add-Bullet "Ricevere allarmi istantanei" "Essere avvisati tempestivamente di blocchi stradali straordinari e deviazioni critiche mediante avvisi visivi all'avvio, notifiche push e messaggi su canale Telegram dedicato." "icon_news_urgenti.png"
    Add-Bullet "Condividere informazioni dal campo" "Permettere agli equipaggi in transito di trasmettere immediatamente alla centrale e a tutte le altre postazioni eventuali ostacoli riscontrati sul territorio provinciale." "icon_segnalazioni.png"
    Add-Bullet "Navigazione satellitare integrata" "Collegare direttamente ogni punto critico a Google Maps per impostare la navigazione assistita con un solo tocco sul display del tablet o dello smartphone di servizio." "icon_gmaps.png"

    Add-Callout "NATURA PWA (PROGRESSIVE WEB APP)" "L'applicazione funziona sia da computer desktop in postazione, sia su tablet di bordo e smartphone (Android e iOS). Può essere installata sulla schermata home del dispositivo tramite la funzione 'Aggiungi a schermata Home' del browser, comportandosi come un'app nativa senza occupare memoria pesante." $cBlue118 (rgb 239 246 255)

    # ==========================================================================
    # SEZIONE 2: ACCESSO AL SISTEMA (GATEKEEPER & AUTENTICAZIONE)
    # ==========================================================================
    Add-H1("2. ACCESSO AL SISTEMA (GATEKEEPER & AUTENTICAZIONE)")
    Add-P("Per garantire la riservatezza e la sicurezza operativa del servizio sanitario di emergenza 118, l'applicazione adotta una schermata di blocco iniziale obbligatoria denominata 'Gatekeeper'. Fino a quando l'utente non inserisce credenziali valide, la mappa, i percorsi e le comunicazioni interne restano protetti e oscurati.")

    Add-H2("2.1 Procedura di Log-in")
    Add-P("All'avvio dell'applicazione su qualsiasi dispositivo, compare la schermata di login 'PORTALE RISERVATO OPERATORI E PERSONALE 118'. Per accedere:")
    Add-Bullet "Passo 1 - Username o Email" "Digitare il proprio nome utente (es. 'postazione1', 'mirabello1') oppure il proprio indirizzo email autorizzato (es. 'mario.rossi@118fe.it')." "icon_profilo.png"
    Add-Bullet "Passo 2 - Password" "Digitare la password personale o provvisoria assegnata." "icon_lucchetto.png"
    Add-Bullet "Icona Occhio" "A destra del campo password è presente l'icona dell'occhio: cliccandola o toccandola è possibile visualizzare i caratteri in chiaro per verificare di non aver commesso errori di digitazione su tastiere touch." "icon_occhio.png"
    Add-Bullet "Pulsante 'Accedi al Sistema 118'" "Premere il pulsante blu per convalidare l'accesso. Il sistema verificherà l'autorizzazione nel database cloud protetto e sbloccherà immediatamente la mappa interattiva." "icon_lucchetto.png"

    Add-H2("2.2 Primo Accesso: Cambio Password Obbligatorio")
    Add-P("Se l'amministratore ha creato l'account con una password provvisoria e ha impostato il vincolo di sicurezza, al primo log-in apparirà automaticamente la finestra modale 'Primo Accesso: Imposta Password':")
    Add-Bullet "Avviso di sicurezza" "Viene ricordato che la password provvisoria deve essere sostituita prima di poter consultare la mappa." "icon_chiave.png"
    Add-Bullet "Inserimento nuova password" "Inserire la propria nuova password personale (lunghezza minima obbligatoria: 6 caratteri)." "icon_chiave.png"
    Add-Bullet "Conferma password" "Digitare nuovamente la password nel campo di conferma per escludere refusi." "icon_chiave.png"
    Add-Bullet "Salva Password e Accedi" "Premere il pulsante verde 'Salva Password e Accedi'. La password personale viene cifrata nel sistema e l'operatore entra direttamente nell'applicazione." "icon_spunta_verde.png"

    Add-H2("2.3 Recupero Credenziali ('Hai dimenticato la password?')")
    Add-P("Nel caso in cui l'operatore non ricordi la propria password personale:")
    Add-Bullet "Richiesta di ripristino" "Nella schermata iniziale di login, toccare il link 'Hai dimenticato la password?'." "icon_cerca.png"
    Add-Bullet "Inserimento identificativo" "Inserire l'indirizzo email o il proprio username registrato." "icon_profilo.png"
    Add-Bullet "Invio link" "Premere 'Invia Link di Ripristino'. Il sistema invierà automaticamente una comunicazione email contenente il link sicuro per impostare una nuova password." "icon_telegram.png"

    # ==========================================================================
    # SEZIONE 3: GUIDA AI TASTI COLORATI (VERDI E ROSSI)
    # ==========================================================================
    Add-H1("3. GUIDA AI TASTI COLORATI (VERDI E ROSSI)")
    Add-P("L'interfaccia di 'Viabilità Ferrara 118' fa largo uso di un codice colore ergonomico per consentire decisioni immediate e ridurre a zero le possibilità di errore durante il servizio di emergenza. I tasti verdi identificano azioni di conferma, riapertura, approvazione e stato attivo, mentre i tasti rossi segnalano rimozioni definitive, scarti, disabilitazioni o disconnessioni di sicurezza.")

    Add-H2("3.1 Dettaglio dei Tasti Verdi")
    Add-Bullet "'Segnala come risolto' (scheda cantiere/ostacolo)" "Presente all'interno del riquadro informativo (popup) che si apre toccando un'icona sulla mappa. Quando un equipaggio in transito constata che un cantiere è stato smontato, un incidente è stato rimosso o una strada è tornata transitabile, preme questo tasto verde. Il sistema avvisa l'amministratore che la criticità è rientrata e può essere rimossa." "icon_risolto.png"
    Add-Bullet "'Inserisci nella Mappa' (Pannello Segnalazioni)" "Pulsante verde utilizzato dall'amministratore o capoturno per convalidare una segnalazione inviata da un autista sul territorio, trasformandola all'istante in un marker ufficiale visibile su tutte le mappe della provincia." "icon_tasto_verde.png"
    Add-Bullet "'Riabilita' (Pannello Gestione Utenti)" "Pulsante verde presente accanto agli utenti o postazioni che erano stati temporaneamente sospesi. Consente di ripristinare all'istante l'autorizzazione all'accesso." "icon_tasto_verde.png"
    Add-Bullet "Filtro 'Attivi' (Barra superiore)" "Pulsante filtro posizionato in alto sotto la barra di ricerca. Quando è attivo (evidenziato in verde), la mappa mostra esclusivamente gli eventi e le chiusure stradali attualmente in corso, nascondendo gli eventi futuri o già scaduti." "icon_filtro_attivi.png"
    Add-Bullet "'Visibile subito al pubblico' (Interruttore Percorsi)" "Interruttore a cursore verde per attivare all'istante la visibilità di un tracciato di gara o corteo sulla mappa di tutti gli utenti senza attendere la programmazione oraria." "icon_tasto_verde.png"
    Add-Bullet "'Ho letto / Chiudi' (Notizie Straordinarie)" "Pulsante verde con timer di sicurezza che permette all'operatore di confermare la presa visione di una comunicazione urgente e chiudere la finestra modale." "icon_spunta_verde.png"
    Add-Bullet "'Salva Percorso' (Toolbar Tracciamento)" "Pulsante verde posizionato nella barra superiore di disegno per memorizzare i punti tracciati di un evento e aprire la maschera di configurazione." "icon_salva.png"

    Add-H2("3.2 Dettaglio dei Tasti Rossi")
    Add-Bullet "'Risolto / Rimuovi' (scheda evento Admin)" "Pulsante rosso presente nel popup dell'icona riservato all'Amministratore. Elimina definitivamente l'evento dalla mappa e dal database cloud, registrando l'ID nel registro degli eventi rimossi in modo che non riappaia mai più." "icon_tasto_rosso.png"
    Add-Bullet "'Scarta' (Revisione Segnalazioni)" "Pulsante rosso per rigettare ed eliminare una segnalazione inviata da un utente che si rivela non veritiera, duplicata o superata." "icon_cestino.png"
    Add-Bullet "'Disabilita' (Gestione Utenti Admin)" "Pulsante rosso per revocare all'istante l'accesso a un utente o a un tablet smarrito/compromesso, congelando l'account senza cancellarne lo storico." "icon_divieto.png"
    Add-Bullet "'Elimina' (Gestione Utenti Admin)" "Pulsante rosso per cancellare definitivamente un account utente o postazione non più attiva." "icon_cestino.png"
    Add-Bullet "'Disconnetti Account' (Profilo Utente)" "Pulsante rosso posizionato in fondo alla scheda del profilo personale. Esegue il logout sicuro, cancellando la sessione memorizzata sul browser." "icon_disconnetti.png"
    Add-Bullet "'Chiudi / Annulla' (Barra Tracciamento)" "Pulsante rosso per interrompere la modalità di disegno del percorso sulla mappa scartando i punti battuti a vuoto." "icon_chiudi.png"
    Add-Bullet "'Overlay Lampeggiante Emergenza' (Centrale 118)" "Schermata visiva ad alto impatto con lampeggio alternato nero e rosso della durata di 10 secondi, attivata automaticamente per comunicazioni critiche di massima urgenza inviate dalla Centrale." "icon_news_urgenti.png"

    Add-H2("3.3 Tabella Sinottica delle Azioni Rapide con Codice Colore")
    $colorButtonRows = @(
        @{ Color = "VERDE"; IconFile = "icon_risolto.png";       Name = "Segnala come risolto";   Location = "Popup Marker (Mappa)";    Desc = "Comunica che la strada è libera e l'ostacolo è rimosso" },
        @{ Color = "VERDE"; IconFile = "icon_tasto_verde.png";   Name = "Inserisci nella Mappa";  Location = "Modulo Segnalazioni";     Desc = "Approva la segnalazione e la rende pubblica sulla mappa" },
        @{ Color = "VERDE"; IconFile = "icon_tasto_verde.png";   Name = "Riabilita";              Location = "Gestione Utenti (Admin)"; Desc = "Sblocca l'account operatore precedentemente sospeso" },
        @{ Color = "VERDE"; IconFile = "icon_filtro_attivi.png"; Name = "Filtro 'Attivi'";        Location = "Barra Filtri Superiore";  Desc = "Mostra solo i cantieri e le chiusure in corso adesso" },
        @{ Color = "VERDE"; IconFile = "icon_spunta_verde.png";  Name = "Ho letto / Chiudi";      Location = "Popup Notizie Urgenti";   Desc = "Conferma la presa visione della notizia urgente 118" },
        @{ Color = "VERDE"; IconFile = "icon_salva.png";         Name = "Salva Percorso";         Location = "Barra Tracciamento";      Desc = "Salva i punti battuti sulla mappa per un evento speciale" },
        @{ Color = "ROSSO"; IconFile = "icon_tasto_rosso.png";   Name = "Risolto / Rimuovi";      Location = "Popup Marker (Admin)";    Desc = "Cancella definitivamente la chiusura dalla mappa" },
        @{ Color = "ROSSO"; IconFile = "icon_cestino.png";       Name = "Scarta";                 Location = "Revisione Segnalazioni";  Desc = "Elimina e rigetta una segnalazione non idonea" },
        @{ Color = "ROSSO"; IconFile = "icon_divieto.png";       Name = "Disabilita";             Location = "Gestione Utenti (Admin)"; Desc = "Sospende all'istante l'accesso dell'operatore selezionato" },
        @{ Color = "ROSSO"; IconFile = "icon_cestino.png";       Name = "Elimina";                Location = "Gestione Utenti (Admin)"; Desc = "Elimina definitivamente l'account utente dal sistema" },
        @{ Color = "ROSSO"; IconFile = "icon_disconnetti.png";   Name = "Disconnetti";            Location = "Scheda Profilo Utente";   Desc = "Effettua il logout sicuro dal dispositivo a fine turno" },
        @{ Color = "ROSSO"; IconFile = "icon_chiudi.png";        Name = "Chiudi / Annulla";       Location = "Barra Tracciamento";      Desc = "Interrompe e cancella il disegno del tracciato su mappa" }
    )
    Add-ColorButtonTable @("Colore Tasto", "Nome / Icona Pulsante", "Dove si Trova", "Funzione Operativa Principale") $colorButtonRows @(70, 140, 115, 155)

    # ==========================================================================
    # SEZIONE 4: REPERTORIO DELLE ICONE E SIMBOLI DELLA MAPPA
    # ==========================================================================
    Add-H1("4. REPERTORIO DELLE ICONE E SIMBOLI DELLA MAPPA")
    Add-P("Ogni tipologia di ostacolo stradale e strumento operativo è contraddistinto da un'icona grafica intuitiva, visibile sia sulla mappa geografica Leaflet, sia nei pulsanti di scelta rapida dei moduli di segnalazione e navigazione. Tutte le icone riportate sono immagini ad alta definizione incorporate:")

    Add-H2("4.1 Icone delle Criticità Stradali sulla Mappa")
    $roadIconItems = @(
        @{ IconFile = "icon_lavori.png";        Name = "Lavori in corso";                    Desc = "Cantiere stradale, asfaltatura o scavi. Carreggiata ridotta o deviazioni su percorsi secondari." },
        @{ IconFile = "icon_strada_chiusa.png"; Name = "Strada chiusa (Mano Sbarrata)";      Desc = "BLOCCO TOTALE. Cartello circolare bianco con bordo rosso e mano sbarrata. Transito rigorosamente vietato anche alle ambulanze." },
        @{ IconFile = "icon_ponte.png";         Name = "Ponte interrotto";                   Desc = "Ponte impraticabile o chiuso su Po, Reno o canali di bonifica per manutenzione, lesioni strutturali o allerta piena." },
        @{ IconFile = "icon_incidente.png";     Name = "Incidente stradale";                 Desc = "Incidente in atto. Rallentamenti, corsie ostruite dai veicoli incidentati e presenza sul posto di forze dell'ordine e vigili del fuoco." },
        @{ IconFile = "icon_mercato.png";       Name = "Mercato settimanale (Carrello)";     Desc = "Piazze e strade del centro occupate da banchi di vendita e flusso pedonale negli orari prefissati (es. 06:00 - 14:00)." },
        @{ IconFile = "icon_semaforo.png";      Name = "Senso unico alternato";              Desc = "Corsia singola regolata da semaforo temporaneo o movieri. Possibili tempi di attesa al semaforo rosso." },
        @{ IconFile = "icon_sagra.png";         Name = "Sagra / Manifestazione";             Desc = "Festa paesana, stand gastronomici, fiere con deviazioni e forte affluenza di persone nelle ore serali o nei weekend." },
        @{ IconFile = "icon_eliporto.png";      Name = "Elisoccorso / Eliporto (H)";         Desc = "Piazzola autorizzata per atterraggio elicottero 118 (H rossa su superficie con elicottero 118 in fase di atterraggio)." },
        @{ IconFile = "icon_percorsi.png";      Name = "Percorsi ed Eventi Speciali";        Desc = "Gare podistiche (Maratona di Ferrara), ciclismo, cortei, sfilate di Carnevale o processioni. Tracciati evidenziati con linee colorate." }
    )
    Add-IconTable @("Icona", "Tipologia Criticità", "Significato Operativo per i Mezzi 118") $roadIconItems @(48, 142, 290) 24

    Add-H2("4.2 Icone dell'Interfaccia e Strumenti di Navigazione")
    $uiIconItems = @(
        @{ IconFile = "icon_news_urgenti.png";    Name = "News Urgenti (Sirena 118)";       Desc = "Pulsante in alto a destra. Se compare un numero nel badge (es. '1'), indica comunicazioni straordinarie attive emesse dalla centrale 118. Cliccandolo si apre il pannello avvisi." },
        @{ IconFile = "icon_segnalazioni.png";    Name = "Segnalazioni (Megafono)";         Desc = "Pulsante con megafono per aprire la maschera di invio segnalazione ostacolo da parte degli equipaggi in servizio sul territorio." },
        @{ IconFile = "icon_cerca.png";           Name = "Cerca una via (Lente)";           Desc = "Barra di ricerca con lente d'ingrandimento per digitare qualsiasi strada provinciale (es. 'Via Bologna, Ferrara') e visualizzare la mappa centrata esattamente su quel punto." },
        @{ IconFile = "icon_profilo.png";         Name = "Profilo Operatore";               Desc = "Apre la scheda dell'account personale con i dati della postazione, il ruolo operativo e la funzione per modificare autonomamente la propria password." },
        @{ IconFile = "icon_gps.png";             Name = "GPS / Posizione Mezzo";           Desc = "Toccando il pulsante circolare con mirino in basso a destra, l'applicazione interroga il GPS del tablet e centra istantaneamente la mappa sull'esatta posizione dell'ambulanza." },
        @{ IconFile = "icon_gmaps.png";           Name = "Naviga con Google Maps";          Desc = "Pulsante con bussola azzurra presente nella scheda di ogni via. Avvia l'app Google Maps impostando automaticamente le coordinate del luogo come destinazione per il percorso ottimale." },
        @{ IconFile = "icon_gestione_utenti.png"; Name = "Gestione Utenti (Admin)";         Desc = "Riservata all'Amministratore. Consente di creare nuovi account per le postazioni, revocare accessi e generare password temporanee." },
        @{ IconFile = "icon_percorsi.png";        Name = "Percorsi Speciali (Admin)";       Desc = "Riservata all'Amministratore. Permette di consultare l'elenco dei percorsi salvati e di avviare il tracciamento a mano punto per punto sulla mappa." },
        @{ IconFile = "icon_notifiche.png";       Name = "Notifiche Push (Campanella)";     Desc = "Permette di abilitare la ricezione degli avvisi visivi e acustici istantanei su smartphone e tablet anche con schermo bloccato." },
        @{ IconFile = "icon_telegram.png";        Name = "Bot Telegram (@viabilita118_bot)"; Desc = "Canale per la trasmissione immediata di tutte le comunicazioni urgenti con segnale acustico prioritario sui telefoni degli equipaggi anche ad applicazione chiusa." }
    )
    Add-IconTable @("Comando", "Nome Funzione / Strumento", "A Cosa Serve e Azione Corrispondente") $uiIconItems @(48, 142, 290) 22

    # ==========================================================================
    # SEZIONE 5: COME EFFETTUARE UNA SEGNALAZIONE DI VIABILITÀ (PASSO-PASSO)
    # ==========================================================================
    Add-H1("5. COME EFFETTUARE UNA SEGNALAZIONE DI VIABILITÀ (PASSO-PASSO)")
    Add-P("La collaborazione attiva degli equipaggi in servizio è fondamentale per mantenere aggiornata la situazione provinciale. Qualsiasi autista o soccorritore che individui un ostacolo imprevisto può segnalarlo in meno di 30 secondi seguendo questa procedura:")

    Add-Step "1" "Apertura della Maschera di Segnalazione" "Toccando il pulsante arancione 'Segnalazioni' nella barra superiore dell'applicazione, si apre la finestra 'Invia Segnalazione Viabilità'." "icon_segnalazioni.png"
    Add-Step "2" "Selezione del Punto Geografico Interessato" "L'applicazione mette a disposizione 3 modalità semplici: Metodo A 'Posizione attuale (GPS)' se sei già sul posto; Metodo B 'Scegli sulla mappa' toccando la strada sul display; Metodo C 'Cerca una via' digitando l'indirizzo." "icon_gps.png"
    Add-Step "3" "Scelta della Tipologia di Problema" "Selezionare una delle pillole corrispondenti alla natura del problema: Lavori, Strada chiusa, Ponte interrotto, Incidente, Mercato, Senso unico alternato o Sagra." "icon_lavori.png"
    Add-Step "4" "Dettagli e Note Aggiuntive (Opzionale)" "Inserire brevi informazioni utili per i colleghi, ad esempio: 'corsia verso centro allagata', 'albero caduto sulla carreggiata', 'lavori previsti fino alle 18:00'." "icon_lavori.png"
    Add-Step "5" "Dati del Segnalatore (Obbligatorio)" "Inserire il proprio nominativo e la sigla del mezzo/postazione (es. 'Marco Bianchi - Ambulanza Bondeno'). Questo dato garantisce trasparenza ed evita segnalazioni anonime." "icon_profilo.png"
    Add-Step "6" "Invio della Segnalazione" "Premere il pulsante blu 'Invia Segnalazione'. Sullo schermo comparirà una notifica verde di conferma ('Segnalazione inviata con successo!'). L'avviso viene inoltrato istantaneamente al pannello dell'Amministratore per la convalida ufficiale." "icon_spunta_verde.png"

    # ==========================================================================
    # SEZIONE 6: NOTIZIE STRAORDINARIE E ALLARMI URGENTI 118
    # ==========================================================================
    Add-H1("6. NOTIZIE STRAORDINARIE E ALLARMI URGENTI 118 (FLASH NEWS, PUSH E TELEGRAM)")
    Add-P("In presenza di allerte meteo di rilievo, emergenze idrauliche o blocchi viabilistici maggiori (es. chiusura del ponte sul Po o deviazioni straordinarie verso Cona), la Centrale attiva il canale delle 'News Urgenti':")

    Add-Bullet "Popup Automatico all'Avvio (Flash News 20s)" "All'apertura dell'app appare in primo piano una finestra rossa lampeggiante che mostra fino a 3 comunicazioni urgenti attive. Una barra di avanzamento scorre da 20 a 0 secondi, trascorsi i quali la finestra si chiude automaticamente, oppure l'operatore può premere 'Ho letto / Chiudi' per chiuderla in anticipo." "icon_news_urgenti.png"
    Add-Bullet "Consultazione Continua dal Tasto 'News Urgenti'" "Anche dopo la chiusura automatica, le notizie rimangono sempre accessibili premendo il pulsante con la sirena in alto a destra." "icon_news_urgenti.png"
    Add-Bullet "Notifiche Push Progressive (PWA)" "Se l'utente accetta l'attivazione dal banner 'Ricevi allarmi urgenti 118', il dispositivo riceverà la notifica visiva e sonora anche quando l'applicazione non è aperta." "icon_notifiche.png"
    Add-Bullet "Bot Telegram @viabilita118_bot (100% Gratuito)" "Tutte le comunicazioni urgenti vengono trasmesse istantaneamente sul canale Telegram configurato, assicurando un segnale sonoro prioritario sui telefoni degli equipaggi anche a schermo spento." "icon_telegram.png"

    # ==========================================================================
    # SEZIONE 7: NAVIGAZIONE GPS, CENTRATURA E INTERAZIONE CON LA MAPPA
    # ==========================================================================
    Add-H1("7. NAVIGAZIONE GPS, CENTRATURA E INTERAZIONE CON LA MAPPA")
    
    Add-H2("7.1 Consultazione e Zoom sulla Mappa")
    Add-Bullet "Esplorazione Territoriale" "È possibile scorrere la cartina toccando e trascinando con un dito su tablet/smartphone, o usando la rotellina del mouse su PC."
    Add-Bullet "Doppio tocco rapido" "Toccando due volte rapidamente un'icona sulla mappa, la visuale si ingrandisce al massimo livello di dettaglio (zoom 17) centrando la via."
    Add-Bullet "Tooltip informativo al passaggio" "Passando con il cursore del mouse sopra un'icona (su computer), appare un'anteprima rapida con la via, il tipo di problema, gli orari e la data di segnalazione."

    Add-H2("7.2 Scheda Dettaglio (Popup) e Navigazione Google Maps")
    Add-P("Toccando una volta qualsiasi icona sulla mappa, si apre la scheda descrittiva completa contenente:")
    Add-Bullet "Intestazione e Categoria" "Titolo dell'evento con icona grafica di categoria e data/ora di pubblicazione."
    Add-Bullet "Orario e Programmazione" "Fascia oraria di vigenza (es. 'Tutti i martedì dalle 06:00 alle 14:00' oppure 'Sempre attivo')."
    Add-Bullet "Nome della Via" "Indirizzo esatto rilevato automaticamente."
    Add-Bullet "Note Operative" "Dettagli specifici inseriti dall'equipaggio o dall'amministratore."
    Add-Bullet "Pulsante 'Naviga con Google Maps'" "Premendo questo pulsante azzurro, si apre istantaneamente l'app Google Maps con le coordinate del punto già impostate come destinazione di soccorso, permettendo all'autista di avviare la guida turn-by-turn." "icon_gmaps.png"

    Add-H2("7.3 Barra dei Filtri Temporali")
    Add-P("Sotto la casella di ricerca è presente la barra dei filtri con contatore dinamico:")
    Add-Bullet "Filtro 'Attivi' (Verde)" "Mostra solo le criticità in vigore in questo istante (impostazione consigliata durante i turni di soccorso)." "icon_filtro_attivi.png"
    Add-Bullet "Filtro 'Programmati' (Ambra)" "Mostra gli eventi futuri (es. mercati dei prossimi giorni o cantieri annunciati per la settimana successiva)." "icon_filtro_programmati.png"
    Add-Bullet "Filtro 'Scaduti' (Grigio)" "Mostra lo storico degli eventi archiviati o terminati." "icon_filtro_scaduti.png"
    Add-Bullet "Filtro 'Tutti'" "Mostra la totalità degli elementi registrati nel database." "icon_filtro_tutti.png"

    # ==========================================================================
    # SEZIONE 8: GESTIONE DEL PROFILO PERSONALE E CAMBIO PASSWORD
    # ==========================================================================
    Add-H1("8. GESTIONE DEL PROFILO PERSONALE E CAMBIO PASSWORD")
    Add-P("Ogni operatore autenticato ha accesso alla propria area riservata toccando il pulsante 'Profilo' nella barra superiore:")

    Add-Bullet "Riepilogo Dati Personali" "Visualizza il Nome o Sigla Postazione assegnata, l'Email/Username di accesso e il Ruolo attribuito (es. 'Ambulanza 118', 'Forze di Polizia', 'Amministratore')." "icon_profilo.png"
    Add-Bullet "Cambio Password Autonomo" "Se l'operatore desidera aggiornare la propria password per motivi di sicurezza o rotazione periodica, può inserire la nuova password (minimo 6 caratteri), ripeterla nel campo di conferma e premere 'Aggiorna la mia Password'. La modifica ha effetto immediato." "icon_chiave.png"
    Add-Bullet "Disconnessione di Sicurezza (Logout)" "Premere il pulsante rosso 'Disconnetti Account da questo dispositivo' prima di lasciare un tablet condiviso o al termine del proprio turno di servizio. In questo modo si evita che personale non autorizzato utilizzi la sessione aperta." "icon_disconnetti.png"

    # ==========================================================================
    # SEZIONE 9: MODULO AMMINISTRATORI (PANNELLO ADMIN)
    # ==========================================================================
    Add-H1("9. MODULO AMMINISTRATORI DI SISTEMA (FUNZIONI DI GESTIONE E MODERAZIONE)")
    Add-P("Gli utenti con ruolo 'Amministratore' visualizzano una serie di pulsanti e strumenti esclusivi per la gestione del sistema:")

    Add-H2("9.1 Inserimento Diretto Eventi e Programmazione Temporale")
    Add-Bullet "Inserimento rapido su mappa" "Cliccando un punto qualsiasi della mappa geografica, si apre la maschera avanzata 'Nuova Segnalazione (Admin)'." "icon_admin.png"
    Add-Bullet "Opzione 'Sempre Attivo'" "L'icona resta fissa e visibile sulla mappa fino a cancellazione manuale." "icon_filtro_attivi.png"
    Add-Bullet "Opzione 'Finestra Temporale'" "Definizione esatta di data/ora di inizio e data/ora di fine (l'icona appare e scompare da sola senza intervento manuale)." "icon_filtro_programmati.png"
    Add-Bullet "Opzione 'Ricorrente Settimanale'" "Scelta dei giorni della settimana (es. Lun, Mer, Ven) e fascia oraria (es. 06:00 - 14:00) ideale per i mercati rionali e le fiere cicliche." "icon_mercato.png"

    Add-H2("9.2 Tracciamento Percorsi ed Eventi Speciali")
    Add-Bullet "Apertura modulo percorsi" "Premendo il pulsante 'Percorsi' e poi 'Traccia Nuovo Percorso', compare la toolbar di disegno: basta toccare i bivi stradali sulla mappa per tracciare il tragitto della gara o del corteo." "icon_percorsi.png"
    Add-Bullet "Pulsanti della barra disegno" "Pulsante 'Annulla punto' per rimuovere l'ultimo vertice, 'Pulisci' per azzerare, 'Salva Percorso' per completare." "icon_undo.png"
    Add-Bullet "Colori dedicati ad alta visibilità" "Scelta del colore del tracciato (Viola, Blu, Arancione, Giallo, Verde, Fucsia, Ciano) e spessore linea per distinguere chiaramente gli eventi dalle normali chiusure stradali rosse." "icon_salva.png"

    Add-H2("9.3 Gestione Account Utenti ('Gestione Utenti')")
    Add-Bullet "Creazione Postazioni e Utenti" "Inserimento nome postazione, email o username (se privo di @ viene completato automaticamente con @118fe.it), generatore di password casuale sicura ('Genera') e selezione ruolo." "icon_gestione_utenti.png"
    Add-Bullet "Generatore Password ('Genera')" "Crea una password complessa casuale di 8 caratteri alfanumerici con un solo clic." "icon_dado.png"
    Add-Bullet "Copia Credenziali Rapida ('Copia')" "Finestra automatica con riepilogo credenziali e pulsante di copia negli appunti per trasmetterle via WhatsApp o messaggio all'autista." "icon_copia.png"
    Add-Bullet "Revoca e Riabilitazione Accessi" "Tasti rapidi 'Disabilita' (rosso) per bloccare immediatamente l'accesso di un account e 'Riabilita' (verde) per ripristinarlo." "icon_divieto.png"

    # ==========================================================================
    # SEZIONE 10: RISOLUZIONE DEI PROBLEMI FREQUENTI (FAQ)
    # ==========================================================================
    Add-H1("10. RISOLUZIONE DEI PROBLEMI FREQUENTI (FAQ)")

    Add-Bullet "D: La mappa non rileva la mia posizione quando premo il mirino GPS?" "R: Verificare nelle impostazioni del browser (Chrome, Safari, Edge) che sia consentito l'accesso alla geolocalizzazione per il sito 'viabilita118fe.vercel.app'. Su smartphone, assicurarsi che il GPS del dispositivo sia attivo." "icon_gps.png"
    Add-Bullet "D: Come posso installare l'icona dell'app sullo schermo del tablet di bordo?" "R: Aprire l'applicazione in Google Chrome o Safari, toccare il menu del browser (i 3 puntini in alto a destra su Chrome o l'icona Condividi su Safari/iPhone) e selezionare 'Aggiungi a schermata Home'. L'app verrà installata come applicazione a schermo intero." "icon_lucchetto.png"
    Add-Bullet "D: Cosa succede se perdo la connessione a internet in una zona senza campo?" "R: L'applicazione salva i marker e le vie nella memoria locale (cache offline). Sarà possibile consultare le chiusure già scaricate; non appena tornerà la connessione cellulare, la mappa si sincronizzerà automaticamente." "icon_filtro_attivi.png"
    Add-Bullet "D: Ho inviato una segnalazione errata, come posso correggerla?" "R: È sufficiente inviare una nuova segnalazione indicando nelle note 'Errata corrige precedente' oppure avvisare telefonicamente l'amministratore che provvederà a scartarla dal pannello moderazione." "icon_segnalazioni.png"

    # Piede di pagina ufficiale
    $section = $doc.Sections.Item(1)
    $footer = $section.Footers.Item(1)
    $footer.Range.Font.Name = "Segoe UI"
    $footer.Range.Font.Size = 8.5
    $footer.Range.Font.Color = $cGrayDark
    $footer.Range.Text = "Servizio Sanitario 118 Ferrara • Viabilità Ferrara 118 v3.9.23 • Manuale Operativo Ufficiale"
    $footer.Range.ParagraphFormat.Alignment = 1

    # Salvataggio documento Word locale
    Write-Host "Salvataggio documento Word ($docxLocal)..."
    $doc.SaveAs2($docxLocal, 16)
    Write-Host "Documento Word salvato con successo."

    # Esportazione documento PDF locale
    Write-Host "Esportazione documento PDF ($pdfLocal)..."
    $doc.ExportAsFixedFormat($pdfLocal, 17)
    Write-Host "Documento PDF esportato con successo."

    try { $word.NormalTemplate.Saved = $true } catch {}
    $doc.Close(0)
    $word.Quit(0)
    $word = $null

    # Copia diretta dei file aggiornati sul Desktop
    Write-Host "Copia dei file Word e PDF su Desktop ($desktopDir)..."
    Copy-Item $docxLocal $docxDesktop -Force
    Copy-Item $pdfLocal  $pdfDesktop  -Force

    Write-Host "Tutti i file sono stati generati e copiati correttamente!"
    Write-Host "File Word su Desktop: $docxDesktop (Esiste: $(Test-Path $docxDesktop))"
    Write-Host "File PDF su Desktop:  $pdfDesktop (Esiste: $(Test-Path $pdfDesktop))"

} catch {
    Write-Error "Errore durante la creazione del manuale: $_"
    Write-Error "Dettagli: $($_.Exception.ToString())"
} finally {
    if ($word) {
        try { $word.Quit(0) } catch {}
        [System.Runtime.Interopservices.Marshal]::ReleaseComObject($word) | Out-Null
    }
}
