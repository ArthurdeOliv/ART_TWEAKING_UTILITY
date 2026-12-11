# ---------- GPU INTEGRADA INTEL ----------
$global:DiscreteGpuPattern = 'NVIDIA|GeForce|Quadro|\bRTX\b|\bGTX\b|Radeon\(TM\) RX|Radeon RX|Radeon Pro|Arc\(TM\) ?[AB]\d{3}|Arc ?[AB]\d{3}'

function Test-DiscreteGpu {
    foreach ($x in @(Get-CimInstance Win32_VideoController | Where-Object { [string]$_.PNPDeviceID -like 'PCI\*' })) {
        if ([string]$x.Name -match $global:DiscreteGpuPattern) { return $true }
    }
    return $false
}

function Get-IntelIgpu {
    return (Get-CimInstance Win32_VideoController | Where-Object { ([string]$_.PNPDeviceID -like 'PCI\VEN_8086*') -and ([string]$_.Name -notmatch 'Arc\(TM\) ?[AB]\d{3}|Arc ?[AB]\d{3}') } | Select-Object -First 1)
}

function Set-PowerIdxAc($scheme, $sub, $setting, $val, $group) {
    $o = (& powercfg /q $scheme $sub $setting) | Out-String
    $m = [regex]::Matches($o, '0x[0-9a-fA-F]{8}')
    if ($m.Count -lt 2) { return $false }
    $ac = [Convert]::ToInt32($m[$m.Count - 2].Value, 16)
    $dc = [Convert]::ToInt32($m[$m.Count - 1].Value, 16)
    Add-ArtState $group 'pcfg' $scheme ($sub + '|' + $setting) $true ([string]$ac + ',' + [string]$dc) ''
    & powercfg /setacvalueindex $scheme $sub $setting $val | Out-Null
    & powercfg /setactive $scheme | Out-Null
    return $true
}

function Invoke-IgpuVram {
    $gb = [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB)
    $mb = 512
    if ($gb -ge 28) { $mb = 2048 } elseif ($gb -ge 14) { $mb = 1024 }
    Set-RegVal 'igpu' 'HKLM:\SOFTWARE\Intel\GMM' 'DedicatedSegmentSize' $mb 'DWord'
    Write-Ok ('Memoria de video reportada: ' + $mb + ' MB (RAM do PC: ' + $gb + ' GB). Nao aloca nada, so muda o que o Windows informa aos jogos')
}

function Invoke-IgpuVisual {
    $adv = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
    Set-RegVal 'igpu' 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize' 'EnableTransparency' 0 'DWord'
    Set-RegVal 'igpu' 'HKCU:\Control Panel\Desktop\WindowMetrics' 'MinAnimate' '0' 'String'
    Set-RegVal 'igpu' $adv 'TaskbarAnimations' 0 'DWord'
    Set-RegVal 'igpu' $adv 'ListviewShadow' 0 'DWord'
    Set-RegVal 'igpu' $adv 'ListviewAlphaSelect' 0 'DWord'
    Set-RegVal 'igpu' 'HKCU:\SOFTWARE\Microsoft\Windows\DWM' 'EnableAeroPeek' 0 'DWord'
    Set-RegVal 'igpu' 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects' 'VisualFXSetting' 3 'DWord'
    Write-Ok 'Efeitos visuais leves: sem transparencia, animacoes de janelas e da barra, sombras de lista e Aero Peek'
    Write-Host '   Faca logoff ou reinicie o Explorer para ver tudo valendo.' -ForegroundColor Gray
}

function Show-IgpuDiag($ig) {
    Write-Title 'GPU INTEGRADA: diagnostico'
    Write-Line 'GPU' ([string]$ig.Name)
    Write-Line 'Driver' ([string]$ig.DriverVersion)
    if ($ig.DriverDate) {
        $age = [int]((Get-Date) - [datetime]$ig.DriverDate).TotalDays
        Write-Line 'Data do driver' (([datetime]$ig.DriverDate).ToString('yyyy-MM-dd') + ' (' + $age + ' dias)')
        if ($age -gt 365) { Write-Warn2 'Driver com mais de 1 ano. Em iGPU, drivers novos costumam trazer ganho real (Relatorio > Drivers).' }
    }
    if (Test-DiscreteGpu) { Write-Host '   Este PC tambem tem GPU dedicada (notebook hibrido ou desktop).' -ForegroundColor Gray }
    Write-Host ''
    $mods = @(Get-CimInstance Win32_PhysicalMemory)
    foreach ($m in $mods) {
        Write-Line ([string]$m.DeviceLocator) (([math]::Round($m.Capacity / 1GB)).ToString() + ' GB | nominal ' + $m.Speed + ' MT/s | em uso ' + $m.ConfiguredClockSpeed + ' MT/s')
    }
    $caps = @($mods | ForEach-Object { $_.Capacity } | Select-Object -Unique)
    if ($mods.Count -eq 1) {
        Write-Warn2 'Apenas 1 pente de memoria: single-channel. A iGPU perde bastante desempenho, dois pentes iguais costumam dar de 30 a 50 por cento mais FPS.'
    } elseif (($mods.Count -ge 2) -and ($caps.Count -eq 1)) {
        Write-Ok 'Pentes iguais: provavel dual-channel (estimativa pelos slots e capacidades).'
    } elseif ($mods.Count -ge 2) {
        Write-Warn2 'Pentes de tamanhos diferentes: parte da memoria pode rodar em single-channel.'
    }
    $rated = ($mods | Measure-Object -Property Speed -Minimum).Minimum
    $conf = ($mods | Measure-Object -Property ConfiguredClockSpeed -Minimum).Minimum
    if ($rated -and $conf -and ($conf -lt ($rated * 0.9))) {
        Write-Warn2 ('A RAM roda a ' + $conf + ' MT/s, abaixo dos ' + $rated + ' nominais. Ligue XMP/EXPO na BIOS.')
    }
    $mem = @(Get-CimInstance -ClassName Win32_PerfFormattedData_GPUPerformanceCounters_GPUAdapterMemory)
    if ($mem.Count -gt 0) {
        $sh = [math]::Round((($mem | Measure-Object -Property SharedUsage -Sum).Sum) / 1MB)
        $dd = [math]::Round((($mem | Measure-Object -Property DedicatedUsage -Sum).Sum) / 1MB)
        Write-Line 'Memoria de video' ('compartilhada em uso: ' + $sh + ' MB | dedicada em uso: ' + $dd + ' MB (agora)')
    }
}

function Invoke-IgpuApply {
    Write-Title 'GPU INTEGRADA INTEL'
    $ig = Get-IntelIgpu
    if (-not $ig) { Write-Warn2 'Nenhuma GPU integrada Intel encontrada neste PC, nada foi alterado.'; return }
    Show-IgpuDiag $ig
    Write-Host ''
    Write-Host '   Aplicando ajustes:' -ForegroundColor Cyan
    $scheme = [regex]::Match(((& powercfg /getactivescheme) | Out-String), '[0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}').Value
    $any = $false
    if ($scheme) {
        if (Set-PowerIdxAc $scheme '44f3beca-a7c0-460e-9df2-bb8b99e0cba6' '3619c3f2-afb2-4afc-b0e0-e4f4b8d3ee0e' 2 'igpu') { Write-Ok 'Intel Graphics Power Plan: Desempenho Maximo (na tomada)'; $any = $true }
        if (Set-PowerIdxAc $scheme 'e276e160-7cb0-43c6-b20b-73f5dce39954' 'a1662ab2-9d34-4e53-ba8b-2639b9e20857' 3 'igpu') { Write-Ok 'Switchable Dynamic Graphics: Maximizar Desempenho (na tomada)'; $any = $true }
    }
    if (-not $any) { Write-Host '   O driver nao expoe o plano grafico da Intel neste PC, esse ajuste foi pulado.' -ForegroundColor Gray }
    Invoke-IgpuVisual
    Invoke-IgpuVram
    Write-Host ''
    Write-Host '   Reinicie o PC. Para desfazer: Reversoes (R) > GPU integrada.' -ForegroundColor Yellow
}

function Invoke-IgpuRevert {
    Write-Title 'GPU INTEGRADA: revertendo ajustes'
    $n = @(Restore-ArtState @('igpu'))[-1]
    Write-Ok ('Itens restaurados: ' + $n + '. Faca logoff ou reinicie.')
}

