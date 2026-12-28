# ===================== ART NEW TWEAKS: REDE, JOGOS, SERVICOS, DISCO, CPU =====================
$global:ArtStateFile = Join-Path (Join-Path $env:USERPROFILE 'ART_Backups') 'ART_Tweaks_State.json'

function Get-ArtState {
    if (Test-Path -LiteralPath $global:ArtStateFile) {
        try {
            $o = Get-Content -LiteralPath $global:ArtStateFile -Raw | ConvertFrom-Json
            if ($o) { return @($o) }
        } catch { }
    }
    return @()
}

function Save-ArtState($list) {
    $dir = Split-Path -Parent $global:ArtStateFile
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
    $json = ConvertTo-Json -InputObject @($list) -Depth 6
    Set-Content -LiteralPath $global:ArtStateFile -Value $json -Encoding UTF8
}

# Guarda o valor ORIGINAL uma unica vez (aplicar de novo nao apaga o original)
function Add-ArtState($g, $t, $p, $n, $e, $v, $k) {
    $s = New-Object System.Collections.ArrayList
    foreach ($x in @(Get-ArtState)) { [void]$s.Add($x) }
    foreach ($x in $s) {
        if (($x.G -eq $g) -and ($x.T -eq $t) -and ($x.P -eq $p) -and ($x.N -eq $n)) { return }
    }
    [void]$s.Add([pscustomobject]@{ G = $g; T = $t; P = $p; N = $n; E = $e; V = $v; K = $k })
    Save-ArtState $s
}

function Set-RegVal($g, $path, $name, $value, $kind) {
    $existed = $false
    $old = $null
    $oldKind = ''
    if (Test-Path -LiteralPath $path) {
        $item = Get-Item -LiteralPath $path
        if ($item.GetValueNames() -contains $name) {
            $existed = $true
            $old = $item.GetValue($name, $null, [Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames)
            $oldKind = $item.GetValueKind($name).ToString()
        }
    }
    Add-ArtState $g 'reg' $path $name $existed $old $oldKind
    if (-not (Test-Path -LiteralPath $path)) { New-Item -Path $path -Force | Out-Null }
    Set-ItemProperty -LiteralPath $path -Name $name -Value $value -Type $kind -Force
}

function Remove-EmptyKey($path) {
    if (Test-Path -LiteralPath $path) {
        $it = Get-Item -LiteralPath $path
        if (($it.ValueCount -eq 0) -and ($it.SubKeyCount -eq 0)) { Remove-Item -LiteralPath $path -Force }
    }
}

# Apaga uma chave simples (so com o valor padrao) e guarda esse valor para recria-la na reversao.
# Devolve $true se apagou. Chave com subchaves ou outros valores nao e apagada (nao daria para desfazer).
function Remove-RegKey($g, $path) {
    if (-not (Test-Path -LiteralPath $path)) { return $false }
    $it = Get-Item -LiteralPath $path
    $outros = @($it.GetValueNames() | Where-Object { $_ -ne '' })
    if (($it.SubKeyCount -gt 0) -or ($outros.Count -gt 0)) { return $false }
    Add-ArtState $g 'key' $path '(chave)' $true ([string]$it.GetValue('')) 'String'
    Remove-Item -LiteralPath $path -Force
    return $true
}

function Restore-ArtState($groups) {
    $all = @(Get-ArtState)
    $keep = @()
    $n = 0
    foreach ($x in $all) {
        if ($groups -notcontains $x.G) { $keep += $x; continue }
        switch ($x.T) {
            'reg' {
                if ($x.E) {
                    $v = $x.V
                    if ($x.K -eq 'Binary') { $v = [byte[]]@($v) }
                    elseif ($x.K -eq 'DWord') { $v = [int]$v }
                    if (-not (Test-Path -LiteralPath $x.P)) { New-Item -Path $x.P -Force | Out-Null }
                    Set-ItemProperty -LiteralPath $x.P -Name $x.N -Value $v -Type $x.K -Force
                    if (($x.P -match '\\Services\\[^\\]+$') -and ($x.N -eq 'Start') -and ([int]$x.V -eq 2)) {
                        Start-Service -Name (Split-Path -Leaf $x.P)
                    }
                } else {
                    Remove-ItemProperty -LiteralPath $x.P -Name $x.N -Force
                    if ($x.P -match 'Image File Execution Options') {
                        Remove-EmptyKey $x.P
                        Remove-EmptyKey (Split-Path -Parent $x.P)
                    }
                }
                $n++
            }
            'key' {
                if (-not (Test-Path -LiteralPath $x.P)) { New-Item -Path $x.P -Force | Out-Null }
                if (-not [string]::IsNullOrEmpty([string]$x.V)) { Set-Item -LiteralPath $x.P -Value ([string]$x.V) }
                $n++
            }
            'adv' {
                Set-NetAdapterAdvancedProperty -Name $x.P -RegistryKeyword $x.N -RegistryValue ([string]$x.V) -NoRestart
                $n++
            }
            'rss' {
                if ($x.V -eq 'False') { Disable-NetAdapterRss -Name $x.P }
                $n++
            }
            'dns' {
                $idx = (Get-NetAdapter -Name $x.P).ifIndex
                if ($idx) {
                    if ([string]::IsNullOrEmpty([string]$x.V)) { Set-DnsClientServerAddress -InterfaceIndex $idx -ResetServerAddresses }
                    else { Set-DnsClientServerAddress -InterfaceIndex $idx -ServerAddresses (([string]$x.V) -split ',') }
                }
                $n++
            }
            'vsc' {
                Restore-ArtVsCode $x
                $n++
            }
            'appx' {
                if (Restore-ArtAppx $x) { $n++ } else { $keep += $x }
            }
            'idx' {
                $vol = Get-CimInstance Win32_Volume -Filter ("DriveLetter='" + $x.P + ":'")
                if ($vol) { Set-CimInstance -InputObject $vol -Property @{ IndexingEnabled = $true } }
                $n++
            }
            'task' {
                Enable-ScheduledTask -TaskPath $x.P -TaskName $x.N | Out-Null
                $n++
            }
            'mma' {
                if ($x.N -eq 'MemoryCompression') {
                    if ($x.V -eq 'True') { Enable-MMAgent -MemoryCompression } else { Disable-MMAgent -MemoryCompression }
                } elseif ($x.N -eq 'PageCombining') {
                    if ($x.V -eq 'True') { Enable-MMAgent -PageCombining } else { Disable-MMAgent -PageCombining }
                }
                $n++
            }
            'bcd' {
                if ($x.E) { & bcdedit /set ([string]$x.N) ([string]$x.V) | Out-Null }
                else { & bcdedit /deletevalue ([string]$x.N) | Out-Null }
                $n++
            }
            'fsu' {
                & fsutil behavior set ([string]$x.N) ([string]$x.V) | Out-Null
                $n++
            }
            'dev' {
                Enable-PnpDevice -InstanceId ([string]$x.P) -Confirm:$false
                $n++
            }
            'mpcpu' {
                try {
                    Set-MpPreference -ScanAvgCPULoadFactor ([int]$x.V) -ErrorAction Stop
                    $n++
                } catch {
                    $keep += $x
                    Write-Warn2 'Nao foi possivel restaurar o limite de CPU do Defender. O registro foi mantido para tentar de novo.'
                }
            }
            'plan' {
                & powercfg /setactive ([string]$x.V) | Out-Null
                $n++
            }
            'hib' {
                if ($x.V -eq 'True') { & powercfg /h on | Out-Null }
                $n++
            }
            'tcp' {
                Reset-NetTcpGlobal
                $n++
            }
            'pcfg' {
                $parts = ([string]$x.N) -split '\|'
                $vals = ([string]$x.V) -split ','
                & powercfg /setacvalueindex $x.P $parts[0] $parts[1] ([int]$vals[0]) | Out-Null
                & powercfg /setdcvalueindex $x.P $parts[0] $parts[1] ([int]$vals[1]) | Out-Null
                & powercfg /setactive $x.P | Out-Null
                $n++
            }
            'aud' {
                $parts = ([string]$x.V) -split ','
                $sOpt = 'disable'
                $fOpt = 'disable'
                if ($parts[0] -eq '1') { $sOpt = 'enable' }
                if ($parts[1] -eq '1') { $fOpt = 'enable' }
                & auditpol /set ('/subcategory:' + [string]$x.N) ('/success:' + $sOpt) ('/failure:' + $fOpt) | Out-Null
                $n++
            }
        }
    }
    Save-ArtState $keep
    return $n
}

