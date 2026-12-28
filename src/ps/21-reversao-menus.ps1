# ---------- REVERSAO POR MENU: OTIMIZACOES GERAIS, RAM, GPU, CPU, USB E DISCO ----------
# Esses menus aplicam os ajustes direto no .cmd. Antes de aplicar, o .cmd chama um modo snap_*,
# que guarda o valor ORIGINAL de cada item sem alterar nada (Add-ArtState guarda uma unica vez:
# aplicar de novo nao apaga o original). A reversao de cada item restaura so o grupo dele.
# Um valor que dois menus mexem fica com o menu que registrou primeiro (Test-ArtOwned), para
# a reversao nunca gravar de volta um valor que ja era ajuste do ART.

function Test-ArtOwned($t, $p, $n) {
    foreach ($x in @(Get-ArtState)) {
        if (($x.T -eq $t) -and ($x.P -eq $p) -and ($x.N -eq $n)) { return $true }
    }
    return $false
}

# Registro: guarda o valor atual (ou que ele nao existe) para a reversao.
function Save-RegSnap($g, $path, $name) {
    if (Test-ArtOwned 'reg' $path $name) { return }
    $existed = $false
    $old = $null
    $kind = ''
    if (Test-Path -LiteralPath $path) {
        $item = Get-Item -LiteralPath $path
        if ($item.GetValueNames() -contains $name) {
            $existed = $true
            $old = $item.GetValue($name, $null, [Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames)
            $kind = $item.GetValueKind($name).ToString()
        }
    }
    Add-ArtState $g 'reg' $path $name $existed $old $kind
}

# bcdedit: guarda o valor do elemento no boot atual (ou que ele nao existe).
function Save-BcdSnap($g, $name) {
    if (Test-ArtOwned 'bcd' 'current' $name) { return }
    $o = (& bcdedit /enum '{current}' 2>$null) | Out-String
    $m = [regex]::Match($o, '(?im)^\s*' + [regex]::Escape($name) + '\s+(\S+)')
    if ($m.Success) { Add-ArtState $g 'bcd' 'current' $name $true $m.Groups[1].Value '' }
    else { Add-ArtState $g 'bcd' 'current' $name $false '' '' }
}

# fsutil behavior: so guarda se ninguem guardou antes (o primeiro registro e o valor original).
function Save-FsuSnap($g, $name) {
    if (Test-ArtOwned 'fsu' 'behavior' $name) { return }
    $o = (& fsutil behavior query $name 2>$null) | Out-String
    $m = [regex]::Match($o, '=\s*(\d+)')
    if ($m.Success) { Add-ArtState $g 'fsu' 'behavior' $name $true $m.Groups[1].Value '' }
}

# Compressao de memoria e combinacao de paginas (Get-MMAgent).
function Save-MmaSnap($g) {
    $a = Get-MMAgent
    if (-not $a) { return }
    if (-not (Test-ArtOwned 'mma' 'agent' 'MemoryCompression')) { Add-ArtState $g 'mma' 'agent' 'MemoryCompression' $true ([string]$a.MemoryCompression) '' }
    if (-not (Test-ArtOwned 'mma' 'agent' 'PageCombining')) { Add-ArtState $g 'mma' 'agent' 'PageCombining' $true ([string]$a.PageCombining) '' }
}

# Tarefa agendada: so guarda se ela existe e esta ativa (a reversao reativa).
function Save-TaskSnap($g, $path, $name) {
    $t = Get-ScheduledTask -TaskPath $path -TaskName $name
    if ($t -and ($t.State -ne 'Disabled')) { Add-ArtState $g 'task' $path $name $true ([string]$t.State) '' }
}

# Valor do plano de energia (CA e bateria), no mesmo formato que Set-PowerIdx grava.
function Save-PowerSnap($g, $scheme, $sub, $setting) {
    $o = (& powercfg /q $scheme $sub $setting) | Out-String
    $m = [regex]::Matches($o, '0x[0-9a-fA-F]{8}')
    if ($m.Count -lt 2) { return }
    $ac = [Convert]::ToInt32($m[$m.Count - 2].Value, 16)
    $dc = [Convert]::ToInt32($m[$m.Count - 1].Value, 16)
    Add-ArtState $g 'pcfg' $scheme ($sub + '|' + $setting) $true ([string]$ac + ',' + [string]$dc) ''
}

function Show-RevertResult($n, $extra) {
    $c = 0
    if ($n) { $c = [int]$n }
    if ($c -gt 0) { Write-Ok ('Itens restaurados: ' + $c + '. ' + $extra) }
    else { Write-Warn2 'Nada para restaurar: o ART nao registrou este ajuste neste PC (ou ele ja foi revertido).' }
}

function Invoke-GroupRevert($title, $groups, $extra) {
    Write-Title $title
    $n = @(Restore-ArtState $groups)[-1]
    Show-RevertResult $n $extra
}

# ===== Menu 1: Otimizacoes Gerais (grupo geral) =====
function Save-GeralSnap {
    $g = 'geral'
    foreach ($nm in @('FpsAll', 'FpsStatusGames', 'FpsStatusGamesAll', 'GameFluidity')) { Save-RegSnap $g 'HKCU:\SOFTWARE\Microsoft\Games' $nm }
    foreach ($nm in @('disabledynamictick', 'useplatformclock', 'useplatformtick')) { Save-BcdSnap $g $nm }
    foreach ($x in @(Get-PnpDevice -ErrorAction SilentlyContinue | Where-Object { $_.InstanceId -like 'ACPI\PNP0103*' })) {
        if ([string]$x.Status -eq 'OK') { Add-ArtState $g 'dev' $x.InstanceId 'HPET' $true 'OK' '' }
    }
    Save-RegSnap $g 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\kernel' 'GlobalTimerResolutionRequest'
    foreach ($nm in @('MouseThreshold1', 'MouseThreshold2')) { Save-RegSnap $g 'HKCU:\Control Panel\Mouse' $nm }
    Save-RegSnap $g 'HKCU:\Control Panel\Accessibility\Keyboard Response' 'Flags'
    Save-RegSnap $g 'HKCU:\Control Panel\Accessibility\StickyKeys' 'Flags'
    foreach ($nm in @('Flags', 'MaximumSpeed', 'TimeToMaximumSpeed')) { Save-RegSnap $g 'HKCU:\Control Panel\Accessibility\MouseKeys' $nm }
    Save-FsuSnap $g 'memoryusage'
    Save-FsuSnap $g 'disablelastaccess'
    $mm = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile'
    $vals = @('Affinity', 'Background Only', 'BackgroundPriority', 'Clock Rate', 'GPU Priority', 'Priority', 'Scheduling Category', 'SFIO Priority', 'Latency Sensitive')
    foreach ($task in @('Low Latency', 'Games')) {
        foreach ($nm in $vals) { Save-RegSnap $g ($mm + '\Tasks\' + $task) $nm }
    }
    Save-RegSnap $g $mm 'SystemResponsiveness'
    Save-RegSnap $g 'HKLM:\SYSTEM\CurrentControlSet\Control\PriorityControl' 'Win32PrioritySeparation'
    Save-RegSnap $g 'HKCU:\Control Panel\Desktop' 'MenuShowDelay'
    $cs = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\csrss.exe\PerfOptions'
    foreach ($nm in @('CpuPriorityClass', 'IoPriority')) { Save-RegSnap $g $cs $nm }
    foreach ($nm in @('AllowAutoGameMode', 'AutoGameModeEnabled')) { Save-RegSnap $g 'HKCU:\SOFTWARE\Microsoft\GameBar' $nm }
    Save-RegSnap $g 'HKCU:\SOFTWARE\Microsoft\DirectX\UserGpuPreferences' 'DirectXUserGlobalSettings'
}

function Invoke-GeralRevert {
    Invoke-GroupRevert 'OTIMIZACOES GERAIS: restaurando os valores originais' @('geral') 'Reinicie o PC.'
}

# ===== Menu 5: Memoria/RAM (grupo ram) =====
function Save-RamSnap {
    $g = 'ram'
    Save-MmaSnap $g
    Save-RegSnap $g 'HKLM:\SYSTEM\CurrentControlSet\Control' 'SvcHostSplitThresholdInKB'
    Save-RegSnap $g 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management' 'DisablePagingExecutive'
}

function Invoke-RamRevert {
    Invoke-GroupRevert 'MEMORIA/RAM: restaurando os valores originais' @('ram') 'Reinicie o PC.'
}

# ===== Menu 7: GPU (grupos gpu-nvidia, gpu-amd, gpu-intel; Jogos, Perfil e iGPU ja tinham os seus) =====
# Mesma busca das chaves de classe do driver que o .cmd usa (MatchingDeviceId com o fabricante).
function Get-GpuClassKeys($ven) {
    $root = 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}'
    $out = @()
    foreach ($k in @(Get-ChildItem -LiteralPath $root -ErrorAction SilentlyContinue)) {
        if ($k.PSChildName -notmatch '[0-9]{4}$') { continue }
        $id = [string](Get-ItemProperty -LiteralPath $k.PSPath -ErrorAction SilentlyContinue).MatchingDeviceId
        if ($id -match $ven) { $out += ('Registry::' + $k.Name) }
    }
    return $out
}

function Get-GpuPnpIds($prefix) {
    $out = @()
    foreach ($v in @(Get-CimInstance Win32_VideoController -ErrorAction SilentlyContinue)) {
        $id = [string]$v.PNPDeviceID
        if ($id -like ($prefix + '*')) { $out += $id }
    }
    return $out
}

# Prioridade do dispositivo, limite de mensagens e MSI da GPU (Enum do Windows).
function Save-GpuEnumSnap($g, $prefix) {
    foreach ($id in @(Get-GpuPnpIds $prefix)) {
        $b = 'HKLM:\SYSTEM\CurrentControlSet\Enum\' + $id + '\Device Parameters\Interrupt Management'
        Save-RegSnap $g ($b + '\Affinity Policy') 'DevicePriority'
        Save-RegSnap $g ($b + '\MessageSignaledInterruptProperties') 'MessageNumberLimit'
        Save-RegSnap $g ($b + '\MessageSignaledInterruptProperties') 'MSISupported'
    }
}

function Save-GpuNvidiaSnap {
    $g = 'gpu-nvidia'
    $cls = @('D3PCLatency', 'F1TransitionLatency', 'LOWLATENCY', 'Node3DLowLatency', 'PciLatencyTimerControl', 'RMDeepL1EntryLatencyUsec', 'RmGspcMaxFtuS', 'RmGspcMinFtuS', 'RmGspcPerioduS', 'VRDirectFlipDPCDelayUs', 'VRDirectFlipTimingMarginUs', 'VRDirectJITFlipMsHybridFlipDelayUs', 'vrrCursorMarginUs', 'vrrDeflickerMarginUs', 'vrrDeflickerMaxUs')
    foreach ($k in @(Get-GpuClassKeys 'ven_10de')) {
        foreach ($nm in $cls) { Save-RegSnap $g $k $nm }
    }
    Save-GpuEnumSnap $g 'PCI\VEN_10DE'
    Save-FsuSnap $g 'memoryusage'
    Save-RegSnap $g 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run' 'NvBackend'
    foreach ($nm in @('EnableRID66610', 'EnableRID64640', 'EnableRID44231')) { Save-RegSnap $g 'HKLM:\SOFTWARE\NVIDIA Corporation\Global\FTS' $nm }
    $guid = '{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}'
    foreach ($t in @('NvTmRep_CrashReport1_', 'NvTmRep_CrashReport2_', 'NvTmRep_CrashReport3_', 'NvTmRep_CrashReport4_', 'NvDriverUpdateCheckDaily_', 'NVIDIA GeForce Experience SelfUpdate_', 'NvTmMon_')) {
        Save-TaskSnap $g '\' ($t + $guid)
    }
    Save-RegSnap $g 'HKLM:\SYSTEM\CurrentControlSet\Services\GpuEnergyDrv' 'Start'
}

function Save-GpuAmdSnap {
    $g = 'gpu-amd'
    $cls = @('3D_Refresh_Rate_Override_DEF', 'AllowSnapshot', 'AllowSubscription', 'AllowRSOverlay', 'Adaptive De-interlacing', 'AllowSkins', 'DisableSAMUPowerGating', 'DisableUVDPowerGatingDynamic', 'DisableVCEPowerGating', 'DisablePowerGating', 'DisabledrmdmaPowerGating', 'EnableVceSwClockGating', 'EnableUvdClockGating', 'EnableAspmL0s', 'EnableAspmL1', 'EnableUlps', 'EnableUlps_NA', 'DisableBlockWrite', 'StutterMode', 'PP_SclkDeepSleepDisable', 'PP_GPUPowerDownEnabled')
    $umd = @('Main3D_DEF', 'Main3D', 'FlipQueueSize', 'ShaderCache', 'TFQ')
    foreach ($k in @(Get-GpuClassKeys 'ven_1002')) {
        foreach ($nm in $cls) { Save-RegSnap $g $k $nm }
        foreach ($nm in $umd) { Save-RegSnap $g ($k + '\UMD') $nm }
    }
    Save-GpuEnumSnap $g 'PCI\VEN_1002'
    Save-RegSnap $g 'HKLM:\SYSTEM\CurrentControlSet\Services\GpuEnergyDrv' 'Start'
    Save-RegSnap $g 'HKLM:\SYSTEM\CurrentControlSet\Services\amdlog' 'Start'
    $pw = @('QosManagesIdleProcessors', 'DisableVsyncLatencyUpdate', 'DisableSensorWatchdog', 'CoalescingTimerInterval', 'InterruptSteeringDisabled', 'LowLatencyScalingPercentage', 'HighPerformance', 'HighestPerformance', 'MinimumThrottlePercent', 'MaximumThrottlePercent', 'MaximumPerformancePercent', 'InitialUnparkCount')
    foreach ($nm in $pw) { Save-RegSnap $g 'HKLM:\SYSTEM\CurrentControlSet\Control\Power' $nm }
    Save-FsuSnap $g 'memoryusage'
}

function Save-GpuIntelSnap {
    $g = 'gpu-intel'
    $cls = @('Disable_OverlayDSQualityEnhancement', 'IncreaseFixedSegment', 'AdaptiveVsyncEnable', 'DisablePFonDP')
    foreach ($k in @(Get-GpuClassKeys 'ven_8086')) {
        foreach ($nm in $cls) { Save-RegSnap $g $k $nm }
    }
}

function Invoke-GpuNvidiaRevert {
    Invoke-GroupRevert 'GPU NVIDIA: restaurando os valores originais' @('gpu-nvidia') 'Reinicie o PC.'
}

function Invoke-GpuAmdRevert {
    Invoke-GroupRevert 'GPU AMD: restaurando os valores originais' @('gpu-amd') 'Reinicie o PC.'
}

function Invoke-GpuIntelRevert {
    Invoke-GroupRevert 'GPU INTEL: restaurando os valores originais' @('gpu-intel') 'Reinicie o PC.'
}

function Invoke-GameTelaRevert {
    Invoke-GroupRevert 'JOGOS E TELA: restaurando HAGS, MPO e tela cheia' @('game') 'Reinicie o PC.'
}

function Invoke-GamePerfilRevert {
    Invoke-GroupRevert 'PERFIL POR JOGO: restaurando prioridades e GPU dos jogos' @('gameprof') 'Vale na proxima vez que o jogo abrir.'
}

function Invoke-GpuAllRevert {
    Invoke-GroupRevert 'GPU: restaurando todos os ajustes do menu' @('gpu-nvidia', 'gpu-amd', 'gpu-intel', 'game', 'gameprof', 'igpu') 'Reinicie o PC.'
}

# ===== Menu 8: CPU (grupo cpu-base; os extras ja usam o grupo cpu) =====
function Save-CpuBaseSnap {
    $g = 'cpu-base'
    Save-RegSnap $g 'HKLM:\SYSTEM\CurrentControlSet\Control\Power' 'CoreParkingDisabled'
    $scheme = [regex]::Match(((& powercfg /getactivescheme) | Out-String), '[0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}').Value
    if (-not $scheme) { return }
    foreach ($nm in @('CPMINCORES', 'SYSCOOLPOL', 'PROCTHROTTLEMIN', 'THROTTLING')) { Save-PowerSnap $g $scheme 'SUB_PROCESSOR' $nm }
}

# ===== Menu 9: USB (grupo usb) =====
function Save-UsbSnap {
    $g = 'usb'
    foreach ($c in @(Get-CimInstance Win32_USBController -ErrorAction SilentlyContinue)) {
        $id = [string]$c.PNPDeviceID
        if ($id -notlike 'PCI\VEN_*') { continue }
        $p = 'HKLM:\SYSTEM\CurrentControlSet\Enum\' + $id + '\Device Parameters'
        foreach ($nm in @('AllowIdleIrpInD3', 'D3ColdSupported', 'EnhancedPowerManagementEnabled')) { Save-RegSnap $g $p $nm }
    }
    Save-RegSnap $g 'HKLM:\SYSTEM\CurrentControlSet\Services\USB' 'DisableSelectiveSuspend'
}

function Invoke-UsbRevert {
    Invoke-GroupRevert 'USB: restaurando os valores originais' @('usb') 'Reinicie o PC.'
}

# ===== Menu 12: Disco (grupos disk-cache, disk-storport, disk-ssd, disk-temp, disk-storsense) =====
# Cache de gravacao do usuario: mesmas chaves que o .cmd encontra (classe de disco no Enum).
function Save-DiskCacheSnap {
    foreach ($ln in @(& reg query 'HKLM\SYSTEM\CurrentControlSet\Enum' /f '{4d36e967-e325-11ce-bfc1-08002be10318}' /d /s 2>$null)) {
        $s = ([string]$ln).Trim()
        if ($s -notmatch '^HKEY_') { continue }
        Save-RegSnap 'disk-cache' ('Registry::' + $s + '\Device Parameters\Disk') 'UserWriteCacheSetting'
    }
}

# Idle Power Management do StorPort: mesmas chaves que o .cmd encontra (terminam em StorPort).
function Save-DiskStorportSnap {
    foreach ($ln in @(& reg query 'HKLM\SYSTEM\CurrentControlSet\Enum' /s /f 'StorPort' 2>$null)) {
        $s = ([string]$ln).Trim()
        if (($s -match '^HKEY_') -and ($s -match 'StorPort$')) { Save-RegSnap 'disk-storport' ('Registry::' + $s) 'EnableIdlePowerManagement' }
    }
}

function Invoke-DiskCacheRevert {
    Invoke-GroupRevert 'DISCO: restaurando o cache de gravacao do usuario' @('disk-cache') 'Reinicie o PC.'
}

function Invoke-DiskStorportRevert {
    Invoke-GroupRevert 'DISCO: restaurando a economia de energia do SSD/NVMe' @('disk-storport') 'Reinicie o PC.'
}

function Invoke-DiskSsdRevert {
    Invoke-GroupRevert 'DISCO: restaurando indexacao e desfragmentacao agendada' @('disk-ssd') 'O TRIM nao e desfeito: ele ja e o padrao do Windows.'
}

function Invoke-DiskStorageSenseRevert {
    Invoke-GroupRevert 'DISCO: restaurando o Sensor de Armazenamento' @('disk-storsense') 'Confira em Configuracoes > Sistema > Armazenamento.'
}

function Invoke-DiskTempRevert {
    Invoke-GroupRevert 'DISCO: restaurando a pasta Temp' @('disk-temp') 'Faca logoff ou reinicie. A pasta ART_Temp nao e apagada.'
}

# Varios valores do mesmo caminho de registro.
function Save-RegSnapMany($g, $path, $names) {
    foreach ($nm in $names) { Save-RegSnap $g $path $nm }
}

# ===== Menu 2: Mouse e Teclado (grupos kbm-reg e kbm-fila) =====
function Save-KbmRegSnap {
    $g = 'kbm-reg'
    $acc = 'HKCU:\Control Panel\Accessibility'
    foreach ($k in @('Keyboard Response', 'ToggleKeys', 'StickyKeys', 'MouseKeys')) { Save-RegSnap $g ($acc + '\' + $k) 'Flags' }
    Save-RegSnapMany $g 'HKCU:\Control Panel\Mouse' @('MouseSpeed', 'MouseThreshold1', 'MouseThreshold2', 'MouseSensitivity')
    Save-RegSnapMany $g 'HKCU:\Control Panel\Keyboard' @('KeyboardDelay', 'KeyboardSpeed')
}

function Save-KbmFilaSnap {
    $g = 'kbm-fila'
    Save-RegSnap $g 'HKLM:\SYSTEM\CurrentControlSet\Services\mouclass\Parameters' 'MouseDataQueueSize'
    Save-RegSnap $g 'HKLM:\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters' 'KeyboardDataQueueSize'
}

function Invoke-KbmRegRevert {
    Invoke-GroupRevert 'MOUSE E TECLADO: restaurando os ajustes de registro' @('kbm-reg') 'Faca logoff ou reinicie o PC.'
}

function Invoke-KbmFilaRevert {
    Invoke-GroupRevert 'MOUSE E TECLADO: restaurando a fila de dados' @('kbm-fila') 'Reinicie o PC.'
}

function Invoke-KbmAllRevert {
    Invoke-GroupRevert 'MOUSE E TECLADO: restaurando todos os ajustes do menu' @('kbm-reg', 'kbm-fila', 'kbm-num') 'Faca logoff ou reinicie o PC.'
}

# Opcao 3: NumLock ligado. .DEFAULT vale para a tela de entrada; HKCU, para a conta. 2 = NumLock ligado.
function Set-ArtNumLock {
    Write-Title 'MOUSE E TECLADO: NumLock ao iniciar'
    foreach ($root in @('Registry::HKEY_USERS\.DEFAULT', (Get-WinUserRoot))) {
        Set-RegVal 'kbm-num' ($root + '\Control Panel\Keyboard') 'InitialKeyboardIndicators' '2' 'String'
    }
    Write-Ok 'NumLock ligado ao iniciar (vale apos reiniciar)'
    Write-Warn2 'Com a Inicializacao Rapida ligada, o Windows pode ignorar este ajuste.'
}

function Invoke-KbmNumRevert {
    Invoke-GroupRevert 'MOUSE E TECLADO: restaurando o NumLock' @('kbm-num') 'Reinicie o PC.'
}

# ===== Menu 3: Ajustes do Windows (um grupo por opcao: win-*, e ui-* nas opcoes 18 a 26) =====
# O .cmd chama `call :win_snap <opcao>` antes de aplicar; o modo snap_win le o valor atual de cada item (ART_WIN).
# Efeitos visuais (opcao 2) guardam o proprio original dentro de Invoke-VfxApply; Interface (18 a 26), dentro de Invoke-UiApply.

function Get-WinUserRoot {
    $sid = [string]$env:USER_SID
    if (-not $sid) { $sid = [Security.Principal.WindowsIdentity]::GetCurrent().User.Value }
    return ('Registry::HKEY_USERS\' + $sid)
}

# Auditoria de eventos: guarda sucesso/falha atuais de uma subcategoria (pelo GUID, que nao depende do idioma do Windows).
function Save-AudSnap($g, $guid) {
    if (Test-ArtOwned 'aud' 'auditpol' $guid) { return }
    $o = @(& auditpol /get ('/subcategory:' + $guid) /r 2>$null)
    $line = ''
    foreach ($l in $o) {
        if (([string]$l) -match [regex]::Escape($guid.Trim('{', '}'))) { $line = [string]$l }
    }
    $f = $line -split ','
    if ($f.Count -lt 5) { return }
    $txt = [string]$f[4]
    $none = ($txt -match '(?i)no audit|sem audit|sin audit|aucun|keine')
    $okS = ($txt -match '(?i)success|xito|sucesso|correct|erfolg|ussite')
    $okF = ($txt -match '(?i)failure|falha|error|fehler|chec')
    if ((-not $none) -and (-not $okS) -and (-not $okF)) { return }
    $sv = 0
    $fv = 0
    if ($okS) { $sv = 1 }
    if ($okF) { $fv = 1 }
    Add-ArtState $g 'aud' 'auditpol' $guid $true ([string]$sv + ',' + [string]$fv) ''
}

# Efeitos visuais: valores que as chamadas SystemParametersInfo e o registro gravam.
function Save-VfxSnap {
    $g = 'win-vfx'
    Save-RegSnapMany $g 'HKCU:\Control Panel\Desktop' @('UserPreferencesMask', 'DragFullWindows', 'FontSmoothing')
    Save-RegSnap $g 'HKCU:\Control Panel\Desktop\WindowMetrics' 'MinAnimate'
    $e = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer'
    Save-RegSnap $g ($e + '\VisualEffects') 'VisualFXSetting'
    Save-RegSnapMany $g ($e + '\Advanced') @('TaskbarAnimations', 'ListviewAlphaSelect', 'ListviewShadow', 'IconsOnly')
    Save-RegSnapMany $g 'HKCU:\Software\Microsoft\Windows\DWM' @('EnableAeroPeek', 'AlwaysHibernateThumbnails')
}

function Save-WinSnap {
    $w = [string]$env:ART_WIN
    if (-not $w) { $w = 'all' }
    $all = ($w -eq 'all')
    $hu = Get-WinUserRoot
    $cvu = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion'
    $pol = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows'

    if ($all -or ($w -eq 'vfx')) { Save-VfxSnap }

    if ($all -or ($w -eq 'notif')) {
        $g = 'win-notif'
        $ns = $cvu + '\Notifications\Settings'
        Save-RegSnap $g ($cvu + '\PushNotifications') 'ToastEnabled'
        Save-RegSnapMany $g $ns @('NOC_GLOBAL_SETTING_ALLOW_NOTIFICATION_SOUND', 'NOC_GLOBAL_SETTING_ALLOW_CRITICAL_TOASTS_ABOVE_LOCK')
        foreach ($k in @('QuietHours', 'windows.immersivecontrolpanel_cw5n1h2txyewy!microsoft.windows.immersivecontrolpanel', 'Windows.SystemToast.AutoPlay', 'Windows.SystemToast.LowDisk', 'Windows.SystemToast.Print.Notification', 'Windows.SystemToast.WiFiNetworkManager')) {
            Save-RegSnap $g ($ns + '\' + $k) 'Enabled'
        }
        Save-RegSnap $g 'HKCU:\SOFTWARE\Policies\Microsoft\Windows\Explorer' 'DisableNotificationCenter'
    }

    if ($all -or ($w -eq 'search')) {
        $g = 'win-search'
        Save-RegSnap $g ($cvu + '\Search') 'BingSearchEnabled'
        Save-RegSnapMany $g 'HKCU:\Software\Microsoft\InputPersonalization' @('RestrictImplicitInkCollection', 'RestrictImplicitTextCollection')
        Save-RegSnap $g 'HKCU:\Software\Microsoft\Personalization\Settings' 'AcceptedPrivacyPolicy'
        Save-RegSnapMany $g ($cvu + '\Search') @('CortanaCapabilities', 'IsAssignedAccess', 'IsWindowsHelloActive')
        Save-RegSnapMany $g ($pol + '\Windows Search') @('AllowSearchToUseLocation', 'ConnectedSearchPrivacy', 'ConnectedSearchSafeSearch', 'ConnectedSearchUseWeb', 'ConnectedSearchUseWebOverMeteredConnections', 'AllowCloudSearch', 'AllowCortanaAboveLock', 'DisableWebSearch', 'DoNotUseWebResults')
        Save-RegSnap $g 'HKLM:\Software\Microsoft\PolicyManager\default\Experience\AllowCortana' 'value'
        Save-RegSnap $g 'HKLM:\Software\Policies\Microsoft\SearchCompanion' 'DisableContentFileUpdates'
    }

    if ($all -or ($w -eq 'transp')) {
        Save-RegSnap 'win-transp' ($cvu + '\Themes\Personalize') 'EnableTransparency'
    }

    if ($all -or ($w -eq 'erros')) {
        $g = 'win-erros'
        Save-RegSnapMany $g ($pol + '\Windows Error Reporting') @('Disabled', 'DoReport', 'LoggingDisabled')
        Save-RegSnap $g 'HKLM:\SOFTWARE\Policies\Microsoft\PCHealth\ErrorReporting' 'DoReport'
        Save-RegSnap $g 'HKLM:\SOFTWARE\Microsoft\Windows\Windows Error Reporting' 'Disabled'
    }

    if ($all -or ($w -eq 'sync')) {
        foreach ($k in @('Accessibility', 'AppSync', 'BrowserSettings', 'Credentials', 'DesktopTheme', 'Language', 'PackageState', 'Personalization', 'StartLayout', 'Windows')) {
            Save-RegSnap 'win-sync' ($cvu + '\SettingSync\Groups\' + $k) 'Enabled'
        }
    }

    if ($all -or ($w -eq 'diag')) {
        foreach ($s in @('DiagTrack', 'dmwappushservice', 'diagnosticshub.standardcollector.service')) {
            Save-RegSnap 'win-diag' ('HKLM:\SYSTEM\CurrentControlSet\Services\' + $s) 'Start'
        }
    }

    if ($all -or ($w -eq 'bg')) {
        $g = 'win-bg'
        Save-RegSnap $g ($hu + '\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications') 'GlobalUserDisabled'
        Save-RegSnap $g ($hu + '\SOFTWARE\Microsoft\Windows\CurrentVersion\Search') 'BackgroundAppGlobalToggle'
    }

    if ($all -or ($w -eq 'exp')) {
        $g = 'win-exp'
        Save-RegSnap $g 'HKLM:\SOFTWARE\Microsoft\PolicyManager\current\device\System' 'AllowExperimentation'
        Save-RegSnap $g 'HKLM:\SOFTWARE\Microsoft\PolicyManager\default\System\AllowExperimentation' 'value'
    }

    if ($all -or ($w -eq 'track')) {
        $g = 'win-track'
        Save-RegSnap $g ($cvu + '\Privacy') 'TailoredExperiencesWithDiagnosticDataEnabled'
        Save-RegSnap $g ($cvu + '\Diagnostics\DiagTrack') 'ShowedToastAtLevel'
        Save-RegSnap $g 'HKCU:\Software\Microsoft\Input\TIPC' 'Enabled'
        Save-RegSnapMany $g ($pol + '\System') @('UploadUserActivities', 'PublishUserActivities')
        Save-RegSnap $g 'HKCU:\Control Panel\International\User Profile' 'HttpAcceptLanguageOptOut'
        Save-RegSnap $g 'HKLM:\System\CurrentControlSet\Control\Diagnostics\Performance' 'DisablediagnosticTracing'
        Save-RegSnap $g 'HKLM:\Software\Policies\Microsoft\Windows\WDI\{9c5a40da-b965-4fc3-8781-88dd50a6299d}' 'ScenarioExecutionEnabled'
        Save-TaskSnap $g '\Microsoft\Windows\Application Experience\' 'StartupAppTask'
        Save-TaskSnap $g '\Microsoft\Windows\DiskDiagnostic\' 'Microsoft-Windows-DiskDiagnosticDataCollector'
        Save-TaskSnap $g '\Microsoft\Windows\DiskDiagnostic\' 'Microsoft-Windows-DiskDiagnosticResolver'
        Save-TaskSnap $g '\Microsoft\Windows\Power Efficiency Diagnostics\' 'AnalyzeSystem'
    }

    if ($all -or ($w -eq 'popup')) {
        $g = 'win-popup'
        Save-RegSnapMany $g ($cvu + '\Explorer\Advanced') @('DisallowShaking', 'EnableBalloonTips', 'ShowSyncProviderNotifications')
        Save-RegSnap $g 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userNotificationListener' 'Value'
        Save-RegSnap $g ($pol + '\AdvertisingInfo') 'DisabledByGroupPolicy'
    }

    if ($all -or ($w -eq 'feed')) {
        $g = 'win-feed'
        Save-RegSnap $g ($pol + '\Windows Feeds') 'EnableFeeds'
        Save-RegSnap $g 'HKLM:\SOFTWARE\Policies\Microsoft' 'AllowNewsAndInterests'
        Save-RegSnap $g ($pol + '\System') 'EnableActivityFeed'
        Save-RegSnap $g ($cvu + '\AdvertisingInfo') 'Enabled'
    }

    if ($all -or ($w -eq 'smart')) {
        $g = 'win-smart'
        Save-RegSnap $g ($pol + '\System') 'EnableSmartScreen'
        Save-RegSnap $g 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer' 'SmartScreenEnabled'
        Save-RegSnap $g ($hu + '\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost') 'EnableWebContentEvaluation'
    }

    if ($all -or ($w -eq 'preinst')) {
        Save-RegSnapMany 'win-preinst' ($cvu + '\ContentDeliveryManager') @('PreInstalledAppsEnabled', 'SilentInstalledAppsEnabled', 'OemPreInstalledAppsEnabled', 'ContentDeliveryAllowed', 'SubscribedContentEnabled', 'PreInstalledAppsEverEnabled')
    }

    if ($all -or ($w -eq 'share')) {
        Save-RegSnapMany 'win-share' ($cvu + '\CDP') @('CdpSessionUserAuthzPolicy', 'NearShareChannelUserAuthzPolicy')
    }

    if ($all -or ($w -eq 'audit')) {
        $g = 'win-audit'
        foreach ($guid in @('{0CCE922C-69AE-11D9-BED3-505054503030}', '{0CCE922E-69AE-11D9-BED3-505054503030}', '{0CCE9226-69AE-11D9-BED3-505054503030}', '{0CCE922D-69AE-11D9-BED3-505054503030}', '{0CCE9213-69AE-11D9-BED3-505054503030}', '{0CCE9214-69AE-11D9-BED3-505054503030}', '{0CCE9210-69AE-11D9-BED3-505054503030}', '{0CCE9211-69AE-11D9-BED3-505054503030}', '{0CCE9212-69AE-11D9-BED3-505054503030}')) {
            Save-AudSnap $g $guid
        }
        foreach ($k in @('AutoLogger-Diagtrack-Listener', 'DiagLog', 'Diagtrack-Listener', 'WiFiSession')) {
            Save-RegSnap $g ('HKLM:\System\CurrentControlSet\Control\WMI\Autologger\' + $k) 'Start'
        }
    }
}

# Opcao do menu 3 -> grupos de estado, titulo e aviso final. As opcoes 18 a 26 usam os mesmos nomes do ART_UI.
function Get-WinRevertMap {
    return @{
        'hidden'  = @{ G = @('ui-hidden'); T = 'ARQUIVOS OCULTOS: restaurando o valor original'; X = '' }
        'utc'     = @{ G = @('ui-utc'); T = 'RELOGIO: voltando ao horario local'; X = 'Reinicie o PC e sincronize a hora.' }
        'verbose' = @{ G = @('ui-verbose'); T = 'LOGON DETALHADO: restaurando o valor original'; X = '' }
        'vfx'     = @{ G = @('win-vfx'); T = 'ANIMACOES: restaurando os efeitos visuais'; X = 'Faca logoff ou reinicie o PC.' }
        'notif'   = @{ G = @('win-notif'); T = 'NOTIFICACOES: restaurando os valores originais'; X = 'Faca logoff ou reinicie o PC.' }
        'search'  = @{ G = @('win-search'); T = 'PESQUISA DO WINDOWS: restaurando os valores originais'; X = 'Reinicie o PC.' }
        'transp'  = @{ G = @('win-transp'); T = 'TRANSPARENCIA: restaurando o valor original'; X = 'Faca logoff ou reinicie o PC.' }
        'erros'   = @{ G = @('win-erros'); T = 'RELATORIO DE ERROS: restaurando os valores originais'; X = 'Reinicie o PC.' }
        'sync'    = @{ G = @('win-sync'); T = 'SINCRONIZACAO: restaurando os valores originais'; X = 'Faca logoff ou reinicie o PC.' }
        'diag'    = @{ G = @('win-diag'); T = 'DIAGNOSTICOS: restaurando os servicos'; X = 'Reinicie o PC.' }
        'bg'      = @{ G = @('win-bg'); T = 'APPS EM 2O PLANO: restaurando os valores originais'; X = 'Faca logoff ou reinicie o PC.' }
        'exp'     = @{ G = @('win-exp'); T = 'EXPERIMENTOS: restaurando os valores originais'; X = 'Reinicie o PC.' }
        'track'   = @{ G = @('win-track'); T = 'RASTREAMENTO: restaurando valores e tarefas agendadas'; X = 'Reinicie o PC.' }
        'popup'   = @{ G = @('win-popup'); T = 'POP-UPS E MAIS: restaurando os valores originais'; X = 'Faca logoff ou reinicie o PC.' }
        'feed'    = @{ G = @('win-feed'); T = 'FEED DE ATIVIDADES: restaurando os valores originais'; X = 'Reinicie o PC.' }
        'smart'   = @{ G = @('win-smart'); T = 'SMARTSCREEN: restaurando os valores originais'; X = 'Reinicie o PC.' }
        'preinst' = @{ G = @('win-preinst'); T = 'APPS PRE-INSTALADOS: reativando a reinstalacao'; X = 'Faca logoff ou reinicie o PC.' }
        'share'   = @{ G = @('win-share'); T = 'EXPERIENCIAS COMPARTILHADAS: restaurando os valores originais'; X = 'Faca logoff ou reinicie o PC.' }
        'audit'   = @{ G = @('win-audit'); T = 'REGISTRO DE EVENTOS: restaurando a auditoria'; X = 'Reinicie o PC.' }
        'ext'     = @{ G = @('ui-ext'); T = 'EXTENSOES DE ARQUIVOS: restaurando o valor original'; X = '' }
        'homegal' = @{ G = @('ui-homegal'); T = 'HOME E GALERIA DO EXPLORER: restaurando'; X = '' }
        'endtask' = @{ G = @('ui-endtask'); T = 'FINALIZAR TAREFA NA BARRA: restaurando'; X = '' }
        'left'    = @{ G = @('ui-left'); T = 'BARRA DE TAREFAS: restaurando o alinhamento'; X = '' }
        'recent'  = @{ G = @('ui-recent'); T = 'APPS RECENTES NO INICIAR: restaurando'; X = '' }
        'sethome' = @{ G = @('ui-sethome'); T = 'HOME DAS CONFIGURACOES: restaurando'; X = '' }
        'snap'    = @{ G = @('ui-snap'); T = 'SNAP LAYOUT: restaurando'; X = '' }
        'dark'    = @{ G = @('ui-dark'); T = 'MODO ESCURO: restaurando o tema anterior'; X = '' }
        'bsod'    = @{ G = @('ui-bsod'); T = 'BSOD DETALHADO: restaurando o valor original'; X = 'Reinicie o PC.' }
    }
}

function Invoke-WinRevert {
    $w = [string]$env:ART_WIN
    $map = Get-WinRevertMap
    if ($w -eq 'all') {
        $groups = @('ui')
        foreach ($k in $map.Keys) { $groups += $map[$k].G }
        Invoke-GroupRevert 'AJUSTES DO WINDOWS: restaurando todos os valores originais' $groups 'Alguns itens so valem apos logoff ou reiniciar o PC.'
        return
    }
    if (-not $map.ContainsKey($w)) {
        Write-Warn2 ('Opcao desconhecida na reversao do menu 3: ' + $w)
        return
    }
    Invoke-GroupRevert $map[$w].T $map[$w].G $map[$w].X
}


# ===== Menu 10: Energia (grupos pwr-plan, pwr-link, pwr-tel e pwr-hib) =====
# Item 1: plano de energia ativo antes de o ART ativar o Desempenho Maximo. A reversao ativa esse plano de novo
# (o plano criado pelo ART continua existindo na lista, so deixa de ser o ativo).
function Save-PwrPlanSnap {
    $o = (& powercfg /getactivescheme) | Out-String
    $m = [regex]::Match($o, '[0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}')
    if ($m.Success) { Add-ArtState 'pwr-plan' 'plan' 'esquema-ativo' 'powercfg' $true $m.Value '' }
}

# Item 2: Link State (HIPM, DIPM, HDD Parking, em cada chave de servico que tem EnableHIPM), GPU Energy Driver,
# estimativa de energia e Power Throttling.
function Save-PwrLinkSnap {
    $g = 'pwr-link'
    foreach ($k in @(Get-ChildItem -LiteralPath 'HKLM:\SYSTEM\CurrentControlSet\Services' -Recurse -ErrorAction SilentlyContinue)) {
        if ($k.GetValueNames() -contains 'EnableHIPM') {
            $p = 'HKLM:\' + $k.Name.Substring($k.Name.IndexOf('\') + 1)
            Save-RegSnapMany $g $p @('EnableHIPM', 'EnableDIPM', 'EnableHDDParking')
        }
    }
    Save-RegSnap $g 'HKLM:\SYSTEM\CurrentControlSet\Services\GpuEnergyDrv' 'Start'
    Save-RegSnap $g 'HKLM:\SYSTEM\CurrentControlSet\Control\Power' 'EnergyEstimationEnabled'
    Save-RegSnap $g 'HKLM:\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling' 'PowerThrottlingOff'
}

# Item 3: log e telemetria de energia.
function Save-PwrTelSnap {
    Save-RegSnapMany 'pwr-tel' 'HKLM:\SYSTEM\CurrentControlSet\Control\Power\EnergyEstimation\TaggedEnergy' @('DisableTaggedEnergyLogging', 'TelemetryMaxApplication', 'TelemetryMaxTagPerApplication')
}

# Item 4: Inicializacao Rapida, hibernacao e Sleep Study. Guarda tambem se a hibernacao estava ligada,
# porque o powercfg /h off apaga o hiberfil.sys e a reversao precisa ligar de novo (powercfg /h on).
function Save-PwrHibSnap {
    $g = 'pwr-hib'
    $pw = 'HKLM:\SYSTEM\CurrentControlSet\Control\Power'
    $sm = 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Power'
    $on = $false
    if (Test-Path -LiteralPath $pw) { $on = ([int](Get-ItemProperty -LiteralPath $pw -ErrorAction SilentlyContinue).HibernateEnabled -eq 1) }
    Add-ArtState $g 'hib' 'hibernacao' 'powercfg' $true ([string]$on) ''
    Save-RegSnap $g $sm 'HiberbootEnabled'
    Save-RegSnapMany $g $pw @('HibernateEnabled', 'SleepReliabilityDetailedDiagnostics')
    Save-RegSnap $g $sm 'SleepStudyDisabled'
}

function Invoke-PwrPlanRevert {
    Invoke-GroupRevert 'ENERGIA: restaurando o plano de energia' @('pwr-plan') 'O plano que estava ativo antes voltou a ser o ativo.'
}

function Invoke-PwrLinkRevert {
    Invoke-GroupRevert 'ENERGIA: restaurando Power Throttling, Link State e mais' @('pwr-link') 'Reinicie o PC.'
}

function Invoke-PwrTelRevert {
    Invoke-GroupRevert 'ENERGIA: restaurando a telemetria de energia' @('pwr-tel') 'Reinicie o PC.'
}

function Invoke-PwrHibRevert {
    Invoke-GroupRevert 'ENERGIA: restaurando hibernacao e Inicializacao Rapida' @('pwr-hib') 'Reinicie o PC.'
}

function Invoke-PwrAllRevert {
    Invoke-GroupRevert 'ENERGIA: restaurando todos os ajustes do menu' @('pwr-plan', 'pwr-link', 'pwr-tel', 'pwr-hib') 'Reinicie o PC.'
}

