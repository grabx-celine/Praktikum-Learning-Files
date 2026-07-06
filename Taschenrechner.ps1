
while ($true)
{
    $zahl1 = [double](Read-Host "Zahl 1 (oder 'exit')")

    if ($zahl1 -eq "exit") { break }

    $operator = Read-Host "Operator (+ - * /)"
    $zahl5 = [double](Read-Host "Zahl 5")

    switch ($operator)
    {
        "+" { $ergebnis = $zahl1 + $zahl5 }
        "-" { $ergebnis = $zahl1 - $zahl5 }
        "*" { $ergebnis = $zahl1 * $zahl5 }
        "/" { $ergebnis = $zahl1 / $zahl5 }
        default { Write-Host "Fehler"; continue }
    }

    Write-Host "Ergebnis: $ergebnis"
}

if ($zahl -eq 100) { break }
$operator = Read-Host "Operator"