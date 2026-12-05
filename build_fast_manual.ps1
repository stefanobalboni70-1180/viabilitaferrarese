# ==============================================================================
# Generatore Manuale Operativo Ufficiale v3.9.36 (100% Compatibile Word 2010)
# DA CHI A L'App - Servizio Sanitario 118 Ferrara
# Tutte le icone sono PNG reali incorporate in word/media/ (ZERO emoji Unicode)
# ==============================================================================

$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
Add-Type -AssemblyName System.Drawing

$sw = [System.Diagnostics.Stopwatch]::StartNew()

$desktopDir = [System.Environment]::GetFolderPath("Desktop")
if (-not $desktopDir -or -not (Test-Path $desktopDir)) {
    $desktopDir = "C:\Users\acer\Desktop"
}

$iconsDir = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot "icons_manuale"))
$logoFile = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot "logo_118.png"))

if (-not (Test-Path $iconsDir)) {
    & (Join-Path $PSScriptRoot "generate_icons.ps1")
}

function New-IconBmp([int]$s = 64) {
    $bmp = New-Object System.Drawing.Bitmap($s, $s)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
    $g.Clear([System.Drawing.Color]::Transparent)
    return @{ Bmp = $bmp; G = $g }
}
function Save-IconBmp($c, [string]$fileName) {
    $p = Join-Path $iconsDir $fileName
    $c.Bmp.Save($p, [System.Drawing.Imaging.ImageFormat]::Png)
    $c.G.Dispose()
    $c.Bmp.Dispose()
}

# 1. Icona "Identifica Punto sulla Mappa" (Segnaposto Azzurro/Blu)
$c = New-IconBmp
$g = $c.G
$brushPin = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(2, 132, 199))
$penPin = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(3, 105, 161), 2.5)
$g.FillEllipse($brushPin, 14, 6, 36, 36)
$g.FillPolygon($brushPin, @((New-Object System.Drawing.PointF(17, 31)), (New-Object System.Drawing.PointF(47, 31)), (New-Object System.Drawing.PointF(32, 58))))
$g.DrawEllipse($penPin, 14, 6, 36, 36)
$g.FillEllipse([System.Drawing.Brushes]::White, 25, 17, 14, 14)
Save-IconBmp $c "icon_identifica.png"

# 2. Icona "Elisoccorso / Eliporto (E)" v3.9.33: Grande E azzurra + elicottero rosso 118
$c = New-IconBmp
$g = $c.G
$brushBlueE = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(2, 132, 199))
$g.FillRectangle($brushBlueE, 7, 6, 12, 52)
$g.FillRectangle($brushBlueE, 7, 6, 44, 11)
$g.FillRectangle($brushBlueE, 7, 26, 34, 10)
$g.FillRectangle($brushBlueE, 7, 47, 44, 11)
$penWhite = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 5)
$penWhite.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penWhite.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawLine($penWhite, 26, 22, 58, 22)
$g.FillEllipse([System.Drawing.Brushes]::White, 30, 24, 28, 17)
$brushRedHeli = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(220, 38, 38))
$penRedHeli = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(185, 28, 28), 2.8)
$penRedHeli.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penRedHeli.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawLine($penRedHeli, 27, 22, 57, 22)
$g.DrawLine($penRedHeli, 42, 22, 42, 26)
$g.FillEllipse($brushRedHeli, 32, 26, 25, 14)
$g.DrawLine($penRedHeli, 22, 31, 34, 31)
$g.DrawLine($penRedHeli, 22, 26, 25, 35)
$g.FillEllipse([System.Drawing.Brushes]::White, 45, 28, 9, 6)
$g.DrawLine($penRedHeli, 34, 43, 52, 43)
Save-IconBmp $c "icon_eliporto.png"

# 3. Icona "Mercato Settimanale (MF + Carrello Rosso)" v3.9.34
$c = New-IconBmp
$g = $c.G
$fontMF = New-Object System.Drawing.Font("Arial", 26, [System.Drawing.FontStyle]::Bold)
$brushGreenMF = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(5, 150, 105))
$g.DrawString("MF", $fontMF, $brushGreenMF, 1, 4)
$penWhiteCart = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 5.5)
$penWhiteCart.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penWhiteCart.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawLine($penWhiteCart, 27, 35, 32, 35)
$g.DrawLine($penWhiteCart, 32, 35, 36, 48)
$g.DrawLine($penWhiteCart, 36, 48, 52, 48)
$g.DrawLine($penWhiteCart, 52, 48, 56, 37)
$g.DrawLine($penWhiteCart, 56, 37, 34, 37)
$penRedCart = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(220, 38, 38), 3)
$penRedCart.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penRedCart.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$brushRedCart = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(220, 38, 38))
$brushRedFill = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(65, 220, 38, 38))
$g.FillPolygon($brushRedFill, @((New-Object System.Drawing.PointF(34, 37)), (New-Object System.Drawing.PointF(56, 37)), (New-Object System.Drawing.PointF(52, 48)), (New-Object System.Drawing.PointF(36, 48))))
$g.DrawLine($penRedCart, 27, 35, 32, 35)
$g.DrawLine($penRedCart, 32, 35, 36, 48)
$g.DrawLine($penRedCart, 36, 48, 52, 48)
$g.DrawLine($penRedCart, 52, 48, 56, 37)
$g.DrawLine($penRedCart, 56, 37, 34, 37)
$g.FillEllipse($brushRedCart, 36, 51, 6, 6)
$g.FillEllipse($brushRedCart, 47, 51, 6, 6)
Save-IconBmp $c "icon_mercato.png"

# 4. Icona "Modalità Guida Auto 118" (Auto Blu/Ciano) v3.9.36
$c = New-IconBmp
$g = $c.G
$brushCircle = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(15, 23, 42))
$penCircle = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(56, 189, 248), 3)
$g.FillEllipse($brushCircle, 4, 4, 56, 56)
$g.DrawEllipse($penCircle, 4, 4, 56, 56)
$brushCar = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(56, 189, 248))
$ptsCar = @((New-Object System.Drawing.PointF(12, 38)), (New-Object System.Drawing.PointF(12, 29)), (New-Object System.Drawing.PointF(19, 21)), (New-Object System.Drawing.PointF(38, 21)), (New-Object System.Drawing.PointF(46, 29)), (New-Object System.Drawing.PointF(52, 31)), (New-Object System.Drawing.PointF(52, 38)))
$g.FillPolygon($brushCar, $ptsCar)
$g.FillRectangle([System.Drawing.Brushes]::White, 21, 24, 15, 6)
$g.FillEllipse([System.Drawing.Brushes]::White, 16, 35, 10, 10)
$g.FillEllipse([System.Drawing.Brushes]::White, 38, 35, 10, 10)
$g.FillEllipse($brushCircle, 19, 38, 4, 4)
$g.FillEllipse($brushCircle, 41, 38, 4, 4)
$g.FillRectangle([System.Drawing.Brushes]::Red, 26, 16, 6, 5)
Save-IconBmp $c "icon_guida_auto.png"

# 5. Icona "Coordinate Sessagesimali Nord/Est (DMS)" (Bussola) v3.9.35
$c = New-IconBmp
$g = $c.G
$brushBgDms = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(239, 246, 255))
$penRingDms = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(2, 132, 199), 3.5)
$g.FillEllipse($brushBgDms, 6, 6, 52, 52)
$g.DrawEllipse($penRingDms, 6, 6, 52, 52)
$g.FillPolygon([System.Drawing.Brushes]::Crimson, @((New-Object System.Drawing.PointF(32, 12)), (New-Object System.Drawing.PointF(25, 32)), (New-Object System.Drawing.PointF(39, 32))))
$g.FillPolygon((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(30, 64, 175))), @((New-Object System.Drawing.PointF(32, 52)), (New-Object System.Drawing.PointF(25, 32)), (New-Object System.Drawing.PointF(39, 32))))
$g.FillEllipse([System.Drawing.Brushes]::White, 29, 29, 6, 6)
Save-IconBmp $c "icon_dms.png"

# 6. Icona "Voce / Altoparlante" (icon_voce.png)
$c = New-IconBmp
$g = $c.G
$brushSpk = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(2, 132, 199))
$g.FillRectangle($brushSpk, 10, 24, 10, 16)
$g.FillPolygon($brushSpk, @((New-Object System.Drawing.PointF(18, 24)), (New-Object System.Drawing.PointF(34, 12)), (New-Object System.Drawing.PointF(34, 52)), (New-Object System.Drawing.PointF(18, 40))))
$penWaveSpk = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(37, 99, 235), 3.8)
$penWaveSpk.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penWaveSpk.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawArc($penWaveSpk, 32, 20, 14, 24, -55, 110)
$g.DrawArc($penWaveSpk, 36, 12, 20, 40, -55, 110)
Save-IconBmp $c "icon_voce.png"

# 7. Icone Pallini Semaforici Cruscotto Guida (Verde, Arancio, Rosso)
$c = New-IconBmp
$c.G.FillEllipse((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(16, 185, 129))), 8, 8, 48, 48)
$c.G.DrawEllipse((New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(5, 150, 105), 3)), 8, 8, 48, 48)
Save-IconBmp $c "icon_pallino_verde.png"

$c = New-IconBmp
$c.G.FillEllipse((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(245, 158, 11))), 8, 8, 48, 48)
$c.G.DrawEllipse((New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(217, 119, 6), 3)), 8, 8, 48, 48)
Save-IconBmp $c "icon_pallino_arancio.png"

$c = New-IconBmp
$c.G.FillEllipse((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(239, 68, 68))), 8, 8, 48, 48)
$c.G.DrawEllipse((New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(185, 28, 28), 3)), 8, 8, 48, 48)
Save-IconBmp $c "icon_pallino_rosso.png"

# 8. Icona Waze (icon_waze.png) e CarPlay Mappe (icon_carplay.png)
$c = New-IconBmp
$g = $c.G
$g.FillEllipse((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(6, 182, 212))), 6, 6, 52, 52)
$sfW = New-Object System.Drawing.StringFormat
$sfW.Alignment = [System.Drawing.StringAlignment]::Center
$sfW.LineAlignment = [System.Drawing.StringAlignment]::Center
$g.DrawString("W", (New-Object System.Drawing.Font("Arial", 26, [System.Drawing.FontStyle]::Bold)), [System.Drawing.Brushes]::White, 32, 33, $sfW)
Save-IconBmp $c "icon_waze.png"

$c = New-IconBmp
$g = $c.G
$g.FillEllipse((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(16, 185, 129))), 6, 6, 52, 52)
$g.FillPolygon([System.Drawing.Brushes]::White, @((New-Object System.Drawing.PointF(23, 18)), (New-Object System.Drawing.PointF(46, 32)), (New-Object System.Drawing.PointF(23, 46))))
Save-IconBmp $c "icon_carplay.png"

function Get-Base64Image([string]$filePath) {
    if (Test-Path $filePath) {
        $bytes = [System.IO.File]::ReadAllBytes($filePath)
        $b64 = [System.Convert]::ToBase64String($bytes)
        $ext = [System.IO.Path]::GetExtension($filePath).TrimStart('.').ToLower()
        $mime = if ($ext -eq "jpg" -or $ext -eq "jpeg") { "image/jpeg" } else { "image/png" }
        return "data:$mime;base64,$b64"
    }
    return ""
}

$logoB64 = Get-Base64Image $logoFile
$iconsB64 = @{}
$iconsPaths = @{}
Get-ChildItem $iconsDir -Filter "*.png" | ForEach-Object {
    $iconsB64[$_.Name] = Get-Base64Image $_.FullName
    $iconsPaths[$_.Name] = $_.FullName
}

function Build-ManualHtml([bool]$forWord = $false) {
    function ImgIcon([string]$name, [int]$px = 20) {
        if ($forWord) {
            if ($iconsPaths.ContainsKey($name)) {
                $u = ([System.Uri]$iconsPaths[$name]).AbsoluteUri
                return "<img src='$u' width='$px' height='$px' style='vertical-align:middle;' alt='' />"
            }
        } else {
            if ($iconsB64.ContainsKey($name)) {
                $src = $iconsB64[$name]
                return "<img src='$src' width='$px' height='$px' style='vertical-align:middle; object-fit:contain; display:inline-block;' alt='$name' />"
            }
        }
        return ""
    }

    $logoTag = if ($forWord) {
        $lu = ([System.Uri]$logoFile).AbsoluteUri
        "<img src='$lu' width='145' height='88' alt='Logo 118' />"
    } else {
        "<img class='logo-118' src='$logoB64' alt='Logo 118 Emilia-Romagna' />"
    }

    $printBtn = if ($forWord) { "" } else {
        "<button class='btn-print' onclick='window.print()'>Stampa / Salva PDF</button>"
    }

    return @"
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manuale Operativo - DA CHI A L'App v3.9.36 - Viabilità 118 Ferrara</title>
    <style>
        @page {
            size: A4;
            margin: 14mm 14mm 16mm 14mm;
        }
        body {
            font-family: 'Segoe UI', Calibri, Arial, sans-serif;
            background: $(if ($forWord) { "#ffffff" } else { "#f1f5f9" });
            color: #0f172a;
            line-height: 1.5;
            margin: 0;
            padding: $(if ($forWord) { "0" } else { "20px" });
            font-size: 10pt;
        }
        .container {
            max-width: 940px;
            margin: 0 auto;
            background: #ffffff;
            border-radius: 12px;
            $(if (-not $forWord) { "box-shadow: 0 4px 20px rgba(0,0,0,0.08); padding: 34px 40px;" })
        }
        .cover-header {
            text-align: center;
            border-bottom: 3px solid #2563eb;
            padding-bottom: 18px;
            margin-bottom: 20px;
        }
        .logo-118 {
            max-width: 150px;
            height: auto;
            margin-bottom: 10px;
        }
        h1.main-title {
            color: #0f172a;
            font-size: 20pt;
            margin: 4px 0;
        }
        h2.app-brand {
            color: #dc2626;
            font-size: 15pt;
            margin: 2px 0 6px 0;
        }
        h2.sub-title {
            color: #2563eb;
            font-size: 13.5pt;
            margin: 0 0 6px 0;
        }
        .desc-title {
            color: #334155;
            font-size: 10pt;
            margin-bottom: 8px;
        }
        .badge-version {
            display: inline-block;
            background: #fef2f2;
            color: #dc2626;
            padding: 4px 14px;
            border-radius: 16px;
            font-weight: bold;
            font-size: 9.5pt;
            border: 1px solid #fecaca;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 12px 0 18px 0;
            font-size: 9.2pt;
        }
        .meta-table td {
            padding: 7px 11px;
            border: 1px solid #cbd5e1;
        }
        .meta-table td.lbl {
            width: 26%;
            font-weight: bold;
            background: #f1f5f9;
            color: #0f172a;
        }
        .toc-box {
            background: #f8fafc;
            border: 1px solid #cbd5e1;
            border-left: 5px solid #2563eb;
            padding: 14px 18px;
            margin: 18px 0;
        }
        .toc-box h3 {
            margin: 0 0 8px 0;
            color: #0f172a;
            font-size: 11pt;
        }
        .toc-table {
            margin: 0;
            border: none;
        }
        .toc-table td {
            border: none;
            padding: 3px 8px;
            font-size: 9.2pt;
        }
        .toc-table a {
            color: #2563eb;
            text-decoration: none;
            font-weight: 600;
        }
        h2.section-title {
            color: #0f172a;
            font-size: 13pt;
            margin-top: 24px;
            margin-bottom: 8px;
            padding-bottom: 4px;
            border-bottom: 2px solid #2563eb;
            page-break-after: avoid;
        }
        h3.sub-section-title {
            color: #2563eb;
            font-size: 10.8pt;
            margin-top: 14px;
            margin-bottom: 6px;
            page-break-after: avoid;
        }
        p {
            margin: 6px 0 10px 0;
        }
        .callout {
            background: #eff6ff;
            border: 1px solid #bfdbfe;
            border-left: 5px solid #2563eb;
            padding: 10px 14px;
            margin: 12px 0;
            font-size: 9.5pt;
        }
        .callout-new {
            background: #f0f9ff;
            border: 1px solid #bae6fd;
            border-left: 5px solid #0284c7;
            padding: 10px 14px;
            margin: 12px 0;
            font-size: 9.5pt;
        }
        .callout-warn {
            background: #fffbeb;
            border: 1px solid #fde68a;
            border-left: 5px solid #d97706;
            padding: 10px 14px;
            margin: 12px 0;
            font-size: 9.5pt;
        }
        .callout-title {
            font-weight: bold;
            color: #1d4ed8;
            margin-bottom: 3px;
        }
        .styled-table th {
            background: #1e293b;
            color: #ffffff;
            padding: 8px 10px;
            text-align: left;
            font-weight: bold;
            border: 1px solid #1e293b;
        }
        .styled-table td {
            padding: 7px 10px;
            border: 1px solid #cbd5e1;
            vertical-align: middle;
        }
        .styled-table tr:nth-child(even) td {
            background: #f8fafc;
        }
        .center-cell {
            text-align: center;
        }
        .pill-verde {
            background: #ecfdf5;
            color: #047857;
            font-weight: bold;
            padding: 2px 8px;
            border-radius: 10px;
            border: 1px solid #a7f3d0;
            font-size: 8.5pt;
        }
        .pill-rosso {
            background: #fef2f2;
            color: #b91c1c;
            font-weight: bold;
            padding: 2px 8px;
            border-radius: 10px;
            border: 1px solid #fecaca;
            font-size: 8.5pt;
        }
        .pill-blu {
            background: #e0f2fe;
            color: #0369a1;
            font-weight: bold;
            padding: 2px 8px;
            border-radius: 10px;
            border: 1px solid #7dd3fc;
            font-size: 8.5pt;
        }
        .item-line {
            margin: 5px 0;
            font-size: 9.5pt;
        }
        .item-line strong {
            color: #1e40af;
        }
        .step-box {
            background: #f8fafc;
            border: 1px solid #cbd5e1;
            border-left: 4px solid #2563eb;
            padding: 8px 12px;
            margin-bottom: 7px;
            font-size: 9.4pt;
        }
        .footer-note {
            text-align: center;
            color: #64748b;
            font-size: 8.5pt;
            margin-top: 28px;
            padding-top: 12px;
            border-top: 1px solid #cbd5e1;
        }
        .btn-print {
            position: fixed;
            bottom: 20px;
            right: 20px;
            background: #2563eb;
            color: #ffffff;
            border: none;
            padding: 11px 18px;
            border-radius: 24px;
            font-weight: bold;
            box-shadow: 0 4px 12px rgba(37,99,235,0.4);
            cursor: pointer;
            z-index: 999;
        }
        @media print {
            body { background: #ffffff; padding: 0; }
            .container { box-shadow: none; padding: 0; max-width: 100%; }
            .btn-print { display: none; }
            tr, .step-box, .callout, .callout-new, .callout-warn { page-break-inside: avoid; }
        }
    </style>
</head>
<body>

$printBtn

<div class="container">

    <div class="cover-header">
        $logoTag
        <h1 class="main-title">SERVIZIO SANITARIO 118 FERRARA</h1>
        <h2 class="app-brand">DA CHI A L'App &bull; Viabilità 118</h2>
        <h2 class="sub-title">MANUALE OPERATIVO UFFICIALE D'USO</h2>
        <div class="desc-title">Piattaforma Web &amp; PWA per la Gestione in Tempo Reale della Viabilità, Navigazione di Bordo e Criticità Stradali</div>
        <div class="badge-version">Versione Applicazione: v3.9.36 &bull; Edizione Aggiornata Novembre 2026</div>
    </div>

    <table class="meta-table">
        <tr><td class="lbl">Applicazione Ufficiale:</td><td><strong>DA CHI A L'App (v3.9.36)</strong> &ndash; Monitoraggio Viabilità &amp; Co-pilota Emergenza 118 Ferrara</td></tr>
        <tr><td class="lbl">Destinatari &amp; Profili:</td><td>Operatori ed Equipaggi 118, Forze di Polizia / VVF, Altri Enti Convenzionati e Amministratori</td></tr>
        <tr><td class="lbl">Dispositivi &amp; Auto:</td><td>Tablet di bordo, Smartphone (Android / iOS), PC di Centrale, <strong>Apple CarPlay &amp; Android Auto</strong></td></tr>
        <tr><td class="lbl">Indirizzo Web / PWA:</td><td><a href="https://viabilita118fe.vercel.app/">https://viabilita118fe.vercel.app/</a> (Installabile su Schermata Home con Splash Blu 118 &amp; Giallo)</td></tr>
        <tr><td class="lbl">Canali Allerta Live:</td><td>Co-pilota Vocale GPS, Flash News 20s con Sirena, Notifiche Push PWA e Bot Telegram <strong>@viabilita118_bot</strong></td></tr>
    </table>

    <div class="toc-box">
        <h3>SOMMARIO OPERATIVO (AGGIORNATO ALLA v3.9.36)</h3>
        <table class="toc-table">
            <tr>
                <td><a href="#sec-1">1. Finalità, PWA e Profili di Accesso</a></td>
                <td><a href="#sec-6">6. NOVITÀ: Modalità Guida Auto 118, Voce e Uso con Google Maps</a></td>
            </tr>
            <tr>
                <td><a href="#sec-2">2. Accesso Gatekeeper, Sessione Singola e 30 min</a></td>
                <td><a href="#sec-7">7. Invio Segnalazioni e "Segnala come risolto"</a></td>
            </tr>
            <tr>
                <td><a href="#sec-3">3. Guida Rapida ai Tasti Verdi, Rossi e Blu</a></td>
                <td><a href="#sec-8">8. News Urgenti 118, Allarmi Push, Voce e Telegram</a></td>
            </tr>
            <tr>
                <td><a href="#sec-4">4. Repertorio Completo delle Icone (Nuove E e MF)</a></td>
                <td><a href="#sec-9">9. Modulo Amministratori (Coordinate DMS, Percorsi, Utenti)</a></td>
            </tr>
            <tr>
                <td><a href="#sec-5">5. Identifica Punto Mappa e Coordinate DMS / Decimali</a></td>
                <td><a href="#sec-10">10. Scheda Rapida da Cruscotto e FAQ</a></td>
            </tr>
        </table>
    </div>

    <!-- SEZIONE 1 -->
    <h2 class="section-title" id="sec-1">1. FINALITÀ, PWA E PROFILI DI ACCESSO</h2>
    <p><strong>DA CHI A L'App (v3.9.36)</strong> è la piattaforma cartografica e di assistenza alla guida in tempo reale del Servizio 118 della provincia di Ferrara. Consente agli equipaggi di conoscere in anticipo strade chiuse, ponti interrotti, cantieri, mercati rionali, manifestazioni ed elisuperfici, ricevendo <strong>avvisi vocali automatici in cabina</strong> durante la marcia e inviando con un tocco la destinazione ai sistemi <strong>Apple CarPlay e Android Auto</strong> (Google Maps, Waze, Mappe).</p>

    <div class="callout">
        <div class="callout-title">INSTALLAZIONE SU TABLET E SMARTPHONE (PWA CON SPLASH SCREEN BLU 118 &amp; GIALLO)</div>
        Aprendo <strong>https://viabilita118fe.vercel.app/</strong> da Chrome (Android/PC) o Safari (iOS/iPad) e selezionando <em>"Aggiungi a schermata Home"</em>, l'app si installa a schermo intero come applicazione nativa con la nuova schermata di benvenuto istituzionale <strong>Blu 118 &amp; Giallo Emergenza</strong>. Il layout è ottimizzato con barra di ricerca compatta e distribuzione ordinata su 3 righe per smartphone e barra estesa per PC/Tablet.
    </div>

    <h3 class="sub-section-title">1.1 I 4 Ruoli e Profili Autorizzati nel Sistema</h3>
    <table class="styled-table">
        <thead>
            <tr>
                <th style="width:26%;">Profilo / Ruolo</th>
                <th style="width:24%;">Destinatari</th>
                <th>Permessi Operativi</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>$(ImgIcon "icon_profilo.png" 18) <strong>Operatore 118</strong></td>
                <td>Autisti, Infermieri, Medici, Postazioni 118</td>
                <td>Consultazione mappa, ricerca vie, <strong>Modalità Guida Auto 118</strong>, identificazione punti con coordinate DMS/decimali, navigazione Google Maps/Waze/CarPlay, News Urgenti e <strong>invio segnalazioni / strada risolta</strong>.</td>
            </tr>
            <tr>
                <td>$(ImgIcon "icon_profilo.png" 18) <strong>Forze di Polizia / VVF</strong></td>
                <td>Polizia Locale, Forze dell'Ordine, Vigili del Fuoco</td>
                <td>Consultazione completa viabilità, Modalità Guida Auto, identificazione punti e coordinate DMS, navigazione satellitare e <strong>invio segnalazioni operative</strong> dal territorio.</td>
            </tr>
            <tr>
                <td>$(ImgIcon "icon_occhio.png" 18) <strong>Altro Ente</strong></td>
                <td>Enti Convenzionati / Protezione Civile / Comuni</td>
                <td><strong>Sola consultazione</strong> in tempo reale della mappa, delle chiusure e della navigazione (il pulsante di invio segnalazioni è disabilitato automaticamente).</td>
            </tr>
            <tr>
                <td>$(ImgIcon "icon_admin.png" 18) <strong>Amministratore</strong></td>
                <td>Coordinatori e Gestori Sistema 118</td>
                <td>Controllo totale: inserimento/modifica marker (con doppio clic o <strong>Coordinate Sessagesimali Nord/Est</strong>), <strong>Percorsi Speciali</strong>, <strong>News 118</strong>, approvazione segnalazioni, <strong>Gestione Utenti</strong> e sessione permanente senza timeout.</td>
            </tr>
        </tbody>
    </table>

    <!-- SEZIONE 2 -->
    <h2 class="section-title" id="sec-2">2. ACCESSO GATEKEEPER, SESSIONE SINGOLA E AUTO-USCITA 30 MINUTI</h2>
    <p>All'apertura dell'applicazione compare la schermata protetta <strong>Gatekeeper ("118 FERRARA &bull; DA CHI A L'App &ndash; Portale Riservato Operatori e Personale 118")</strong> nel nuovo tema Blu 118 &amp; Giallo. Nessun dato sensibile è visibile prima dell'autenticazione.</p>

    <div class="step-box">$(ImgIcon "icon_profilo.png" 16) <strong>PASSO 1 &ndash; Username o Email:</strong> Digita lo username assegnato (es. <code>mirabello1</code>, completato automaticamente in <code>@118fe.it</code>) oppure l'indirizzo email completo.</div>
    <div class="step-box">$(ImgIcon "icon_occhio.png" 16) <strong>PASSO 2 &ndash; Password e Verifica Visiva:</strong> Inserisci la password. Tocca l'icona dell'occhio a destra per mostrare in chiaro i caratteri digitati ed evitare errori su schermi touch.</div>
    <div class="step-box">$(ImgIcon "icon_lucchetto.png" 16) <strong>PASSO 3 &ndash; Accedi al Sistema 118:</strong> Premi il pulsante giallo/blu per sbloccare istantaneamente la mappa provinciale.</div>

    <div class="callout-new">
        <div class="callout-title">SICUREZZA ACCESSI OPERATORI (v3.9.28+): SESSIONE SINGOLA E AUTO-LOGOUT DOPO 30 MINUTI</div>
        Per proteggere gli account condivisi di postazione e garantire la massima sicurezza operativa:<br>
        &bull; <strong>1 Sola Sessione Attiva per Account Operatore:</strong> Se un account Operatore effettua l'accesso su un nuovo tablet o smartphone, l'eventuale sessione rimasta aperta su un altro dispositivo viene chiusa automaticamente.<br>
        &bull; <strong>Disconnessione Automatica dopo 30 Minuti di Inattività:</strong> In assenza di tocchi o interazioni sulla mappa per 30 minuti consecutivi (salvo quando è attiva la Modalità Guida Auto 118), la sessione Operatore si chiude in automatico liberando l'account. <em>(Gli account Amministratore sono esenti dal timeout per consentire il monitoraggio continuo in Centrale).</em>
    </div>

    <div class="item-line">$(ImgIcon "icon_chiave.png" 16) <strong>Primo Accesso (Cambio Password Obbligatorio):</strong> Se entri con una password provvisoria, si apre in automatico la finestra <em>"Primo Accesso: Imposta Password"</em>. Digita due volte la tua nuova password personale (minimo 6 caratteri) e premi <strong>Salva Password e Accedi</strong>.</div>
    <div class="item-line">$(ImgIcon "icon_cerca.png" 16) <strong>Password Dimenticata:</strong> Tocca <em>"Hai dimenticato la password?"</em> nella schermata iniziale, inserisci la tua email/username e premi <strong>Invia Link di Ripristino</strong>.</div>

    <!-- SEZIONE 3 -->
    <h2 class="section-title" id="sec-3">3. GUIDA RAPIDA AI TASTI COLORATI (VERDI, ROSSI E BLU)</h2>
    <table class="styled-table">
        <thead>
            <tr>
                <th style="width:13%; text-align:center;">Colore</th>
                <th style="width:30%;">Pulsante</th>
                <th style="width:22%;">Posizione</th>
                <th>Azione Immediata</th>
            </tr>
        </thead>
        <tbody>
            <tr><td class="center-cell"><span class="pill-verde">VERDE</span></td><td>$(ImgIcon "icon_risolto.png" 16) <strong>Segnala come risolto</strong></td><td>Popup Ostacolo</td><td>Comunica che il cantiere/incidente è terminato e la strada è riaperta</td></tr>
            <tr><td class="center-cell"><span class="pill-verde">VERDE</span></td><td>$(ImgIcon "icon_filtro_attivi.png" 16) <strong>Filtro Attivi</strong></td><td>Barra Filtri</td><td>Mostra sulla mappa solo le chiusure effettivamente attive adesso</td></tr>
            <tr><td class="center-cell"><span class="pill-verde">VERDE</span></td><td>$(ImgIcon "icon_spunta_verde.png" 16) <strong>Ho letto / Chiudi</strong></td><td>Popup News Urgenti</td><td>Conferma la lettura dell'avviso urgente prima dei 20 secondi</td></tr>
            <tr><td class="center-cell"><span class="pill-verde">VERDE</span></td><td>$(ImgIcon "icon_tasto_verde.png" 16) <strong>Inserisci / Riabilita</strong></td><td>Pannelli Admin</td><td>Approva una segnalazione su mappa oppure riattiva un utente sospeso</td></tr>
            <tr><td class="center-cell"><span class="pill-blu">AZZURRO</span></td><td>$(ImgIcon "icon_guida_auto.png" 16) <strong>Modalità Guida Auto 118</strong></td><td>Basso a destra mappa</td><td>Attiva il Co-pilota vocale GPS con avvisi automatici su CarPlay/Android Auto/Bluetooth</td></tr>
            <tr><td class="center-cell"><span class="pill-blu">AZZURRO</span></td><td>$(ImgIcon "icon_gmaps.png" 16) <strong>Google Maps / Waze / CarPlay</strong></td><td>Popup Via / Punto / Marker</td><td>Invia la destinazione a Google Maps, Waze o Mappe di Apple CarPlay</td></tr>
            <tr><td class="center-cell"><span class="pill-blu">AZZURRO</span></td><td>$(ImgIcon "icon_identifica.png" 16) <strong>Identifica Punto</strong></td><td>Basso a destra mappa</td><td>Tocca qualsiasi punto sulla mappa per ottenere via, coordinate DMS/decimali e nota</td></tr>
            <tr><td class="center-cell"><span class="pill-blu">AZZURRO</span></td><td>$(ImgIcon "icon_dms.png" 16) <strong>Nuovo Punto (DMS)</strong></td><td>Barra Filtri Admin</td><td>Crea un marker inserendo le coordinate in gradi sessagesimali Nord/Est</td></tr>
            <tr><td class="center-cell"><span class="pill-rosso">ROSSO</span></td><td>$(ImgIcon "icon_news_urgenti.png" 16) <strong>News Urgenti</strong></td><td>Barra in alto (PC/Mobile)</td><td>Apre le comunicazioni straordinarie attive della Centrale 118</td></tr>
            <tr><td class="center-cell"><span class="pill-rosso">ROSSO</span></td><td>$(ImgIcon "icon_cestino.png" 16) <strong>Cancella Punto / Tutti</strong></td><td>Popup Punto / Basso destra</td><td>Rimuove dalla mappa il singolo punto identificato oppure tutti i segnaposto</td></tr>
            <tr><td class="center-cell"><span class="pill-rosso">ROSSO</span></td><td>$(ImgIcon "icon_tasto_rosso.png" 16) <strong>Risolto / Rimuovi / Scarta</strong></td><td>Popup &amp; Pannelli Admin</td><td>Elimina definitivamente una chiusura o scarta una segnalazione non valida</td></tr>
            <tr><td class="center-cell"><span class="pill-rosso">ROSSO</span></td><td>$(ImgIcon "icon_disconnetti.png" 16) <strong>Esci / Disconnetti</strong></td><td>Header / Scheda Profilo</td><td>Chiude in sicurezza la sessione sul tablet o PC condiviso a fine turno</td></tr>
        </tbody>
    </table>

    <!-- SEZIONE 4 -->
    <h2 class="section-title" id="sec-4">4. REPERTORIO COMPLETO DELLE ICONE (MAPPA E COMANDI v3.9.36)</h2>

    <h3 class="sub-section-title">4.1 Icone delle Criticità Stradali sulla Mappa</h3>
    <table class="styled-table">
        <thead>
            <tr>
                <th style="width:11%; text-align:center;">Icona</th>
                <th style="width:29%;">Tipologia Criticità</th>
                <th>Significato Operativo per i Mezzi 118</th>
            </tr>
        </thead>
        <tbody>
            <tr><td class="center-cell">$(ImgIcon "icon_lavori.png" 26)</td><td><strong>Lavori in corso</strong></td><td>Cantiere stradale, scavi o riasfaltatura: carreggiata ristretta, rallentamenti o deviazioni locali.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_strada_chiusa.png" 26)</td><td><strong>Strada chiusa (Mano Sbarrata)</strong></td><td><strong>BLOCCO TOTALE INVALICABILE:</strong> strada fisicamente sbarrata, transito impossibile anche ai mezzi di soccorso.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_ponte.png" 26)</td><td><strong>Ponte interrotto</strong></td><td>Ponte chiuso o inagibile (Po, Reno, canali) per lavori strutturali, limiti di portata o piena idraulica.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_incidente.png" 26)</td><td><strong>Incidente stradale</strong></td><td>Sinistro stradale in atto con carreggiata ostruita, code e presenza di mezzi di soccorso / forze dell'ordine.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_mercato.png" 26)</td><td><strong>Mercato settimanale (MF + Carrello Rosso)</strong></td><td><strong>NUOVA ICONA v3.9.34:</strong> Sigla <strong>MF</strong> verde con carrello rosso. Indica vie e piazze occupate da banchi mercato nelle fasce ricorrenti programmate.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_semaforo.png" 26)</td><td><strong>Senso unico alternato</strong></td><td>Transito su corsia unica regolato da impianto semaforico mobile o movieri.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_sagra.png" 26)</td><td><strong>Sagra / Manifestazione</strong></td><td>Fiere paesane, eventi, stand gastronomici con chiusure serali/festive ed elevato afflusso pedonale.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_eliporto.png" 26)</td><td><strong>Elisoccorso / Eliporto (E)</strong></td><td><strong>NUOVA ICONA v3.9.33:</strong> Grande lettera <strong>E</strong> azzurra con elicottero rosso 118. Indica piazzola ed elisuperficie HEMS per atterraggio elicottero e rendez-vous.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_percorsi.png" 26)</td><td><strong>Percorsi ed Eventi Speciali</strong></td><td>Tracciati polilinea colorati (Rosso, Viola, Blu, Arancio, Verde, ecc.) per maratone, gare ciclistiche, cortei e processioni.</td></tr>
        </tbody>
    </table>

    <h3 class="sub-section-title">4.2 Pulsanti e Strumenti dell'Interfaccia</h3>
    <table class="styled-table">
        <thead>
            <tr>
                <th style="width:11%; text-align:center;">Icona</th>
                <th style="width:29%;">Pulsante / Funzione</th>
                <th>Descrizione e Utilizzo</th>
            </tr>
        </thead>
        <tbody>
            <tr><td class="center-cell">$(ImgIcon "icon_guida_auto.png" 24)</td><td><strong>Modalità Guida Auto 118 (NOVITÀ v3.9.36)</strong></td><td>Pulsante con l'auto in basso a destra: attiva il cruscotto di guida con velocità live, monitoraggio GPS degli ostacoli nel raggio scelto (300m–1,2km) e annunci vocali automatici sulle casse dell'auto.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_voce.png" 24)</td><td><strong>Tasto Voce (Cruscotto Guida)</strong></td><td>Ripete immediatamente l'ultimo avviso vocale sulle casse dell'auto (utile anche per testare subito il volume audio).</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_identifica.png" 24)</td><td><strong>Identifica un punto</strong></td><td>Pulsante segnaposto in basso a destra: tocca un punto qualsiasi sulla mappa per leggere via, coordinate <strong>Sessagesimali Nord/Est (DMS)</strong> e decimali, aggiungere una nota e avviare la navigazione.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_cestino.png" 24)</td><td><strong>Cancella punti identificati</strong></td><td>Compare sopra il pulsante Guida Auto quando ci sono punti identificati o cercati: li rimuove tutti con un solo tocco.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_gps.png" 24)</td><td><strong>Mirino GPS / Segui Mezzo</strong></td><td>Centra la mappa sull'ambulanza con punto blu pulsante e mantiene la mappa agganciata al mezzo durante la guida.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_cerca.png" 24)</td><td><strong>Cerca una via (Barra Compatta)</strong></td><td>Trova istantaneamente qualsiasi via o località provinciale piazzando un segnaposto con coordinate DMS e invio a Google Maps, Waze e CarPlay.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_gmaps.png" 24)</td><td><strong>Google Maps / Waze / CarPlay Mappe</strong></td><td>Presenti su ricerche vie, punti identificati, ostacoli e percorsi per inviare subito la destinazione al display dell'auto.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_dms.png" 24)</td><td><strong>Coordinate DMS Nord/Est (NOVITÀ v3.9.35)</strong></td><td>Visualizzazione e copia in formato Gradi, Primi e Secondi (<code>44° 50' 17.16" N, 11° 37' 11.28" E</code>) + creazione punti Admin da coordinate.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_news_urgenti.png" 24)</td><td><strong>News Urgenti (Rosso)</strong></td><td>Pulsante rosso visibile sia su PC che su Mobile con contatore avvisi straordinari 118 attivi.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_segnalazioni.png" 24)</td><td><strong>Segnalazioni</strong></td><td>Apre il modulo rapido per inviare un nuovo problema viabilistico riscontrato durante il turno.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_profilo.png" 24)</td><td><strong>Profilo &amp; Cambio Password</strong></td><td>Mostra nome postazione, ruolo, policy di sessione (1 accesso / 30 min), cambio password autonomo e pulsante di disconnessione.</td></tr>
        </tbody>
    </table>

    <!-- SEZIONE 5 -->
    <h2 class="section-title" id="sec-5">5. IDENTIFICAZIONE LIBERA PUNTI MAPPA E COORDINATE SESSAGESIMALI (DMS)</h2>
    <div class="callout-new">
        <div class="callout-title">DOPPIO FORMATO COORDINATE (DMS NORD/EST + DECIMALI) SU TUTTI I PUNTI E MARKER (v3.9.35)</div>
        Ogni punto identificato sulla mappa, via cercata o marker di criticità mostra ora in automatico sia le <strong>Coordinate Sessagesimali (Gradi ° Primi ' Secondi " Nord/Est)</strong> utilizzate nelle comunicazioni radio/aeronautiche 118 ed elisoccorso, sia le <strong>Coordinate Decimali</strong> standard, ciascuna con il proprio pulsante rapido <strong>Copia</strong>.
    </div>

    <div class="step-box">$(ImgIcon "icon_identifica.png" 16) <strong>1. Attiva il Segnaposto:</strong> Tocca il pulsante circolare con il <strong>Segnaposto</strong> in basso a destra. In alto appare il banner <em>"Tocca un punto qualsiasi sulla mappa per identificarlo"</em>.</div>
    <div class="step-box">$(ImgIcon "icon_mappa.png" 16) <strong>2. Tocca il Punto Desiderato:</strong> Tocca la mappa nel punto esatto (cancello secondario, strada bianca, argine, punto di rendez-vous): compare un badge con il nome della via rilevato e si apre la scheda completa.</div>
    <div class="step-box">$(ImgIcon "icon_dms.png" 16) <strong>3. Copia Coordinate DMS (Nord/Est) o Decimali:</strong> Nella scheda trovi entrambe le righe:<br>
        &bull; <strong>DMS (Nord/Est):</strong> es. <code>44° 50' 17.16" N, 11° 37' 11.28" E</code> con tasto $(ImgIcon "icon_copia.png" 14) <strong>Copia</strong> dedicato.<br>
        &bull; <strong>Decimali:</strong> es. <code>44.83810, 11.61980</code> con tasto $(ImgIcon "icon_copia.png" 14) <strong>Copia</strong> dedicato.</div>
    <div class="step-box">$(ImgIcon "icon_salva.png" 16) <strong>4. Personalizza Etichetta:</strong> Scrivi una nota nel campo <em>"Personalizza nome / nota punto"</em> (es. <em>"Cancello lato campo sportivo"</em>) e premi <strong>Salva</strong>: il badge sulla mappa si aggiorna istantaneamente.</div>
    <div class="step-box">$(ImgIcon "icon_cestino.png" 16) <strong>5. Cancella Singolo Punto o Tutti i Punti:</strong> Premi la <strong>&times;</strong> sul badge o <strong>Cancella punto</strong> nel popup per rimuoverne uno, oppure tocca il <strong>Cestino</strong> in basso a destra per ripulire tutta la mappa.</div>

    <!-- SEZIONE 6 -->
    <h2 class="section-title" id="sec-6">6. NOVITÀ v3.9.36: MODALITÀ GUIDA AUTO 118 ("ATTENZIONE 118"), VOCE IN CABINA E USO CON GOOGLE MAPS</h2>
    <div class="callout-new">
        <div class="callout-title">CO-PILOTA VOCALE GPS PER AMBULANZE ED EQUIPAGGI 118</div>
        La <strong>Modalità Guida Auto 118 ("Attenzione 118")</strong> è il co-pilota vocale GPS integrato che controlla in tempo reale la posizione del mezzo rispetto a tutte le criticità attive sulla mappa del 118 (strade chiuse, ponti interrotti, lavori, incidenti, mercati MF, sagre, tratte rosse e percorsi di eventi/manifestazioni).
    </div>

    <h3 class="sub-section-title">6.1 Cosa fa e come si usa la Modalità "Guida Auto 118"</h3>
    <div class="step-box">$(ImgIcon "icon_guida_auto.png" 18) <strong>1. Attivazione con un Tocco:</strong> Tocca il pulsante rotondo con l'<strong>Auto</strong> in basso a destra sulla mappa. In alto si apre il <strong>Cruscotto GUIDA AUTO 118</strong> con la velocità in <code>km/h</code> e lo stato della strada davanti al mezzo:<br>
        &bull; $(ImgIcon "icon_pallino_verde.png" 14) <strong>Verde:</strong> Nessun ostacolo nel raggio impostato.<br>
        &bull; $(ImgIcon "icon_pallino_arancio.png" 14) <strong>Arancione:</strong> Rallentamento nel raggio (lavori, mercato, senso unico alternato, sagra).<br>
        &bull; $(ImgIcon "icon_pallino_rosso.png" 14) <strong>Rosso:</strong> Blocco critico (Strada chiusa, Ponte interrotto, Incidente, Corteo/Gara) o ostacolo a meno di <code>180 m</code>.</div>
    <div class="step-box">$(ImgIcon "icon_notifiche.png" 18) <strong>2. Preavviso Vocale Automatico (300 m / 500 m / 800 m / 1,2 km):</strong> Appena il mezzo entra nel raggio selezionato dal menu a tendina (predefinito <strong>500 m</strong>), l'app emette un <strong>doppio bip di attenzione</strong> seguito dall'annuncio vocale in italiano:<br>
        <em>"Attenzione 118: Strada chiusa a 450 metri in Via Bologna. Chiusura per cantiere..."</em></div>
    <div class="step-box">$(ImgIcon "icon_strada_chiusa.png" 18) <strong>3. Secondo Avviso Ravvicinato (&le; 150 m) e Lettura News Urgenti:</strong> Se il mezzo continua ad avvicinarsi a una strada chiusa o ponte interrotto sotto i 150 metri, la voce ripete: <em>"Attenzione ravvicinata: Strada chiusa a 140 metri..."</em>. Inoltre, se la Centrale pubblica una <strong>Notizia Urgente 118</strong> durante la marcia, la voce la legge automaticamente per intero.</div>
    <div class="step-box">$(ImgIcon "icon_gps.png" 18) <strong>4. I Comandi Rapidi del Cruscotto Guida:</strong><br>
        &bull; $(ImgIcon "icon_voce.png" 15) <strong>Voce:</strong> ripete subito l'ultimo avviso vocale sulle casse dell'auto.<br>
        &bull; $(ImgIcon "icon_gps.png" 15) <strong>Segui:</strong> mantiene la mappa centrata sul mezzo (se sposti la mappa con il dito per guardare altrove, l'inseguimento va in pausa per 12 secondi e poi riprende da solo).<br>
        &bull; $(ImgIcon "icon_gmaps.png" 15) <strong>Auto:</strong> compare quando c'è un ostacolo vicino per mostrarlo sul navigatore.<br>
        &bull; $(ImgIcon "icon_tasto_rosso.png" 15) <strong>X (Chiudi):</strong> disattiva la Modalità Guida Auto 118. Finché la guida è attiva, lo schermo resta sempre acceso (<em>Wake Lock</em>) e non scatta il logout dei 30 minuti.</div>

    <h3 class="sub-section-title">6.2 Come far sentire forte e chiara la VOCE (Telefono, Bluetooth, CarPlay / Android Auto)</h3>
    <p>Per i blocchi di sicurezza dei sistemi Android e iOS (iPhone/iPad), l'audio vocale del browser si sblocca <strong>nel momento in cui tocchi fisicamente il pulsante Auto</strong> $(ImgIcon "icon_guida_auto.png" 16). Per sentire sempre la voce in cabina:</p>
    <div class="step-box">$(ImgIcon "icon_voce.png" 18) <strong>1. Alza il volume "Multimedia" (non solo la suoneria):</strong> La voce dell'app utilizza il canale <strong>Audio / Multimedia</strong>. Alza il volume del telefono/tablet o il volume dell'autoradio mentre l'app sta parlando.</div>
    <div class="step-box">$(ImgIcon "icon_guida_auto.png" 18) <strong>2. Collegamento Bluetooth, Android Auto o Apple CarPlay:</strong><br>
        &bull; L'app emette automaticamente un <strong>pre-bip di 160 millisecondi</strong> prima di parlare: questo serve a "svegliare" l'amplificatore Bluetooth/CarPlay dell'auto evitando che venga tagliata la prima parola (<em>"Attenzione 118..."</em>).<br>
        &bull; Se usi il collegamento <strong>Bluetooth semplice</strong> (senza schermata CarPlay/Android Auto), assicurati che l'autoradio del mezzo sia impostata sulla sorgente <strong>Media / Bluetooth Audio</strong> (se l'autoradio è lasciata su Radio FM normale, il Bluetooth semplice non commuta da solo).</div>
    <div class="step-box">$(ImgIcon "icon_spunta_verde.png" 18) <strong>3. Fai subito il Test col tasto "Voce":</strong> Appena attivi il pulsante $(ImgIcon "icon_guida_auto.png" 15) devi sentire la frase: <em>"Modalità guida 118 attivata. Preavviso impostato a 500 metri"</em>. Puoi premere in qualsiasi momento il tasto $(ImgIcon "icon_voce.png" 15) <strong>Voce</strong> nel cruscotto per fare una prova audio sulle casse del mezzo.</div>

    <h3 class="sub-section-title">6.3 Come usare "Guida Auto 118" insieme a GOOGLE MAPS</h3>
    <p><strong>Google Maps non conosce</strong> le chiusure interne del 118 Ferrara (mercati rionali, ordinanze comunali temporanee, cortei o ponti chiusi inseriti dall'Admin 118), mentre <strong>DA CHI A L'App</strong> sì. Ecco le due modalità corrette per usarle insieme:</p>

    <div class="callout">
        <div class="callout-title">MODALITÀ A &ndash; MEZZO CON DISPLAY CARPLAY / ANDROID AUTO (CONSIGLIATA)</div>
        <strong>1.</strong> Collega il telefono al mezzo (cavo USB o wireless CarPlay / Android Auto).<br>
        <strong>2.</strong> Su <strong>DA CHI A L'App</strong>: attiva il pulsante $(ImgIcon "icon_guida_auto.png" 15) <strong>Modalità Guida Auto 118</strong>, cerca la via del target (o tocca un punto sulla mappa) e premi $(ImgIcon "icon_gmaps.png" 15) <strong>Naviga con Google Maps</strong> (oppure $(ImgIcon "icon_waze.png" 15) <strong>Waze</strong> o $(ImgIcon "icon_carplay.png" 15) <strong>CarPlay Mappe</strong>).<br>
        <strong>3. Risultato ottimale:</strong> Sul <strong>display dell'auto</strong> segui la mappa e le svolte di <strong>Google Maps</strong>, mentre sullo schermo del <strong>telefono/tablet</strong> riporti in primo piano <strong>DA CHI A L'App</strong> con il cruscotto <strong>GUIDA AUTO 118</strong> attivo. In questo modo sentirai sulle casse dell'auto <strong>sia</strong> le indicazioni di Google Maps, <strong>sia</strong> gli avvisi vocali <em>"Attenzione 118: Strada chiusa a 500 metri"</em> se Google Maps tenta di farti passare su una strada bloccata!
    </div>

    <div class="callout-warn">
        <div class="callout-title">MODALITÀ B &ndash; SINGOLO TABLET O TELEFONO SENZA CARPLAY (SCHERMO DIVISO O FINESTRA FLOTTANTE)</div>
        <strong>Nota tecnica importante:</strong> Su smartphone e tablet, se chiudi o metti completamente in secondo piano il browser web, dopo alcuni minuti il sistema operativo blocca il GPS della pagina web.<br>
        &bull; <strong>Su Tablet Android (Schermo Diviso / Split Screen):</strong> Affianca <strong>Google Maps</strong> su metà schermo e <strong>DA CHI A L'App</strong> (in Modalità Guida $(ImgIcon "icon_guida_auto.png" 14)) sull'altra metà: entrambe restano sempre attive e parlano insieme.<br>
        &bull; <strong>Su Singolo Schermo:</strong> Avvia prima la destinazione con $(ImgIcon "icon_gmaps.png" 14) <strong>Naviga con Google Maps</strong>, poi riporta in primo piano <strong>DA CHI A L'App</strong> con $(ImgIcon "icon_guida_auto.png" 14) <strong>GUIDA AUTO 118</strong> attiva: Google Maps continuerà a darti la voce guida in sottofondo (e il riquadro flottante su Android), mentre DA CHI A L'App manterrà attivo il radar vocale degli ostacoli 118!
    </div>

    <!-- SEZIONE 7 -->
    <h2 class="section-title" id="sec-7">7. COME INVIARE UNA SEGNALAZIONE E SEGNALARE "STRADA LIBERA"</h2>
    <p>Gli utenti con profilo <strong>Operatore 118</strong> e <strong>Forze di Polizia / VVF</strong> possono inviare una segnalazione dal campo in meno di 30 secondi:</p>
    <div class="step-box">$(ImgIcon "icon_segnalazioni.png" 16) <strong>PASSO 1:</strong> Premi il pulsante arancione <strong>Segnalazioni</strong> nella barra superiore.</div>
    <div class="step-box">$(ImgIcon "icon_gps.png" 16) <strong>PASSO 2:</strong> Indica il luogo scegliendo <strong>Posizione attuale (GPS)</strong>, <strong>Scegli sulla mappa</strong> oppure cercando il nome della via (vengono mostrate subito anche le coordinate sessagesimali Nord/Est).</div>
    <div class="step-box">$(ImgIcon "icon_lavori.png" 16) <strong>PASSO 3:</strong> Seleziona il tipo di criticità (<em>Lavori, Chiusa, Ponte, Incidente, Mercato MF, Senso unico alternato, Sagra, Elisoccorso E</em>).</div>
    <div class="step-box">$(ImgIcon "icon_profilo.png" 16) <strong>PASSO 4:</strong> Inserisci eventuali note operative, il tuo <strong>Nome/Sigla Mezzo</strong> (obbligatorio) e facoltativamente un recapito telefonico, quindi premi <strong>Invia Segnalazione</strong>.</div>
    <div class="item-line">$(ImgIcon "icon_risolto.png" 16) <strong>Segnalare Strada Riaperta ("Segnala come risolto"):</strong> Se passando sul posto verifichi che un cantiere o incidente presente in mappa è stato rimosso, tocca l'icona dell'ostacolo e premi il tasto verde <strong>Segnala come risolto</strong> per avvisare subito l'Amministratore.</div>

    <!-- SEZIONE 8 -->
    <h2 class="section-title" id="sec-8">8. NOTIZIE URGENTI 118, ALLARMI SONORI, LETTURA VOCALE, PUSH E TELEGRAM</h2>
    <div class="item-line">$(ImgIcon "icon_news_urgenti.png" 16) <strong>Flash News 20s all'Apertura:</strong> In presenza di comunicazioni straordinarie attive (fino a 3 contemporanee), all'avvio si apre automaticamente il pannello rosso con conto alla rovescia di 20 secondi (chiudibile subito con <strong>Ho letto / Chiudi</strong>).</div>
    <div class="item-line">$(ImgIcon "icon_news_urgenti.png" 16) <strong>Allarme Bitonale + Lampeggio Emergenza 10s + Lettura Vocale in Guida:</strong> Quando la Centrale pubblica una nuova urgenza, i dispositivi connessi emettono un avviso acustico bitonale 118 con lampeggio rosso/nero di 10s e, se la <em>Modalità Guida Auto 118</em> è attiva, il testo viene letto ad alta voce sulle casse del mezzo.</div>
    <div class="item-line">$(ImgIcon "icon_news_urgenti.png" 16) <strong>Pulsante Rosso "News Urgenti":</strong> Sempre disponibile nella barra superiore sia su versione PC che Mobile per rileggere in qualsiasi momento gli avvisi attivi.</div>
    <div class="item-line">$(ImgIcon "icon_telegram.png" 16) <strong>Notifiche Push PWA &amp; Bot Telegram (@viabilita118_bot):</strong> Accettando il banner <em>"Ricevi allarmi urgenti 118"</em> e seguendo il canale Telegram dedicato, gli avvisi arrivano in tempo reale anche a schermo spento o applicazione chiusa.</div>

    <!-- SEZIONE 9 -->
    <h2 class="section-title" id="sec-9">9. MODULO AMMINISTRATORI DI SISTEMA (PANNELLO ADMIN)</h2>
    <h3 class="sub-section-title">9.1 Inserimento Marker con Doppio Clic o Coordinate Sessagesimali Nord/Est (NOVITÀ v3.9.35)</h3>
    <div class="item-line">$(ImgIcon "icon_dms.png" 16) <strong>Creazione Punto da Coordinate Sessagesimali (Pulsante "+ Nuovo Punto"):</strong> Nella barra filtri Admin è disponibile il nuovo tasto <strong>+ Nuovo Punto</strong>. Aprendo la maschera <em>Nuova Segnalazione (Admin)</em>, la <strong>Sezione 2: Coordinate Sessagesimali (Nord / Est)</strong> permette di:<br>
        &bull; Digitare separatamente <strong>Gradi (°), Primi (') e Secondi (")</strong> per Latitudine <strong>Nord (N)</strong> e Longitudine <strong>Est (E)</strong>.<br>
        &bull; Oppure incollare direttamente una stringa completa nel campo $(ImgIcon "icon_copia.png" 14) <strong>Incolla rapido</strong> (es. <code>44° 50' 17.2" N, 11° 37' 11.3" E</code>).<br>
        &bull; Premere <strong>Rileva via</strong> per individuare automaticamente il nome della strada dalle coordinate inserite e posizionare il marker con precisione assoluta.</div>
    <div class="item-line">$(ImgIcon "icon_admin.png" 16) <strong>Doppio Clic su Mappa e Programmazione Temporale:</strong> Facendo doppio clic su un punto della mappa, i campi sessagesimali Nord/Est e il nome della via si compilano da soli. L'Admin può scegliere tra <strong>Sempre Attivo</strong>, <strong>Finestra Temporale</strong> (data/ora inizio e fine automatica) e <strong>Ricorrente</strong> (giorni della settimana + fascia oraria, ideale per i mercati MF).</div>
    <div class="item-line">$(ImgIcon "icon_filtro_attivi.png" 16) <strong>Barra Filtri con Contatori:</strong> Filtra istantaneamente i marker <strong>Attivi</strong>, <strong>Programmati</strong>, <strong>Scaduti</strong> o <strong>Tutti</strong>. Quando due o più marker chiusi insistono sulla stessa via, il sistema evidenzia automaticamente la tratta stradale interessata.</div>

    <h3 class="sub-section-title">9.2 Percorsi ed Eventi Speciali (Incluso Colore Rosso Intenso)</h3>
    <div class="item-line">$(ImgIcon "icon_percorsi.png" 16) <strong>Tracciamento Punto-Punto:</strong> Dal pulsante <strong>Percorsi &rarr; Traccia Nuovo Percorso sulla Mappa</strong>, tocca i vertici lungo le vie interessate da gare podistiche, gare ciclistiche, cortei, sfilate o processioni (con tasti <em>Annulla punto</em>, <em>Pulisci</em> e calcolo automatico dei km).</div>
    <div class="item-line">$(ImgIcon "icon_salva.png" 16) <strong>Palette Colori Completa:</strong> Include <strong>Rosso Intenso (#ef4444)</strong> per evidenziare chiusure di interi tracciati stradali, Viola Elettrico, Blu, Arancione, Giallo, Verde, Fucsia, Ciano, selettore colore personalizzato, spessore (4&ndash;11px), linea continua/tratteggiata/puntinata e visibilità manuale o programmata a orario. Tutti i percorsi attivi vengono inoltre monitorati dal Co-pilota vocale in Modalità Guida Auto 118.</div>

    <h3 class="sub-section-title">9.3 Moderazione Segnalazioni, News 118 e Gestione Utenti</h3>
    <div class="item-line">$(ImgIcon "icon_spunta_verde.png" 16) <strong>Revisione Segnalazioni:</strong> Dal pulsante <strong>Segnalazioni</strong> con badge contatore, l'Admin può centrare l'anteprima su mappa (<em>Mostra su Mappa</em>), pubblicarla con un clic (<em>Inserisci nella Mappa</em>) o eliminarla (<em>Scarta</em>).</div>
    <div class="item-line">$(ImgIcon "icon_gestione_utenti.png" 16) <strong>Gestione Utenti Avanzata:</strong> Creazione rapida account con scelta ruolo (<em>Operatore 118</em>, <em>Forze di Polizia / VVF</em>, <em>Altro Ente</em>, <em>Amministratore</em>), generatore password sicura (<strong>Genera</strong>), copia credenziali pronta per WhatsApp (<strong>Copia</strong>), reset manuale password, sospensione istantanea (<strong>Disabilita / Riabilita</strong>) e <strong>riutilizzo automatico dell'email</strong> anche per account precedentemente eliminati.</div>

    <!-- SEZIONE 10 -->
    <h2 class="section-title" id="sec-10">10. SCHEDA RAPIDA DA CRUSCOTTO &amp; RISOLUZIONE PROBLEMI (FAQ)</h2>
    <table class="styled-table">
        <thead>
            <tr>
                <th style="width:10%; text-align:center;">Step</th>
                <th style="width:26%;">Situazione a Bordo</th>
                <th>Azione Rapida Consigliata</th>
            </tr>
        </thead>
        <tbody>
            <tr><td class="center-cell">$(ImgIcon "icon_lucchetto.png" 20)</td><td><strong>1. Inizio Turno</strong></td><td>Apri <strong>DA CHI A L'App</strong> dalla Home, accedi, leggi eventuali Flash News 20s e premi il <strong>Mirino GPS</strong>.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_guida_auto.png" 20)</td><td><strong>2. Partenza in Missione</strong></td><td>Attiva il tasto <strong>Modalità Guida Auto 118</strong> per ricevere gli avvisi vocali automatici sulle casse dell'auto (CarPlay / Android Auto / Bluetooth).</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_identifica.png" 20)</td><td><strong>3. Verifica Target / Coordinate</strong></td><td>Cerca la via o usa il <strong>Segnaposto</strong> per leggere le coordinate <strong>DMS Nord/Est</strong> e avvia <strong>Google Maps, Waze o CarPlay Mappe</strong>.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_segnalazioni.png" 20)</td><td><strong>4. Nuovo Ostacolo / Risolto</strong></td><td>Usa <strong>Segnalazioni &rarr; Posizione attuale (GPS)</strong> per segnalare un blocco, oppure tocca un marker e premi <strong>Segnala come risolto</strong> se la strada è riaperta.</td></tr>
            <tr><td class="center-cell">$(ImgIcon "icon_disconnetti.png" 20)</td><td><strong>5. Fine Turno / Sicurezza</strong></td><td>Premi <strong>Esci</strong> a fine turno (ricorda che per gli Operatori è attiva la chiusura automatica dopo 30 minuti di inattività).</td></tr>
        </tbody>
    </table>

    <div class="item-line">$(ImgIcon "icon_voce.png" 16) <strong>Non senti la voce della Modalità Guida Auto 118 sulle casse del mezzo?</strong> Verifica che il volume multimediale/telefono di CarPlay, Android Auto o Bluetooth sia alzato e premi il tasto <strong>Voce</strong> nella barra in alto per eseguire un test immediato.</div>
    <div class="item-line">$(ImgIcon "icon_gps.png" 16) <strong>Il GPS non centra la posizione?</strong> Verifica che la geolocalizzazione del tablet/telefono sia attiva e che Chrome/Safari abbia il permesso "Posizione: Consenti" per <code>viabilita118fe.vercel.app</code>.</div>
    <div class="item-line">$(ImgIcon "icon_filtro_attivi.png" 16) <strong>Assenza temporanea di rete cellulare?</strong> L'applicazione mantiene in cache locale marker, percorsi e notizie già scaricati e si riallinea automaticamente appena torna il segnale dati.</div>

    <div class="footer-note">
        Servizio Sanitario 118 Ferrara &bull; <strong>DA CHI A L'App v3.9.36</strong> &bull; Manuale Operativo Ufficiale (Edizione Novembre 2026)
    </div>

</div>
</body>
</html>
"@
}

function Build-DriveGuideSynthesisHtml([bool]$forWord = $true) {
    function ImgIcon([string]$name, [int]$px = 20) {
        if ($forWord) {
            if ($iconsPaths.ContainsKey($name)) {
                $u = ([System.Uri]$iconsPaths[$name]).AbsoluteUri
                return "<img src='$u' width='$px' height='$px' style='vertical-align:middle;' alt='' />"
            }
        } else {
            if ($iconsB64.ContainsKey($name)) {
                $src = $iconsB64[$name]
                return "<img src='$src' width='$px' height='$px' style='vertical-align:middle;' alt='' />"
            }
        }
        return ""
    }
    $lu = ([System.Uri]$logoFile).AbsoluteUri
    return @"
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <title>Guida Rapida - Modalità Attenzione Guida 118, Voce e Google Maps</title>
    <style>
        body { font-family: 'Segoe UI', Calibri, Arial, sans-serif; color: #0f172a; line-height: 1.5; font-size: 10.5pt; }
        h1 { color: #0f172a; font-size: 16pt; margin-bottom: 4px; }
        h2 { color: #2563eb; font-size: 12.5pt; border-bottom: 2px solid #2563eb; padding-bottom: 3px; margin-top: 18px; }
        .box { background: #f8fafc; border: 1px solid #cbd5e1; border-left: 4px solid #2563eb; padding: 9px 12px; margin-bottom: 8px; }
        .callout { background: #eff6ff; border: 1px solid #bfdbfe; border-left: 5px solid #2563eb; padding: 10px 14px; margin: 10px 0; }
        .warn { background: #fffbeb; border: 1px solid #fde68a; border-left: 5px solid #d97706; padding: 10px 14px; margin: 10px 0; }
    </style>
</head>
<body>
    <div style="text-align:center; border-bottom:3px solid #2563eb; padding-bottom:12px; margin-bottom:14px;">
        <img src='$lu' width='125' height='76' alt='Logo 118' /><br/>
        <h1>SINTESI OPERATIVA: MODALITÀ "ATTENZIONE GUIDA 118"</h1>
        <div style="color:#dc2626; font-weight:bold; font-size:11pt;">DA CHI A L'App v3.9.36 &bull; Uso con Google Maps e Attivazione Voce in Cabina</div>
    </div>

    <h2>1. Cos'è e come funziona la Modalità "Guida Auto 118"</h2>
    <p>La $(ImgIcon "icon_guida_auto.png" 20) <strong>Modalità Guida Auto 118 ("Attenzione 118")</strong> è il co-pilota vocale GPS integrato nell'app che controlla in tempo reale la posizione del mezzo rispetto a tutte le criticità attive sulla mappa del 118 (strade chiuse $(ImgIcon "icon_strada_chiusa.png" 18), ponti interrotti $(ImgIcon "icon_ponte.png" 18), lavori $(ImgIcon "icon_lavori.png" 18), incidenti $(ImgIcon "icon_incidente.png" 18), mercati $(ImgIcon "icon_mercato.png" 18), sagre $(ImgIcon "icon_sagra.png" 18), semafori $(ImgIcon "icon_semaforo.png" 18) e percorsi eventi $(ImgIcon "icon_percorsi.png" 18)).</p>

    <div class="box">$(ImgIcon "icon_guida_auto.png" 18) <strong>Come si attiva:</strong> Tocca il pulsante rotondo con l'<strong>Auto</strong> in basso a destra sulla mappa. Si apre in alto il <strong>Cruscotto GUIDA AUTO 118</strong> con la velocità in <code>km/h</code> e il semaforo di stato:<br/>
        &bull; $(ImgIcon "icon_pallino_verde.png" 14) <strong>Verde:</strong> Nessun ostacolo nel raggio impostato.<br/>
        &bull; $(ImgIcon "icon_pallino_arancio.png" 14) <strong>Arancione:</strong> Rallentamento nel raggio (lavori, mercato, senso unico alternato, sagra).<br/>
        &bull; $(ImgIcon "icon_pallino_rosso.png" 14) <strong>Rosso:</strong> Blocco critico (Strada chiusa, Ponte interrotto, Incidente, Corteo/Gara) o ostacolo a meno di 180 metri.
    </div>
    <div class="box">$(ImgIcon "icon_notifiche.png" 18) <strong>Preavviso Vocale Automatico:</strong> Scegliendo il raggio dal menu a tendina (<strong>300 m</strong>, <strong>500 m</strong> predefinito, <strong>800 m</strong> o <strong>1,2 km</strong>), appena il mezzo entra nel raggio dell'ostacolo emette un doppio bip seguito dall'annuncio vocale:<br/>
        <em>"Attenzione 118: Strada chiusa a 450 metri in Via Bologna..."</em>
    </div>
    <div class="box">$(ImgIcon "icon_strada_chiusa.png" 18) <strong>Secondo Avviso Ravvicinato (&le; 150 m) e News Urgenti:</strong> A meno di 150 metri da una strada chiusa o ponte interrotto ripete <em>"Attenzione ravvicinata..."</em>. Inoltre legge automaticamente ad alta voce le $(ImgIcon "icon_news_urgenti.png" 16) <strong>Notizie Urgenti 118</strong> emesse dalla Centrale.</div>
    <div class="box">$(ImgIcon "icon_gps.png" 18) <strong>Tasti rapidi del Cruscotto:</strong> $(ImgIcon "icon_voce.png" 16) <strong>Voce</strong> (ripete l'ultimo avviso), $(ImgIcon "icon_gps.png" 16) <strong>Segui</strong> (mantiene la mappa centrata sul mezzo), $(ImgIcon "icon_gmaps.png" 16) <strong>Auto</strong> (apre l'ostacolo sul navigatore) e $(ImgIcon "icon_tasto_rosso.png" 16) <strong>X</strong> (chiude la modalità guida).</div>

    <h2>2. Come far sentire la VOCE (Telefono, Bluetooth, CarPlay / Android Auto)</h2>
    <div class="box">$(ImgIcon "icon_voce.png" 18) <strong>1. Alza il volume "Multimedia":</strong> La voce usa il canale <strong>Audio / Multimedia</strong> del telefono o tablet. Alza il volume mentre l'app parla.</div>
    <div class="box">$(ImgIcon "icon_guida_auto.png" 18) <strong>2. Collegamento Bluetooth, Android Auto o Apple CarPlay:</strong> L'app emette un <strong>pre-bip di 160 millisecondi</strong> che risveglia le casse dell'auto così non viene mai tagliata la prima parola. Se usi il Bluetooth semplice (senza CarPlay/Android Auto), seleziona sull'autoradio la sorgente <strong>Media / Bluetooth Audio</strong>.</div>
    <div class="box">$(ImgIcon "icon_spunta_verde.png" 18) <strong>3. Test immediato col tasto "Voce":</strong> Appena tocchi $(ImgIcon "icon_guida_auto.png" 16) senti subito <em>"Modalità guida 118 attivata"</em>. In ogni momento puoi toccare $(ImgIcon "icon_voce.png" 16) <strong>Voce</strong> per provare l'audio sulle casse.</div>

    <h2>3. Come usarla correttamente insieme a GOOGLE MAPS</h2>
    <p>Google Maps non conosce le chiusure interne del 118 Ferrara (mercati rionali, ordinanze temporanee, cortei o ponti chiusi inseriti dall'Admin 118), mentre <strong>DA CHI A L'App</strong> sì.</p>

    <div class="callout">
        <strong>MODALITÀ A &ndash; Mezzo con Display CarPlay / Android Auto (Consigliata):</strong><br/>
        <strong>1.</strong> Collega il telefono al mezzo via cavo USB o wireless.<br/>
        <strong>2.</strong> Su <strong>DA CHI A L'App</strong>: attiva $(ImgIcon "icon_guida_auto.png" 16) <strong>Guida Auto 118</strong>, cerca la via del target e premi $(ImgIcon "icon_gmaps.png" 16) <strong>Naviga con Google Maps</strong> (oppure $(ImgIcon "icon_waze.png" 16) <strong>Waze</strong> / $(ImgIcon "icon_carplay.png" 16) <strong>CarPlay Mappe</strong>).<br/>
        <strong>3. Risultato:</strong> Sul <strong>display dell'auto</strong> vedi il percorso di Google Maps, mentre sullo schermo del <strong>telefono/tablet</strong> lasci aperta in primo piano <strong>DA CHI A L'App</strong> con il cruscotto <strong>GUIDA AUTO 118</strong> acceso: sentirai sulle casse dell'auto sia le svolte di Google Maps, sia gli avvisi vocali <em>"Attenzione 118: Strada chiusa..."</em>!
    </div>

    <div class="warn">
        <strong>MODALITÀ B &ndash; Singolo Tablet o Telefono senza CarPlay:</strong><br/>
        &bull; <strong>Su Tablet Android (Schermo Diviso):</strong> Affianca Google Maps su metà schermo e DA CHI A L'App (con $(ImgIcon "icon_guida_auto.png" 15) attiva) sull'altra metà.<br/>
        &bull; <strong>Su Singolo Schermo:</strong> Avvia prima il percorso con $(ImgIcon "icon_gmaps.png" 15) <strong>Naviga con Google Maps</strong>, poi riporta in primo piano <strong>DA CHI A L'App</strong> con $(ImgIcon "icon_guida_auto.png" 15) <strong>GUIDA AUTO 118</strong> attiva (Google Maps continuerà a dare la voce in sottofondo mentre DA CHI A L'App mantiene attivo il radar vocale degli ostacoli).
    </div>
</body>
</html>
"@
}

Write-Host "[1/4] Generazione HTML Standalone v3.9.36..."
$htmlWeb = Build-ManualHtml -forWord:$false

$htmlDesktop1 = [string](Join-Path $desktopDir "Manuale_Uso_Viabilita_118_Ferrara.html")
$pdfDesktop1  = [string](Join-Path $desktopDir "Manuale_Uso_Viabilita_118_Ferrara.pdf")
$docxDesktop1 = [string](Join-Path $desktopDir "Manuale_Uso_Viabilita_118_Ferrara.docx")
$pdfDesktopNamed  = [string](Join-Path $desktopDir "Manuale Operativo - DA CHI A L'App v3.9.36 - Viabilità 118 Ferrara.pdf")
$docxDesktopNamed = [string](Join-Path $desktopDir "Manuale Operativo - DA CHI A L'App v3.9.36 - Viabilità 118 Ferrara.docx")
$docxSintesiDesktop = [string](Join-Path $desktopDir "Sintesi_Attenzione_Guida_118_e_Google_Maps.docx")

$htmlLocal = [string](Join-Path $PSScriptRoot "Manuale_Uso_Viabilita_118_Ferrara.html")
$pdfLocal  = [string](Join-Path $PSScriptRoot "Manuale_Uso_Viabilita_118_Ferrara.pdf")
$docxLocal = [string](Join-Path $PSScriptRoot "Manuale_Uso_Viabilita_118_Ferrara.docx")

[System.IO.File]::WriteAllText($htmlLocal, $htmlWeb, [System.Text.Encoding]::UTF8)
[System.IO.File]::WriteAllText($htmlDesktop1, $htmlWeb, [System.Text.Encoding]::UTF8)
Write-Host "  -> HTML pronto su Desktop in $($sw.ElapsedMilliseconds) ms"

# [2/4] Generazione PDF tramite Edge Headless con profilo isolato (non si blocca mai se Edge è già aperto)
Write-Host "[2/4] Generazione PDF ad alta definizione..."
$browserExe = @(
    "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe",
    "C:\Program Files\Microsoft\Edge\Application\msedge.exe",
    "C:\Program Files\Google\Chrome\Application\chrome.exe",
    "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1

if ($browserExe) {
    $fileUri = ([System.Uri]$htmlLocal).AbsoluteUri
    $tmpEdgeProfile = Join-Path $env:TEMP "edge_pdf_118_$(Get-Random)"
    $proc = Start-Process -FilePath $browserExe -ArgumentList @(
        "--headless",
        "--disable-gpu",
        "--no-pdf-header-footer",
        "--user-data-dir=`"$tmpEdgeProfile`"",
        "--print-to-pdf=`"$pdfLocal`"",
        "`"$fileUri`""
    ) -PassThru -WindowStyle Hidden
    if ($proc.WaitForExit(15000) -and (Test-Path $pdfLocal)) {
        Copy-Item $pdfLocal $pdfDesktop1 -Force
        Copy-Item $pdfLocal $pdfDesktopNamed -Force
        Write-Host "  -> PDF pronto su Desktop in $($sw.ElapsedMilliseconds) ms"
    }
    Remove-Item $tmpEdgeProfile -Recurse -Force -ErrorAction SilentlyContinue
}

# [3/4] Generazione DOCX 100% Nativo Word 2010 con tutte le icone PNG incorporate in word/media/
Write-Host "[3/4] Generazione DOCX Word 2010 con icone PNG incorporate..."
$tempWordHtml = [string](Join-Path $env:TEMP "manuale_118_w2010_src.html")
$tempSintesiHtml = [string](Join-Path $env:TEMP "sintesi_118_w2010_src.html")

$htmlForWord = Build-ManualHtml -forWord:$true
$htmlSintesiWord = Build-DriveGuideSynthesisHtml -forWord:$true

[System.IO.File]::WriteAllText($tempWordHtml, $htmlForWord, [System.Text.Encoding]::UTF8)
[System.IO.File]::WriteAllText($tempSintesiHtml, $htmlSintesiWord, [System.Text.Encoding]::UTF8)

$word = $null
try {
    $word = New-Object -ComObject Word.Application
    $word.Visible = $false
    $word.DisplayAlerts = 0

    # A) Manuale Completo v3.9.36
    $doc = $word.Documents.Open($tempWordHtml, $false, $true)
    $doc.PageSetup.PaperSize = 7 # A4
    $doc.PageSetup.TopMargin = 36
    $doc.PageSetup.BottomMargin = 36
    $doc.PageSetup.LeftMargin = 38
    $doc.PageSetup.RightMargin = 38

    $countShapes = $doc.InlineShapes.Count
    for ($i = 1; $i -le $countShapes; $i++) {
        try {
            $sh = $doc.InlineShapes.Item($i)
            if ($sh.LinkFormat -ne $null) {
                $sh.LinkFormat.SavePictureWithDocument = $true
                $sh.LinkFormat.BreakLink()
            }
        } catch {}
    }

    if (Test-Path $docxLocal) { Remove-Item $docxLocal -Force -ErrorAction SilentlyContinue }
    $doc.SaveAs2($docxLocal, 16)
    $doc.Close(0)

    Copy-Item $docxLocal $docxDesktop1 -Force
    Copy-Item $docxLocal $docxDesktopNamed -Force
    Write-Host "  -> Manuale DOCX Word 2010 ($countShapes icone PNG incorporate) pronto su Desktop!"

    # B) Scheda Sintesi "Attenzione Guida 118 + Google Maps + Voce" per Word 2010
    $doc2 = $word.Documents.Open($tempSintesiHtml, $false, $true)
    $doc2.PageSetup.PaperSize = 7 # A4
    $doc2.PageSetup.TopMargin = 36
    $doc2.PageSetup.BottomMargin = 36
    $doc2.PageSetup.LeftMargin = 38
    $doc2.PageSetup.RightMargin = 38

    $countShapes2 = $doc2.InlineShapes.Count
    for ($j = 1; $j -le $countShapes2; $j++) {
        try {
            $sh2 = $doc2.InlineShapes.Item($j)
            if ($sh2.LinkFormat -ne $null) {
                $sh2.LinkFormat.SavePictureWithDocument = $true
                $sh2.LinkFormat.BreakLink()
            }
        } catch {}
    }

    if (Test-Path $docxSintesiDesktop) { Remove-Item $docxSintesiDesktop -Force -ErrorAction SilentlyContinue }
    $doc2.SaveAs2($docxSintesiDesktop, 16)
    $doc2.Close(0)
    Write-Host "  -> Sintesi Guida 118 DOCX Word 2010 ($countShapes2 icone PNG incorporate) pronta su Desktop!"

    $word.Quit(0)
    $word = $null
} catch {
    Write-Warning "Avviso generazione Word DOCX: $_"
} finally {
    if ($word) {
        try { $word.Quit(0) } catch {}
        [System.Runtime.Interopservices.Marshal]::ReleaseComObject($word) | Out-Null
    }
    Remove-Item $tempWordHtml, $tempSintesiHtml -Force -ErrorAction SilentlyContinue
}

$sw.Stop()
Write-Host "COMPLETATO IN $([math]::Round($sw.Elapsed.TotalSeconds, 2)) SECONDI!"
Get-Item $pdfDesktop1, $pdfDesktopNamed, $docxDesktop1, $docxDesktopNamed, $docxSintesiDesktop, $htmlDesktop1 -ErrorAction SilentlyContinue | Select-Object Name, Length, LastWriteTime
