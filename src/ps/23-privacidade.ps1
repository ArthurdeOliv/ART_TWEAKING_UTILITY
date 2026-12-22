# ---------- PRIVACIDADE E SEGURANCA (menu 17) ----------
# O .cmd escolhe pela variavel ART_PV. Cada funcao tem um grupo de estado proprio (priv-<id>) e cada
# permissao de app tambem (priv-acc-<id>), para a reversao desfazer um item de cada vez.

function Get-PrivAccess {
    return [ordered]@{
        location = @('Localizacao', @('location'))
        webcam = @('Camera', @('webcam'))
        microphone = @('Microfone', @('microphone'))
        files = @('Arquivos e Pastas', @('documentsLibrary','picturesLibrary','videosLibrary','musicLibrary','downloadsFolder','broadFileSystemAccess'))
        account = @('Informacoes da Conta', @('userAccountInformation'))
        contacts = @('Contatos', @('contacts'))
        email = @('E-mail', @('email'))
        calendar = @('Calendario', @('appointments'))
        calls = @('Chamadas e Historico', @('phoneCall','phoneCallHistory'))
        messages = @('Mensagens', @('chat'))
        tasks = @('Tarefas', @('userDataTasks'))
        radios = @('Radios', @('radios'))
        diag = @('Diagnostico de Apps', @('appDiagnostics'))
        motion = @('Atividade e Movimento', @('activity'))
    }
}

function Set-PrivAccess($id) {
    $item = (Get-PrivAccess)[$id]
    foreach ($cap in $item[1]) {
        foreach ($hive in @('HKLM:', 'HKCU:')) {
            Set-RegVal ('priv-acc-' + $id) ($hive + '\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\' + $cap) 'Value' 'Deny' 'String'
        }
    }
    Write-Ok ('Acesso bloqueado: ' + $item[0])
}

function Disable-PrivUpdaters {
    $g = 'priv-updaters'
    $found = 0
    foreach ($svc in @(Get-Service -Name 'gupdate', 'gupdatem', 'GoogleUpdater*', 'AdobeARMservice' -ErrorAction SilentlyContinue)) {
        Stop-Service -Name $svc.Name -Force -ErrorAction SilentlyContinue
        try {
            Set-RegVal $g ('HKLM:\SYSTEM\CurrentControlSet\Services\' + $svc.Name) 'Start' 4 'DWord'
            Write-Ok ('Servico desativado: ' + $svc.Name)
            $found++
        } catch { Write-Warn2 ('Nao foi possivel desativar o servico ' + $svc.Name) }
    }
    foreach ($t in @(Get-ScheduledTask -ErrorAction SilentlyContinue | Where-Object { ($_.TaskName -like 'GoogleUpdate*' -or $_.TaskName -like 'Adobe Acrobat Update*') -and $_.State -ne 'Disabled' })) {
        try {
            Disable-ScheduledTask -TaskPath $t.TaskPath -TaskName $t.TaskName -ErrorAction Stop | Out-Null
            Add-ArtState $g 'task' $t.TaskPath $t.TaskName $true 'Enabled' ''
            Write-Ok ('Tarefa desativada: ' + $t.TaskName)
            $found++
        } catch { Write-Warn2 ('Nao foi possivel desativar a tarefa ' + $t.TaskName) }
    }
    if ($found -eq 0) { Write-Warn2 'Nenhum atualizador do Google ou da Adobe ativo neste PC.' }
    else { Write-Warn2 'Atualize esses programas manualmente para receber correcoes de seguranca.' }
}

function Disable-PrivThirdParty {
    $g = 'priv-telemetry'
    foreach ($root in @('HKLM:\SOFTWARE\Policies\Adobe', 'HKLM:\SOFTWARE\WOW6432Node\Policies\Adobe')) {
        foreach ($prod in @('Adobe Acrobat', 'Acrobat Reader')) {
            Set-RegVal $g ($root + '\' + $prod + '\DC\FeatureLockDown') 'bUsageMeasurement' 0 'DWord'
        }
    }
    Write-Ok 'Adobe Acrobat e Reader: envio de dados de uso desativado'
    Set-RegVal $g 'HKLM:\SOFTWARE\Policies\Microsoft\VSCode' 'TelemetryLevel' 'off' 'String'
    Write-Ok 'VS Code: telemetria desativada por politica'
    Set-RegVal $g 'HKCU:\Software\Microsoft\MediaPlayer\Preferences' 'UsageTracking' 0 'DWord'
    Write-Ok 'Windows Media Player: rastreamento de uso desativado'
    Set-RegVal $g 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Environment' 'POWERSHELL_TELEMETRY_OPTOUT' '1' 'String'
    Write-Ok 'PowerShell 7: telemetria desativada (vale apos reiniciar)'
    if (Test-Path -LiteralPath 'HKCU:\Software\Piriform\CCleaner') {
        foreach ($n in @('Monitoring', 'SystemMonitoring', 'HelpImproveCCleaner')) {
            Set-RegVal $g 'HKCU:\Software\Piriform\CCleaner' $n '0' 'String'
        }
        Write-Ok 'CCleaner: monitoramento e envio de dados desativados'
    }
}

function Invoke-PrivApply {
    $what = [string]$env:ART_PV
    Write-Title 'PRIVACIDADE E SEGURANCA'
    $acc = Get-PrivAccess
    if ($what -eq 'acc-all') { foreach ($id in $acc.Keys) { Set-PrivAccess $id } }
    elseif ($what -like 'acc-*' -and $acc.Contains($what.Substring(4))) { Set-PrivAccess $what.Substring(4) }
    elseif ($what -eq 'camlock') {
        Set-RegVal 'priv-camlock' 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization' 'NoLockScreenCamera' 1 'DWord'
        Write-Ok 'Camera desativada na tela de bloqueio'
    }
    elseif ($what -eq 'drm') {
        Set-RegVal 'priv-drm' 'HKLM:\SOFTWARE\Policies\Microsoft\WMDRM' 'DisableOnline' 1 'DWord'
        Set-RegVal 'priv-drm' 'HKLM:\SOFTWARE\Policies\Microsoft\InputPersonalization' 'AllowInputPersonalization' 0 'DWord'
        Set-RegVal 'priv-drm' 'HKCU:\Software\Microsoft\Speech_OneCore\Settings\OnlineSpeechPrivacy' 'HasAccepted' 0 'DWord'
        Write-Ok 'DRM sem acesso a internet e reconhecimento de voz online desativado'
    }
    elseif ($what -eq 'feedback') {
        Set-RegVal 'priv-feedback' 'HKCU:\Software\Microsoft\Siuf\Rules' 'NumberOfSIUFInPeriod' 0 'DWord'
        Set-RegVal 'priv-feedback' 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection' 'DoNotShowFeedbackNotifications' 1 'DWord'
        Write-Ok 'Pedidos de feedback desativados'
    }
    elseif ($what -eq 'wpbt') {
        Set-RegVal 'priv-wpbt' 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager' 'DisableWpbtExecution' 1 'DWord'
        Write-Ok 'WPBT desativado (reinicie o PC)'
    }
    elseif ($what -eq 'bio') {
        Set-RegVal 'priv-bio' 'HKLM:\SOFTWARE\Policies\Microsoft\Biometrics' 'Enabled' 0 'DWord'
        Write-Ok 'Biometria desativada (reinicie o PC)'
    }
    elseif ($what -eq 'bitlocker') {
        Set-RegVal 'priv-bitlocker' 'HKLM:\SYSTEM\CurrentControlSet\Control\BitLocker' 'PreventDeviceEncryption' 1 'DWord'
        Write-Ok 'Criptografia automatica desativada. Unidades ja criptografadas continuam assim.'
    }
    elseif ($what -eq 'isolation') {
        Set-RegVal 'priv-isolation' 'HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity' 'Enabled' 0 'DWord'
        Write-Ok 'Isolamento de nucleo (Integridade da Memoria) desativado (reinicie o PC)'
    }
    elseif ($what -eq 'updaters') { Disable-PrivUpdaters }
    elseif ($what -eq 'telemetry') { Disable-PrivThirdParty }
    else { Write-Warn2 ('Ajuste de privacidade desconhecido: ' + $what) }
}

# ART_PV: "all" = tudo, "acc-all" = todas as permissoes, ou o id do item
function Invoke-PrivRevert {
    $what = [string]$env:ART_PV
    Write-Title 'PRIVACIDADE E SEGURANCA: reversao'
    $access = @((Get-PrivAccess).Keys | ForEach-Object { 'priv-acc-' + $_ })
    $others = @('camlock', 'drm', 'feedback', 'wpbt', 'bio', 'bitlocker', 'updaters', 'telemetry', 'isolation' | ForEach-Object { 'priv-' + $_ })
    if ($what -eq 'all') { $groups = $access + $others }
    elseif ($what -eq 'acc-all') { $groups = $access }
    else { $groups = @('priv-' + $what) }
    $n = @(Restore-ArtState $groups)[-1]
    if ($n -gt 0) { Write-Ok ('Itens restaurados: ' + $n + ' (reinicie o PC)') }
    else { Write-Warn2 'Nada a restaurar: o ART nao alterou isso neste PC.' }
}
