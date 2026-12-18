# ---------- WINDOWS UPDATE ----------
# Um grupo de estado por funcao (wu-entrega, wu-limitada, wu-drivers, wu-seguranca, wu-pausa), para o menu de
# reversao poder desfazer cada funcao separada. Tudo e feito por politica ou valor de registro, com Set-RegVal.
# O .cmd escolhe a funcao pela variavel ART_WU: entrega, limitada, drivers, seguranca ou pausa
# (e "all" na reversao, para voltar todas).
# As politicas valem na proxima verificacao do Windows Update. Em edicao Home ou em PC de empresa
# (WSUS, Intune, GPO) algumas podem ser ignoradas ou sobrepostas.

function Get-WuGroups {
    return @{
        entrega   = 'wu-entrega'
        limitada  = 'wu-limitada'
        drivers   = 'wu-drivers'
        seguranca = 'wu-seguranca'
        pausa     = 'wu-pausa'
    }
}

function Invoke-WuApply {
    $what = [string]$env:ART_WU
    $pol = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'
    $ux = 'HKLM:\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings'
    Write-Title 'WINDOWS UPDATE'

    $dominio = $false
    try { $dominio = [bool](Get-CimInstance Win32_ComputerSystem).PartOfDomain } catch { $dominio = $false }
    if ($dominio) {
        Write-Warn2 'Este PC faz parte de um dominio: as politicas da empresa podem sobrepor o que o ART aplicar aqui.'
    }

    if ($what -eq 'entrega') {
        # 0 = so baixa da Microsoft (sem receber nem enviar partes de outros PCs)
        Set-RegVal 'wu-entrega' 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization' 'DODownloadMode' 0 'DWord'
        Write-Ok 'Este PC nao envia nem recebe partes de atualizacao de outros PCs'
    }
    elseif ($what -eq 'limitada') {
        Set-RegVal 'wu-limitada' $ux 'AllowAutoWindowsUpdateDownloadOverMeteredNetwork' 0 'DWord'
        Write-Ok 'O Windows Update nao baixa atualizacoes em rede limitada (com franquia)'
    }
    elseif ($what -eq 'drivers') {
        Set-RegVal 'wu-drivers' $pol 'ExcludeWUDriversInQualityUpdate' 1 'DWord'
        Set-RegVal 'wu-drivers' 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching' 'SearchOrderConfig' 0 'DWord'
        Write-Ok 'O Windows Update nao instala nem atualiza drivers sozinho (use o site do fabricante)'
    }
    elseif ($what -eq 'seguranca') {
        Set-RegVal 'wu-seguranca' $pol 'DeferFeatureUpdates' 1 'DWord'
        Set-RegVal 'wu-seguranca' $pol 'DeferFeatureUpdatesPeriodInDays' 365 'DWord'
        Set-RegVal 'wu-seguranca' $pol 'BranchReadinessLevel' 16 'DWord'
        Write-Ok 'Atualizacoes de recursos adiadas por 365 dias (as de seguranca continuam chegando)'
    }
    elseif ($what -eq 'pausa') {
        Set-RegVal 'wu-pausa' $ux 'FlightSettingsMaxPauseDays' 3550 'DWord'
        Write-Ok 'O limite para pausar as atualizacoes em Configuracoes subiu para 3550 dias'
    }
    else {
        Write-Warn2 ('Ajuste do Windows Update desconhecido: ' + $what)
    }
}

function Invoke-WuRevert {
    $what = [string]$env:ART_WU
    $map = Get-WuGroups
    Write-Title 'WINDOWS UPDATE: reversao'
    if (([string]::IsNullOrEmpty($what)) -or ($what -eq 'all')) {
        $groups = @($map.Values)
    }
    elseif ($map.ContainsKey($what)) {
        $groups = @($map[$what])
    }
    else {
        Write-Warn2 ('Ajuste do Windows Update desconhecido: ' + $what)
        return
    }
    $n = @(Restore-ArtState $groups)[-1]
    if ($n -gt 0) { Write-Ok ('Itens restaurados: ' + $n) }
    else { Write-Warn2 'Nada a restaurar: o ART nao alterou isso neste PC.' }
}
