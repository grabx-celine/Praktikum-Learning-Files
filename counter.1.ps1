
$jahreszeiten = "Fruehling","Sommer","Herbst","Winter"

try {

    $eingabe = Read-Host "Waehle eine Jahreszeit"

  
    if ($jahreszeiten -contains $eingabe) {
        Write-Host "Ja, $eingabe ist eine Jahreszeit!"
    }
    else {
       
        throw "Diese Jahreszeit kenne ich nicht"
    }
}
catch {
   
    Write-Host "Ups, Fehler: $_"
}

$zaehler = 1

while ($zaehler -le 3) {
    $name = Read-Host "Gib Namen $zaehler ein"
    Write-Host "Willkommen: $name in PowerShell"
    $zaehler++  # Zähler erhöhen
}

while ($true)
{
$tier = Read-Host "Gib ein Tier ein "
if ($tier -eq "Stop")
{
Write-Host "Schleife wird beendet!"
break 
}

Write-Host " Dein Lieblingstier ist: $tier"
if($ zaehler -eq 2) 
{
Write-Host "Maximal 2 Tiere erreicht: Schleife beenden!"
break
}
}

function  Sag-Guten-Morgen($name) 
param($name)
{
Write-Host "Guten Morgen, $name!"
}
Sag-Guten-Morgen "Celine"
Sag-Guten-Morgen "Marco"
Sag-Guten-Morgen "Stefan"

$tiere ,'Hund','Katze','Giraffe','Hase', 'Krokodil' , 'Vogel'
$gefiltert = $tiere | Where-Object { $_ -like "*K" }
Write-Host "Tiere mit K:$gefiltert"