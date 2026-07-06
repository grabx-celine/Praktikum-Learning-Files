# 1. Beide Dateien einlesen
$pfad1 = "C:\Users\CelineNitzbon\OneDrive - GrabX Solutions\Documents\Aufgaben GrabX"
$pfad2 = "C:\Users\CelineNitzbon\OneDrive - GrabX Solutions\Documents\Aufgaben GrabX"

$inhaltUebung = Get-Content -Path $pfad1 
$inhaltPS     = Get-Content -Path $pfad2

# 2. Prüfen, welche Tiere aus der Übungsdatei NOCH NICHT in PS.txt sind
foreach ($tier in $inhaltUebung) {
    # Wenn das Tier nicht in der PS.txt-Liste existiert
    if ($inhaltPS -notcontains $tier) {
        # ... füge es am Ende von PS.txt hinzu
        Add-Content -Path "$pfad2" -Value $tier
        Write-Host "Neu hinzugefügt: $tier" -ForegroundColor Green
    } else {
        Write-Host "Bereits vorhanden: $tier" -ForegroundColor Yellow
    }
}

# 3. Das Endergebnis zur Kontrolle neu einlesen
$gesamterInhaltPS = Get-Content -Path "$pfad2"

# 4. Zeilenweise in der Konsole ausgeben
Write-Host "`n--- Aktueller Inhalt von PS.txt ---" -ForegroundColor Cyan
foreach ($zeile in $gesamterInhaltPS) {
    Write-Host "Zeile: $zeile"
}

# Öffnet die aktualisierte Datei automatisch im Editor
Invoke-Item "$pfad2"
