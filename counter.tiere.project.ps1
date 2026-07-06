
$tiere ='Hase','Katze','Hund','Kaninchen','Hamster','Hai','Kaengeru'

foreach ($tieres in $tiere) 
{
    Write-Host $tieres
}

$tiere ='Hund','Katze','Hamster', 'Hai', 'Kaengeru', 'Kaninchen', 'Hase'
$gefiltert = $tiere | Where-Object { $_ -like "*K*"}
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
    Write-Host "Im Zoo Ham siehts du diese Tiere"
}
else 
{
    Write-Host "Dieses Tier ist nicht im Zoo Ham"
}
}
catch 
{
    Write-Host "Hier ist ein Fehler passiert: $_"
}

foreach ($tier in $haustiere)
{
    if ($tier.Alter -gt 2)
    {
        Write-Host "$($tier.Name) ist aelter als 2"
    }
    else
    {
        Write-Host "$($tier.Name) ist 2 oder juenger"
    }
}

$alter = Read-Host "Gib das Tier, wo du das Alter wissen willst"

switch($alter)
{
    "Huhn" {Write-Host "Das Huhn ist 3 Jahre alt"}
    "Hase" {Write-Host "Das Hase ist 7 Jahre alt"}
    "Katze" {Write-Host "Die Katze ist 3 Jahre alt"}
    "Hund" {Write-Host "Der Hund ist 3 Jahre alt"}
   "Kaninchen" {Write-Host "Das Kaninchen ist 1 Jahre alt"}
   "Hai" {Write-Host "Der Hai ist 1 Jahre alt"}
   "Kaengeru"{Write-Host "Das Kaengeru ist 6 Jahre alt"}

   default {Write-Host "Du hast falsch geraten"}
}
$wahl = Read-Host "Was willst du machen? (anzeigen / suchen / beenden)"

switch ($wahl)
{
    "anzeigen" 
    {
        foreach ($tier in $haustiere) 
        {
            Write-Host "$($tier.Name) - $($tier.Art) - $($tier.Alter)"
        }
    }

    "suchen" 
    {
        $art = Read-Host "Welche Tierart suchst du?"
        $result = $haustiere | Where-Object { $_.Art -eq $art }

        if ($result) 
        {
            foreach ($r in $result) 
            {
                Write-Host "$($r.Name) gefunden!"
            }
        }
        else 
        {
            Write-Host "Kein Tier gefunden"
        }
    }

    default 
    {
        Write-Host "Ungültige Eingabe"
    }
}
