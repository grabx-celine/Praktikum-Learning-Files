
Clear-Host

Write-Host "========================" -ForegroundColor Cyan
Write-Host "      WITZE APP        " -ForegroundColor Yellow
Write-Host "========================" -ForegroundColor Cyan

do 
{
    Write-Host ""
    Write-Host "1 = Zufaelliger Witz"
    Write-Host "2 = 5 Witze anzeigen"
    

    Write-Host "0 = Beenden"

    $choice = Read-Host "Was moechtest du machen?"

    switch ($choice) {

        "1" {
            $joke = Invoke-RestMethod -Uri "https://official-joke-api.appspot.com/random_joke"

            Write-Host ""
            Write-Host " Dein Witz:" -ForegroundColor Magenta
            Write-Host $joke.setup
            Write-Host $joke.punchline -ForegroundColor Green
        }

        "2" {
            for ($i = 1; $i -le 5; $i++) {

                $joke = Invoke-RestMethod -Uri "https://official-joke-api.appspot.com/random_joke"

                Write-Host ""
                Write-Host " Witz #$i" -ForegroundColor Cyan
                Write-Host "-------------------------"
                Write-Host $joke.setup
                Write-Host $joke.punchline -ForegroundColor Green
            }
        }

      
        
        "0" 
        {
            Write-Host "Tschuess " -ForegroundColor Red
        }

        default {
            Write-Host "Ungueltige Auswahl!" -ForegroundColor Red
        }
    }

} while ($choice -ne "0")