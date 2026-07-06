$body = @{
    name   = "Fey"
    age    = 1000
    colour = "lila"
} | ConvertTo-Json

$neu = Invoke-RestMethod -Uri $unicornApi -Method Post -Body $body -ContentType "application/json"

$id = $neu._id
Invoke-RestMethod -Uri "$unicornApi/$id" -Method Get

$body = @{
    name   = "Lia"
    age    = 3
    colour = "pink"
} | ConvertTo-Json

Invoke-RestMethod -Uri "$unicornApi/$id" -Method Put -Body $body -ContentType "application/json"


Invoke-RestMethod -Uri $unicornApi -Method Get 

$unicornApi = "https://crudcrud.com/api/2b1f753edb954e56ae9c02e80a47db9e/unicorns"


# Jedes Unicorn löschen
foreach ($unicorn in $alleUnicorns) {

    Invoke-RestMethod `
        -Uri "$unicornApi/$($unicorn._id)" `
        -Method Delete

    Write-Host "$($unicorn.name) wurde geloescht."
}

Write-Host "Alle Unicorns wurden entfernt." 


Invoke-RestMethod -Uri "$unicornApi/$id" -Method Delete  

# Alle Unicorns holen
$alleUnicorns = Invoke-RestMethod -Uri $unicornApi -Method Get 

Invoke-RestMethod -Uri $unicornApi -Method Get 