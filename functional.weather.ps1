
$apiKey = "2a3572a1edfe27af30d7fc39f95a8404"
$uri = "https://api.openweathermap.org/data/2.5/weather?q=Bern,CH&appid=$apiKey&units=metric&lang=de"



for ($i = 1; $i -le 10; $i++) {

}

    try {
    $weather = Invoke-RestMethod -Uri $uri

    $temp = $weather.main.temp
    $desc = $weather.weather[0].description
    $wind = $weather.wind.speed
    $feels = $weather.main.feels_like

   Write-Host "weather in   $city"
   Write-Host "temperature: $temp °C"
   Write-Host "condition:   $humidity %"
   Write-Host "Gefuehlt wie: $feels °C" }
   


catch {
    Write-Host " city not found or API-syntax "
}
    

while ($true) 
{
    $city = 'Bern'
    
    if ($city -eq 'exit' ) 
    { 
        Write-Host 'programm finished '
    }
    else 
    { 
        Write-Host " not exists " 
    }
}


$result = Get-Weather $city
if ($result -eq) 
$url = "https://wttr.in/$city?format=j1"
    $data = Invoke-RestMethod -Uri $url


$current = $data.current_condition


if ($current -eq $null) {
    Write-Host ' City not found'
}
else {
    $temp = $current.temp_C
    $desc = $current.weatherDesc[0].value

    Write-Host "Wetter in $city"
    Write-Host " Temperatur: $temp °C"
    Write-Host "Zustand $desc " }
