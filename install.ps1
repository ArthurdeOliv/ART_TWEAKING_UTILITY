# ART Tweaking Utility - instalador de uma linha
# Uso, em um PowerShell aberto como administrador:
#   irm https://raw.githubusercontent.com/ArthurdeOliv/ART_TWEAKING_UTILITY/main/install.ps1 | iex
#
# Baixa a ultima release publicada e confere o SHA256.
# Para instalar uma versao especifica, defina ART_VERSION antes:
#   $env:ART_VERSION = '0.2.0'; irm https://raw.githubusercontent.com/ArthurdeOliv/ART_TWEAKING_UTILITY/main/install.ps1 | iex
# O hash vem do proprio GitHub (campo "digest" do anexo) ou, se existir,
# do arquivo SHA256SUMS.txt da release.

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$repo = 'ArthurdeOliv/ART_TWEAKING_UTILITY'
$fileName = 'ART_TWEAKING_UTILITY.cmd'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$principal = [Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host 'Execute este comando em um PowerShell aberto como administrador.' -ForegroundColor Red
    return
}

try {
    $releaseUrl = "https://api.github.com/repos/$repo/releases/latest"
    if ($env:ART_VERSION) {
        $wanted = $env:ART_VERSION.Trim()
        if ($wanted -notmatch '^v?\d+\.\d+\.\d+$') { throw "ART_VERSION invalida: '$wanted'. Use o formato 0.2.0 ou v0.2.0." }
        if (-not $wanted.StartsWith('v')) { $wanted = "v$wanted" }
        $releaseUrl = "https://api.github.com/repos/$repo/releases/tags/$wanted"
    }
    $rel = Invoke-RestMethod -Uri $releaseUrl -Headers @{ 'User-Agent' = 'ART-installer' }
    $cmdAsset = $rel.assets | Where-Object { $_.name -eq $fileName } | Select-Object -First 1
    if (-not $cmdAsset) { throw "A release $($rel.tag_name) nao tem o arquivo $fileName." }

    # Hash esperado: 1) digest do GitHub, 2) SHA256SUMS.txt (se existir)
    $expected = $null
    if ($cmdAsset.digest -match '^sha256:([0-9a-fA-F]{64})$') {
        $expected = $Matches[1].ToLower()
    }
    else {
        $sumAsset = $rel.assets | Where-Object { $_.name -eq 'SHA256SUMS.txt' } | Select-Object -First 1
        if ($sumAsset) {
            $sums = (Invoke-WebRequest -Uri $sumAsset.browser_download_url -UseBasicParsing).Content
            if ($sums -is [byte[]]) { $sums = [Text.Encoding]::UTF8.GetString($sums) }
            $line = ($sums -split "`r?`n") | Where-Object { $_ -match [regex]::Escape($fileName) } | Select-Object -First 1
            if (-not $line) { $line = ($sums -split "`r?`n") | Where-Object { $_.Trim() } | Select-Object -First 1 }
            $expected = (($line.Trim()) -split '\s+')[0].ToLower()
        }
    }
    if (-not $expected) { throw 'Nao foi possivel obter o SHA256 publicado da release. Download cancelado.' }

    $dir = Join-Path $env:TEMP 'ART_TWEAKING_UTILITY'
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    $cmdPath = Join-Path $dir $fileName

    Invoke-WebRequest -Uri $cmdAsset.browser_download_url -OutFile $cmdPath -UseBasicParsing
    $actual = (Get-FileHash -LiteralPath $cmdPath -Algorithm SHA256).Hash.ToLower()
    if ($expected -ne $actual) {
        Remove-Item -LiteralPath $cmdPath -Force
        throw 'O SHA256 do arquivo baixado nao confere com o publicado. Download descartado.'
    }

    Write-Host "Versao $($rel.tag_name) baixada e verificada (SHA256 ok)." -ForegroundColor Green
    Start-Process -FilePath $cmdPath -WorkingDirectory $dir
}
catch {
    Write-Host "Falha: $($_.Exception.Message)" -ForegroundColor Red
}
