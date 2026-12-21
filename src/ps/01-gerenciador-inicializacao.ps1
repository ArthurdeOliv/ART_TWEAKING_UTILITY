# ===================== STARTUP MANAGER =====================
function Get-StartupEntries {
    $list = New-Object System.Collections.ArrayList
    $adv = 'Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved'
    $runDefs = @(
        @{ Scope = 'User';             Hive = 'HKCU:'; Run = 'Software\Microsoft\Windows\CurrentVersion\Run';             App = ($adv + '\Run') },
        @{ Scope = 'Machine';          Hive = 'HKLM:'; Run = 'Software\Microsoft\Windows\CurrentVersion\Run';             App = ($adv + '\Run') },
        @{ Scope = 'Machine 32-bit';   Hive = 'HKLM:'; Run = 'Software\Wow6432Node\Microsoft\Windows\CurrentVersion\Run'; App = ($adv + '\Run32') }
    )
    foreach ($d in $runDefs) {
        $key = Get-Item -LiteralPath ($d.Hive + '\' + $d.Run)
        if ($key) {
            foreach ($n in $key.GetValueNames()) {
                if ($n) {
                    [void]$list.Add([pscustomobject]@{ Name = $n; Cmd = [string]$key.GetValue($n); Scope = $d.Scope; AppKey = ($d.Hive + '\' + $d.App); Enabled = $true })
                }
            }
        }
    }
    $dirDefs = @(
        @{ Scope = 'User folder';    Dir = [Environment]::GetFolderPath('Startup');       Hive = 'HKCU:' },
        @{ Scope = 'Machine folder'; Dir = [Environment]::GetFolderPath('CommonStartup'); Hive = 'HKLM:' }
    )
    foreach ($f in $dirDefs) {
        if ($f.Dir -and (Test-Path -LiteralPath $f.Dir)) {
            Get-ChildItem -LiteralPath $f.Dir -File -Force | Where-Object { $_.Name -ne 'desktop.ini' } | ForEach-Object {
                [void]$list.Add([pscustomobject]@{ Name = $_.Name; Cmd = $_.FullName; Scope = $f.Scope; AppKey = ($f.Hive + '\' + $adv + '\StartupFolder'); Enabled = $true })
            }
        }
    }
    foreach ($e in $list) {
        $p = Get-ItemProperty -LiteralPath $e.AppKey -Name $e.Name
        if ($p) {
            $v = $p.($e.Name)
            if (($v -is [byte[]]) -and ($v.Length -gt 0) -and (($v[0] -band 1) -eq 1)) { $e.Enabled = $false }
        }
    }
    return $list
}

function Test-ARTAdmin {
    $id = [Security.Principal.WindowsIdentity]::GetCurrent()
    return ([Security.Principal.WindowsPrincipal]$id).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

# Itens criticos: nao podem ser DESATIVADOS por aqui (ativar sempre e permitido).
$script:ProtectedPatterns = @(
    'SecurityHealth', 'Windows ?Defender', 'MsMpEng', 'Windows Security',
    'Avast', '\bAVG\b', 'Avira', 'Kaspersky', 'Norton', 'McAfee', 'Bitdefender', '\bESET\b', 'Malwarebytes', 'Sophos', 'TrendMicro', 'Trend Micro', 'Webroot',
    'Realtek', 'RtkAud', 'RtkNGUI', 'RAVBg', 'RAVCpl', 'Conexant', 'Dolby',
    'Synaptics', 'SynTP', 'ETDCtrl', 'ETDService', 'Touchpad', 'ApntEx', 'Apoint',
    'igfx', 'Intel.*Graphics', 'Radeon', 'AMDRSServ', 'AMD External Events', 'NvCplDaemon', 'nvtray',
    'ctfmon'
)

# Estimativa por nome (usada quando o Windows nao tem medicao do boot para o item).
$script:HeavyPatterns = @('Teams', 'Discord', 'Spotify', '\bSteam', 'Epic ?Games', 'Skype', 'Zoom', 'Slack', 'Adobe', 'Creative Cloud', 'CCXProcess', 'iTunes', 'Dropbox', 'OneDrive', 'Battle\.net', 'EADesktop', 'EA Desktop', 'Origin', 'Cortana', 'Copilot')
$script:MediumPatterns = @('Edge', 'Chrome', 'GoogleUpdate', 'jusched', 'Logitech', 'LGHUB', 'Razer', 'iCUE', 'Corsair', 'Overwolf', 'WhatsApp', 'Telegram', 'Notion')

function Test-ProtectedStartup($e) {
    $text = ([string]$e.Name) + ' ' + ([string]$e.Cmd)
    foreach ($p in $script:ProtectedPatterns) {
        if ($text -match ('(?i)' + $p)) { return $true }
    }
    return $false
}

function Get-CmdLeaf($cmd) {
    $s = [string]$cmd
    $p = $null
    if ($s -match '^\s*"([^"]+)"') { $p = $matches[1] }
    elseif ($s -match '(?i)^\s*(.+?\.(?:exe|lnk|bat|cmd|vbs|ps1))(\s|$)') { $p = $matches[1] }
    else { $p = $s.Trim() }
    try { return [IO.Path]::GetFileNameWithoutExtension($p) } catch { return '' }
}

# Tempo medido pelo proprio Windows no boot (evento 101 do Diagnostics-Performance).
# So existe para apps que atrasaram o boot; apps rapidos nao geram evento.
function Get-MeasuredImpact {
    $map = @{}
    $evs = @(Get-WinEvent -FilterHashtable @{ LogName = 'Microsoft-Windows-Diagnostics-Performance/Operational'; Id = 101 } -MaxEvents 300 -ErrorAction SilentlyContinue)
    foreach ($ev in $evs) {
        try {
            $x = [xml]$ev.ToXml()
            $d = @{}
            foreach ($n in $x.Event.EventData.Data) { $d[[string]$n.Name] = [string]$n.'#text' }
            $t = 0
            if ($d.ContainsKey('TotalTime')) { $t = [int64]$d['TotalTime'] }
            foreach ($f in @('Name', 'FriendlyName')) {
                if ($d.ContainsKey($f) -and $d[$f]) {
                    $k = ([IO.Path]::GetFileNameWithoutExtension($d[$f])).ToLower()
                    if ($k -and ((-not $map.ContainsKey($k)) -or ($map[$k] -lt $t))) { $map[$k] = $t }
                }
            }
        } catch { }
    }
    return $map
}

function Get-ImpactLabel($e, $measured) {
    $leaf = (Get-CmdLeaf $e.Cmd).ToLower()
    $best = $null
    if ($leaf.Length -ge 3) {
        foreach ($k in $measured.Keys) {
            if ($k.Contains($leaf) -or ($k.Length -ge 3 -and $leaf.Contains($k))) {
                if (($best -eq $null) -or ($measured[$k] -gt $best)) { $best = $measured[$k] }
            }
        }
    }
    if ($best -ne $null) {
        if ($best -ge 3000) { return 'ALTO (m)' }
        if ($best -ge 1000) { return 'MEDIO (m)' }
        return 'BAIXO (m)'
    }
    $text = ([string]$e.Name) + ' ' + ([string]$e.Cmd)
    foreach ($p in $script:HeavyPatterns) { if ($text -match ('(?i)' + $p)) { return 'ALTO (e)' } }
    foreach ($p in $script:MediumPatterns) { if ($text -match ('(?i)' + $p)) { return 'MEDIO (e)' } }
    return '?'
}

# Grupo de estado de um item da lista: um por item (startup-<hash do caminho e do nome>), para a
# opcao R desfazer so o item escolhido. O estado fica em ART_Tweaks_State.json, como nos outros menus.
function Get-StartupGroup($e) {
    $k = (([string]$e.AppKey) + '|' + ([string]$e.Name)).ToLowerInvariant()
    $sha = [Security.Cryptography.SHA1]::Create()
    $h = [BitConverter]::ToString($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($k))).Replace('-', '')
    return ('startup-' + $h.Substring(0, 12))
}

function Set-StartupState($e, [bool]$enable) {
    $script:StartupErr = ''
    try {
        if (($e.AppKey -like 'HKLM:*') -and -not (Test-ARTAdmin)) {
            throw 'Este item e da maquina (HKLM) e precisa de administrador. Abra o utilitario como administrador.'
        }
        # Guarda o valor de antes (so na primeira vez) para a reversao
        Save-RegSnap (Get-StartupGroup $e) $e.AppKey $e.Name
        if (-not (Test-Path -LiteralPath $e.AppKey)) { New-Item -Path $e.AppKey -Force -ErrorAction Stop | Out-Null }
        if ($enable) {
            $bytes = [byte[]](2,0,0,0,0,0,0,0,0,0,0,0)
        } else {
            $bytes = [byte[]]((3,0,0,0) + [BitConverter]::GetBytes([DateTime]::Now.ToFileTime()))
        }
        New-ItemProperty -LiteralPath $e.AppKey -Name $e.Name -PropertyType Binary -Value $bytes -Force -ErrorAction Stop | Out-Null
        $p = Get-ItemProperty -LiteralPath $e.AppKey -Name $e.Name -ErrorAction Stop
        $v = $p.($e.Name)
        $isOff = ($v -is [byte[]]) -and ($v.Length -gt 0) -and (($v[0] -band 1) -eq 1)
        if ($isOff -eq $enable) { throw 'O Windows nao aceitou a alteracao (o valor nao mudou).' }
        return $true
    } catch {
        $script:StartupErr = $_.Exception.Message
        return $false
    }
}

# Opcao R do gerenciador (Reverter Categoria): mesmos numeros da lista, so aparecem os itens que o ART ligou ou
# desligou. Numero = restaurar aquele item, A = reverter tudo, M = voltar. Itens alterados por versoes antigas
# ou pelo Gerenciador de Tarefas nao entram, porque o ART nao guardou o valor original deles.
function Show-StartupRevert($items) {
    $msg = ''
    $msgColor = 'Gray'
    while ($true) {
        Clear-Host
        $have = @(Get-ArtState | ForEach-Object { [string]$_.G })
        Write-Host ''
        Write-Host '   GERENCIADOR DE INICIALIZACAO: REVERTER CATEGORIA' -ForegroundColor Green
        Write-Host '   Cada item aqui desfaz o que o item de mesmo numero da lista do gerenciador fez. Se o ART nao mudou o item, nada muda.' -ForegroundColor Gray
        Write-Host ''
        $i = 0
        $any = $false
        foreach ($e in $items) {
            $i++
            if ($have -contains (Get-StartupGroup $e)) {
                $any = $true
                $name = $e.Name
                if ($name.Length -gt 40) { $name = $name.Substring(0, 37) + '...' }
                Write-Host ('   [{0,2}] Restaurar  {1,-40} {2}' -f $i, $name, $e.Scope) -ForegroundColor White
            }
        }
        if (-not $any) { Write-Host '   Nenhum item foi alterado por este gerenciador.' -ForegroundColor Yellow }
        Write-Host ''
        if ($msg) { Write-Host ('   ' + $msg) -ForegroundColor $msgColor; Write-Host '' }
        Write-Host '   [A] Reverter tudo        [M] Voltar ao gerenciador' -ForegroundColor White
        Write-Host '   A mudanca vale no proximo boot.' -ForegroundColor Gray
        Write-Host ''
        $in = (Read-Host '   >').Trim()
        if ($in -match '^[Mm]$') { break }
        $msg = ''
        $groups = @()
        if ($in -match '^[Aa]$') {
            $groups = @($have | Where-Object { $_ -like 'startup-*' } | Sort-Object -Unique)
        } elseif ($in -match '^\d+$') {
            $num = [int]$in
            if (($num -ge 1) -and ($num -le $items.Count)) {
                $g = Get-StartupGroup $items[$num - 1]
                if ($have -contains $g) { $groups = @($g) }
                else { $msg = 'Nada para restaurar: o ART nao mudou este item.'; $msgColor = 'Yellow'; continue }
            } else {
                $msg = 'Numero fora da lista.'
                $msgColor = 'Yellow'
                continue
            }
        } elseif ($in -ne '') {
            $msg = 'Entrada invalida.'
            $msgColor = 'Yellow'
            continue
        } else { continue }
        if ($groups.Count -eq 0) {
            $msg = 'Nada para restaurar: nenhum item foi alterado por este gerenciador.'
            $msgColor = 'Yellow'
        } else {
            $n = @(Restore-ArtState $groups)[-1]
            $msg = 'Itens de inicializacao restaurados: ' + $n + '.'
            $msgColor = 'Green'
        }
    }
}

function Show-StartupManager {
    Clear-Host
    Write-Host ''
    Write-Host '   Lendo dados de inicializacao do Windows...' -ForegroundColor Gray
    $measured = Get-MeasuredImpact
    $msg = ''
    $msgColor = 'Gray'
    while ($true) {
        Clear-Host
        $items = @(Get-StartupEntries)
        Write-Host ''
        Write-Host '   GERENCIADOR DE INICIALIZACAO' -ForegroundColor Green
        Write-Host '   Programas que iniciam com o Windows. Mesmo interruptor do Gerenciador de Tarefas > Aplicativos de inicializacao (nada e excluido).' -ForegroundColor Gray
        Write-Host '   Impacto: (m) = medido pelo Windows no boot | (e) = estimado pelo nome | ? = sem dados. [P] = item protegido.' -ForegroundColor Gray
        Write-Host ''
        if ($items.Count -eq 0) { Write-Host '   Nenhum item de inicializacao encontrado.' -ForegroundColor Yellow }
        $i = 0
        foreach ($e in $items) {
            $i++
            $prot = Test-ProtectedStartup $e
            $imp = Get-ImpactLabel $e $measured
            if ($e.Enabled) { $state = 'LIG'; $color = 'Green' } else { $state = 'DES'; $color = 'DarkGray' }
            if ($prot -and $e.Enabled) { $color = 'Cyan' }
            $name = $e.Name
            if ($name.Length -gt 26) { $name = $name.Substring(0, 23) + '...' }
            if ($prot) { $name = $name + ' [P]' }
            $cmd = $e.Cmd
            if ($cmd.Length -gt 40) { $cmd = $cmd.Substring(0, 37) + '...' }
            Write-Host ('   [{0,2}] {1}  {2,-9} {3,-30} {4,-14} {5}' -f $i, $state, $imp, $name, $e.Scope, $cmd) -ForegroundColor $color
        }
        Write-Host ''
        if ($msg) { Write-Host ('   ' + $msg) -ForegroundColor $msgColor; Write-Host '' }
        Write-Host '   Digite um numero para LIGAR/DESLIGAR, R para Reverter Categoria, M para voltar ao menu (Enter atualiza a lista).' -ForegroundColor White
        Write-Host '   Itens [P] (antivirus, audio, touchpad, video) nao podem ser desativados aqui. A mudanca vale no proximo boot.' -ForegroundColor Yellow
        Write-Host ''
        $in = (Read-Host '   >').Trim()
        if ($in -match '^[Mm]$') { break }
        $msg = ''
        if ($in -match '^\d+$') {
            $num = [int]$in
            if ($num -ge 1 -and $num -le $items.Count) {
                $sel = $items[$num - 1]
                $enable = -not $sel.Enabled
                if ((-not $enable) -and (Test-ProtectedStartup $sel)) {
                    $msg = 'BLOQUEADO: "' + $sel.Name + '" e um item critico e nao pode ser desativado por aqui.'
                    $msgColor = 'Red'
                } elseif (Set-StartupState $sel $enable) {
                    if ($enable) { $msg = 'OK: "' + $sel.Name + '" ligado.' } else { $msg = 'OK: "' + $sel.Name + '" desligado.' }
                    $msgColor = 'Green'
                } else {
                    $msg = 'ERRO ao alterar "' + $sel.Name + '": ' + $script:StartupErr
                    $msgColor = 'Red'
                }
            } else {
                $msg = 'Numero fora da lista.'
                $msgColor = 'Yellow'
            }
        } elseif ($in -match '^[Rr]$') {
            Show-StartupRevert $items
        } elseif ($in -ne '') {
            $msg = 'Entrada invalida.'
            $msgColor = 'Yellow'
        }
    }
}

