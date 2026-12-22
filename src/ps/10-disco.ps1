# ---------- DISCO ----------
function Get-DiskMap {
    $res = @()
    $pds = @(Get-PhysicalDisk)
    foreach ($v in @(Get-Volume | Where-Object { ($_.DriveType -eq 'Fixed') -and $_.DriveLetter })) {
        $part = Get-Partition -DriveLetter $v.DriveLetter | Select-Object -First 1
        $pd = $pds | Where-Object { $_.DeviceId -eq [string]$part.DiskNumber } | Select-Object -First 1
        $kind = 'Desconhecido'
        if ($pd) {
            if ($pd.BusType -eq 'NVMe') { $kind = 'NVMe' }
            elseif ($pd.MediaType -eq 'SSD') { $kind = 'SSD' }
            elseif ($pd.MediaType -eq 'HDD') { $kind = 'HDD' }
        }
        $res += [pscustomobject]@{ Letter = [string]$v.DriveLetter; Kind = $kind; FreeGB = [math]::Round($v.SizeRemaining / 1GB, 1); Model = [string]$pd.FriendlyName }
    }
    return $res
}

function Invoke-DiskCheck {
    Write-Title 'DISCO: TRIM e modo do controlador'
    $map = @(Get-DiskMap)
    foreach ($d in $map) { Write-Line ($d.Letter + ':') ($d.Kind + ' | ' + $d.Model + ' | livre ' + $d.FreeGB + ' GB') }
    Write-Host ''
    $hasSsd = @($map | Where-Object { $_.Kind -in @('SSD', 'NVMe') }).Count -gt 0
    $out = (& fsutil behavior query DisableDeleteNotify) | Out-String
    $m = [regex]::Match($out, '=\s*(\d)')
    if ($m.Success -and ($m.Groups[1].Value -eq '0')) {
        Write-Ok 'TRIM esta ATIVO'
    } elseif ($m.Success) {
        if ($hasSsd) {
            & fsutil behavior set DisableDeleteNotify 0 | Out-Null
            Write-Ok 'TRIM estava DESATIVADO, ativei agora'
        } else {
            Write-Warn2 'TRIM desativado, mas voce nao tem SSD (nao faz diferenca em HD).'
        }
    } else {
        Write-Warn2 'Nao consegui ler o estado do TRIM.'
    }
    Write-Host ''
    $ide = @(Get-CimInstance Win32_IDEController | ForEach-Object { [string]$_.Name })
    $scsi = @(Get-CimInstance Win32_SCSIController | ForEach-Object { [string]$_.Name })
    foreach ($c in ($ide + $scsi)) { Write-Line 'Controlador' $c }
    Write-Host ''
    $isAhci = @($ide | Where-Object { $_ -match 'AHCI' }).Count -gt 0
    $isIde = @($ide | Where-Object { ($_ -match 'IDE') -and ($_ -notmatch 'AHCI') }).Count -gt 0
    $isNvme = @($scsi | Where-Object { $_ -match 'NVM Express|NVMe' }).Count -gt 0
    $isRaid = @(($ide + $scsi) | Where-Object { $_ -match 'RAID|Rapid Storage|VMD' }).Count -gt 0
    if ($isIde) { Write-Warn2 'A BIOS parece estar em modo IDE/Legacy. Mude para AHCI na BIOS, mas prepare o Windows antes (modo seguro) senao ele nao inicia. Nao altero isso automaticamente.' }
    if ($isAhci) { Write-Ok 'Controlador SATA em modo AHCI' }
    if ($isNvme) { Write-Ok 'Driver NVMe nativo do Windows em uso' }
    if ($isRaid) { Write-Warn2 'Controlador em modo RAID/Intel RST/VMD. Funciona, mas se voce nao usa RAID, AHCI/NVMe nativo costuma ser um pouco mais rapido.' }
    if ((-not $isIde) -and (-not $isAhci) -and (-not $isNvme) -and (-not $isRaid)) { Write-Host '   Nao foi possivel identificar o modo do controlador.' -ForegroundColor Gray }
}

# Usado pelo perfil Escritorio, depois da verificacao de TRIM (opcao 4): diz se e seguro rodar o
# Trim/Desfragmentar (opcao 1). Grava 1 (seguro) ou 0 em $env:ART_OUT.
# Seguro = TRIM ativo no Windows (DisableDeleteNotify = 0) e pelo menos um SSD/NVMe.
# So le informacoes do sistema; nao altera nada.
function Get-DiskTrimSafe {
    $safe = '0'
    $map = @(Get-DiskMap)
    $hasSsd = @($map | Where-Object { $_.Kind -in @('SSD', 'NVMe') }).Count -gt 0
    $out = (& fsutil behavior query DisableDeleteNotify) | Out-String
    $m = [regex]::Match($out, '=\s*(\d)')
    if ($hasSsd -and $m.Success -and ($m.Groups[1].Value -eq '0')) { $safe = '1' }
    # PC so com HD: a desfragmentacao e segura. Unidade de tipo desconhecido deixa o ajuste de fora.
    $soHd = ($map.Count -gt 0) -and (@($map | Where-Object { $_.Kind -ne 'HDD' }).Count -eq 0)
    if ($soHd) { $safe = '1' }
    [IO.File]::WriteAllText($env:ART_OUT, $safe, [Text.Encoding]::ASCII)
}

function Invoke-DiskSsdOpt {
    Write-Title 'DISCO: otimizacoes para SSD'
    $map = @(Get-DiskMap)
    $ssds = @($map | Where-Object { $_.Kind -in @('SSD', 'NVMe') })
    $hdds = @($map | Where-Object { $_.Kind -eq 'HDD' })
    if ($ssds.Count -eq 0) { Write-Warn2 'Nenhum SSD detectado, nada foi alterado.'; return }
    foreach ($d in $ssds) {
        $vol = Get-CimInstance Win32_Volume -Filter ("DriveLetter='" + $d.Letter + ":'")
        if ($vol -and $vol.IndexingEnabled) {
            Add-ArtState 'disk-ssd' 'idx' $d.Letter 'IndexingEnabled' $true 'True' ''
            Set-CimInstance -InputObject $vol -Property @{ IndexingEnabled = $false }
            Write-Ok ('Indexacao desativada na unidade ' + $d.Letter + ': (' + $d.Kind + ')')
        }
    }
    if (Test-SystemSsd) {
        Set-RegVal 'disk-ssd' 'HKLM:\SYSTEM\CurrentControlSet\Services\WSearch' 'Start' 4 'DWord'
        Stop-Service -Name 'WSearch' -Force
        Write-Ok 'Servico de indexacao (WSearch) desativado. A busca do Explorer fica um pouco mais lenta'
    }
    $t = Get-ScheduledTask -TaskPath '\Microsoft\Windows\Defrag\' -TaskName 'ScheduledDefrag'
    if ($hdds.Count -gt 0) {
        Write-Host '   Desfragmentacao agendada mantida: voce tem HD, ele precisa dela.' -ForegroundColor Gray
    } elseif ($t -and ($t.State -ne 'Disabled')) {
        Add-ArtState 'disk-ssd' 'task' '\Microsoft\Windows\Defrag\' 'ScheduledDefrag' $true ([string]$t.State) ''
        Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Defrag\' -TaskName 'ScheduledDefrag' | Out-Null
        Write-Ok 'Desfragmentacao agendada desativada (so tem SSD). O TRIM continua automatico'
    }
    & fsutil behavior set DisableDeleteNotify 0 | Out-Null
    Write-Ok 'TRIM garantido como ativo'
}

function Invoke-DiskTemp {
    Write-Title 'DISCO: mover a pasta Temp para a unidade mais rapida'
    $map = @(Get-DiskMap)
    $sys = $env:SystemDrive.Substring(0, 1)
    $rank = @{ 'NVMe' = 2; 'SSD' = 1; 'HDD' = 0; 'Desconhecido' = 0 }
    $sysDisk = $map | Where-Object { $_.Letter -eq $sys } | Select-Object -First 1
    $sysRank = 0
    if ($sysDisk) { $sysRank = $rank[$sysDisk.Kind] }
    $best = $map | Where-Object { ($_.Letter -ne $sys) -and ($_.FreeGB -ge 20) -and ($rank[$_.Kind] -gt $sysRank) } | Sort-Object { $rank[$_.Kind] }, FreeGB -Descending | Select-Object -First 1
    if (-not $best) {
        Write-Ok 'A unidade do sistema ja e a mais rapida (ou nao ha outra unidade rapida com 20 GB livres). Mover o Temp nao traria ganho.'
        return
    }
    Write-Line 'Melhor destino' ($best.Letter + ': (' + $best.Kind + ', ' + $best.FreeGB + ' GB livres)')
    $ans = if ($env:ART_RECO -eq '1') { 'S' } else { (Read-Host '   Mover o Temp do seu usuario para essa unidade? Digite S para confirmar').Trim() }
    if ($ans -notmatch '^[SsYy]$') { Write-Host '   Cancelado.' -ForegroundColor Yellow; return }
    $dir = $best.Letter + ':\ART_Temp'
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
    & icacls $dir /grant '*S-1-5-32-545:(OI)(CI)M' | Out-Null
    Set-RegVal 'disk-temp' 'HKCU:\Environment' 'TEMP' $dir 'ExpandString'
    Set-RegVal 'disk-temp' 'HKCU:\Environment' 'TMP' $dir 'ExpandString'
    Write-Ok ('Temp e TMP agora apontam para ' + $dir)
    Write-Host '   Faca logoff ou reinicie o PC para valer. Para desfazer: Reversoes (R) > Disco.' -ForegroundColor Yellow
}

# Opcao 7 do menu 12: desliga o Sensor de Armazenamento do usuario (grupo disk-storsense).
# Sem chave de politica: o usuario continua podendo religar em Configuracoes.
function Invoke-DiskStorageSense {
    Write-Title 'DISCO: desativar o Sensor de Armazenamento'
    Set-RegVal 'disk-storsense' 'HKCU:\Software\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy' '01' 0 'DWord'
    Write-Ok 'Sensor de Armazenamento desativado. O Windows nao apaga mais arquivos temporarios e da Lixeira sozinho'
    Write-Host '   Para desfazer: Reverter Categoria deste menu, item 7.' -ForegroundColor Yellow
}

function Invoke-DiskRevert {
    Write-Title 'DISCO: revertendo ajustes'
    # 'disk' e o grupo antigo (antes da reversao por item); continua sendo restaurado aqui.
    $n = @(Restore-ArtState @('disk', 'disk-ssd', 'disk-temp', 'disk-cache', 'disk-storport', 'disk-storsense'))[-1]
    Write-Ok ('Itens restaurados: ' + $n + '. Se o Temp foi movido, faca logoff ou reinicie.')
}

