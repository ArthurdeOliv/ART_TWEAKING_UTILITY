# ---------- ENERGIA ----------
# Plano Ultimate Performance: reaproveita o plano "ART Ultimate Performance" se ele ja existir,
# senao cria uma copia, e ativa. Sem Ultimate, tenta o plano de Alto Desempenho.
# Perfil Escritorio: Alto desempenho so quando o chassi confirma que e desktop. Notebook ou duvida: nao muda o plano.
function Set-OfficePowerPlan {
    Write-Title 'ENERGIA: perfil Escritorio'
    $desktopTypes = @(3, 4, 5, 6, 7, 13, 15, 16, 17, 23, 24, 34, 35, 36)
    $laptopTypes = @(8, 9, 10, 14, 30, 31, 32)
    $types = @((Get-CimInstance Win32_SystemEnclosure).ChassisTypes | ForEach-Object { [int]$_ })
    $isLaptop = @($types | Where-Object { $laptopTypes -contains $_ }).Count -gt 0
    $isDesktop = @($types | Where-Object { $desktopTypes -contains $_ }).Count -gt 0
    if ($isLaptop -or (-not $isDesktop)) {
        Write-Host '   Notebook ou tipo de PC nao confirmado: o plano de energia atual foi mantido.' -ForegroundColor Gray
        return
    }
    # Guarda o plano ativo para a reversao (menu 10, item 1, ou reverter o perfil)
    Save-PwrPlanSnap
    powercfg /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c 2>$null
    if ($LASTEXITCODE -eq 0) { Write-Ok 'Plano Alto desempenho ativado (desktop)' }
    else { Write-Warn2 'Este PC nao tem o plano Alto desempenho. O plano atual foi mantido.' }
}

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


# Relatorio de bateria do Windows (menu 10, opcao 5). So le: nao muda nada no sistema.
function Show-BatteryReport {
    Write-Title 'ENERGIA: relatorio de bateria'
    if (-not @(Get-CimInstance Win32_Battery -ErrorAction SilentlyContinue).Count) {
        Write-Warn2 'Nenhuma bateria encontrada neste PC. O relatorio e para notebooks.'
        return
    }
    $dir = Join-Path $env:USERPROFILE 'ART_Backups'
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
    $file = Join-Path $dir ('bateria_{0:yyyy-MM-dd_HHmm}.html' -f (Get-Date))
    & powercfg /batteryreport /output $file | Out-Null
    if ($LASTEXITCODE -eq 0 -and (Test-Path -LiteralPath $file)) {
        Write-Ok ('Relatorio salvo em ' + $file)
        Start-Process explorer.exe ('"' + $file + '"')
    } else { Write-Warn2 'O Windows nao conseguiu gerar o relatorio.' }
}
