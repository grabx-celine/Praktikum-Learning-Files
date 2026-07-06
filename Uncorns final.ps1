# 1. IMMER ZUERST: Die URL definieren
$unicornApi = "https://crudcrud.com/api/2b1f753edb954e56ae9c02e80a47db9e/unicorns"

# 2. Bestehende Einhörner holen, um die Datenbank zu leeren
$alleUnicorns = Invoke-RestMethod -Uri $unicornApi -Method Get 

# 3. Jedes gefundene Unicorn löschen (Datenbank säubern)
foreach ($unicorn in $alleUnicorns) {
    Invoke-RestMethod -Uri "$unicornApi/$($unicorn._id)" -Method Delete
    Write-Host "$($unicorn.name) wurde geloescht."
}
Write-Host "Datenbank ist jetzt leer und bereit!`n"

# 4. Jetzt erst das neue Einhorn "Fey" erstellen
$body = @{
    name   = "Fey"
    age    = 1000
    colour = "lila"
} | ConvertTo-Json

$neu = Invoke-RestMethod -Uri $unicornApi -Method Post -Body $body -ContentType "application/json"
$id = $neu._id

# 5. "Fey" zu "Lia" aktualisieren
$bodyUpdate = @{
    name   = "Lia"
    age    = 3
    colour = "pink"
} | ConvertTo-Json

Invoke-RestMethod -Uri "$unicornApi/$id" -Method Put -Body $bodyUpdate -ContentType "application/json"

# 6. Finale Kontrolle: Was ist jetzt in der Datenbank?
Invoke-RestMethod -Uri $unicornApi -Method Get
