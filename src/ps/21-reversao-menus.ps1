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

# ===== Menu 12: Disco (grupos disk-cache, disk-storport, disk-ssd, disk-temp) =====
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

function Invoke-DiskTempRevert {
    Invoke-GroupRevert 'DISCO: restaurando a pasta Temp' @('disk-temp') 'Faca logoff ou reinicie. A pasta ART_Temp nao e apagada.'
}
