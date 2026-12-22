# ===================== HYPER-V (menu Debloat, opcao 13) =====================
# Guarda em ART_Tweaks_State.json apenas os recursos que estavam ativos, para a
# reversao nunca ligar o Hyper-V em um PC onde ele ja estava desligado.

function Disable-ArtHyperV {
    Write-Title 'Desativar Hyper-V'
    try {
        $all = @(Get-WindowsOptionalFeature -Online -ErrorAction Stop | Where-Object { $_.FeatureName -like 'Microsoft-Hyper-V*' })
    } catch {
        Write-Warn2 ('Nao foi possivel consultar os recursos do Windows: ' + $_.Exception.Message)
        return
    }
    $on = @($all | Where-Object { [string]$_.State -like 'Enable*' })
    if ($on.Count -eq 0) {
        Write-Warn2 'O Hyper-V ja esta desativado ou nao existe nesta edicao do Windows. Nada foi alterado.'
        return
    }

    # Anota tudo antes: desativar o recurso principal desliga os filhos junto.
    foreach ($f in $on) { Add-ArtState 'hyperv' 'feat' 'windows' $f.FeatureName $true 'Enabled' '' }

    Write-Host '   Aguarde, isso pode demorar alguns minutos...' -ForegroundColor White
    $fail = 0
    foreach ($f in @($on | Sort-Object { $_.FeatureName -ne 'Microsoft-Hyper-V-All' })) {
        try {
            $now = Get-WindowsOptionalFeature -Online -FeatureName $f.FeatureName -ErrorAction Stop
            if ([string]$now.State -like 'Enable*') {
                Disable-WindowsOptionalFeature -Online -FeatureName $f.FeatureName -NoRestart -ErrorAction Stop -WarningAction SilentlyContinue | Out-Null
            }
        } catch {
            $fail++
            Write-Warn2 ($f.FeatureName + ': ' + $_.Exception.Message)
        }
    }
    if ($fail -eq 0) { Write-Ok 'Hyper-V desativado. Reinicie o PC para concluir.' }
    else { Write-Warn2 ('Alguns itens nao foram desativados: ' + $fail) }
}

function Enable-ArtHyperV {
    Write-Title 'Reativar Hyper-V'
    $keep = @()
    $ok = 0
    $fail = 0
    foreach ($x in @(Get-ArtState)) {
        if ($x.G -ne 'hyperv') { $keep += $x; continue }
        try {
            # -All liga tambem os recursos "pai" necessarios.
            Enable-WindowsOptionalFeature -Online -FeatureName $x.N -All -NoRestart -ErrorAction Stop -WarningAction SilentlyContinue | Out-Null
            $ok++
        } catch {
            # Mantem o registro para poder tentar de novo.
            $keep += $x
            $fail++
            Write-Warn2 ($x.N + ': ' + $_.Exception.Message)
        }
    }
    if (($ok + $fail) -eq 0) {
        Write-Warn2 'Nada para restaurar: o ART nao desativou o Hyper-V neste PC (ou ele ja foi revertido).'
        return
    }
    Save-ArtState $keep
    if ($fail -eq 0) { Write-Ok 'Hyper-V reativado. Reinicie o PC para concluir.' }
    else { Write-Warn2 ('Alguns itens nao foram reativados: ' + $fail) }
}
