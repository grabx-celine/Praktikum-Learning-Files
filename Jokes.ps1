$randomjokes = "https://official-joke-api.appspot.com/random_joke" 

$jokes = Invoke-RestMethod -Uri $randomjokes -Method Get -Body 