# ---------- REDE ----------
$global:NetOffKw = @('GigaLite', 'EEE', '*EEE', 'EEELinkAdvertisement', 'AdvancedEEE', 'EnableGreenEthernet', 'GreenEthernet', 'PowerSavingMode', 'PowerSaving', 'ULPMode', 'ReduceSpeedOnPowerDown', 'EnablePME', 'AutoPowerSaveModeEnabled', 'EnableSavePowerNow', 'EnableDynamicPowerGating', 'S5WakeOnLan', '*WakeOnMagicPacket', '*WakeOnPattern', 'WakeOnLink', '*SelectiveSuspend')
$global:NetOffName = 'Gigabit Lite|Giga Lite|Green Ethernet|Ethernet Verde|Energy.Efficient|Energia Eficiente|Efici.ncia.*Energ|Power Saving|Economia de energia|Wake on|Wake-on|Pacote Wake|Ativar na LAN'

function Wait-LinkUp($name, $minBps, $seconds) {
    $end = (Get-Date).AddSeconds($seconds)
    while ((Get-Date) -lt $end) {
        Start-Sleep -Milliseconds 1000
        $a = Get-NetAdapter -Name $name
        if ($a -and ($a.Status -eq 'Up') -and ([double]$a.Speed -ge $minBps)) { return $a }
    }
    return $null
}

function Set-BestLink($a) {
    $p = Get-NetAdapterAdvancedProperty -Name $a.Name -RegistryKeyword '*SpeedDuplex' -AllProperties
    if (-not $p) { return 'sem opcao de velocidade e duplex neste adaptador (mantido como esta)' }
    if ($a.Status -ne 'Up') { return 'cabo desconectado, velocidade nao alterada' }
    $dv = @($p.ValidDisplayValues)
    $rv = @($p.ValidRegistryValues)
    $cands = @()
    for ($i = 0; $i -lt $dv.Count; $i++) {
        $d = [string]$dv[$i]
        if (($d -match '(\d+(?:[.,]\d+)?)\s*Gbps') -and ($d -notmatch 'Half|Meio|Master|Slave|Mestre|Escravo')) {
            $sp = [double](($Matches[1]) -replace ',', '.')
            $cands += [pscustomobject]@{ Speed = $sp; Reg = [string]$rv[$i]; Name = $d }
        }
    }
    if ($cands.Count -eq 0) { return 'este adaptador so tem Auto Negotiation ou ate 100 Mbps (mantido em Auto)' }
    $orig = [string]$p.RegistryValue
    Add-ArtState 'net-placa' 'adv' $a.Name '*SpeedDuplex' $true $orig ''
    foreach ($c in ($cands | Sort-Object Speed -Descending)) {
        Set-NetAdapterAdvancedProperty -Name $a.Name -RegistryKeyword '*SpeedDuplex' -RegistryValue $c.Reg -NoRestart
        Restart-NetAdapter -Name $a.Name
        $up = Wait-LinkUp $a.Name ($c.Speed * 1000000000 * 0.9) 20
        if ($up) { return ('fixado em ' + $c.Name + ' (link ativo a ' + $up.LinkSpeed + ')') }
    }
    Set-NetAdapterAdvancedProperty -Name $a.Name -RegistryKeyword '*SpeedDuplex' -RegistryValue $orig -NoRestart
    Restart-NetAdapter -Name $a.Name
    Wait-LinkUp $a.Name 1 20 | Out-Null
    return 'nenhuma velocidade fixa subiu o link (roteador/cabo nao suportam), voltei ao valor anterior'
}

function Invoke-NetApply {
    Write-Title 'REDE: aplicando ajustes na placa e no TCP'
    $ads = @(Get-NetAdapter -Physical)
    if ($ads.Count -eq 0) { Write-Warn2 'Nenhum adaptador de rede fisico encontrado.'; return }
    Write-Host '   A conexao pode cair alguns segundos enquanto a placa reinicia.' -ForegroundColor Gray
    foreach ($a in $ads) {
        Write-Host ''
        Write-Host ('   Adaptador: ' + $a.Name + ' (' + $a.InterfaceDescription + ')') -ForegroundColor Cyan
        $props = @(Get-NetAdapterAdvancedProperty -Name $a.Name -AllProperties)
        $off = 0
        foreach ($p in $props) {
            $kw = [string]$p.RegistryKeyword
            $dn = [string]$p.DisplayName
            if (($global:NetOffKw -contains $kw) -or ($dn -match $global:NetOffName)) {
                $dvals = @($p.ValidDisplayValues)
                $rvals = @($p.ValidRegistryValues)
                $target = $null
                for ($j = 0; $j -lt $dvals.Count; $j++) {
                    if (([string]$dvals[$j] -match '^(Disabled|Disable|Desativad|Desligad|Off)') -and ($j -lt $rvals.Count)) { $target = [string]$rvals[$j] }
                }
                if (($null -eq $target) -and ($rvals -contains '0')) { $target = '0' }
                if ($null -eq $target) {
                    Write-Warn2 ('Nao consegui desativar (valor "desligado" desconhecido): ' + $dn)
                } elseif ([string]$p.RegistryValue -ne $target) {
                    Add-ArtState 'net-placa' 'adv' $a.Name $kw $true ([string]$p.RegistryValue) ''
                    Set-NetAdapterAdvancedProperty -Name $a.Name -RegistryKeyword $kw -RegistryValue $target -NoRestart
                    Write-Ok ('Desativado: ' + $dn)
                    $off++
                } else {
                    Write-Host ('   Ja estava desativado: ' + $dn) -ForegroundColor Gray
                }
            }
        }
        if ($off -eq 0) { Write-Host '   Economia de energia da placa: nada para desativar (ja desativada ou o driver nao tem essas opcoes).' -ForegroundColor Gray }

        # RSS e filas
        $rssP = $props | Where-Object { $_.RegistryKeyword -eq '*RSS' } | Select-Object -First 1
        if ($rssP -and ([string]$rssP.RegistryValue -ne '1') -and (@($rssP.ValidRegistryValues) -contains '1')) {
            Add-ArtState 'net-placa' 'adv' $a.Name '*RSS' $true ([string]$rssP.RegistryValue) ''
            Set-NetAdapterAdvancedProperty -Name $a.Name -RegistryKeyword '*RSS' -RegistryValue '1' -NoRestart
            Write-Ok 'RSS (Receive Side Scaling) ativado'
            $off++
        }
        $qP = $props | Where-Object { $_.RegistryKeyword -eq '*NumRssQueues' } | Select-Object -First 1
        if ($qP) {
            $valid = @(@($qP.ValidRegistryValues) | Where-Object { $_ -match '^\d+$' } | ForEach-Object { [int]$_ } | Where-Object { $_ -le 4 } | Sort-Object -Descending)
            if (($valid.Count -gt 0) -and ([string]$qP.RegistryValue -ne [string]$valid[0])) {
                Add-ArtState 'net-placa' 'adv' $a.Name '*NumRssQueues' $true ([string]$qP.RegistryValue) ''
                Set-NetAdapterAdvancedProperty -Name $a.Name -RegistryKeyword '*NumRssQueues' -RegistryValue ([string]$valid[0]) -NoRestart
                Write-Ok ('Filas RSS: ' + $valid[0])
                $off++
            }
        }
        $rss = Get-NetAdapterRss -Name $a.Name
        if ($rss -and (-not $rss.Enabled)) {
            Add-ArtState 'net-placa' 'rss' $a.Name 'Enabled' $true 'False' ''
            Enable-NetAdapterRss -Name $a.Name
            Write-Ok 'RSS habilitado no adaptador'
        }

        # Gerenciamento de energia do Windows: nao desligar a placa para economizar energia
        $cls = 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e972-e325-11ce-bfc1-08002be10318}'
        foreach ($k in @(Get-ChildItem -LiteralPath $cls | Where-Object { $_.PSChildName -match '^\d{4}$' })) {
            if ($k.GetValue('NetCfgInstanceId') -eq $a.InterfaceGuid) {
                Set-RegVal 'net-placa' $k.PSPath 'PnPCapabilities' 24 'DWord'
                Write-Ok 'Windows nao pode mais desligar a placa para economizar energia'
            }
        }

        # Nagle
        $ifk = 'HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces\' + $a.InterfaceGuid
        if (Test-Path -LiteralPath $ifk) {
            Set-RegVal 'net-placa' $ifk 'TcpAckFrequency' 1 'DWord'
            Set-RegVal 'net-placa' $ifk 'TCPNoDelay' 1 'DWord'
            Set-RegVal 'net-placa' $ifk 'TcpDelAckTicks' 0 'DWord'
            Write-Ok 'Algoritmo de Nagle desativado (TcpAckFrequency, TCPNoDelay)'
        }

        # Velocidade e duplex no maximo (testa o link e volta se nao subir)
        $res = Set-BestLink $a
        Write-Host ('   Velocidade e duplex: ' + $res) -ForegroundColor White
        if (($off -gt 0) -and ($res -like 'sem opcao*' -or $res -like 'cabo*' -or $res -like 'este adaptador*')) {
            if ($a.Status -eq 'Up') { Restart-NetAdapter -Name $a.Name }
        }
    }
    Write-Host ''
    & netsh int tcp set global autotuninglevel=normal | Out-Null
    & netsh int tcp set global ecncapability=enabled | Out-Null
    & netsh int tcp set global rss=enabled | Out-Null
    & netsh int tcp set global rsc=disabled | Out-Null
    Add-ArtState 'net-placa' 'tcp' 'global' 'padrao' $true 'windows' ''
    Write-Ok 'TCP global: autotuning normal, ECN ativado, RSS ativado, RSC desativado'
    & ipconfig /flushdns | Out-Null
    Write-Ok 'Cache de DNS limpo'
    Write-Host ''
    Write-Host '   Para escolher o DNS mais rapido use a opcao 2 deste menu. Reinicie o PC para finalizar.' -ForegroundColor Yellow
}

function Invoke-DnsTest {
    Write-Title 'REDE: teste de DNS (menor tempo de resposta)'
    $ads = @(Get-NetAdapter -Physical | Where-Object { $_.Status -eq 'Up' })
    if ($ads.Count -eq 0) { Write-Warn2 'Nenhum adaptador conectado.'; return }
    $cur = @()
    foreach ($a in $ads) { $cur += @((Get-DnsClientServerAddress -InterfaceIndex $a.ifIndex -AddressFamily IPv4).ServerAddresses) }
    $curIp = $cur | Where-Object { $_ } | Select-Object -First 1
    $list = @(
        [pscustomobject]@{ Name = 'Cloudflare'; Ips = @('1.1.1.1', '1.0.0.1') },
        [pscustomobject]@{ Name = 'Google'; Ips = @('8.8.8.8', '8.8.4.4') },
        [pscustomobject]@{ Name = 'Quad9'; Ips = @('9.9.9.9', '149.112.112.112') },
        [pscustomobject]@{ Name = 'OpenDNS'; Ips = @('208.67.222.222', '208.67.220.220') },
        [pscustomobject]@{ Name = 'AdGuard'; Ips = @('94.140.14.14', '94.140.15.15') }
    )
    if ($curIp -and ($curIp -notin @($list | ForEach-Object { $_.Ips[0] }))) {
        $list = @([pscustomobject]@{ Name = 'Atual'; Ips = @($curIp) }) + $list
    }
    $sites = @('google.com', 'youtube.com', 'facebook.com', 'amazon.com', 'wikipedia.org', 'microsoft.com', 'steampowered.com', 'netflix.com')
    Write-Host '   Medindo, isso leva uns segundos...' -ForegroundColor Gray
    $rows = @()
    foreach ($s in $list) {
        $times = @()
        $fail = 0
        foreach ($round in 1, 2) {
            foreach ($site in $sites) {
                $sw = [Diagnostics.Stopwatch]::StartNew()
                $r = Resolve-DnsName -Name $site -Server $s.Ips[0] -Type A -DnsOnly -QuickTimeout
                $sw.Stop()
                if ($round -eq 2) {
                    if ($r) { $times += $sw.Elapsed.TotalMilliseconds } else { $fail++ }
                }
            }
        }
        $avg = 9999
        if ($times.Count -gt 0) { $avg = [math]::Round(($times | Measure-Object -Average).Average, 1) }
        $rows += [pscustomobject]@{ Name = $s.Name; Ips = $s.Ips; Avg = $avg; Fail = $fail }
    }
    Write-Host ''
    foreach ($r in ($rows | Sort-Object Avg)) {
        $c = 'White'
        if ($r.Fail -gt 0) { $c = 'Yellow' }
        Write-Host ('   {0,-12} {1,-18} {2,8} ms   falhas: {3}' -f $r.Name, ($r.Ips -join ' / '), $r.Avg, $r.Fail) -ForegroundColor $c
    }
    $best = $rows | Where-Object { $_.Fail -eq 0 } | Sort-Object Avg | Select-Object -First 1
    Write-Host ''
    if (-not $best) { Write-Warn2 'Nenhum servidor respondeu sem falhas, DNS nao alterado.'; return }
    if ($best.Name -eq 'Atual') { Write-Ok 'Seu DNS atual ja e o mais rapido, nada a fazer.'; return }
    if ($best.Name -eq 'AdGuard') { Write-Warn2 'O AdGuard DNS bloqueia anuncios e rastreadores: algum site pode nao abrir direito.' }
    $ans = if ($env:ART_RECO -eq '1') { 'S' } else { (Read-Host ('   Aplicar ' + $best.Name + ' (' + ($best.Ips -join ', ') + ') nos adaptadores conectados? Digite S para confirmar')).Trim() }
    if ($ans -notmatch '^[SsYy]$') { Write-Host '   DNS nao alterado.' -ForegroundColor Yellow; return }
    foreach ($a in $ads) {
        $ifk = 'HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces\' + $a.InterfaceGuid
        $ns = ''
        if (Test-Path -LiteralPath $ifk) { $ns = [string](Get-ItemProperty -LiteralPath $ifk).NameServer }
        Add-ArtState 'net-dns' 'dns' $a.Name 'DNS' $true $ns ''
        Set-DnsClientServerAddress -InterfaceIndex $a.ifIndex -ServerAddresses $best.Ips
        Write-Ok ('DNS aplicado em ' + $a.Name)
    }
    & ipconfig /flushdns | Out-Null
}

# TCP global de volta ao padrao do Windows (o que a opcao 1 do menu de Rede mexe).
function Reset-NetTcpGlobal {
    & netsh int tcp set global autotuninglevel=normal | Out-Null
    & netsh int tcp set global ecncapability=disabled | Out-Null
    & netsh int tcp set global rss=enabled | Out-Null
    & netsh int tcp set global rsc=enabled | Out-Null
}

function Restart-NetAdaptersUp {
    foreach ($a in @(Get-NetAdapter -Physical | Where-Object { $_.Status -eq 'Up' })) { Restart-NetAdapter -Name $a.Name }
}

# Reverter tudo do menu 14. O grupo 'net' e o antigo (placa e DNS juntos, de antes de cada funcao ter o seu).
function Invoke-NetRevert {
    Write-Title 'REDE: revertendo ajustes'
    $n = @(Restore-ArtState @('net', 'net-placa', 'net-dns', 'wifi', 'net-ipv4'))[-1]
    Reset-NetTcpGlobal
    Restart-NetAdaptersUp
    & ipconfig /flushdns | Out-Null
    Write-Ok ('Itens restaurados: ' + $n + ' (e TCP global voltou ao padrao do Windows)')
}

# Opcao 1 do menu 14 (placa e TCP): grupo net-placa.
function Invoke-NetPlacaRevert {
    Write-Title 'REDE: restaurando as otimizacoes da placa e do TCP'
    $n = @(Restore-ArtState @('net-placa'))[-1]
    if ([int]$n -gt 0) { Restart-NetAdaptersUp }
    Show-RevertResult $n 'A placa reiniciou e a conexao pode ter caido por alguns segundos.'
}

# Opcao 2 do menu 14 (DNS): grupo net-dns.
function Invoke-NetDnsRevert {
    Write-Title 'REDE: restaurando o DNS'
    $n = @(Restore-ArtState @('net-dns'))[-1]
    if ([int]$n -gt 0) { & ipconfig /flushdns | Out-Null }
    Show-RevertResult $n 'O cache de DNS foi limpo.'
}

# Opcao 3 do menu 14 (Wi-Fi): grupo wifi.
function Invoke-NetWifiRevert {
    Write-Title 'REDE: restaurando os ajustes de Wi-Fi'
    $n = @(Restore-ArtState @('wifi'))[-1]
    if ([int]$n -gt 0) { Restart-NetAdaptersUp }
    Show-RevertResult $n 'O adaptador reiniciou e a conexao pode ter caido por alguns segundos.'
}

# Opcao 4 do menu 14: preferir IPv4 (grupo net-ipv4). Liga so o bit 0x20 de DisabledComponents,
# sem desativar o IPv6 e sem perder outros bits que ja estivessem marcados.
function Invoke-NetPreferIpv4 {
    Write-Title 'REDE: preferir IPv4 em vez de IPv6'
    $path = 'HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip6\Parameters'
    $cur = 0
    $v = (Get-ItemProperty -LiteralPath $path -Name 'DisabledComponents' -ErrorAction SilentlyContinue).DisabledComponents
    if ($null -ne $v) { $cur = [int]$v }
    Set-RegVal 'net-ipv4' $path 'DisabledComponents' ($cur -bor 0x20) 'DWord'
    Write-Ok 'Windows vai preferir IPv4. O IPv6 continua ativo'
    Write-Host '   Reinicie o PC para valer.' -ForegroundColor Yellow
}

# Opcao 4 do menu de reversao: grupo net-ipv4.
function Invoke-NetIpv4Revert {
    Write-Title 'REDE: restaurando a preferencia de IPv6'
    $n = @(Restore-ArtState @('net-ipv4'))[-1]
    Show-RevertResult $n 'Reinicie o PC.'
}

# ---------- WI-FI ----------
function Set-PowerIdxBoth($scheme, $sub, $setting, $val, $group) {
    $o = (& powercfg /q $scheme $sub $setting) | Out-String
    $m = [regex]::Matches($o, '0x[0-9a-fA-F]{8}')
    if ($m.Count -lt 2) { return $false }
    $ac = [Convert]::ToInt32($m[$m.Count - 2].Value, 16)
    $dc = [Convert]::ToInt32($m[$m.Count - 1].Value, 16)
    Add-ArtState $group 'pcfg' $scheme ($sub + '|' + $setting) $true ([string]$ac + ',' + [string]$dc) ''
    & powercfg /setacvalueindex $scheme $sub $setting $val | Out-Null
    & powercfg /setdcvalueindex $scheme $sub $setting $val | Out-Null
    & powercfg /setactive $scheme | Out-Null
    return $true
}

function Find-OptionReg($p, $pattern) {
    $dv = @($p.ValidDisplayValues)
    $rv = @($p.ValidRegistryValues)
    for ($i = 0; $i -lt $dv.Count; $i++) {
        if (([string]$dv[$i] -match $pattern) -and ($i -lt $rv.Count)) { return [string]$rv[$i] }
    }
    return $null
}

function Set-AdvOption($a, $p, $target) {
    if ([string]$p.RegistryValue -eq [string]$target) { return $false }
    Add-ArtState 'wifi' 'adv' $a.Name ([string]$p.RegistryKeyword) $true ([string]$p.RegistryValue) ''
    Set-NetAdapterAdvancedProperty -Name $a.Name -RegistryKeyword ([string]$p.RegistryKeyword) -RegistryValue ([string]$target) -NoRestart
    return $true
}

$global:WifiRules = @(
    @{ Name = 'MIMO|SMPS'; Opt = 'No SMPS|Disabled|Desativ|Off|Nenhum'; Label = 'Economia MIMO desativada' },
    @{ Name = 'U-?APSD|Power Sav|Powersav|Economia de energia|Energy Sav'; Opt = 'Disabled|Desativ|Off|Max.*Perf|Maximum'; Label = 'Economia de energia do Wi-Fi desativada' },
    @{ Name = 'Roam.*(Aggress|Agress|Sensitiv|Tend)|(Aggress|Agress).*Roam'; Opt = 'Lowest|Minimum|Minimo|Mais baixo|^Baixo|^Low$|^1\.'; Label = 'Roaming no minimo' },
    @{ Name = '802\.11ax|Wi-?Fi ?6|802\.11be|Wi-?Fi ?7|HE ?Mode|EHT'; Opt = '^(Enabled|Ativad|Habilitad|On)'; Label = 'Modo Wi-Fi 6/7 ativado' }
)

function Show-WifiLink {
    Write-Title 'WI-FI: status do link'
    $txt = (& netsh wlan show interfaces) | Out-String
    foreach ($ln in ($txt -split "`n")) {
        $s = $ln.Trim()
        if ($s -match '^(Name|Nome|Description|Descri|SSID|BSSID|Network type|Radio|Band|Banda|Channel|Canal|Receive rate|Transmit rate|Taxa|Signal|Sinal)') { Write-Host ('   ' + $s) -ForegroundColor White }
    }
    $ch = [regex]::Match($txt, '(?im)^\s*(Channel|Canal)\s*:\s*(\d+)')
    if ($ch.Success -and ([int]$ch.Groups[2].Value -le 14)) {
        Write-Host ''
        Write-Warn2 'Voce esta na banda de 2.4 GHz. Se seu roteador tem 5 GHz, conecte nela (rede com final 5G) para menos interferencia.'
    }
    return $(if ($ch.Success) { [int]$ch.Groups[2].Value } else { 0 })
}

function Show-WifiChannels($myChan) {
    Write-Title 'WI-FI: redes vizinhas por canal'
    $txt = (& netsh wlan show networks mode=bssid) | Out-String
    $blocks = [regex]::Split($txt, '(?im)^\s*BSSID\s+\d+')
    $rows = @()
    for ($i = 1; $i -lt $blocks.Count; $i++) {
        $ch = [regex]::Match($blocks[$i], '(?im)^\s*(Channel|Canal)\s*:\s*(\d+)')
        $sg = [regex]::Match($blocks[$i], '(?im)^\s*(Signal|Sinal)\s*:\s*(\d+)')
        if ($ch.Success -and $sg.Success) { $rows += [pscustomobject]@{ Ch = [int]$ch.Groups[2].Value; Sig = [int]$sg.Groups[2].Value } }
    }
    if ($rows.Count -eq 0) { Write-Warn2 'Nao consegui listar as redes vizinhas (ative a Localizacao do Windows e tente de novo).'; return }
    foreach ($g in ($rows | Group-Object Ch | Sort-Object { [int]$_.Name })) {
        $best = ($g.Group | Measure-Object -Property Sig -Maximum).Maximum
        $mark = ''
        if ([int]$g.Name -eq $myChan) { $mark = '  <- seu canal' }
        Write-Host ('   Canal {0,3}: {1,2} rede(s), mais forte {2,3}%{3}' -f $g.Name, $g.Count, $best, $mark) -ForegroundColor White
    }
    Write-Host ''
    if (@($rows | Where-Object { $_.Ch -le 14 }).Count -gt 0) {
        $c24 = foreach ($c in 1, 6, 11) { [pscustomobject]@{ Ch = $c; N = @($rows | Where-Object { [math]::Abs($_.Ch - $c) -le 4 }).Count } }
        $b24 = $c24 | Sort-Object N | Select-Object -First 1
        Write-Ok ('2.4 GHz: o canal menos congestionado e o ' + $b24.Ch + ' (troque no roteador se o seu for outro)')
    }
    if (@($rows | Where-Object { $_.Ch -gt 14 }).Count -gt 0) {
        $c5 = foreach ($c in 36, 40, 44, 48, 149, 153, 157, 161) { [pscustomobject]@{ Ch = $c; N = @($rows | Where-Object { $_.Ch -eq $c }).Count } }
        $b5 = $c5 | Sort-Object N | Select-Object -First 1
        Write-Ok ('5 GHz: o canal menos congestionado e o ' + $b5.Ch)
    }
}

function Test-WifiStability {
    Write-Title 'WI-FI: teste de estabilidade (cerca de 15 segundos)'
    $gw = (Get-NetIPConfiguration | Where-Object { $_.IPv4DefaultGateway } | Select-Object -First 1).IPv4DefaultGateway.NextHop
    $targets = @()
    if ($gw) { $targets += [pscustomobject]@{ Name = 'Roteador'; Ip = [string]$gw; T = @(); Lost = 0 } }
    $targets += [pscustomobject]@{ Name = 'Internet'; Ip = '1.1.1.1'; T = @(); Lost = 0 }
    $ping = New-Object System.Net.NetworkInformation.Ping
    for ($i = 0; $i -lt 30; $i++) {
        foreach ($t in $targets) {
            $r = $null
            try { $r = $ping.Send($t.Ip, 1000) } catch { }
            if ($r -and ($r.Status -eq 'Success')) { $t.T += [double]$r.RoundtripTime } else { $t.Lost++ }
        }
        Start-Sleep -Milliseconds 500
    }
    foreach ($t in $targets) {
        if ($t.T.Count -eq 0) { Write-Warn2 ($t.Name + ' (' + $t.Ip + '): sem resposta'); continue }
        $avg = [math]::Round(($t.T | Measure-Object -Average).Average, 1)
        $max = ($t.T | Measure-Object -Maximum).Maximum
        $jit = 0
        for ($k = 1; $k -lt $t.T.Count; $k++) { $jit += [math]::Abs($t.T[$k] - $t.T[$k - 1]) }
        if ($t.T.Count -gt 1) { $jit = [math]::Round($jit / ($t.T.Count - 1), 1) }
        $loss = [math]::Round(100 * $t.Lost / 30, 1)
        $c = 'Green'
        if (($loss -gt 0) -or ($max -gt 100) -or ($jit -gt 15)) { $c = 'Yellow' }
        Write-Host ('   {0,-9} {1,-15} media {2} ms | pico {3} ms | jitter {4} ms | perda {5}%' -f $t.Name, $t.Ip, $avg, $max, $jit, $loss) -ForegroundColor $c
    }
    Write-Host '   Perda acima de 0 por cento ou picos acima de 100 ms indicam Wi-Fi instavel (distancia, interferencia ou canal ruim).' -ForegroundColor Gray
}

function Invoke-WifiApply {
    Write-Title 'WI-FI: aprimorando a conexao sem fio'
    $wifi = @(Get-NetAdapter -Physical | Where-Object { ([string]$_.PhysicalMediaType -match '802\.11') -or ([string]$_.InterfaceDescription -match 'Wi-?Fi|Wireless|WLAN|802\.11') })
    if ($wifi.Count -eq 0) { Write-Warn2 'Nenhum adaptador Wi-Fi encontrado neste PC.'; return }
    $scheme = [regex]::Match(((& powercfg /getactivescheme) | Out-String), '[0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}').Value
    foreach ($a in $wifi) {
        Write-Host ''
        Write-Host ('   Adaptador: ' + $a.Name + ' (' + $a.InterfaceDescription + ')') -ForegroundColor Cyan
        $n = 0
        foreach ($p in @(Get-NetAdapterAdvancedProperty -Name $a.Name -AllProperties)) {
            $dn = [string]$p.DisplayName
            if ($dn -match 'Wake|Preferred Band|Preferred band|Banda preferida') { continue }
            $target = $null
            $label = $null
            $matched = $false
            foreach ($r in $global:WifiRules) {
                if ($dn -match $r.Name) { $matched = $true; $label = $r.Label; $target = Find-OptionReg $p $r.Opt; break }
            }
            if ((-not $matched) -and ($dn -match 'Wireless Mode|Modo sem fio|Modo Wireless')) {
                $matched = $true
                $label = 'Modo sem fio com 802.11ax'
                $dv = @($p.ValidDisplayValues)
                $rv = @($p.ValidRegistryValues)
                $len = 0
                for ($i = 0; $i -lt $dv.Count; $i++) {
                    if (([string]$dv[$i] -match 'ax') -and (([string]$dv[$i]).Length -gt $len) -and ($i -lt $rv.Count)) { $target = [string]$rv[$i]; $len = ([string]$dv[$i]).Length }
                }
            }
            if ((-not $matched) -and ($dn -match 'Channel Width|Largura.*canal') -and ($dn -match '(5|6)\s?GHz')) {
                $matched = $true
                $label = 'Largura de canal 5/6 GHz no maximo'
                $target = Find-OptionReg $p '^Auto'
                if ($null -eq $target) {
                    $dv = @($p.ValidDisplayValues)
                    $rv = @($p.ValidRegistryValues)
                    $mx = 0
                    for ($i = 0; $i -lt $dv.Count; $i++) {
                        $mm = [regex]::Matches([string]$dv[$i], '(\d+)\s?MHz')
                        if ($mm.Count -gt 0) {
                            $v = [int]$mm[$mm.Count - 1].Groups[1].Value
                            if (($v -gt $mx) -and ($i -lt $rv.Count)) { $mx = $v; $target = [string]$rv[$i] }
                        }
                    }
                }
            }
            if ($matched) {
                if ($null -eq $target) { Write-Host ('   Sem opcao compativel em: ' + $dn) -ForegroundColor Gray }
                elseif (Set-AdvOption $a $p $target) { Write-Ok ($label + ' (' + $dn + ')'); $n++ }
                else { Write-Host ('   Ja estava ajustado: ' + $dn) -ForegroundColor Gray }
            }
        }
        $cls = 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e972-e325-11ce-bfc1-08002be10318}'
        foreach ($k in @(Get-ChildItem -LiteralPath $cls | Where-Object { $_.PSChildName -match '^\d{4}$' })) {
            if ($k.GetValue('NetCfgInstanceId') -eq $a.InterfaceGuid) {
                Set-RegVal 'wifi' $k.PSPath 'PnPCapabilities' 24 'DWord'
                Write-Ok 'Windows nao pode mais desligar o adaptador Wi-Fi para economizar energia'
            }
        }
        if ($scheme -and (Set-PowerIdxBoth $scheme '19cbb8fa-5279-450e-9fac-8a3d5fedd0c1' '12bbebe6-58d6-4636-95bb-3217ef867c1a' 0 'wifi')) {
            Write-Ok 'Plano de energia: adaptador sem fio em Desempenho Maximo'
        }
        if (($n -gt 0) -and ($a.Status -eq 'Up')) {
            Write-Host '   Reiniciando o adaptador para aplicar...' -ForegroundColor Gray
            Restart-NetAdapter -Name $a.Name
            Wait-LinkUp $a.Name 1 25 | Out-Null
        }
    }
    Start-Sleep -Seconds 3
    $chan = Show-WifiLink
    Show-WifiChannels $chan
    Test-WifiStability
    Write-Host ''
    Write-Host '   A banda preferida nao foi alterada. Reverter: opcao R deste menu.' -ForegroundColor Yellow
}

