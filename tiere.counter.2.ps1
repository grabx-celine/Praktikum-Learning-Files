
$i = 1

do 
{
    Write-Output $i
    $i++
} until ($i -gt 3)

$name = ""

do 
{
    $name = Read-Host "Gib deinen Namen ein"
} until ($name -eq "Anna")

$vmRunning = $false

if ($vmRunning) 
{
    Write-Output "VM läuft"
} else 
{
    Write-Output "VM ist gestoppt"
}

$score = 75

if ($score -ge 90) 
{
    Write-Output "Sehr gut"
}
elseif ($score -ge 60) 
{
    Write-Output "Bestanden"
}
else
{
    Write-Output "Nicht bestanden"
}

$tiere,'Hase','Katze','Hund','Kaninchen','Hamster','Hai','Kaengeru'

foreach ($tieres in $tiere) 
{
    Write-Host $tieres
}

$tiere ,'Hund','Katze','Hamster', 'Hai', 'Kaengeru', 'Kaninchen', 'Hase'
$gefiltert = $tiere | Where-Object { $_ -like "*K" }
Write-Host "Tiere mit K:$gefiltert"

$haustiere = @(
@{Name="Bella"; Art="Hund";       Alter=5},
@{Name="Luna";  Art="Katze";      Alter=3},
@{Name="Max";   Art="Hase";       Alter=7},
@{Name="Mimi";  Art="Hai";        Alter=1},
@{Name="Lola";  Art="Kaengeru";   Alter=6},
@{Name="Lisa";  Art="Huhn";       Alter=3},
@{Name="Hanna"; Art="Hamster";    Alter=2},
@{Name="Lena";  Art="Kaninchen";  Alter=1}
)

foreach ($tier in $haustiere) 
{
    Write-Host 
    "Name:  $($tier['Name']), 
     Art:   $($tier['Art']), 
     Alter: $($tier['Alter'])"
}


try 
{
    $eingabe = Read-Host "Diese Tiere sind alle im Zoo Ham $tiere"
    if($tiere -contains $eingabe)
{
    Write-Host "Im Zoo Ham siehts du dieses Tier"
}
else {
    
"Dieses Tier ist nicht im Zoo Ham"
    
}
}
catch 
{
    Write-Host "Hier ist ein Fehler passiert: $_"
}

$zahl = 
if($zahl -gt 2)
{
    Write-Host "Das Tier ist aelter als 2"
}
else
{
    Write-Host "Das Tier ist gleich alt oder juenger"
}

$alter = Read-Host "Gib das Tier, wo du das Alter wissen willst"

switch($alter)
{
    "Huhn" {Write-Host "Das Huhn ist 3 Jahre alt"}
    "Hase" {Write-Host "Das Hase ist 7 Jahre alt"}
    "Katze" {Write-Host"Die Katze ist 3 Jahre alt"}
    "Hund" {Write-Host "Der Hund ist 3 Jahre alt"}
   "Kaninchen" {Write-Host "Das Kaninchen ist 1 Jahre alt"}
   "Hai" {Write-Host "Der Hai ist 1 Jahre alt" }
   "Kaengeru"{Write-Host "Das Kaengeru ist 6 Jahre alt"}

   default {Write-Host "Du hast falsch geraten"}
}


$minAlter = [int](Read-Host "Zeige Tiere ab welchem Alter?")

$filter = $haustiere | Where-Object { $_.Alter -ge $minAlter }

Write-Host "`nTiere ab $minAlter Jahren:`n"

foreach ($tier in $filter) {
    Write-Host "$($tier.Name) - $($tier.Alter)"
}



