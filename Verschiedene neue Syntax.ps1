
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

$score = 85

if ($score -ge 90) 
{
    Write-Output "Sehr gut"
}
elseif ($score -ge 80)
{
    Write-Output "Gut"
}
elseif ($score -ge 60) 
{
    Write-Output "Bestanden"
}
else 
{
    Write-Output "Nicht bestanden"
}

function Addiere 
{
    param(
        [int]$a = 0,
        [int]$b = 0
    )

    $summe = $a + $b
    Write-Output $summe
}

if ($score -ge 80) 
{
    Write-Output "Be happy, you have over or equal from 80% score"
}
elseif ($score -ge 60) 
{
  Write-Output "Normal score"  
}
elseif ($score -ge 40)
{
    Write-Output "less score"
}
