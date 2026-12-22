# ---------- WINDOWS UPDATE ----------
# Um grupo de estado por funcao (wu-entrega, wu-limitada, wu-drivers, wu-seguranca, wu-pausa, wu-off), para o menu de
# reversao poder desfazer cada funcao separada. Tudo e feito por politica ou valor de registro, com Set-RegVal.
# O .cmd escolhe a funcao pela variavel ART_WU: entrega, limitada, drivers, seguranca, pausa ou desativar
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
        desativar = 'wu-off'
    }
}

# Desativa o Windows Update por politica, servicos e tarefas agendadas. Tudo vai para o grupo 'wu-off'.
# O Windows protege alguns servicos e tarefas: o que ele nao deixar mudar e avisado na tela.
function Disable-WuTotal {
    $pol = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'
    $au = $pol + '\AU'

    Set-RegVal 'wu-off' $au 'NoAutoUpdate' 1 'DWord'
    Set-RegVal 'wu-off' $au 'UseWUServer' 1 'DWord'
    # Servidor local que nao existe: a verificacao de atualizacoes nao chega na Microsoft
    Set-RegVal 'wu-off' $pol 'WUServer' 'http://127.0.0.1' 'String'
    Set-RegVal 'wu-off' $pol 'WUStatusServer' 'http://127.0.0.1' 'String'
    Set-RegVal 'wu-off' $pol 'DoNotConnectToWindowsUpdateInternetLocations' 1 'DWord'
    Set-RegVal 'wu-off' $pol 'SetDisableUXWUAccess' 1 'DWord'
    Write-Ok 'Politicas aplicadas: sem verificacao, download ou instalacao automatica'

    foreach ($n in @('wuauserv', 'UsoSvc', 'WaaSMedicSvc')) {
        if (-not (Get-Service -Name $n -ErrorAction SilentlyContinue)) { continue }
        $path = 'HKLM:\SYSTEM\CurrentControlSet\Services\' + $n
        Stop-Service -Name $n -Force -ErrorAction SilentlyContinue
        try { Set-RegVal 'wu-off' $path 'Start' 4 'DWord' } catch { }
        if ((Get-ItemProperty -LiteralPath $path -ErrorAction SilentlyContinue).Start -eq 4) { Write-Ok ('Servico desativado: ' + $n) }
        else { Write-Warn2 ('O Windows nao deixou desativar o servico ' + $n) }
    }

    $ok = 0
    $falhou = 0
    foreach ($tp in @('\Microsoft\Windows\WindowsUpdate\', '\Microsoft\Windows\UpdateOrchestrator\')) {
        foreach ($t in @(Get-ScheduledTask -TaskPath $tp -ErrorAction SilentlyContinue | Where-Object { $_.State -ne 'Disabled' })) {
            try {
                Disable-ScheduledTask -TaskPath $t.TaskPath -TaskName $t.TaskName -ErrorAction Stop | Out-Null
                Add-ArtState 'wu-off' 'task' $t.TaskPath $t.TaskName $true 'Enabled' ''
                $ok++
            } catch { $falhou++ }
        }
    }
    Write-Ok ('Tarefas agendadas desativadas: ' + $ok)
    if ($falhou -gt 0) { Write-Warn2 ('Tarefas protegidas pelo Windows que continuam ativas: ' + $falhou) }
    Write-Warn2 'Este PC fica SEM correcoes de seguranca ate voce reverter. Reinicie para finalizar.'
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
    elseif ($what -eq 'desativar') {
        Disable-WuTotal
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
