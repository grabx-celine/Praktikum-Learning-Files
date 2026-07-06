
$weather = Invoke-RestMethod -Uri: https://api.openweathermap.org/data/2.5/weather?lat=44.34&lon=10.99&appid={API key}
for ($i = 1; $i -le 10; $i++){
    # API aufrufen
    $weather = Invoke-RestMethod -Uri: https://api.openweathermap.org/data/2.5/weather?lat=44.34&lon=10.99&appid={API key}
    }
param(
    [string]$City,
    [switch]$Forecast,
    [switch]$Menu
)

# Datei für Favoriten
$favFile = "$PSScriptRoot\favorites.json"

# Sicherstellen, dass Datei existiert
if (!(Test-Path $favFile)) {
    "[]" | Out-File $favFile
}

function Get-Weather($City) {
    $url = "https://wttr.in/$City?format=j1"
    return Invoke-RestMethod -Uri $url
}

function Show-CurrentWeather($City) {
    $data = Get-Weather $City
    $current = $data.current_condition

    $temp = [int]$current.temp_C
    $desc = $current.weatherDesc[0].value
    $wind = $current.windspeedKmph

    # Farbe je nach Temperatur
    if ($temp -le 5) { $color = "Blue" }
    elseif ($temp -le 20) { $color = "Yellow" }
    else { $color = "Red" }

    Write-Host " Wetter in $City" -ForegroundColor Cyan
    Write-Host " Temperatur: $temp °C" -ForegroundColor $color
    Write-Host " Zustand: $desc"
    Write-Host " Wind: $wind km/h"
}

function Show-Forecast($City) {
    $data = Get-Weather $City

    Write-Host "` 3-Tage Vorhersage für $City" -ForegroundColor Cyan

    foreach ($day in $data.weather) {
        $date = $day.date
        $avg = $day.avgtempC
        $desc = $day.hourly[4].weatherDesc[0].value

        Write-Host "$date → $avg °C | $desc"
    }
}

function Get-Favorites {
    return Get-Content $favFile | ConvertFrom-Json
}

function Save-Favorites($list) {
    $list | ConvertTo-Json | Set-Content $favFile
}

function Add-Favorite($City) {
    $list = Get-Favorites
    if ($list -notcontains $City) {
        $list += $City
        Save-Favorites $list
        Write-Host "$City gespeichert!"
    } else {
        Write-Host "Bereits vorhanden!"
    }
}

function Show-Favorites {
    $list = Get-Favorites

    if ($list.Count -eq 0) {
        Write-Host "Keine Favoriten gespeichert."
        return
    }

    Write-Host " Favoriten:"
    for ($i = 0; $i -lt $list.Count; $i++) {
        Write-Host "$($i+1). $($list[$i])"
    }

    $choice = Read-Host "Nummer wählen (oder Enter zum Abbrechen)"

    if ($choice) {
        $city = $list[$choice - 1]
        Show-CurrentWeather $city
    }
}

function Show-Menu {
    while ($true) {
        Write-Host "`n==== 🌦️ WeatherCLI ====" -ForegroundColor Cyan
        Write-Host "1. Wetter anzeigen"
        Write-Host "2. Vorhersage anzeigen"
        Write-Host "3. Favorit hinzufügen"
        Write-Host "4. Favoriten anzeigen"
        Write-Host "5. Beenden"

        $choice = Read-Host "Auswahl"

        switch ($choice) {
            1 {
                $city = Read-Host "Stadt"
                Show-CurrentWeather $city
            }
            2 {
                $city = Read-Host "Stadt"
                Show-Forecast $city
            }
            3 {
                $city = Read-Host "Stadt"
                Add-Favorite $city
            }
            4 {
                Show-Favorites
            }
            5 {
                break
            }
            default {
                Write-Host "Ungültige Auswahl"
            }
        }
    }
}

# CLI Logik
if ($Menu) {
    Show-Menu
}
elseif ($City) {
    if ($Forecast) {
        Show-Forecast $City
    } else {
        Show-CurrentWeather $City
    }
}
else {
    Show-Menu
}