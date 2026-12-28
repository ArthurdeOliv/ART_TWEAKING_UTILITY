# ===================== INSTALAR APPS (menu 18) =====================
function Get-ArtAppList {
    $c = [IO.File]::ReadAllText($env:ART_FILE, [Text.Encoding]::UTF8)
    $json = [regex]::Match($c, '(?ms)^#APPS_BEGIN\r?\n(.*?)^#APPS_END').Groups[1].Value
    foreach ($a in (ConvertFrom-Json $json)) {
        $slug = ($a.nome.ToLower() -replace '\+', 'p') -replace '[^a-z0-9]', ''
        [pscustomobject]@{ Id = "app:$slug"; Name = $a.nome; Cat = $a.categoria; Winget = $a.winget; Choco = $a.choco; Url = $a.url; On = $false }
    }
}

function Add-ArtAppLog($text) {
    Add-Content -LiteralPath (Join-Path $env:TEMP 'ART_apps.log') -Value ('{0:yyyy-MM-dd HH:mm} | {1}' -f (Get-Date), $text) -Encoding UTF8
}

# Sem winget, oferece o App Installer pela Microsoft Store.
function Test-ArtWinget {
    try { $null = & winget --version 2>$null; if ($LASTEXITCODE -eq 0) { return $true } } catch { }
    Write-Warn2 'O Winget nao respondeu. Ele vem com o "Instalador de Aplicativo" (App Installer).'
    if ((Read-Host '   Abrir o App Installer na Microsoft Store? [S/N]').Trim() -eq 'S') { Start-Process 'ms-windows-store://pdp/?ProductId=9NBLGGH4NNS1' }
    return $false
}

# Caminho do choco.exe. Se faltar, oferece instalar o Chocolatey pelo Winget.
function Get-ArtChoco {
    $exe = Join-Path $env:ProgramData 'chocolatey\bin\choco.exe'
    if (Get-Command choco -ErrorAction SilentlyContinue) { return 'choco' }
    if (Test-Path -LiteralPath $exe) { return $exe }
    Write-Warn2 'Este item precisa do Chocolatey, que baixa pacotes da internet mantidos pela comunidade.'
    if ((Read-Host '   Instalar o Chocolatey agora pelo Winget? [S/N]').Trim() -ne 'S') { return $null }
    if (-not (Test-ArtWinget)) { return $null }
    & winget install --id Chocolatey.Chocolatey -e --source winget --silent --accept-package-agreements --accept-source-agreements | Out-Host
    Add-ArtAppLog "Chocolatey | winget | codigo $LASTEXITCODE"
    if (Test-Path -LiteralPath $exe) { return $exe }
    Write-Warn2 'O Chocolatey nao foi instalado.'
    return $null
}

# Instala um app e devolve $true se deu certo (ou se ja estava instalado).
function Install-ArtApp($app, $manager) {
    Write-Host ''
    Write-Host ('   >> ' + $app.Name) -ForegroundColor Cyan
    # Sem pacote no Winget, mas com pacote no Chocolatey (NVIDIA App e chipset Ryzen): usa o Chocolatey.
    if (-not $app.Winget -and $app.Choco) { $manager = 'choco' }
    # O contrario: escolhido o Chocolatey e o app so tem pacote no Winget.
    elseif ($manager -eq 'choco' -and -not $app.Choco -and $app.Winget) {
        Write-Warn2 'Sem pacote no Chocolatey: usando o Winget.'
        if (-not (Test-ArtWinget)) { return $false }
        $manager = 'winget'
    }
    $id = if ($manager -eq 'choco') { $app.Choco } else { $app.Winget }
    if (-not $id) {
        if ($app.Url) { Start-Process explorer.exe $app.Url; Write-Host '   Pagina oficial aberta: baixe por la.'; Add-ArtAppLog "$($app.Name) | pagina aberta"; return $false }
        Write-Warn2 'Sem pacote neste gerenciador.'; Add-ArtAppLog "$($app.Name) | sem pacote no $manager"; return $false
    }
    if ($manager -eq 'choco') {
        $choco = Get-ArtChoco
        if (-not $choco) { Add-ArtAppLog "$($app.Name) | sem Chocolatey"; return $false }
        & $choco install $id -y | Out-Host
        $ok = $LASTEXITCODE -in 0, 1641, 3010
    } else {
        $source = if ($id -cmatch '^(9[A-Z0-9]{11}|XP[A-Z0-9]{10,12})$') { 'msstore' } else { 'winget' }
        & winget install --id $id -e --source $source --silent --accept-package-agreements --accept-source-agreements | Out-Host
        # -1978335189 e -1978335135: ja instalado / sem atualizacao
        $ok = $LASTEXITCODE -in 0, -1978335189, -1978335135
    }
    Add-ArtAppLog "$($app.Name) | $manager $id | codigo $LASTEXITCODE | $(if ($ok) { 'ok' } else { 'FALHOU' })"
    # Instalacao por ID digitado nao tem id do catalogo, entao nao entra no Exportar.
    if ($ok -and $app.Id) {
        $dir = Join-Path $env:USERPROFILE 'ART_Backups'
        if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
        Add-Content -LiteralPath (Join-Path $dir 'ART_escolhas.log') -Value $app.Id -Encoding ASCII
    }
    if (-not $ok) { Write-Warn2 'Falhou.' }
    return $ok
}

# Tela no padrao dos menus em lote: titulo em blocos, linhas ciano, teclas verdes entre colchetes.
# O titulo "APPS" e escrito em ASCII e convertido para os mesmos caracteres dos outros menus.
function Show-ArtHead($subtitle) {
    Clear-Host
    $map = @{ '#' = 0x2588; '=' = 0x2550; '|' = 0x2551; 'F' = 0x2554; '7' = 0x2557; 'L' = 0x255A; 'J' = 0x255D; ':' = 0x2591 }
    Write-Host ''
    Write-Host ''
    foreach ($row in ':#######7:   #########7:   #########7:   :#########7',
                     '##F====##7   ##F=====##7   ##F=====##7   ##F=======J',
                     '#########|   #########FJ   #########FJ   L########7:',
                     '##F====##|   ##F=======J   ##F=======J   :L=====##FJ',
                     '##|::::##|   ##|::::::::   ##|::::::::   #########FJ',
                     'L=J::::L=J   L=J::::::::   L=J::::::::   L========J:') {
        $line = -join ($row.ToCharArray() | ForEach-Object { if ($map.ContainsKey([string]$_)) { [char]$map[[string]$_] } else { $_ } })
        Write-Host ((' ' * 66) + $line) -ForegroundColor Green
    }
    Show-ArtRule
    Write-Host ''
    if ($subtitle) { Write-Host ((' ' * 55) + $subtitle) -ForegroundColor White; Write-Host '' }
}

function Show-ArtRule { Write-Host ((' ' * 45) + ([string][char]0x2550) * 94) -ForegroundColor Cyan }

function Write-ArtKey($key, $text) {
    Write-Host '[' -NoNewline -ForegroundColor Green
    Write-Host $key -NoNewline -ForegroundColor White
    Write-Host ']' -NoNewline -ForegroundColor Green
    Write-Host " $text" -NoNewline -ForegroundColor White
}

# Recebe @(@(tecla, texto)) e mostra em duas colunas, com uma linha em branco entre os pares
# (-Compact tira a linha em branco, para as listas grandes caberem na tela).
function Show-ArtColumns($items, [switch]$Compact) {
    for ($i = 0; $i -lt $items.Count; $i += 2) {
        Write-Host (' ' * 55) -NoNewline
        Write-ArtKey $items[$i][0] $items[$i][1]
        if ($i + 1 -lt $items.Count) {
            Write-Host (' ' * [Math]::Max(2, 43 - ('[{0}] {1}' -f $items[$i][0], $items[$i][1]).Length)) -NoNewline
            Write-ArtKey $items[$i + 1][0] $items[$i + 1][1]
        }
        Write-Host ''
        if (-not $Compact) { Write-Host '' }
    }
}

function Read-ArtOption($hint) {
    Show-ArtRule
    Write-Host ((' ' * [Math]::Max(0, 92 - [int]($hint.Length / 2))) + $hint) -ForegroundColor White
    Show-ArtRule
    Write-Host ''
    Write-Host ':' -NoNewline -ForegroundColor White
    (Read-Host).Trim()
}

# Marcar e desmarcar apps de uma lista (categoria ou resultado da busca).
function Select-ArtApps($title, $list) {
    while ($true) {
        Show-ArtHead $title
        $items = @(for ($i = 0; $i -lt $list.Count; $i++) { , @("$($i + 1)", ('{0} {1}' -f $(if ($list[$i].On) { '(x)' } else { '( )' }), $list[$i].Name)) })
        Show-ArtColumns $items -Compact:($list.Count -gt 16)
        Show-ArtRule
        Write-Host ''
        Show-ArtColumns (, @('M', 'Voltar'))
        $a = Read-ArtOption 'Digite os numeros para marcar ou desmarcar (ex.: 1 3)'
        if (-not $a -or $a -eq 'M') { return }
        foreach ($p in ($a -split '[ ,]+')) { $k = 0; if ([int]::TryParse($p, [ref]$k) -and $k -ge 1 -and $k -le $list.Count) { $list[$k - 1].On = -not $list[$k - 1].On } }
    }
}

# Um ID do Winget so tem letras, numeros, ponto, hifen, _ e +. Nunca comeca com simbolo (nao vira parametro).
function Test-ArtWingetId($id) { $id -match '^[A-Za-z0-9][A-Za-z0-9._+-]{1,127}$' }

function Install-ArtById($id) {
    if (-not (Test-ArtWingetId $id)) { Write-Warn2 'ID invalido. Exemplo de ID: Mozilla.Firefox'; return }
    if (-not (Test-ArtWinget)) { return }
    if ((Read-Host ('   Instalar "' + $id + '", aceitando os acordos do app? [S/N]')).Trim() -ne 'S') { return }
    $app = [pscustomobject]@{ Id = ''; Name = $id; Winget = $id; Choco = ''; Url = $null }
    if (Install-ArtApp $app 'winget') { Write-Ok "$id instalado" }
}

# Procura na lista do ART (nome ou ID) e, se quiser, no Winget.
function Find-ArtApp($apps) {
    $term = (Read-Host '   Nome ou parte do nome do app (Enter cancela)').Trim().Replace('"', '')
    if (-not $term) { return }
    $like = '*' + [Management.Automation.WildcardPattern]::Escape($term) + '*'
    $hits = @($apps | Where-Object { $_.Name -like $like -or $_.Winget -like $like })
    if ($hits.Count) { Select-ArtApps ('Na lista do ART: ' + $hits.Count + ' app(s). Marque e depois use [I]') $hits }
    else { Write-Warn2 'Nada com esse nome na lista do ART.' }
    if ((Read-Host '   Procurar tambem no Winget? [S/N]').Trim() -ne 'S') { return }
    if ($term.StartsWith('-') -or -not (Test-ArtWinget)) { return }
    & winget search --query $term --accept-source-agreements | Out-Host
    $id = (Read-Host '   Digite o ID para instalar (Enter volta)').Trim()
    if ($id) { Install-ArtById $id }
}

function Invoke-ArtApps {
    $apps = @(Get-ArtAppList)
    # Chamada pelo Importar escolhas: um app, sem perguntas.
    if ($env:ART_APP) {
        $app = $apps | Where-Object { $_.Id -eq "app:$($env:ART_APP)" }
        if ($app -and (Test-ArtWinget)) { [void](Install-ArtApp $app 'winget') }
        return
    }
    $manager = 'winget'
    $cats = @($apps | ForEach-Object { $_.Cat } | Select-Object -Unique)
    while ($true) {
        Show-ArtHead 'Marque os apps em cada categoria e use [I] para instalar'
        $items = @(for ($i = 0; $i -lt $cats.Count; $i++) {
            $sel = @($apps | Where-Object { $_.Cat -eq $cats[$i] -and $_.On }).Count
            , @("$($i + 1)", ($cats[$i] + $(if ($sel) { " ($sel)" })))
        })
        Show-ArtColumns $items -Compact
        Show-ArtRule
        Write-Host ''
        Show-ArtColumns @(@('I', 'Instalar Marcados'), @('U', 'Atualizar Todos os Apps'), @('B', 'Buscar App'), @('D', 'Instalar por ID do Winget'), @('G', "Gerenciador: $manager"), @('L', 'Abrir Log'))
        Show-ArtColumns (, @('M', 'Voltar ao menu'))
        $c = (Read-ArtOption 'Os instaladores sao baixados das fontes do gerenciador escolhido').ToUpper()
        $n = 0
        if ($c -eq 'M') { return }
        elseif ([int]::TryParse($c, [ref]$n) -and $n -ge 1 -and $n -le $cats.Count) {
            Select-ArtApps $cats[$n - 1] @($apps | Where-Object { $_.Cat -eq $cats[$n - 1] })
            continue
        }
        elseif ($c -eq 'B') { Find-ArtApp $apps }
        elseif ($c -eq 'D') {
            $id = (Read-Host '   ID do Winget, ex.: Mozilla.Firefox (Enter cancela)').Trim()
            if (-not $id) { continue }
            Install-ArtById $id
        }
        elseif ($c -eq 'G') {
            if ($manager -eq 'choco') { $manager = 'winget' }
            elseif (Get-Command choco -ErrorAction SilentlyContinue) {
                Write-Warn2 'O Chocolatey baixa pacotes da internet, mantidos pela comunidade.'
                if ((Read-Host '   Usar o Chocolatey? [S/N]').Trim() -eq 'S') { $manager = 'choco' } else { continue }
            } else {
                Write-Warn2 'Chocolatey nao instalado. Ele vem da internet.'
                if ((Read-Host '   Abrir a pagina oficial de instalacao? [S/N]').Trim() -eq 'S') { Start-Process explorer.exe 'https://chocolatey.org/install' }
            }
            continue
        }
        elseif ($c -eq 'I') {
            $pick = @($apps | Where-Object { $_.On })
            if (-not $pick.Count) { Write-Warn2 'Nada marcado.' }
            else {
                Write-Host "   Resumo ($manager):"
                $pick | ForEach-Object { Write-Host ('   - ' + $_.Name) }
                if ((Read-Host '   Instalar, aceitando os acordos dos apps? [S/N]').Trim() -ne 'S') { continue }
                if ($manager -eq 'winget' -and -not (Test-ArtWinget)) { continue }
                $fail = @($pick | Where-Object { -not (Install-ArtApp $_ $manager) })
                $pick | ForEach-Object { $_.On = $false }
                Write-Host ''
                Write-Ok "$($pick.Count - $fail.Count) de $($pick.Count) instalados"
                if ($fail.Count) { Write-Warn2 ('Nao instalados: ' + (($fail | ForEach-Object { $_.Name }) -join ', ')) }
            }
        }
        elseif ($c -eq 'U') {
            if (-not (Test-ArtWinget)) { continue }
            & winget upgrade | Out-Host
            if ((Read-Host '   Atualizar todos? [S/N]').Trim() -ne 'S') { continue }
            & winget upgrade --all --silent --accept-package-agreements --accept-source-agreements | Out-Host
            Add-ArtAppLog "atualizar todos | codigo $LASTEXITCODE"
            if ($LASTEXITCODE -ne 0) { Write-Warn2 'Alguns apps nao foram atualizados. Veja as mensagens acima.' }
        }
        elseif ($c -eq 'L') {
            $log = Join-Path $env:TEMP 'ART_apps.log'
            if (Test-Path $log) { Start-Process notepad.exe $log } else { Write-Warn2 'Ainda nao ha log.' }
        }
        else { continue }
        [void](Read-Host '   Enter para continuar')
    }
}
