# Script per generare le icone ad alta risoluzione (PNG compatibili con Word 2010 e PDF)
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
Add-Type -AssemblyName System.Drawing

$iconsDir = Join-Path $PSScriptRoot "icons_manuale"
if (-not (Test-Path $iconsDir)) {
    New-Item -ItemType Directory -Path $iconsDir -Force | Out-Null
}

function New-Canvas([int]$size = 64) {
    $bmp = New-Object System.Drawing.Bitmap($size, $size)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
    $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
    $g.Clear([System.Drawing.Color]::Transparent)
    return @{ Bitmap = $bmp; Graphics = $g }
}

function Save-Icon($c, [string]$name) {
    $filePath = Join-Path $iconsDir "$name.png"
    $c.Bitmap.Save($filePath, [System.Drawing.Imaging.ImageFormat]::Png)
    $c.Graphics.Dispose()
    $c.Bitmap.Dispose()
    Write-Host "Generata icona: $name.png"
}

# 1. LAVORI IN CORSO (Cartello cantiere / barriera strisce bianche e rosse)
$c = New-Canvas 64
$g = $c.Graphics
# Cartello triangolare giallo con bordo rosso
$pts = @(
    (New-Object System.Drawing.PointF(32, 6)),
    (New-Object System.Drawing.PointF(58, 54)),
    (New-Object System.Drawing.PointF(6, 54))
)
$brushBg = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(254, 240, 138)) # Giallo chiaro
$penBorder = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(220, 38, 38), 5.5) # Bordo rosso
$g.FillPolygon($brushBg, $pts)
$g.DrawPolygon($penBorder, $pts)
# Simbolo cantiere / omino con pala (stilizzato nero)
$penBlack = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(30, 41, 59), 3)
$brushBlack = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(30, 41, 59))
$g.FillEllipse($brushBlack, 30, 20, 6, 6) # Testa
$g.DrawLine($penBlack, 33, 26, 30, 38) # Busto
$g.DrawLine($penBlack, 30, 38, 22, 50) # Gamba 1
$g.DrawLine($penBlack, 30, 38, 36, 50) # Gamba 2
$g.DrawLine($penBlack, 32, 30, 42, 34) # Braccio
$g.DrawLine($penBlack, 42, 28, 45, 46) # Manico pala
$g.FillPolygon($brushBlack, @((New-Object System.Drawing.PointF(43,44)), (New-Object System.Drawing.PointF(49,46)), (New-Object System.Drawing.PointF(45,51))))
Save-Icon $c "icon_lavori"

# 2. STRADA CHIUSA (Cerchio bianco, bordo rosso, mano nera, sbarra rossa diagonale)
$c = New-Canvas 64
$g = $c.Graphics
$brushWhite = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$penRed = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(239, 68, 68), 5)
$g.FillEllipse($brushWhite, 6, 6, 52, 52)
$g.DrawEllipse($penRed, 6, 6, 52, 52)
# Sagoma mano scura (4 dita + palmo)
$brushDark = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(30, 41, 59))
$g.FillRectangle($brushDark, 25, 20, 3.5, 12) # Dito 1
$g.FillRectangle($brushDark, 29.5, 17, 3.5, 15) # Dito 2 (medio)
$g.FillRectangle($brushDark, 34, 18, 3.5, 14) # Dito 3
$g.FillRectangle($brushDark, 38.5, 22, 3.5, 10) # Dito 4
$g.FillRectangle($brushDark, 25, 29, 17, 12) # Palmo
$g.FillEllipse($brushDark, 25, 34, 17, 10) # Base palmo
# Sbarra diagonale rossa di divieto
$penBar = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(239, 68, 68), 5)
$penBar.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penBar.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawLine($penBar, 14, 14, 50, 50)
Save-Icon $c "icon_strada_chiusa"

# 3. PONTE INTERROTTO (Ponte ad arco con fessura/interruzione e acqua azzurra)
$c = New-Canvas 64
$g = $c.Graphics
# Acqua azzurra sotto
$brushWater = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(56, 189, 248))
$g.FillRectangle($brushWater, 4, 44, 56, 14)
# Pilastri e campata ponte
$brushBridge = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(71, 85, 105))
$penBridge = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(30, 41, 59), 3)
# Parte sinistra ponte
$g.FillRectangle($brushBridge, 6, 26, 21, 18)
$g.DrawLine($penBridge, 6, 26, 27, 26)
$g.DrawLine($penBridge, 6, 22, 27, 22)
# Parte destra ponte
$g.FillRectangle($brushBridge, 37, 26, 21, 18)
$g.DrawLine($penBridge, 37, 26, 58, 26)
$g.DrawLine($penBridge, 37, 22, 58, 22)
# Interruzione centrale (frattura rossa a zig zag)
$penBreak = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(239, 68, 68), 3.5)
$g.DrawLine($penBreak, 27, 20, 31, 30)
$g.DrawLine($penBreak, 31, 30, 28, 36)
$g.DrawLine($penBreak, 28, 36, 37, 44)
Save-Icon $c "icon_ponte"

# 4. INCIDENTE STRADALE (Triangolo pericolo arancio/rosso con punto esclamativo)
$c = New-Canvas 64
$g = $c.Graphics
$pts = @(
    (New-Object System.Drawing.PointF(32, 6)),
    (New-Object System.Drawing.PointF(58, 54)),
    (New-Object System.Drawing.PointF(6, 54))
)
$brushBg = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(254, 215, 170)) # Arancio ambra
$penBorder = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(234, 88, 12), 5.5)
$g.FillPolygon($brushBg, $pts)
$g.DrawPolygon($penBorder, $pts)
# Punto esclamativo nero
$brushEx = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(15, 23, 42))
$penEx = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(15, 23, 42), 4.5)
$penEx.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penEx.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawLine($penEx, 32, 23, 32, 38)
$g.FillEllipse($brushEx, 29.5, 43, 5, 5)
Save-Icon $c "icon_incidente"

# 5. MERCATO SETTIMANALE (Cerchio bianco bordo verde con carrello della spesa)
$c = New-Canvas 64
$g = $c.Graphics
$brushWhite = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$penGreen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(16, 185, 129), 5)
$g.FillEllipse($brushWhite, 6, 6, 52, 52)
$g.DrawEllipse($penGreen, 6, 6, 52, 52)
# Carrello spesa scuro
$penCart = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(17, 24, 39), 3.2)
$penCart.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penCart.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
# Maniglia e cesto
$g.DrawLine($penCart, 17, 20, 22, 20)
$g.DrawLine($penCart, 22, 20, 26, 35)
$g.DrawLine($penCart, 26, 35, 42, 35)
$g.DrawLine($penCart, 42, 35, 46, 24)
$g.DrawLine($penCart, 46, 24, 23, 24)
# Ruote
$brushCart = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(17, 24, 39))
$g.FillEllipse($brushCart, 27, 40, 4.5, 4.5)
$g.FillEllipse($brushCart, 39, 40, 4.5, 4.5)
Save-Icon $c "icon_mercato"

# 6. SENSO UNICO ALTERNATO (Semaforo a 3 luci: rosso, giallo, verde)
$c = New-Canvas 64
$g = $c.Graphics
# Scatola semaforo rettangolare con angoli smussati
$brushBox = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(30, 41, 59))
$penBox = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(15, 23, 42), 2)
$g.FillRectangle($brushBox, 20, 6, 24, 52)
$g.DrawRectangle($penBox, 20, 6, 24, 52)
# 3 Luci
$brushRed = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(239, 68, 68))
$brushYellow = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(245, 158, 11))
$brushGreen = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(34, 197, 94))
$g.FillEllipse($brushRed, 26, 11, 12, 12)
$g.FillEllipse($brushYellow, 26, 26, 12, 12)
$g.FillEllipse($brushGreen, 26, 41, 12, 12)
Save-Icon $c "icon_semaforo"

# 7. SAGRA / MANIFESTAZIONE (Festoni con bandierine colorate o icon-sagra)
$sagraSource = Join-Path $PSScriptRoot "icon-sagra.png"
if (Test-Path $sagraSource) {
    $src = [System.Drawing.Image]::FromFile($sagraSource)
    $c = New-Canvas 64
    $c.Graphics.DrawImage($src, 4, 4, 56, 56)
    $src.Dispose()
    Save-Icon $c "icon_sagra"
} else {
    $c = New-Canvas 64
    $g = $c.Graphics
    # Disegna bandierine
    $penRope = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(71, 85, 105), 2.5)
    $g.DrawArc($penRope, 4, 12, 56, 20, 10, 160)
    $g.FillPolygon((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(239,68,68))), @((New-Object System.Drawing.PointF(12,20)), (New-Object System.Drawing.PointF(24,22)), (New-Object System.Drawing.PointF(18,38))))
    $g.FillPolygon((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(245,158,11))), @((New-Object System.Drawing.PointF(26,22)), (New-Object System.Drawing.PointF(38,22)), (New-Object System.Drawing.PointF(32,40))))
    $g.FillPolygon((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(59,130,246))), @((New-Object System.Drawing.PointF(40,22)), (New-Object System.Drawing.PointF(52,20)), (New-Object System.Drawing.PointF(46,38))))
    Save-Icon $c "icon_sagra"
}

# 8. ELISOCCORSO / ELIPORTO H (Piazzola circolare con H rossa ed elicottero)
$c = New-Canvas 64
$g = $c.Graphics
# Superficie elisuperficie
$brushPlat = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(51, 65, 85))
$penPlat = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(148, 163, 184), 3)
$g.FillEllipse($brushPlat, 6, 20, 52, 38)
$g.DrawEllipse($penPlat, 6, 20, 52, 38)
# H rossa bordata bianca
$fontH = New-Object System.Drawing.Font("Arial", 22, [System.Drawing.FontStyle]::Bold)
$brushH = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(239, 68, 68))
$penHBorder = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 2)
$sf = New-Object System.Drawing.StringFormat
$sf.Alignment = [System.Drawing.StringAlignment]::Center
$sf.LineAlignment = [System.Drawing.StringAlignment]::Center
$g.DrawString("H", $fontH, (New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)), 32, 40, $sf)
$g.DrawString("H", (New-Object System.Drawing.Font("Arial", 20, [System.Drawing.FontStyle]::Bold)), $brushH, 32, 40, $sf)
# Elicottero stilizzato rosso sopra
$penHeli = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(220, 38, 38), 2.5)
$g.DrawLine($penHeli, 14, 8, 48, 8) # Rotore principale
$g.DrawLine($penHeli, 31, 8, 31, 12) # Albero
$g.FillEllipse($brushH, 20, 11, 24, 11) # Fusoliera
$g.DrawLine($penHeli, 40, 16, 54, 13) # Coda
$g.DrawLine($penHeli, 54, 10, 54, 16) # Rotore coda
Save-Icon $c "icon_eliporto"

# 9. PERCORSI ED EVENTI SPECIALI (Bandierina evento viola e tracciato)
$c = New-Canvas 64
$g = $c.Graphics
# Linea tracciato sinuosa viola
$penPath = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(139, 92, 246), 4)
$penPath.DashStyle = [System.Drawing.Drawing2D.DashStyle]::Dash
$ptsCurve = @(
    (New-Object System.Drawing.PointF(8, 52)),
    (New-Object System.Drawing.PointF(24, 38)),
    (New-Object System.Drawing.PointF(40, 50)),
    (New-Object System.Drawing.PointF(56, 32))
)
$g.DrawCurve($penPath, $ptsCurve)
# Asta e bandierina rossa/viola
$penPole = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(30, 41, 59), 3)
$g.DrawLine($penPole, 22, 10, 22, 46)
$brushFlag = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(239, 68, 68))
$ptsFlag = @(
    (New-Object System.Drawing.PointF(23, 10)),
    (New-Object System.Drawing.PointF(46, 17)),
    (New-Object System.Drawing.PointF(23, 26))
)
$g.FillPolygon($brushFlag, $ptsFlag)
Save-Icon $c "icon_percorsi"

# 10. NEWS URGENTI 118 (Sirena lampeggiante rossa di emergenza)
$c = New-Canvas 64
$g = $c.Graphics
# Raggi luminosi lampeggianti
$penRay = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(239, 68, 68), 3)
$penRay.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penRay.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawLine($penRay, 32, 4, 32, 12)
$g.DrawLine($penRay, 14, 12, 20, 18)
$g.DrawLine($penRay, 50, 12, 44, 18)
$g.DrawLine($penRay, 8, 28, 16, 28)
$g.DrawLine($penRay, 56, 28, 48, 28)
# Calotta sirena rossa
$brushSiren = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(220, 38, 38))
$g.FillPie($brushSiren, 16, 16, 32, 38, 180, 180)
# Base sirena metallica
$brushBase = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(51, 65, 85))
$g.FillRectangle($brushBase, 14, 36, 36, 16)
$g.FillEllipse($brushBase, 14, 46, 36, 10)
# Riflesso luce bianco
$brushReflect = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(180, 255, 255, 255))
$g.FillEllipse($brushReflect, 24, 22, 7, 12)
Save-Icon $c "icon_news_urgenti"

# 11. SEGNALAZIONI (Megafono arancione/giallo)
$c = New-Canvas 64
$g = $c.Graphics
# Cono megafono
$brushCone = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(249, 115, 22)) # Arancio
$ptsCone = @(
    (New-Object System.Drawing.PointF(26, 26)),
    (New-Object System.Drawing.PointF(48, 14)),
    (New-Object System.Drawing.PointF(48, 42)),
    (New-Object System.Drawing.PointF(26, 32))
)
$g.FillPolygon($brushCone, $ptsCone)
# Corpo posteriore
$brushBack = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(234, 88, 12))
$g.FillEllipse($brushBack, 14, 24, 14, 11)
# Maniglia
$penHandle = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(51, 65, 85), 4)
$g.DrawLine($penHandle, 28, 32, 22, 48)
# Onde sonore
$penWave = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(245, 158, 11), 3)
$penWave.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penWave.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawArc($penWave, 46, 16, 12, 24, -50, 100)
$g.DrawArc($penWave, 49, 10, 16, 36, -50, 100)
Save-Icon $c "icon_segnalazioni"

# 12. CERCA VIA (Lente di ingrandimento blu)
$c = New-Canvas 64
$g = $c.Graphics
$penGlass = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(37, 99, 235), 5)
$g.DrawEllipse($penGlass, 12, 10, 30, 30)
$brushGlassInner = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(40, 59, 130, 246))
$g.FillEllipse($brushGlassInner, 12, 10, 30, 30)
# Manico
$penStick = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(15, 23, 42), 6.5)
$penStick.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penStick.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawLine($penStick, 36, 36, 52, 52)
Save-Icon $c "icon_cerca"

# 13. GPS / VAI ALLA MIA POSIZIONE (Mirino bersaglio blu con punto centrale)
$c = New-Canvas 64
$g = $c.Graphics
$brushBgGps = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(239, 246, 255))
$g.FillEllipse($brushBgGps, 4, 4, 56, 56)
$penRing = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(37, 99, 235), 4)
$g.DrawEllipse($penRing, 14, 14, 36, 36)
# Linee mirino a croce
$penCross = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(37, 99, 235), 3.5)
$g.DrawLine($penCross, 32, 6, 32, 18)
$g.DrawLine($penCross, 32, 46, 32, 58)
$g.DrawLine($penCross, 6, 32, 18, 32)
$g.DrawLine($penCross, 46, 32, 58, 32)
# Punto centrale
$brushDot = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(37, 99, 235))
$g.FillEllipse($brushDot, 28, 28, 8, 8)
Save-Icon $c "icon_gps"

# 14. NAVIGA CON GOOGLE MAPS (Bussola / freccia di navigazione azzurra)
$c = New-Canvas 64
$g = $c.Graphics
$brushBgNav = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(14, 165, 233))
$g.FillEllipse($brushBgNav, 4, 4, 56, 56)
# Freccia di navigazione bianca angolata
$brushArrow = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$ptsNav = @(
    (New-Object System.Drawing.PointF(32, 12)),
    (New-Object System.Drawing.PointF(48, 48)),
    (New-Object System.Drawing.PointF(32, 38)),
    (New-Object System.Drawing.PointF(16, 48))
)
$g.FillPolygon($brushArrow, $ptsNav)
Save-Icon $c "icon_gmaps"

# 15. SEGNALA COME RISOLTO (Pulsante cerchio verde con segno di spunta bianco)
$c = New-Canvas 64
$g = $c.Graphics
$brushGreenCircle = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(16, 185, 129))
$g.FillEllipse($brushGreenCircle, 4, 4, 56, 56)
$penCheck = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 6)
$penCheck.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penCheck.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawLine($penCheck, 18, 32, 28, 42)
$g.DrawLine($penCheck, 28, 42, 46, 20)
Save-Icon $c "icon_risolto"

# 16. PROFILO UTENTE (Sagoma busto operatore 118)
$c = New-Canvas 64
$g = $c.Graphics
$brushBgProf = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(241, 245, 249))
$g.FillEllipse($brushBgProf, 4, 4, 56, 56)
$brushAvatar = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(51, 65, 85))
# Testa
$g.FillEllipse($brushAvatar, 24, 12, 16, 16)
# Spalle / busto
$g.FillPie($brushAvatar, 14, 30, 36, 36, 180, 180)
Save-Icon $c "icon_profilo"

# 17. DISCONNETTI / ESCI (Pulsante cerchio rosso con porta ed esci)
$c = New-Canvas 64
$g = $c.Graphics
$brushRedCircle = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(239, 68, 68))
$g.FillEllipse($brushRedCircle, 4, 4, 56, 56)
# Porta e freccia verso destra bianca
$penDoor = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 4)
$penDoor.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penDoor.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawLine($penDoor, 24, 44, 18, 44)
$g.DrawLine($penDoor, 18, 44, 18, 20)
$g.DrawLine($penDoor, 18, 20, 24, 20)
# Freccia
$g.DrawLine($penDoor, 24, 32, 42, 32)
$g.DrawLine($penDoor, 34, 24, 42, 32)
$g.DrawLine($penDoor, 34, 40, 42, 32)
Save-Icon $c "icon_disconnetti"

# 18. OCCHIO MOSTRA PASSWORD
$c = New-Canvas 64
$g = $c.Graphics
$penEye = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(71, 85, 105), 4)
# Contorno occhio
$ptsEyeTop = @((New-Object System.Drawing.PointF(8, 32)), (New-Object System.Drawing.PointF(32, 16)), (New-Object System.Drawing.PointF(56, 32)))
$ptsEyeBottom = @((New-Object System.Drawing.PointF(8, 32)), (New-Object System.Drawing.PointF(32, 48)), (New-Object System.Drawing.PointF(56, 32)))
$g.DrawCurve($penEye, $ptsEyeTop)
$g.DrawCurve($penEye, $ptsEyeBottom)
# Pupilla
$brushPupil = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(37, 99, 235))
$g.FillEllipse($brushPupil, 25, 25, 14, 14)
$brushShine = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$g.FillEllipse($brushShine, 30, 27, 4, 4)
Save-Icon $c "icon_occhio"

# 19. LUCCHETTO ACCESSO (Lucchetto dorato/blu)
$c = New-Canvas 64
$g = $c.Graphics
# Arco lucchetto
$penShackle = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(100, 116, 139), 5)
$g.DrawArc($penShackle, 20, 10, 24, 28, 180, 180)
# Corpo lucchetto
$brushLockBody = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(245, 158, 11))
$g.FillRectangle($brushLockBody, 16, 26, 32, 28)
# Buco serratura
$brushKeyhole = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(30, 41, 59))
$g.FillEllipse($brushKeyhole, 29, 34, 6, 6)
$g.FillPolygon($brushKeyhole, @((New-Object System.Drawing.PointF(29,38)), (New-Object System.Drawing.PointF(35,38)), (New-Object System.Drawing.PointF(33,46)), (New-Object System.Drawing.PointF(31,46))))
Save-Icon $c "icon_lucchetto"

# 20. FILTRO ATTIVI (Pillola verde con pallino e testo)
$c = New-Canvas 64
$g = $c.Graphics
$brushPill = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(236, 253, 245))
$penPill = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(16, 185, 129), 3)
$g.FillEllipse($brushPill, 6, 6, 52, 52)
$g.DrawEllipse($penPill, 6, 6, 52, 52)
# Pallino verde intenso pulsante
$brushDot = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(16, 185, 129))
$g.FillEllipse($brushDot, 22, 22, 20, 20)
Save-Icon $c "icon_filtro_attivi"

# 21. NOTIFICHE PUSH (Campanella gialla/blu)
$c = New-Canvas 64
$g = $c.Graphics
$brushBell = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(245, 158, 11))
# Corpo campana
$ptsBell = @(
    (New-Object System.Drawing.PointF(32, 12)),
    (New-Object System.Drawing.PointF(46, 38)),
    (New-Object System.Drawing.PointF(18, 38))
)
$g.FillPolygon($brushBell, $ptsBell)
$g.FillEllipse($brushBell, 16, 36, 32, 10)
$brushRing = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(30, 41, 59))
$g.FillEllipse($brushRing, 28, 44, 8, 8)
# Manico
$penBellHandle = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(245, 158, 11), 3)
$g.DrawArc($penBellHandle, 28, 8, 8, 8, 180, 180)
Save-Icon $c "icon_notifiche"

# 22. TELEGRAM (Cerchio azzurro con aeroplano di carta bianco)
$c = New-Canvas 64
$g = $c.Graphics
$brushTg = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(34, 158, 217))
$g.FillEllipse($brushTg, 4, 4, 56, 56)
$brushPaper = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$ptsTg = @(
    (New-Object System.Drawing.PointF(16, 30)),
    (New-Object System.Drawing.PointF(48, 16)),
    (New-Object System.Drawing.PointF(38, 48)),
    (New-Object System.Drawing.PointF(30, 38)),
    (New-Object System.Drawing.PointF(24, 42)),
    (New-Object System.Drawing.PointF(26, 34))
)
$g.FillPolygon($brushPaper, $ptsTg)
Save-Icon $c "icon_telegram"

# 23. TASTO VERDE (Bollino / Bottone verde brillante)
$c = New-Canvas 64
$g = $c.Graphics
$brushGrn = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(16, 185, 129))
$g.FillEllipse($brushGrn, 6, 6, 52, 52)
$penGrnBorder = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(5, 150, 105), 3)
$g.DrawEllipse($penGrnBorder, 6, 6, 52, 52)
$brushGrnRef = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(120, 255, 255, 255))
$g.FillEllipse($brushGrnRef, 16, 12, 32, 16)
Save-Icon $c "icon_tasto_verde"

# 24. TASTO ROSSO (Bollino / Bottone rosso brillante)
$c = New-Canvas 64
$g = $c.Graphics
$brushRed = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(239, 68, 68))
$g.FillEllipse($brushRed, 6, 6, 52, 52)
$penRedBorder = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(220, 38, 38), 3)
$g.DrawEllipse($penRedBorder, 6, 6, 52, 52)
$brushRedRef = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(120, 255, 255, 255))
$g.FillEllipse($brushRedRef, 16, 12, 32, 16)
Save-Icon $c "icon_tasto_rosso"

# 25. SPUNTA VERDE (Checkmark bianco su cerchio verde)
$c = New-Canvas 64
$g = $c.Graphics
$brushSpunta = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(16, 185, 129))
$g.FillEllipse($brushSpunta, 4, 4, 56, 56)
$penCheckWhite = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 6)
$penCheckWhite.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penCheckWhite.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawLine($penCheckWhite, 16, 32, 27, 43)
$g.DrawLine($penCheckWhite, 27, 43, 48, 19)
Save-Icon $c "icon_spunta_verde"

# 26. SALVA PERCORSO (Floppy Disk blu scuro)
$c = New-Canvas 64
$g = $c.Graphics
$brushDisk = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(30, 64, 175))
$g.FillRectangle($brushDisk, 10, 10, 44, 44)
$brushLabel = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$g.FillRectangle($brushLabel, 18, 10, 28, 18)
$brushMetal = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(203, 213, 225))
$g.FillRectangle($brushMetal, 18, 36, 28, 18)
$brushCut = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(30, 64, 175))
$g.FillRectangle($brushCut, 24, 39, 6, 12)
Save-Icon $c "icon_salva"

# 27. SCARTA / ELIMINA (Cestino rifiuti bianco su cerchio rosso)
$c = New-Canvas 64
$g = $c.Graphics
$brushTrashBg = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(239, 68, 68))
$g.FillEllipse($brushTrashBg, 4, 4, 56, 56)
$penTrash = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 3)
$penTrash.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penTrash.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
# Coperchio e manico
$g.DrawLine($penTrash, 18, 22, 46, 22)
$g.DrawLine($penTrash, 27, 18, 37, 18)
# Corpo cestino
$g.DrawLine($penTrash, 21, 24, 24, 46)
$g.DrawLine($penTrash, 43, 24, 40, 46)
$g.DrawLine($penTrash, 24, 46, 40, 46)
# Linee interne
$g.DrawLine($penTrash, 28, 27, 28, 43)
$g.DrawLine($penTrash, 36, 27, 36, 43)
Save-Icon $c "icon_cestino"

# 28. DISABILITA (Segno di divieto cerchio rosso sbarrato)
$c = New-Canvas 64
$g = $c.Graphics
$brushWhiteDiv = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$g.FillEllipse($brushWhiteDiv, 6, 6, 52, 52)
$penBan = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(239, 68, 68), 5.5)
$g.DrawEllipse($penBan, 6, 6, 52, 52)
$penBanSlash = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(239, 68, 68), 5)
$penBanSlash.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penBanSlash.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawLine($penBanSlash, 14, 14, 50, 50)
Save-Icon $c "icon_divieto"

# 29. CHIUDI / ANNULLA (Cerchio rosso con X bianca)
$c = New-Canvas 64
$g = $c.Graphics
$brushXBg = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(239, 68, 68))
$g.FillEllipse($brushXBg, 4, 4, 56, 56)
$penX = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 5.5)
$penX.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penX.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawLine($penX, 18, 18, 46, 46)
$g.DrawLine($penX, 46, 18, 18, 46)
Save-Icon $c "icon_chiudi"

# 30. CHIAVE (Primo Accesso / Imposta Password)
$c = New-Canvas 64
$g = $c.Graphics
$penKey = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(217, 119, 6), 4.5)
$penKey.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penKey.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$brushKey = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(245, 158, 11))
# Occhiello circolare chiave
$g.FillEllipse($brushKey, 8, 16, 22, 22)
$g.FillEllipse((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)), 15, 23, 8, 8)
# Stelo chiave
$g.DrawLine($penKey, 28, 27, 54, 27)
# Denti chiave
$g.DrawLine($penKey, 46, 27, 46, 37)
$g.DrawLine($penKey, 52, 27, 52, 35)
Save-Icon $c "icon_chiave"

# 31. GESTIONE UTENTI (Gruppo utenti / sagome)
$c = New-Canvas 64
$g = $c.Graphics
$brushUtentiBg = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(30, 58, 138))
$g.FillEllipse($brushUtentiBg, 4, 4, 56, 56)
$brushSilh = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
# Utente 1 (centrale grande)
$g.FillEllipse($brushSilh, 24, 14, 16, 16)
$g.FillPie($brushSilh, 15, 31, 34, 30, 180, 180)
# Utente 2 (destra retro)
$brushSilhAlt = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(191, 219, 254))
$g.FillEllipse($brushSilhAlt, 40, 18, 12, 12)
$g.FillPie($brushSilhAlt, 34, 31, 24, 24, 180, 180)
Save-Icon $c "icon_gestione_utenti"

# 32. AMMINISTRATORE (Corona dorata)
$c = New-Canvas 64
$g = $c.Graphics
$brushCrown = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(234, 179, 8))
$ptsCrown = @(
    (New-Object System.Drawing.PointF(10, 46)),
    (New-Object System.Drawing.PointF(10, 22)),
    (New-Object System.Drawing.PointF(22, 32)),
    (New-Object System.Drawing.PointF(32, 14)),
    (New-Object System.Drawing.PointF(42, 32)),
    (New-Object System.Drawing.PointF(54, 22)),
    (New-Object System.Drawing.PointF(54, 46))
)
$g.FillPolygon($brushCrown, $ptsCrown)
$penCrownBorder = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(180, 83, 9), 2.5)
$g.DrawPolygon($penCrownBorder, $ptsCrown)
# Gemme punte
$brushGemRed = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(239, 68, 68))
$g.FillEllipse($brushGemRed, 8, 19, 6, 6)
$g.FillEllipse($brushGemRed, 30, 11, 6, 6)
$g.FillEllipse($brushGemRed, 52, 19, 6, 6)
Save-Icon $c "icon_admin"

# 33. AGGIUNGI (Pulsante Più blu)
$c = New-Canvas 64
$g = $c.Graphics
$brushPlusBg = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(37, 99, 235))
$g.FillEllipse($brushPlusBg, 4, 4, 56, 56)
$penPlus = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 5.5)
$penPlus.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penPlus.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawLine($penPlus, 32, 16, 32, 48)
$g.DrawLine($penPlus, 16, 32, 48, 32)
Save-Icon $c "icon_aggiungi"

# 34. ANNULLA PUNTO / UNDO (Freccia curva bianca su cerchio arancio)
$c = New-Canvas 64
$g = $c.Graphics
$brushUndoBg = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(249, 115, 22))
$g.FillEllipse($brushUndoBg, 4, 4, 56, 56)
$penUndo = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 4.5)
$penUndo.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penUndo.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawArc($penUndo, 20, 20, 26, 26, 40, 230)
$brushArrowWhite = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$ptsUndoHead = @(
    (New-Object System.Drawing.PointF(16, 20)),
    (New-Object System.Drawing.PointF(27, 13)),
    (New-Object System.Drawing.PointF(24, 27))
)
$g.FillPolygon($brushArrowWhite, $ptsUndoHead)
Save-Icon $c "icon_undo"

# 35. DADO GENERA PASSWORD
$c = New-Canvas 64
$g = $c.Graphics
$brushDice = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(147, 51, 234))
$g.FillRectangle($brushDice, 12, 12, 40, 40)
$penDice = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(107, 33, 168), 2.5)
$g.DrawRectangle($penDice, 12, 12, 40, 40)
$brushDotWhite = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$g.FillEllipse($brushDotWhite, 20, 20, 6, 6)
$g.FillEllipse($brushDotWhite, 38, 20, 6, 6)
$g.FillEllipse($brushDotWhite, 29, 29, 6, 6)
$g.FillEllipse($brushDotWhite, 20, 38, 6, 6)
$g.FillEllipse($brushDotWhite, 38, 38, 6, 6)
Save-Icon $c "icon_dado"

# 36. COPIA APPUNTI (Clipboard)
$c = New-Canvas 64
$g = $c.Graphics
$brushClipBoard = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(14, 165, 233))
$g.FillRectangle($brushClipBoard, 12, 14, 40, 44)
$brushSheet = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$g.FillRectangle($brushSheet, 18, 20, 28, 32)
$brushClip = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(30, 41, 59))
$g.FillRectangle($brushClip, 24, 10, 16, 8)
$penTextLine = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(148, 163, 184), 2.5)
$g.DrawLine($penTextLine, 22, 28, 42, 28)
$g.DrawLine($penTextLine, 22, 35, 42, 35)
$g.DrawLine($penTextLine, 22, 42, 34, 42)
Save-Icon $c "icon_copia"

# 37. FILTRO PROGRAMMATI (Clessidra ambra)
$c = New-Canvas 64
$g = $c.Graphics
$brushHourBg = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(254, 243, 199))
$g.FillEllipse($brushHourBg, 4, 4, 56, 56)
$penHour = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(217, 119, 6), 3.5)
$penHour.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penHour.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawLine($penHour, 20, 16, 44, 16)
$g.DrawLine($penHour, 20, 48, 44, 48)
$g.DrawLine($penHour, 20, 16, 44, 48)
$g.DrawLine($penHour, 44, 16, 20, 48)
$brushSand = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(217, 119, 6))
$g.FillPolygon($brushSand, @((New-Object System.Drawing.PointF(24,44)), (New-Object System.Drawing.PointF(40,44)), (New-Object System.Drawing.PointF(32,36))))
Save-Icon $c "icon_filtro_programmati"

# 38. FILTRO SCADUTI (Orologio grigio)
$c = New-Canvas 64
$g = $c.Graphics
$brushClockBg = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(241, 245, 249))
$g.FillEllipse($brushClockBg, 4, 4, 56, 56)
$penClock = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(100, 116, 139), 4)
$g.DrawEllipse($penClock, 10, 10, 44, 44)
$penHand = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(71, 85, 105), 3.5)
$penHand.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penHand.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawLine($penHand, 32, 32, 32, 18)
$g.DrawLine($penHand, 32, 32, 42, 32)
Save-Icon $c "icon_filtro_scaduti"

# 39. FILTRO TUTTI (Elenco azzurro)
$c = New-Canvas 64
$g = $c.Graphics
$brushAllBg = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(239, 246, 255))
$g.FillEllipse($brushAllBg, 4, 4, 56, 56)
$penAllRing = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(59, 130, 246), 3.5)
$g.DrawEllipse($penAllRing, 6, 6, 52, 52)
$penLine = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(37, 99, 235), 4)
$penLine.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$penLine.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawLine($penLine, 20, 22, 44, 22)
$g.DrawLine($penLine, 20, 32, 44, 32)
$g.DrawLine($penLine, 20, 42, 44, 42)
Save-Icon $c "icon_filtro_tutti"

# 40. MAPPA
$c = New-Canvas 64
$g = $c.Graphics
$brushMap = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(241, 245, 249))
$g.FillRectangle($brushMap, 8, 12, 48, 40)
$penFold = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(59, 130, 246), 2.5)
$g.DrawRectangle($penFold, 8, 12, 48, 40)
$g.DrawLine($penFold, 24, 12, 24, 52)
$g.DrawLine($penFold, 40, 12, 40, 52)
$brushPin = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(239, 68, 68))
$g.FillEllipse($brushPin, 28, 20, 10, 10)
$ptsPin = @((New-Object System.Drawing.PointF(28,26)), (New-Object System.Drawing.PointF(38,26)), (New-Object System.Drawing.PointF(33,35)))
$g.FillPolygon($brushPin, $ptsPin)
Save-Icon $c "icon_mappa"

Write-Host "Generazione di tutte le 40 icone completata con successo!"
