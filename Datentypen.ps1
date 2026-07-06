
"20" + "30"
 20 + 30 
 [int]"20"+ "5"
 [string]40 + 50

$wert = "10"
$wert.GetType()

$wert = 10
$wert.GetType() 

$zahl = [int](Read-Host "Gib eine Zahl ein")
$result = $zahl + 5
$result

$name = "Lola"
$alter = 20
Write-Host "Hallo $name, du bist $alter Jahre alt."

$alter = [int](Read-Host "Alter eingeben")

if ($alter -ge 18) 
{
    "Erwachsen"
} else 
{
    "Minderjährig"
}

$tiere = "Hund", "Katze", "Hai"
$anzahl = $tiere.Count

Write-Host "Es gibt $anzahl Tiere"

$wert = Read-Host "Eingabe"
$wert.GetType()

[string]10.9
[int]10.9   
[double]10.9  

$wert = 10.9
$wert.GetType() 



# String (Text)
[string]$systemName = "CPU Vergleich Tool"

#  Array (Liste von CPUs als Hashtables)
[array]$cpuData = @(
    @{ Name = "Intel i5-13400"; Cores = 10; Score = 18000 },
    @{ Name = "Intel i7-13700"; Cores = 16; Score = 26000 },
    @{ Name = "AMD Ryzen 7 7700X"; Cores = 8; Score = 24000 }
)

#  Int (Index für Auswahl)
[int]$cpuIndex1 = 0
[int]$cpuIndex2 = 1

# Auswahl der CPUs
$cpu1 = $cpuData[$cpuIndex1]
$cpu2 = $cpuData[$cpuIndex2]

#  String Ausgabe
[string]$outputHeader = "CPU Vergleich: $($cpu1.Name) vs $($cpu2.Name)"

#  Int Werte
[int]$score1 = $cpu1.Score
[int]$score2 = $cpu2.Score
[int]$cores1 = $cpu1.Cores
[int]$cores2 = $cpu2.Cores

#  Boolean (Vergleich)
[bool]$cpu1IsStronger = $score1 -gt $score2

#  Ausgabe

Write-Host $systemName
Write-Host $outputHeader
Write-Host ""
Write-Host "$($cpu1.Name): $score1 Punkte, $cores1 Kerne"
Write-Host "$($cpu2.Name): $score2 Punkte, $cores2 Kerne"
Write-Host ""

if ($cpu1IsStronger) 
{
    Write-Host " CPU 1 ist staerker "
}
else 
{
    Write-Host " CPU 2 ist staerker "
}