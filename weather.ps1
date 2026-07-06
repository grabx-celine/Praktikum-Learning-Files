

for ($i = 1; $i -le 10; $i++){
    
    
    $weather = Invoke-RestMethod -Uri https://api.openweathermap.org/data/2.5/weather?
$apiKey = '2a3572a1edfe27af30d7fc39f95a8404'

$uri = "https://api.openweathermap.org/data/2.5/weather?q=Bern,CH&appid=$apiKey&units=metric&lang=de"

$weather = Invoke-RestMethod -Uri $uri
$weather
    
    $temp = $weather.main.temp
    $desc = $weather.weather[0].description

    Write-Host "Versuch:  Temperatur: $temp °C,  Zustand: $desc"
    
}
while
 {

    
    $city = Read-Host "Gib eine Stadt ein (oder 'exit' zum Beenden)"

    
    if ($city -eq "exit") {
        Write-Host "Programm beendet "
        break
    } 

    # Wetter holen
    $url = "https://wttr.in/$city?format=j1"
    $data = Invoke-RestMethod -Uri $url

    $current = $data.current_condition

    if ($current -eq $null) {
        Write-Host " Stadt nicht gefunden"
    }
    else {
        $temp = $current.temp_C
        $desc = $current.weatherDesc[0].value

        Write-Host " Wetter in $city"
        Write-Host " Temperatur: $temp °C" 
        Write-Host "Zustand: $desc"
    }

    Write-Host "----------------------"
}