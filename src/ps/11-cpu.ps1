# ---------- CPU ----------
function Set-PowerIdx($scheme, $sub, $setting, $val) {
    $o = (& powercfg /q $scheme $sub $setting) | Out-String
    $m = [regex]::Matches($o, '0x[0-9a-fA-F]{8}')
    if ($m.Count -lt 2) { return $false }
    $ac = [Convert]::ToInt32($m[$m.Count - 2].Value, 16)
    $dc = [Convert]::ToInt32($m[$m.Count - 1].Value, 16)
    Add-ArtState 'cpu' 'pcfg' $scheme ($sub + '|' + $setting) $true ([string]$ac + ',' + [string]$dc) ''
    & powercfg /setacvalueindex $scheme $sub $setting $val | Out-Null
    & powercfg /setactive $scheme | Out-Null
    return $true
}

function Set-IrqAffinity($pnpId, $cpuIndex) {
    $base = 'HKLM:\SYSTEM\CurrentControlSet\Enum\' + $pnpId + '\Device Parameters\Interrupt Management\Affinity Policy'
    $mask = [BitConverter]::GetBytes(([uint64]1) -shl $cpuIndex)
    Set-RegVal 'cpu' $base 'DevicePolicy' 4 'DWord'
    Set-RegVal 'cpu' $base 'AssignmentSetOverride' $mask 'Binary'
}

function Invoke-CpuExtra {
    Write-Title 'CPU: boost agressivo, CPU hibrida e afinidade de interrupcoes'
    $cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
    $cores = [int](Get-CimInstance Win32_Processor | Measure-Object -Property NumberOfCores -Sum).Sum
    $logical = [int](Get-CimInstance Win32_ComputerSystem).NumberOfLogicalProcessors
    $scheme = [regex]::Match(((& powercfg /getactivescheme) | Out-String), '[0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}').Value
    if (-not $scheme) { Write-Warn2 'Nao achei o plano de energia ativo.'; return }
    Write-Line 'CPU' ([string]$cpu.Name)
    Write-Host ''
    $sub = 'SUB_PROCESSOR'
    if (Test-DiscreteGpu) {
        if (Set-PowerIdx $scheme $sub 'PERFBOOSTMODE' 2) { Write-Ok 'Modo de boost: Agressivo' } else { Write-Host '   PERFBOOSTMODE indisponivel neste PC.' -ForegroundColor Gray }
        if (Set-PowerIdx $scheme $sub 'PERFBOOSTPOL' 100) { Write-Ok 'Politica de boost: 100' }
        if (Set-PowerIdx $scheme $sub 'PERFEPP' 0) { Write-Ok 'EPP (preferencia de energia/desempenho): 0, maximo desempenho' } else { Write-Host '   PERFEPP indisponivel (CPU sem HWP).' -ForegroundColor Gray }
    } else {
        Write-Host '   Boost agressivo e EPP 0 pulados: so ha GPU integrada, e CPU e iGPU dividem o mesmo limite de energia e temperatura.' -ForegroundColor Gray
    }
    if ([string]$cpu.Name -match 'Core\(TM\) (Ultra|i[3579]-1[2-9]\d{3})') {
        Write-Host ''
        Write-Host '   CPU hibrida Intel (P-cores e E-cores) detectada.' -ForegroundColor Cyan
        $a = Set-PowerIdx $scheme $sub 'SCHEDPOLICY' 2
        $b = Set-PowerIdx $scheme $sub 'SHORTSCHEDPOLICY' 2
        if ($a -or $b) { Write-Ok 'Agendamento de threads: preferir nucleos de desempenho (P-cores)' } else { Write-Host '   Politica de agendamento hibrido indisponivel neste Windows.' -ForegroundColor Gray }
    } else {
        Write-Host '   CPU nao e hibrida Intel, ajuste de P/E-cores nao se aplica.' -ForegroundColor Gray
    }
    Write-Host ''
    if ($logical -ge 6) {
        $ht = $logical -gt $cores
        $gpuCpu = 2
        $nicCpu = 3
        if ($ht) { $nicCpu = 4 }
        $gpu = Get-CimInstance Win32_VideoController | Where-Object { ([string]$_.PNPDeviceID -like 'PCI\*') -and ([string]$_.Name -notmatch 'Basic|Microsoft') } | Sort-Object AdapterRAM -Descending | Select-Object -First 1
        if ($gpu) {
            Set-IrqAffinity $gpu.PNPDeviceID $gpuCpu
            Write-Ok ('Interrupcoes da GPU fixadas no CPU ' + $gpuCpu)
        }
        $nic = Get-NetAdapter -Physical | Where-Object { ($_.Status -eq 'Up') -and ([string]$_.PnPDeviceID -like 'PCI\*') } | Select-Object -First 1
        if ($nic) {
            Set-IrqAffinity $nic.PnPDeviceID $nicCpu
            Write-Ok ('Interrupcoes da rede fixadas no CPU ' + $nicCpu)
        }
        if ((-not $gpu) -and (-not $nic)) { Write-Host '   Nenhuma GPU ou placa de rede PCI encontrada para fixar.' -ForegroundColor Gray }
        Write-Host '   Reinicie o PC. Se rodar os ajustes de GPU (NVIDIA/AMD/Intel) depois, rode este de novo.' -ForegroundColor Yellow
    } else {
        Write-Host '   Menos de 6 processadores logicos: separar interrupcoes nao traz ganho, pulado.' -ForegroundColor Gray
    }
}

function Invoke-CpuRevert {
    Write-Title 'CPU: revertendo os ajustes'
    $n = @(Restore-ArtState @('cpu', 'cpu-base'))[-1]
    Write-Ok ('Itens restaurados: ' + $n + '. Reinicie o PC.')
}

# Opcao 2 do menu 8: limite de CPU das verificacoes do Defender (grupo cpu-defender, tipo 'mpcpu').
# So registra o valor original se a alteracao funcionar.
function Invoke-CpuDefender {
    Write-Title 'CPU: limitar o Defender a 25 por cento'
    try {
        $old = [int](Get-MpPreference -ErrorAction Stop).ScanAvgCPULoadFactor
        Set-MpPreference -ScanAvgCPULoadFactor 25 -ErrorAction Stop
    } catch {
        Write-Warn2 'Nao foi possivel alterar o Defender (outro antivirus, politica da empresa ou Defender desativado). Nada mudou.'
        return
    }
    Add-ArtState 'cpu-defender' 'mpcpu' 'Defender' 'ScanAvgCPULoadFactor' $true $old ''
    Write-Ok ('Limite de CPU das verificacoes: 25 por cento (antes: ' + $old + ')')
}

function Invoke-CpuDefenderRevert {
    Invoke-GroupRevert 'CPU: restaurando o limite do Defender' @('cpu-defender') ''
}

function Invoke-CpuRevertAll {
    Invoke-CpuRevert
    Invoke-CpuDefenderRevert
}

# ---------- DPC (usado no medidor antes/depois) ----------
function Get-DpcSample {
    $dpc = @()
    $int = @()
    for ($i = 0; $i -lt 6; $i++) {
        $c = Get-CimInstance -ClassName Win32_PerfFormattedData_Counters_ProcessorInformation -Filter "Name='_Total'"
        if (($i -gt 0) -and $c) {
            $dpc += [double]$c.PercentDPCTime
            $int += [double]$c.PercentInterruptTime
        }
        Start-Sleep -Milliseconds 1000
    }
    if ($dpc.Count -eq 0) { return $null }
    return [pscustomobject]@{
        Dpc = [math]::Round(($dpc | Measure-Object -Average).Average, 2)
        Int = [math]::Round(($int | Measure-Object -Average).Average, 2)
    }
}


