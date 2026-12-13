# ---------- ENERGIA ----------
# Plano Ultimate Performance: reaproveita o plano "ART Ultimate Performance" se ele ja existir,
# senao cria uma copia, e ativa. Sem Ultimate, tenta o plano de Alto Desempenho.
function Set-UltimatePlan {
    $g = $null
    $l = powercfg /list | Out-String
    if ($l -match '([0-9a-fA-F-]{36})\s+\(ART Ultimate Performance\)') {
        $g = $Matches[1]
    }
    else {
        $o = powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 | Out-String
        if ($o -match '([0-9a-fA-F-]{36})') {
            $g = $Matches[1]
            powercfg /changename $g 'ART Ultimate Performance' | Out-Null
        }
    }
    if ($g) {
        powercfg /setactive $g
        Write-Host ' Ultimate Performance plan is now active'
    }
    else {
        powercfg /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c 2>$null
        if ($LASTEXITCODE -eq 0) {
            Write-Host ' Ultimate Performance is not available here, High Performance is active'
        }
        else {
            Write-Host ' No performance power plan is available on this PC'
        }
    }
}

