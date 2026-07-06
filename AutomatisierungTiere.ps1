$pfad1 = ".\AlleTiere.txt"
$pfad2 = ".\ZielListe.txt"

# Dateien einlesen
$AlleTiere = Get-Content $pfad1
$ZielListe = Get-Content $pfad2

# fehlende Tiere berechnen
$fehlendeTiere = $AlleTiere | Where-Object {
    $ZielListe -notcontains $_
}

# neue vollständige Liste bauen
$neueListe = $ZielListe + $fehlendeTiere

# Duplikate entfernen 
$neueListe = $neueListe | Sort-Object -Unique

# Datei komplett überschreiben
Set-Content -Path $pfad2 -Value $neueListe

# Ausgabe
Write-Host "Fertig! Aktualisierte Liste:"
$neueListe | ForEach-Object { Write-Host $_ }


