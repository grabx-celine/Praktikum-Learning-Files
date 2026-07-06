$unicornApi = "https://crudcrud.com/api/2b1f753edb954e56ae9c02e80a47db9e/unicorns"

$body = @{
    name   = "Fey"
    age    = 1000
    colour = "lila"
} | ConvertTo-Json

# POST → Ergebnis speichern!
$neu = Invoke-RestMethod -Uri $unicornApi -Method Post -Body $body -ContentType "application/json"

# ID automatisch holen
$id = $neu._id 

$body = @{
    name   = "Lia"
    age    = 3
    colour = "pink"
} | ConvertTo-Json

Invoke-RestMethod -Uri "$unicornApi/$id" -Method Put -Body $body -ContentType "application/json" 
############# Check anzeigen ################
Invoke-RestMethod -Uri "$unicornApi/$id" -Method Get .\.git


-------------------------------------------------
$crudapi = "https://crudcrud.com/api/3e37c7bb60bf46759039721f6957fdc3"
$neu = Invoke-RestMethod -Uri $unicornApi -Method Post -Body $body -ContentType "application/json"
$id = $neu._id 
$getjokes = Invoke-RestMethod -Uri $randomjokes -Method Post -Body $JSON -ContentType "application/json"