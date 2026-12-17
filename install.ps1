# ART Tweaking Utility - instalador de uma linha
# Uso, em um PowerShell aberto como administrador:
#   irm https://raw.githubusercontent.com/ArthurdeOliv/ART_TWEAKING_UTILITY/main/install.ps1 | iex
#
# Baixa a ultima release publicada e confere o SHA256.
# Para instalar uma versao especifica, defina ART_VERSION antes:
#   $env:ART_VERSION = '0.2.4'; irm https://raw.githubusercontent.com/ArthurdeOliv/ART_TWEAKING_UTILITY/main/install.ps1 | iex
#
# Os arquivos vem direto dos links da release (github.com/.../releases/latest/download/...),
# que nao usam a API do GitHub e por isso nao sofrem o limite de requisicoes por IP.
# O hash vem do SHA256SUMS.txt da release. Em releases antigas, sem esse arquivo,
# o script usa o hash que o proprio GitHub publica no anexo (isso consulta a API).

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$repo = 'ArthurdeOliv/ART_TWEAKING_UTILITY'
$fileName = 'ART_TWEAKING_UTILITY.cmd'
$headers = @{ 'User-Agent' = 'ART-installer' }
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$principal = [Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host 'Execute este comando em um PowerShell aberto como administrador.' -ForegroundColor Red
    return
}

function Get-HttpStatus($err) {
    try { return [int]$err.Exception.Response.StatusCode } catch { return 0 }
}

function Get-RemoteText([string]$url) {
    $content = (Invoke-WebRequest -Uri $url -Headers $headers -UseBasicParsing).Content
    if ($content -is [byte[]]) { $content = [Text.Encoding]::UTF8.GetString($content) }
    return [string]$content
}

try {
    if ($env:ART_VERSION) {
        $wanted = $env:ART_VERSION.Trim()
        if ($wanted -notmatch '^v?\d+\.\d+\.\d+$') { throw "ART_VERSION invalida: '$wanted'. Use o formato 0.2.4 ou v0.2.3." }
        if (-not $wanted.StartsWith('v')) { $wanted = "v$wanted" }
        $base = "https://github.com/$repo/releases/download/$wanted"
    }
    else {
        $wanted = $null
        $base = "https://github.com/$repo/releases/latest/download"
    }

    $dir = Join-Path $env:TEMP 'ART_TWEAKING_UTILITY'
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    $cmdPath = Join-Path $dir $fileName
    if (Test-Path -LiteralPath $cmdPath) { Remove-Item -LiteralPath $cmdPath -Force }

    # 1) Arquivo do utilitario
    try {
        Invoke-WebRequest -Uri "$base/$fileName" -OutFile $cmdPath -Headers $headers -UseBasicParsing
    }
    catch {
        if ((Get-HttpStatus $_) -eq 404) {
            if ($wanted) { throw "A versao $wanted nao existe ou nao tem o arquivo $fileName." }
            throw "A ultima release nao tem o arquivo $fileName."
        }
        throw
    }

    # 2) Hash esperado: SHA256SUMS.txt da release; se nao houver, o digest do anexo pela API
    $expected = $null
    try {
        $sums = Get-RemoteText "$base/SHA256SUMS.txt"
        $lines = $sums -split "`r?`n"
        $line = $lines | Where-Object { $_ -match [regex]::Escape($fileName) } | Select-Object -First 1
        if (-not $line) { $line = $lines | Where-Object { $_.Trim() } | Select-Object -First 1 }
        if ($line) { $expected = (($line.Trim()) -split '\s+')[0].ToLower() }
    }
    catch { $expected = $null }

    if (-not $expected) {
        try {
            $apiUrl = if ($wanted) { "https://api.github.com/repos/$repo/releases/tags/$wanted" } else { "https://api.github.com/repos/$repo/releases/latest" }
            $rel = Invoke-RestMethod -Uri $apiUrl -Headers $headers
            $asset = $rel.assets | Where-Object { $_.name -eq $fileName } | Select-Object -First 1
            if ($asset -and $asset.digest -match '^sha256:([0-9a-fA-F]{64})$') { $expected = $Matches[1].ToLower() }
        }
        catch { $expected = $null }
    }

    if ($expected -notmatch '^[0-9a-f]{64}$') {
        Remove-Item -LiteralPath $cmdPath -Force -ErrorAction SilentlyContinue
        throw 'Nao foi possivel obter o SHA256 publicado da release, entao o arquivo nao foi executado.'
    }

    # 3) Conferencia e execucao
    $actual = (Get-FileHash -LiteralPath $cmdPath -Algorithm SHA256).Hash.ToLower()
    if ($expected -ne $actual) {
        Remove-Item -LiteralPath $cmdPath -Force
        throw 'O SHA256 do arquivo baixado nao confere com o publicado. Download descartado.'
    }

    $ver = Select-String -LiteralPath $cmdPath -Pattern '^Set Version=(\S+)' -List | ForEach-Object { $_.Matches[0].Groups[1].Value }
    if (-not $ver) { $ver = '?' }
    Write-Host "Versao $ver baixada e verificada (SHA256 ok)." -ForegroundColor Green
    Start-Process -FilePath $cmdPath -WorkingDirectory $dir
}
catch {
    Write-Host "Falha: $($_.Exception.Message)" -ForegroundColor Red
    $status = Get-HttpStatus $_
    if ($status -in 403, 429) {
        Write-Host 'O GitHub recusou a conexao. Causas comuns: muitas requisicoes vindas da mesma rede (limite por IP), proxy, firewall ou antivirus.' -ForegroundColor Yellow
        Write-Host 'Tente outra rede (ou a internet do celular) ou baixe o arquivo em: https://github.com/ArthurdeOliv/ART_TWEAKING_UTILITY/releases/latest' -ForegroundColor Yellow
    }
    elseif ($status -ne 0) {
        Write-Host "Codigo HTTP: $status. Confira a conexao e tente de novo." -ForegroundColor Yellow
    }
}