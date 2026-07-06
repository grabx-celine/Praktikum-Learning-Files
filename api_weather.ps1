
apiKey = "2a3572a1edfe27af30d7fc39f95a8404"
$uri = "https://api.openweathermap.org/data/2.5/weather?q=Bern,CH&appid=$apiKey&units=metric&lang=de"
$url = "https://wttr.in/$city?format=j1"
    $data = Invoke-RestMethod -Uri $url

