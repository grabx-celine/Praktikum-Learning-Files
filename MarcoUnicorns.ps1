$unicornApi = "https://crudcrud.com/api/ff8e9abe8b9e4767a80c2daf00d24845/unicorns"
$MarcoApi = "https://crudcrud.com/api/5115e4338e294e809e440e53e500a5a8/unicorns"




Write-Host "Hole Liste aller Einhörner von Ihrer API..." 
$alleUnicorns = Invoke-RestMethod -Uri $unicornApi -Method Get 

if ($null -eq $alleUnicorns -or $alleUnicorns.Count -eq 0) {
    Write-Host "Keine Einhörner auf Ihrer API gefunden!" 
    return
}


Write-Host "Übertrage $($alleUnicorns.Count) Einhörner in Marcos API..." 
foreach ($unicorn in $alleUnicorns) {
    # Wir filtern nur die reinen Daten, da Marcos Server eine eigene ID erstellen muss
   $datenFuerMarco = $unicorn  | ConvertTo-Json 

  
    $neu = Invoke-RestMethod -Uri $MarcoApi -Method Post -Body $datenFuerMarco -ContentType "application/json"
    
}


