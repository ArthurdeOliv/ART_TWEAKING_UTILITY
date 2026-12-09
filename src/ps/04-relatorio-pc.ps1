# ===================== PC REPORT / METER / CHECKS =====================
function Write-Title($s) { Write-Host ''; Write-Host ('   ' + $s) -ForegroundColor Green; Write-Host '' }
function Write-Line($k, $v) { Write-Host ('   {0,-16} {1}' -f $k, $v) -ForegroundColor White }
function Write-Ok($s)   { Write-Host ('   [OK]    ' + $s) -ForegroundColor Green }
function Write-Warn2($s){ Write-Host ('   [CHECK] ' + $s) -ForegroundColor Yellow }

function Get-MaxRefresh {
    try {
        Add-Type -TypeDefinition @'
using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
public class ARTDisp {
    [StructLayout(LayoutKind.Sequential, CharSet = CharSet.Ansi)]
    public struct DEVMODE {
        [MarshalAs(UnmanagedType.ByValTStr, SizeConst = 32)] public string dmDeviceName;
        public short dmSpecVersion; public short dmDriverVersion; public short dmSize; public short dmDriverExtra;
        public int dmFields;
        public int dmPositionX; public int dmPositionY; public int dmDisplayOrientation; public int dmDisplayFixedOutput;
        public short dmColor; public short dmDuplex; public short dmYResolution; public short dmTTOption; public short dmCollate;
        [MarshalAs(UnmanagedType.ByValTStr, SizeConst = 32)] public string dmFormName;
        public short dmLogPixels; public int dmBitsPerPel; public int dmPelsWidth; public int dmPelsHeight;
        public int dmDisplayFlags; public int dmDisplayFrequency;
        public int dmICMMethod; public int dmICMIntent; public int dmMediaType; public int dmDitherType;
        public int dmReserved1; public int dmReserved2; public int dmPanningWidth; public int dmPanningHeight;
    }
    [StructLayout(LayoutKind.Sequential, CharSet = CharSet.Ansi)]
    public struct DISPLAY_DEVICE {
        public int cb;
        [MarshalAs(UnmanagedType.ByValTStr, SizeConst = 32)] public string DeviceName;
        [MarshalAs(UnmanagedType.ByValTStr, SizeConst = 128)] public string DeviceString;
        public int StateFlags;
        [MarshalAs(UnmanagedType.ByValTStr, SizeConst = 128)] public string DeviceID;
        [MarshalAs(UnmanagedType.ByValTStr, SizeConst = 128)] public string DeviceKey;
    }
    [DllImport("user32.dll", CharSet = CharSet.Ansi)]
    public static extern bool EnumDisplaySettings(string deviceName, int modeNum, ref DEVMODE devMode);
    [DllImport("user32.dll", CharSet = CharSet.Ansi)]
    public static extern bool EnumDisplayDevices(string lpDevice, uint iDevNum, ref DISPLAY_DEVICE lpDisplayDevice, uint dwFlags);
    // Um texto por monitor ligado: nome;largura;altura;taxa atual;maior taxa nessa resolucao
    public static string[] Info() {
        List<string> res = new List<string>();
        uint n = 0;
        while (true) {
            DISPLAY_DEVICE dd = new DISPLAY_DEVICE();
            dd.cb = Marshal.SizeOf(typeof(DISPLAY_DEVICE));
            if (!EnumDisplayDevices(null, n, ref dd, 0)) break;
            n++;
            if ((dd.StateFlags & 1) == 0) continue;
            DEVMODE cur = new DEVMODE(); cur.dmSize = (short)Marshal.SizeOf(typeof(DEVMODE));
            if (!EnumDisplaySettings(dd.DeviceName, -1, ref cur)) continue;
            int max = 0; int i = 0;
            DEVMODE m = new DEVMODE(); m.dmSize = (short)Marshal.SizeOf(typeof(DEVMODE));
            while (EnumDisplaySettings(dd.DeviceName, i, ref m)) {
                if (m.dmPelsWidth == cur.dmPelsWidth && m.dmPelsHeight == cur.dmPelsHeight && m.dmDisplayFrequency > max) max = m.dmDisplayFrequency;
                i++;
            }
            res.Add(dd.DeviceName + ";" + cur.dmPelsWidth + ";" + cur.dmPelsHeight + ";" + cur.dmDisplayFrequency + ";" + max);
        }
        return res.ToArray();
    }
}
'@
        return [ARTDisp]::Info()
    } catch { return @() }
}

function Show-Report {
    Write-Title 'RELATORIO DO PC'
    $cs = Get-CimInstance Win32_ComputerSystem
    $os = Get-CimInstance Win32_OperatingSystem
    $cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
    # Tipos de chassi SMBIOS: 8 portatil, 9 laptop, 10 notebook, 14 sub notebook, 30 tablet, 31 conversivel, 32 destacavel
    $laptopTypes = @(8, 9, 10, 14, 30, 31, 32)
    $desktopTypes = @(3, 4, 5, 6, 7, 13, 15, 16, 17, 23, 24, 34, 35, 36)
    $types = @((Get-CimInstance Win32_SystemEnclosure).ChassisTypes | ForEach-Object { [int]$_ })
    # Se o chassi nao for conclusivo, a bateria decide. Nobreak ligado por USB nao conta quando o chassi e de desktop.
    if ($types | Where-Object { $laptopTypes -contains $_ }) { $isLaptop = $true }
    elseif ($types | Where-Object { $desktopTypes -contains $_ }) { $isLaptop = $false }
    else { $isLaptop = [bool](Get-CimInstance Win32_Battery) }
    if ($isLaptop) { $kind = 'Notebook' } else { $kind = 'Desktop' }
    Write-Line 'Tipo' $kind
    Write-Line 'Modelo' (($cs.Manufacturer + ' ' + $cs.Model).Trim())
    Write-Line 'Windows' ($os.Caption + ' (compilacao ' + $os.BuildNumber + ')')
    Write-Line 'CPU' ($cpu.Name.Trim() + ' | ' + $cpu.NumberOfCores + ' nucleos / ' + $cpu.NumberOfLogicalProcessors + ' threads')
    foreach ($gpu in @(Get-CimInstance Win32_VideoController)) {
        $d = ''
        if ($gpu.DriverDate) { $d = $gpu.DriverDate.ToString('yyyy-MM-dd') }
        Write-Line 'GPU' ($gpu.Name + ' | driver ' + $gpu.DriverVersion + ' (' + $d + ')')
    }
    $totalGB = [math]::Round($cs.TotalPhysicalMemory / 1GB, 1)
    $freeGB = [math]::Round($os.FreePhysicalMemory / 1MB, 1)
    Write-Line 'RAM' ('' + $totalGB + ' GB total | ' + $freeGB + ' GB livres agora')
    foreach ($m in @(Get-CimInstance Win32_PhysicalMemory)) {
        Write-Line '  modulo' ('' + [math]::Round($m.Capacity / 1GB) + ' GB | nominal ' + $m.Speed + ' MT/s | atual ' + $m.ConfiguredClockSpeed + ' MT/s | ' + $m.Manufacturer)
    }
    Write-Host ''
    foreach ($pd in @(Get-PhysicalDisk)) {
        Write-Line 'Disco' ($pd.FriendlyName + ' | ' + $pd.MediaType + ' | ' + $pd.BusType + ' | ' + [math]::Round($pd.Size / 1GB) + ' GB | ' + $pd.HealthStatus)
    }
    foreach ($v in @(Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3')) {
        Write-Line ('Unidade ' + $v.DeviceID) ('' + [math]::Round($v.FreeSpace / 1GB, 1) + ' GB livres de ' + [math]::Round($v.Size / 1GB, 1) + ' GB')
    }
    Write-Host ''
}

function Get-BootMs {
    $ev = Get-WinEvent -FilterHashtable @{ LogName = 'Microsoft-Windows-Diagnostics-Performance/Operational'; Id = 100 } -MaxEvents 1
    if ($ev) {
        $x = [xml]$ev.ToXml()
        $n = $x.Event.EventData.Data | Where-Object { $_.Name -eq 'BootTime' }
        if ($n) { return [int]$n.'#text' }
    }
    return 0
}

function Get-Snapshot {
    $os = Get-CimInstance Win32_OperatingSystem
    $totalMB = [math]::Round($os.TotalVisibleMemorySize / 1KB)
    $freeMB = [math]::Round($os.FreePhysicalMemory / 1KB)
    $svc = @(Get-Service | Where-Object { $_.Status -eq 'Running' }).Count
    $startup = @(Get-StartupEntries | Where-Object { $_.Enabled }).Count
    $dp = Get-DpcSample
    $dpcV = $null
    $intV = $null
    if ($dp) { $dpcV = $dp.Dpc; $intV = $dp.Int }
    [pscustomobject]@{
        Date      = (Get-Date).ToString('yyyy-MM-dd HH:mm:ss')
        RamUsedMB = ($totalMB - $freeMB)
        Processes = @(Get-Process).Count
        Services  = $svc
        Startup   = $startup
        BootMs    = (Get-BootMs)
        DpcPct    = $dpcV
        IntPct    = $intV
        LastBoot  = $os.LastBootUpTime.ToString('yyyy-MM-dd HH:mm:ss')
    }
}

function Get-SnapPath {
    $dir = Join-Path (Join-Path $env:USERPROFILE 'ART_Backups') 'Measurements'
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
    return $dir
}

function Show-Snapshot($s) {
    Write-Line 'Medido em' $s.Date
    Write-Line 'RAM em uso' ('' + $s.RamUsedMB + ' MB')
    Write-Line 'Processos' $s.Processes
    Write-Line 'Servicos ativos' $s.Services
    Write-Line 'Apps no inicio' $s.Startup
    if ($null -ne $s.DpcPct) { Write-Line 'Tempo em DPC' ('' + $s.DpcPct + ' %'); Write-Line 'Interrupcoes' ('' + $s.IntPct + ' %') } else { Write-Line 'Tempo em DPC' 'indisponivel' }
    if ($s.BootMs -gt 0) { Write-Line 'Ultimo boot' ('' + [math]::Round($s.BootMs / 1000, 1) + ' s') } else { Write-Line 'Ultimo boot' 'indisponivel no log de eventos' }
}

function Save-Before {
    Write-Title 'MEDIDOR ANTES/DEPOIS: salvando ANTES'
    Write-Host '   Dica: meca logo apos reiniciar, sem apps abertos, para os numeros serem comparaveis.' -ForegroundColor Gray
    Write-Host '   A medicao de DPC leva uns 5 segundos, deixe o PC parado enquanto ela roda.' -ForegroundColor Gray
    Write-Host ''
    $s = Get-Snapshot
    $f = Join-Path (Get-SnapPath) 'before.json'
    if (Test-Path -LiteralPath $f) {
        Copy-Item -LiteralPath $f -Destination (Join-Path (Get-SnapPath) 'before_anterior.json') -Force
        Write-Warn2 'Ja existia uma medicao ANTES. Ela foi substituida e a antiga ficou em before_anterior.json.'
        Write-Host ''
    }
    $s | ConvertTo-Json | Set-Content -LiteralPath $f -Encoding UTF8
    Show-Snapshot $s
    if ($s.BootMs -le 0) {
        Write-Host ''
        Write-Warn2 'O Windows nao registrou o tempo de boot (evento 100). Ele nao entrara na comparacao. Isso pode acontecer quando os diagnosticos do Windows estao desativados.'
    }
    Write-Host ''
    Write-Host '   Salvo. Agora aplique seus ajustes, reinicie o PC e use a opcao 3 (DEPOIS).' -ForegroundColor Green
}

function Save-After {
    Write-Title 'MEDIDOR ANTES/DEPOIS: salvando DEPOIS e comparando'
    $f = Join-Path (Get-SnapPath) 'before.json'
    if (-not (Test-Path -LiteralPath $f)) { Write-Host '   Nenhuma medicao ANTES encontrada. Use a opcao 2 primeiro.' -ForegroundColor Yellow; return }
    $b = Get-Content -LiteralPath $f -Raw | ConvertFrom-Json
    $a = Get-Snapshot
    $a | ConvertTo-Json | Set-Content -LiteralPath (Join-Path (Get-SnapPath) 'after.json') -Encoding UTF8
    if ($b.LastBoot -eq $a.LastBoot) { Write-Warn2 'Voce nao reiniciou desde a medicao ANTES, o tempo de boot ainda nao e comparavel.'; Write-Host '' }
    Write-Host ('   {0,-18} {1,10} {2,10} {3,12}' -f '', 'ANTES', 'DEPOIS', 'DIFERENCA') -ForegroundColor Cyan
    $rows = @(
        @('RAM em uso (MB)', $b.RamUsedMB, $a.RamUsedMB),
        @('Processos', $b.Processes, $a.Processes),
        @('Servicos ativos', $b.Services, $a.Services),
        @('Apps no inicio', $b.Startup, $a.Startup)
    )
    $bootOk = (($b.BootMs -gt 0) -and ($a.BootMs -gt 0))
    if (($null -ne $b.DpcPct) -and ($null -ne $a.DpcPct)) { $rows += ,@('Tempo em DPC (%)', $b.DpcPct, $a.DpcPct); $rows += ,@('Interrupcoes (%)', $b.IntPct, $a.IntPct) }
    if ($bootOk) { $rows += ,@('Tempo de boot (s)', [math]::Round($b.BootMs / 1000, 1), [math]::Round($a.BootMs / 1000, 1)) }
    foreach ($r in $rows) {
        $d = [math]::Round($r[2] - $r[1], 2)
        if ($d -le 0) { $c = 'Green' } else { $c = 'Yellow' }
        Write-Host ('   {0,-18} {1,10} {2,10} {3,12}' -f $r[0], $r[1], $r[2], $d) -ForegroundColor $c
    }
    if (-not $bootOk) {
        Write-Host ''
        Write-Warn2 'O tempo de boot nao entrou na comparacao porque o Windows nao registrou um dos dois boots (evento 100). Os outros numeros continuam validos.'
    }
    Write-Host ''
    $ram = $b.RamUsedMB - $a.RamUsedMB
    $pr = $b.Processes - $a.Processes
    if ($ram -gt 0 -and $pr -gt 0) {
        Write-Host ('   Voce economizou ' + $ram + ' MB de RAM e ' + $pr + ' processos.') -ForegroundColor Green
    } elseif ($ram -gt 0) {
        Write-Host ('   Voce economizou ' + $ram + ' MB de RAM.') -ForegroundColor Green
    } elseif ($pr -gt 0) {
        Write-Host ('   Voce tem ' + $pr + ' processos a menos rodando.') -ForegroundColor Green
    } else {
        Write-Host '   Nenhuma economia de RAM ou processos foi medida desta vez.' -ForegroundColor Yellow
    }
}

function Show-Checks {
    Write-Title 'VERIFICACOES DE HARDWARE (coisas que nenhum script resolve)'
    Write-Host '   Sao configuracoes da BIOS, das opcoes de video do Windows ou do seu hardware.' -ForegroundColor Gray
    Write-Host ''
    $mods = @(Get-CimInstance Win32_PhysicalMemory)
    $slow = $false
    foreach ($m in $mods) {
        if ($m.Speed -and $m.ConfiguredClockSpeed -and ($m.ConfiguredClockSpeed -lt ($m.Speed - 50))) {
            # Atual perto da metade do nominal e so diferenca de unidade (MHz contra MT/s), nao e XMP desligado.
            if ([math]::Abs(($m.ConfiguredClockSpeed * 2) - $m.Speed) -gt 100) { $slow = $true }
        }
    }
    if ($mods.Count -eq 0) {
        Write-Warn2 'Nao foi possivel ler os modulos de RAM.'
    } elseif ($slow) {
        $m0 = $mods | Select-Object -First 1
        Write-Warn2 ('A RAM e de ' + $m0.Speed + ' MT/s mas esta rodando a ' + $m0.ConfiguredClockSpeed + ' MT/s. O XMP/EXPO provavelmente esta DESLIGADO. Entre na BIOS e ative o XMP (Intel) ou EXPO (AMD). Isso costuma dar mais FPS do que qualquer ajuste de registro.')
    } else {
        Write-Ok 'A RAM esta rodando na velocidade informada pelo modulo. Se o kit anuncia uma velocidade maior (XMP/EXPO), confirme na BIOS.'
    }
    $displays = @(Get-MaxRefresh)
    if ($displays.Count -eq 0) { Write-Warn2 'Nao foi possivel ler a taxa de atualizacao dos monitores.' }
    foreach ($row in $displays) {
        $di = ([string]$row) -split ';'
        $cur = [int]$di[3]; $max = [int]$di[4]
        # Diferencas de 1 a 4 Hz (59 contra 60) sao so arredondamento do Windows
        if (($cur -gt 1) -and (($max - $cur) -ge 5)) {
            Write-Warn2 ('O monitor ' + $di[0] + ' esta a ' + $cur + ' Hz em ' + $di[1] + 'x' + $di[2] + ' mas ' + $max + ' Hz esta disponivel. Configuracoes > Sistema > Video > Video avancado > Taxa de atualizacao. Use tambem um cabo DisplayPort/HDMI compativel.')
        } else {
            Write-Ok ('O monitor ' + $di[0] + ' esta na maior taxa de atualizacao para esta resolucao: ' + $cur + ' Hz.')
        }
    }
    foreach ($pd in @(Get-PhysicalDisk)) {
        $line = $pd.FriendlyName + ' (' + $pd.MediaType + ')'
        if ($pd.HealthStatus -ne 'Healthy') {
            Write-Warn2 ('O disco ' + $line + ' informa ' + $pd.HealthStatus + '. Faca backup dos seus dados e verifique a unidade.')
        } else {
            $rel = $pd | Get-StorageReliabilityCounter
            $extra = ''
            if ($rel -and $null -ne $rel.Wear) { $extra = ' | desgaste ' + $rel.Wear + '%' }
            if ($rel -and $rel.Temperature) { $extra += ' | ' + $rel.Temperature + ' C' }
            if ($rel -and $null -ne $rel.Wear -and $rel.Wear -ge 80) {
                Write-Warn2 ('O disco ' + $line + ' esta muito desgastado' + $extra + '. Planeje a troca.')
            } else {
                if (($null -eq $rel) -or ($null -eq $rel.Wear)) { $extra += ' | este disco nao informa desgaste (so a saude geral foi checada)' }
                Write-Ok ('O disco ' + $line + ' esta saudavel' + $extra + '.')
            }
        }
    }
    foreach ($gpu in @(Get-CimInstance Win32_VideoController)) {
        if ($gpu.Name -match 'Basic|Remote|Virtual|Hyper-V') { continue }
        if ($gpu.DriverDate -and ($gpu.DriverDate.Year -lt 2015)) {
            Write-Warn2 ('O driver de video de ' + $gpu.Name + ' e de ' + $gpu.DriverDate.ToString('yyyy-MM-dd') + ', provavelmente o generico do Windows. Instale o driver do fabricante (NVIDIA, AMD ou Intel).')
            continue
        }
        if ($gpu.DriverDate) {
            $age = [int]((Get-Date) - $gpu.DriverDate).TotalDays
            if ($age -gt 180) {
                Write-Warn2 ('O driver de video de ' + $gpu.Name + ' tem ' + $age + ' dias (' + $gpu.DriverDate.ToString('yyyy-MM-dd') + '). Confira no site do fabricante (NVIDIA, AMD ou Intel) se existe versao mais nova.')
            } else {
                Write-Ok ('O driver de video de ' + $gpu.Name + ' e recente (' + $gpu.DriverDate.ToString('yyyy-MM-dd') + ').')
            }
        }
    }
    Write-Host ''
}

function Open-GpuDrivers {
    $names = (@(Get-CimInstance Win32_VideoController) | ForEach-Object { $_.Name }) -join ' '
    $opened = $false
    if ($names -match 'NVIDIA|GeForce|RTX|GTX') { Start-Process 'https://www.nvidia.com/Download/index.aspx'; $opened = $true }
    if ($names -match 'AMD|Radeon') { Start-Process 'https://www.amd.com/en/support/download/drivers.html'; $opened = $true }
    if (-not $opened) { Start-Process 'https://www.nvidia.com/Download/index.aspx'; Start-Process 'https://www.amd.com/en/support/download/drivers.html' }
}

function Show-UsedPc {
    Write-Title 'PC EM USO: o que esta pesando no seu sistema'
    Write-Host '   Top 15 processos por RAM privada (agrupados por nome, memoria compartilhada nao e contada em dobro):' -ForegroundColor Cyan
    $perf = @(Get-CimInstance Win32_PerfFormattedData_PerfProc_Process | Where-Object { $_.Name -ne '_Total' -and $_.Name -ne 'Idle' })
    if ($perf.Count -gt 0) {
        $grouped = $perf | Group-Object { $_.Name -replace '#\d+$', '' } | ForEach-Object {
            [pscustomobject]@{ Name = $_.Name; Count = $_.Count; MB = [math]::Round((($_.Group | Measure-Object WorkingSetPrivate -Sum).Sum) / 1MB) }
        }
    } else {
        $grouped = Get-Process | Group-Object ProcessName | ForEach-Object {
            [pscustomobject]@{ Name = $_.Name; Count = $_.Count; MB = [math]::Round((($_.Group | Measure-Object WorkingSet64 -Sum).Sum) / 1MB) }
        }
    }
    $grouped | Sort-Object MB -Descending | Select-Object -First 15 | ForEach-Object {
        Write-Host ('   {0,-32} x{1,-3} {2,8} MB' -f $_.Name, $_.Count, $_.MB) -ForegroundColor White
    }
    Write-Host ''
    $items = @(Get-StartupEntries)
    $on = @($items | Where-Object { $_.Enabled })
    Write-Host ('   Itens de inicializacao: ' + $on.Count + ' ativados de ' + $items.Count) -ForegroundColor Cyan
    foreach ($e in $on) { Write-Host ('   - ' + $e.Name + ' (' + $e.Scope + ')') -ForegroundColor White }
    Write-Host ''
    Write-Host '   Servicos de terceiros em inicio automatico e rodando agora:' -ForegroundColor Cyan
    $svcs = @(Get-CimInstance Win32_Service | Where-Object { $_.StartMode -eq 'Auto' -and $_.State -eq 'Running' -and $_.PathName -and ($_.PathName -notmatch '(?i)\\windows\\') -and ($_.PathName -notmatch '(?i)Windows Defender|Microsoft') })
    if ($svcs.Count -eq 0) { Write-Host '   Nenhum encontrado.' -ForegroundColor Gray }
    foreach ($s in ($svcs | Sort-Object DisplayName)) {
        $dn = $s.DisplayName
        if ($dn.Length -gt 50) { $dn = $dn.Substring(0, 47) + '...' }
        Write-Host ('   - {0,-50} [{1}]' -f $dn, $s.Name) -ForegroundColor White
    }
    Write-Host ''
    Write-Host '   Nada foi alterado. Voce decide o que desligar.' -ForegroundColor Green
    Write-Host ''
    if ($svcs.Count -gt 0) {
        $ans2 = (Read-Host '   Abrir a janela de Servicos do Windows para revisar esses servicos? (S/N)').Trim()
        if ($ans2 -match '^[SsYy]') { Start-Process services.msc }
    }
}


