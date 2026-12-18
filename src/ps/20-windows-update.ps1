# ---------- WINDOWS UPDATE ----------
# Grupo de estado: 'wu'. Tudo e feito por politica ou por valor de registro, com Set-RegVal, e volta com
# Restore-ArtState @('wu') (o "Modo padrao" do menu). O .cmd escolhe o que aplicar pela variavel ART_WU:
# entrega, limitada, drivers, seguranca ou pausa.
# As politicas valem na proxima verificacao do Windows Update. Em edicao Home ou em PC de empresa
# (WSUS, Intune, GPO) algumas podem ser ignoradas ou sobrepostas.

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
        Set-RegVal 'wu' 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization' 'DODownloadMode' 0 'DWord'
        Write-Ok 'Otimizacao de Entrega: este PC nao envia nem recebe partes de atualizacao de outros PCs'
    }
    elseif ($what -eq 'limitada') {
        Set-RegVal 'wu' $ux 'AllowAutoWindowsUpdateDownloadOverMeteredNetwork' 0 'DWord'
        Write-Ok 'Conexao limitada: o Windows Update nao baixa atualizacoes em rede com franquia'
    }
    elseif ($what -eq 'drivers') {
        Set-RegVal 'wu' $pol 'ExcludeWUDriversInQualityUpdate' 1 'DWord'
        Set-RegVal 'wu' 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching' 'SearchOrderConfig' 0 'DWord'
        Write-Ok 'Drivers: o Windows Update nao instala nem atualiza drivers sozinho (use o site do fabricante)'
    }
    elseif ($what -eq 'seguranca') {
        Set-RegVal 'wu' $pol 'DeferFeatureUpdates' 1 'DWord'
        Set-RegVal 'wu' $pol 'DeferFeatureUpdatesPeriodInDays' 365 'DWord'
        Set-RegVal 'wu' $pol 'BranchReadinessLevel' 16 'DWord'
        Write-Ok 'So seguranca: atualizacoes de recursos adiadas por 365 dias (as de seguranca continuam chegando)'
    }
    elseif ($what -eq 'pausa') {
        Set-RegVal 'wu' $ux 'FlightSettingsMaxPauseDays' 3550 'DWord'
        Write-Ok 'Pausa: o limite para pausar as atualizacoes em Configuracoes subiu para 3550 dias'
    }
    else {
        Write-Warn2 ('Ajuste do Windows Update desconhecido: ' + $what)
    }
}

function Invoke-WuRevert {
    Write-Title 'WINDOWS UPDATE: modo padrao'
    $n = @(Restore-ArtState @('wu'))[-1]
    Write-Ok ('Itens restaurados: ' + $n)
}
