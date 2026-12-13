# ---------- JOGOS E TELA ----------
function Invoke-GameApply {
    Write-Title 'JOGOS E TELA: aplicando ajustes'
    $build = [int](Get-CimInstance Win32_OperatingSystem).BuildNumber
    if (($build -ge 19041) -and (-not (Test-DiscreteGpu))) {
        Write-Host '   HAGS mantido como esta: este PC so tem GPU integrada, onde o ganho e pequeno e pode travar em drivers antigos.' -ForegroundColor Gray
    } elseif ($build -ge 19041) {
        Set-RegVal 'game' 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers' 'HwSchMode' 2 'DWord'
        Write-Ok 'HAGS ativado (agendamento de GPU por hardware). So funciona com GPU e driver compativeis'
    } else {
        Write-Warn2 'HAGS exige Windows 10 versao 2004 ou mais novo, pulado.'
    }
    Set-RegVal 'game' 'HKLM:\SOFTWARE\Microsoft\Windows\Dwm' 'OverlayTestMode' 5 'DWord'
    Write-Ok 'MPO (Multiplane Overlay) desativado'
    $fse = 'HKCU:\System\GameConfigStore'
    Set-RegVal 'game' $fse 'GameDVR_FSEBehaviorMode' 2 'DWord'
    Set-RegVal 'game' $fse 'GameDVR_HonorUserFSEBehaviorMode' 1 'DWord'
    Set-RegVal 'game' $fse 'GameDVR_DXGIHonorFSEWindowsCompatible' 1 'DWord'
    Set-RegVal 'game' $fse 'GameDVR_EFSEFeatureFlags' 0 'DWord'
    Write-Ok 'Otimizacoes de tela cheia desativadas (tela cheia exclusiva de verdade)'
    Write-Host ''
    Write-Host '   Reinicie o PC. Se algum jogo ou monitor der problema, use Reversoes (R) > Jogos e Tela.' -ForegroundColor Yellow
}

function Invoke-DvrApply {
    Write-Title 'DEBLOAT: desativando Game DVR e Game Bar'
    $dvr = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR'
    Set-RegVal 'dvr' $dvr 'AppCaptureEnabled' 0 'DWord'
    Set-RegVal 'dvr' $dvr 'HistoricalCaptureEnabled' 0 'DWord'
    Set-RegVal 'dvr' 'HKCU:\System\GameConfigStore' 'GameDVR_Enabled' 0 'DWord'
    Set-RegVal 'dvr' 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\GameDVR' 'AllowGameDVR' 0 'DWord'
    Set-RegVal 'dvr' 'HKCU:\SOFTWARE\Microsoft\GameBar' 'UseNexusForGameBarEnabled' 0 'DWord'
    Set-RegVal 'dvr' 'HKCU:\SOFTWARE\Microsoft\GameBar' 'ShowStartupPanel' 0 'DWord'
    Write-Ok 'Game DVR e capturas em segundo plano desativados (Modo Jogo e servicos do Xbox continuam intactos)'
}

function Invoke-DvrRevert {
    Write-Title 'DEBLOAT: reativando Game DVR e Game Bar'
    $n = @(Restore-ArtState @('dvr'))[-1]
    Write-Ok ('Itens restaurados: ' + $n)
}

function Get-GameSearchRoots {
    $roots = @()
    foreach ($d in @(Get-PSDrive -PSProvider FileSystem | Where-Object { $null -ne $_.Free })) {
        foreach ($sub in 'SteamLibrary\steamapps\common', 'Program Files (x86)\Steam\steamapps\common', 'Program Files\Steam\steamapps\common', 'Steam\steamapps\common', 'Games', 'Jogos', 'Program Files\Epic Games', 'Epic Games', 'XboxGames', 'GOG Games', 'Program Files (x86)\GOG Galaxy\Games') {
            $p = Join-Path $d.Root $sub
            if (Test-Path -LiteralPath $p) { $roots += $p }
        }
    }
    $steam = [string](Get-ItemProperty -Path 'HKCU:\Software\Valve\Steam').SteamPath
    if ($steam) {
        $vdf = Join-Path $steam 'steamapps\libraryfolders.vdf'
        if (Test-Path -LiteralPath $vdf) {
            foreach ($m in [regex]::Matches((Get-Content -LiteralPath $vdf -Raw), '"path"\s+"([^"]+)"')) {
                $p = Join-Path ($m.Groups[1].Value -replace '\\\\', '\') 'steamapps\common'
                if (Test-Path -LiteralPath $p) { $roots += $p }
            }
        }
    }
    return @($roots | Select-Object -Unique)
}

function Select-GameExe($exes) {
    $exes = @($exes)
    if ($exes.Count -eq 0) { return $null }
    if ($exes.Count -eq 1) { return $exes[0].FullName }
    Write-Host ''
    Write-Host '   Executaveis encontrados (o jogo de verdade costuma ter Shipping no nome ou ser o maior):' -ForegroundColor Cyan
    $i = 0
    foreach ($x in $exes) { $i++; Write-Host ('   [{0}] {1}  ({2} MB)' -f $i, $x.FullName, [math]::Round($x.Length / 1MB, 1)) }
    Write-Host ''
    $n = (Read-Host '   Numero do .exe (vazio cancela)').Trim()
    if (($n -match '^\d+$') -and ([int]$n -ge 1) -and ([int]$n -le $exes.Count)) { return $exes[[int]$n - 1].FullName }
    return $null
}

function Find-ExesIn($folder, $filter) {
    $bad = 'unins|crash|report|redist|setup|install|easyanticheat|battleye|helper|webview|prereq|updater'
    return @(Get-ChildItem -LiteralPath $folder -Filter $filter -Recurse -Depth 6 -File | Where-Object { $_.Name -notmatch $bad } | Sort-Object @{ Expression = { $_.Name -match 'Shipping' }; Descending = $true }, @{ Expression = 'Length'; Descending = $true } | Select-Object -First 8)
}

function Resolve-GamePath($p) {
    $p = ([string]$p).Trim().Trim('"')
    if (Test-Path -LiteralPath $p -PathType Leaf) { return $p }
    if (Test-Path -LiteralPath ($p + '.exe') -PathType Leaf) { return ($p + '.exe') }
    if (Test-Path -LiteralPath $p -PathType Container) {
        $exes = Find-ExesIn $p '*.exe'
        if ($exes.Count -eq 0) { Write-Warn2 'Nao achei nenhum .exe dentro dessa pasta.'; return $null }
        return (Select-GameExe $exes)
    }
    if ($p -notmatch '[\\/]') {
        $name = [IO.Path]::GetFileNameWithoutExtension($p)
        Write-Host ('   Procurando "' + $name + '" nas pastas de jogos (Steam, Epic, Games)...') -ForegroundColor Gray
        $found = @()
        foreach ($r in (Get-GameSearchRoots)) { $found += @(Find-ExesIn $r ($name + '*.exe')) }
        if ($found.Count -eq 0) { Write-Warn2 'Nao encontrei esse jogo. Use a opcao 1 (janela de arquivos) ou a 2 (jogo aberto).'; return $null }
        return (Select-GameExe ($found | Select-Object -First 8))
    }
    $q = $p
    $up = 0
    while ($q -and (-not (Test-Path -LiteralPath $q -PathType Container))) {
        $parent = Split-Path -Parent $q
        if ((-not $parent) -or ($parent -eq $q)) { $q = $null; break }
        $q = $parent
        $up++
    }
    if ($q -and ($up -eq 1)) {
        Write-Warn2 ('O arquivo nao existe nessa pasta, mas a pasta existe: ' + $q + '. Procurando os executaveis dela...')
        $exes = Find-ExesIn $q '*.exe'
        if ($exes.Count -eq 0) { Write-Warn2 'Nao achei nenhum .exe nela.'; return $null }
        return (Select-GameExe $exes)
    }
    if ($q) {
        Write-Warn2 ('Esse caminho nao existe. A pasta mais proxima que existe e: ' + $q)
        $subs = @(Get-ChildItem -LiteralPath $q -Directory | Select-Object -First 25)
        foreach ($s2 in $subs) { Write-Host ('      ' + $s2.Name) -ForegroundColor Gray }
        Write-Host '   Confira o nome da pasta do jogo ou use a opcao 1 ou 2.' -ForegroundColor Gray
        return $null
    }
    Write-Warn2 'Caminho nao encontrado. Use a opcao 1 (janela de arquivos) ou a 2 (jogo aberto).'
    return $null
}

function Get-GameExePath {
    Write-Host '   Como escolher o jogo:' -ForegroundColor Cyan
    Write-Host '   [1] Procurar o .exe numa janela de arquivos (recomendado)'
    Write-Host '   [2] Escolher entre os programas abertos agora (abra o jogo antes, e o mais certeiro)'
    Write-Host '   [3] Digitar o caminho completo do .exe'
    Write-Host '   Ou cole/arraste aqui o .exe ou a pasta do jogo, ou digite so o nome (ex: InfinityNikki).'
    Write-Host ''
    $o = (Read-Host '   Opcao (vazio cancela)').Trim().Trim('"')
    if ($o -and ($o -notmatch '^[123]$')) { return (Resolve-GamePath $o) }
    if ($o -eq '1') {
        Add-Type -AssemblyName System.Windows.Forms
        $dlg = New-Object System.Windows.Forms.OpenFileDialog
        $dlg.Title = 'Escolha o .exe do jogo'
        $dlg.Filter = 'Programas (*.exe)|*.exe'
        $owner = New-Object System.Windows.Forms.Form
        $owner.TopMost = $true
        $owner.ShowInTaskbar = $false
        $owner.StartPosition = 'CenterScreen'
        $owner.Size = New-Object System.Drawing.Size(1, 1)
        $owner.Show()
        $res = $dlg.ShowDialog($owner)
        $owner.Close()
        if ($res -eq [System.Windows.Forms.DialogResult]::OK) { return $dlg.FileName }
        return $null
    }
    if ($o -eq '2') {
        $procs = @(Get-Process | Where-Object { $_.MainWindowTitle -and $_.Path -and ($_.Path -notlike ($env:WINDIR + '\*')) } | Sort-Object ProcessName)
        if ($procs.Count -eq 0) { Write-Warn2 'Nenhum programa com janela encontrado. Abra o jogo e tente de novo.'; return $null }
        Write-Host ''
        $i = 0
        foreach ($p in $procs) {
            $i++
            Write-Host ('   [{0}] {1}  ({2})' -f $i, $p.ProcessName, $p.MainWindowTitle)
        }
        Write-Host ''
        $n = (Read-Host '   Numero do jogo (vazio cancela)').Trim()
        if (($n -match '^\d+$') -and ([int]$n -ge 1) -and ([int]$n -le $procs.Count)) { return $procs[[int]$n - 1].Path }
        return $null
    }
    if ($o -eq '3') {
        $p = (Read-Host '   Caminho completo do .exe ou da pasta').Trim().Trim('"')
        if ($p) { return (Resolve-GamePath $p) }
    }
    return $null
}

function Invoke-GameProfile {
    Write-Title 'JOGOS: perfil por jogo (prioridade de CPU e GPU)'
    Write-Host '   Define CPU em Alta e a GPU de alto desempenho SO para o jogo que voce escolher.' -ForegroundColor Gray
    Write-Host '   Evite em jogos com anti-cheat muito agressivo (ex: Vanguard).' -ForegroundColor Yellow
    Write-Host ''
    $in = Get-GameExePath
    if (-not $in) { Write-Host '   Cancelado.' -ForegroundColor Yellow; return }
    if ($in -notmatch '\.exe$') { Write-Warn2 'O arquivo precisa ser um .exe'; return }
    $exe = Split-Path -Leaf $in
    $ifeo = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\' + $exe + '\PerfOptions'
    Set-RegVal 'gameprof' $ifeo 'CpuPriorityClass' 3 'DWord'
    Set-RegVal 'gameprof' $ifeo 'IoPriority' 3 'DWord'
    Write-Ok ('Prioridade de CPU e disco Alta para ' + $exe)
    if (Test-Path -LiteralPath $in) {
        Set-RegVal 'gameprof' 'HKCU:\SOFTWARE\Microsoft\DirectX\UserGpuPreferences' $in 'GpuPreference=2;' 'String'
        Write-Ok 'GPU de alto desempenho definida para este jogo'
    } else {
        Write-Warn2 'Caminho nao encontrado, so a prioridade de CPU foi aplicada (a GPU precisa do caminho completo).'
    }
    Write-Host '   Vale na proxima vez que o jogo abrir. Para desfazer: Reversoes (R) > Jogos e Tela.' -ForegroundColor Yellow
}

function Invoke-GameRevert {
    Write-Title 'JOGOS E TELA: revertendo ajustes'
    $n = @(Restore-ArtState @('game', 'gameprof'))[-1]
    Write-Ok ('Itens restaurados: ' + $n + '. Reinicie o PC.')
}

# Ativa as otimizacoes de jogos em janela e desativa o VRR em janela, sem apagar as outras opcoes de graficos:
# le o valor atual de DirectXUserGlobalSettings, troca so as duas chaves e grava de volta.
function Set-GfxWindowed {
    $k = 'HKCU:\SOFTWARE\Microsoft\DirectX\UserGpuPreferences'
    if (-not (Test-Path $k)) { New-Item -Path $k -Force | Out-Null }
    $v = (Get-ItemProperty -Path $k -ErrorAction SilentlyContinue).DirectXUserGlobalSettings
    $h = [ordered]@{}
    foreach ($p in ([string]$v -split ';')) {
        if ($p -match '^(.+?)=(.*)$') { $h[$Matches[1]] = $Matches[2] }
    }
    $h['VRROptimizeEnable'] = '0'
    $h['SwapEffectUpgradeEnable'] = '1'
    $s = (($h.Keys | ForEach-Object { $_ + '=' + $h[$_] }) -join ';') + ';'
    Set-ItemProperty -Path $k -Name DirectXUserGlobalSettings -Value $s -Type String
}

