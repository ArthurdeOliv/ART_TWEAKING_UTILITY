# ---------- SERVICOS ----------
function Test-SystemSsd {
    try {
        $letter = $env:SystemDrive.Substring(0, 1)
        $part = Get-Partition -DriveLetter $letter
        $pd = Get-PhysicalDisk | Where-Object { $_.DeviceId -eq [string]$part.DiskNumber } | Select-Object -First 1
        if ($pd -and (($pd.BusType -eq 'NVMe') -or ($pd.MediaType -eq 'SSD'))) { return $true }
    } catch { }
    return $false
}

function Invoke-SvcApply {
    Write-Title 'SERVICOS: preset seguro'
    $list = @('Fax', 'RemoteRegistry', 'WerSvc', 'DiagTrack', 'WMPNetworkSvc', 'RetailDemo')
    if (Test-SystemSsd) { $list += 'SysMain' } else { Write-Host '   SysMain (Superfetch) mantido: o sistema nao esta em SSD.' -ForegroundColor Gray }
    foreach ($n in $list) {
        $s = Get-Service -Name $n
        if (-not $s) { continue }
        $path = 'HKLM:\SYSTEM\CurrentControlSet\Services\' + $n
        Set-RegVal 'svc' $path 'Start' 4 'DWord'
        Stop-Service -Name $n -Force
        Write-Ok ('Desativado: ' + $n)
    }
    Write-Host '   Servicos do Xbox, audio, rede e Bluetooth nao foram tocados.' -ForegroundColor Gray
}

# Perfil Escritorio: lista propria. RemoteRegistry (suporte de TI) e WerSvc (relatorios de erro) ficam como estao.
# Usa o mesmo grupo 'svc' do preset seguro, entao a reversao e a mesma.
function Invoke-SvcOffice {
    Write-Title 'SERVICOS: perfil Escritorio'
    $list = @('Fax', 'WMPNetworkSvc', 'RetailDemo')
    if (Test-SystemSsd) { $list += 'SysMain' } else { Write-Host '   SysMain (Superfetch) mantido: o sistema nao esta em SSD.' -ForegroundColor Gray }
    foreach ($n in $list) {
        $s = Get-Service -Name $n
        if (-not $s) { continue }
        $path = 'HKLM:\SYSTEM\CurrentControlSet\Services\' + $n
        Set-RegVal 'svc' $path 'Start' 4 'DWord'
        Stop-Service -Name $n -Force
        Write-Ok ('Desativado: ' + $n)
    }
    Write-Host '   RemoteRegistry e relatorios de erro foram mantidos.' -ForegroundColor Gray
}

function Invoke-SvcRevert {
    Write-Title 'SERVICOS: revertendo preset'
    $n = @(Restore-ArtState @('svc'))[-1]
    Write-Ok ('Servicos restaurados: ' + $n)
}

$global:GameModeFile = Join-Path (Join-Path $env:USERPROFILE 'ART_Backups') 'ART_GameMode.json'

function Invoke-GameModeOn {
    Write-Title 'MODO JOGO: pausando servicos pesados'
    $list = @('WSearch', 'SysMain', 'DiagTrack', 'DoSvc', 'WerSvc', 'MapsBroker', 'wuauserv', 'UsoSvc')
    if (Get-Process -Name 'TiWorker', 'TrustedInstaller' -ErrorAction SilentlyContinue) {
        Write-Warn2 'O Windows esta instalando atualizacoes, Windows Update nao sera pausado.'
        $list = $list | Where-Object { $_ -notin @('wuauserv', 'UsoSvc') }
    }
    $stopped = @()
    if (Test-Path -LiteralPath $global:GameModeFile) {
        try { $stopped = @(Get-Content -LiteralPath $global:GameModeFile -Raw | ConvertFrom-Json) } catch { }
    }
    foreach ($n in $list) {
        $s = Get-Service -Name $n
        if ($s -and ($s.Status -eq 'Running')) {
            Stop-Service -Name $n -Force
            $s.Refresh()
            if ($s.Status -eq 'Stopped') {
                if ($stopped -notcontains $n) { $stopped += $n }
                Write-Ok ('Pausado: ' + $n)
            }
        }
    }
    New-Item -ItemType Directory -Path (Split-Path -Parent $global:GameModeFile) -Force | Out-Null
    ConvertTo-Json -InputObject @($stopped) | Set-Content -LiteralPath $global:GameModeFile -Encoding UTF8
    Write-Host ''
    Write-Host '   Quando terminar de jogar, use a opcao 9 > Retomar para ligar tudo de volta.' -ForegroundColor Yellow
}

function Invoke-GameModeOff {
    Write-Title 'MODO JOGO: retomando servicos'
    if (-not (Test-Path -LiteralPath $global:GameModeFile)) { Write-Host '   Nada para retomar.' -ForegroundColor Yellow; return }
    $stopped = @()
    try { $stopped = @(Get-Content -LiteralPath $global:GameModeFile -Raw | ConvertFrom-Json) } catch { }
    foreach ($n in $stopped) {
        $reg = Get-ItemProperty -LiteralPath ('HKLM:\SYSTEM\CurrentControlSet\Services\' + $n)
        if ($reg -and ($reg.Start -ne 4)) {
            Start-Service -Name $n
            Write-Ok ('Retomado: ' + $n)
        }
    }
    Remove-Item -LiteralPath $global:GameModeFile -Force
}

