
$tiere = 'Huhn','Affe','Hund','Katze','Giraffe'

foreach ($tier in $tiere) 
{
    Write-Host $tier 
}

$name = 'Celine', 'Lisa', 'Helena', 'Kristina'

foreach ($nom in $name) 
{
    Write-Host $nom
}

for ($i = 1; $i -le 3; $i++) 
{
    Write-Host "Die Zahl ist: "$i
}

$zahl = 6

if ($zahl -gt 4)
{
    Write-Host "Zahl ist groesser als 4"
}

else 
{
    Write-Host "Zahl ist kleiner oder gleich 4"
}

$name = Read-Host "Wie heisst du?"

if ($name -eq "Celine")
{
Write-Host  "Hallo $name"
}

else 
{
    Write-Host "Du bist nicht $name"
}


$jahreszeiten = "Frühling","Sommer","Herbst","Winter"

try 
{

    $eingabe = Read-Host "Welche Jahreszeit meinst du?"

  
    if ($jahreszeiten -contains $eingabe) {
        Write-Host "Ja, $eingabe ist eine Jahreszeit!"
    }
    else {
       
        throw "Diese Jahreszeit kenne ich nicht"
    }
}
catch 
{
   
    Write-Host "Ups, Fehler: $_"
}

try 


   
$zaehler = 1

while ($zaehler -le 3) 
{
    $name = Read-Host "Gib Namen $zaehler ein"
    Write-Host "Willkommen: $name in PowerShell"
    $zaehler++  
}

$farbe = Read-Host "Gib eine Farbe ein"

switch ($farbe) 
{
"Rot" { Write-Host "Rot ist schön"}
"Blau" { Write-Host "Blau ist der Himmel"}
"Grün" { Write-Host "Grün wie der Wald"}
default { Write-Host "Das kenne ich nicht"}
}

$tiere = 'Huhn','Affe','Hund','Katze','Giraffe','Hase', 'Krokodil' , 'Vogel'
$gefiltert = $tiere | Where-Object { $_ -like "*H*" }
Write-Host "Tiere mit H: $gefiltert"

$person = @{
    Name = "Celine"
    Alter = 22
    Stadt = "Solothurn"
}

Write-Host "Name:  $($person['Name'])"
Write-Host "Alter: $($person['Alter'])"
Write-Host "Stadt: $($person['Stadt'])"

$counter = 1

do {
    Write-Host " Die Zahl ist $counter"
    $counter++
} while ($counter -eq 5)

$Buchautoren = @("Marah Woolf", "Wolfgang Hohlbein", "Penelope D.")
$i = 0
while ($i -lt $Buchautoren.Count) 
{
    Write-Host "Autoren:$($Buchautoren[$i])"
    $i++
}  


Get-CimInstance Win32_OperatingSystem |
Select-Object @{Name="FreeRAM_GB"; Expression={$_.FreePhysicalMemory / 1MB}}
#Where-Object filtert mir dir die 3 Sachen von welchen Laufwerk (DriveType) es ist
Get-CimInstance Win32_LogicalDisk | Where-Object {$_.DriveType -eq 3} | Select-Object DeviceID, 

@{Name="TotalGB"; Expression={[math]{$_.Size / 1GB,2}}}  #Size ist die Gesamtgrösse
@{Name="FreeGB"; Expression={[math]{$_.FreeSpace / 1GB,2}}} # Freespace ist freier Speicherplatz
@{Name="Used%"; Expression={[math]{($_.Size - $_.FreeSpace)/$_.Size*100, 2}}} #UsedGB ist gespeicherte Speicherplatz 
#Ein Objekt mit 3 Eigenschaften 
[PSCustomObject]@{
    Betriebssystem = (Get-ComputerInfo).WindowsProductName 
    CPU = (Get-CimInstance Win32_Processor).LoadPercentage 
    RAM = (Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory 
    RAMM = (Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory 
    
    
} | Format-Table -AutoSize


Get-CimInstance Win32_LogicalDisk | Select-Object DeviceID, 

@{Name="Free(GB)";Expression={[math]::Round($_.FreeSpace / 1GB, 2)}},
@{Name="Total(GB)";Expression={[math]::Round($_.FreeSpace / 1GB,2)}},
@{Name="Usage(%)";Expression={[math]::Round((($_.Size - $_.FreeSpace) / $_.Size) * 100,2)}} |
Format-Table -AutoSize 

 (Get-Date) - Write-Host = "Der Laptop laeuft bereits seit:"
(Get-CimInstance Win32_OperatingSystem).LastBootUpTime #Uptime

#holt Informationen direkt aus dem Betriebssystem Windows 
(Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory / 1MB