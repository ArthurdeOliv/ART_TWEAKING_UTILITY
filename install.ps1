# ART Tweaking Utility - instalador de uma linha
# Uso, em um PowerShell aberto como administrador:
#   irm https://raw.githubusercontent.com/ArthurdeOliv/ART_TWEAKING_UTILITY/main/install.ps1 | iex
#
# Baixa a ultima release publicada, confere o SHA256 e abre o utilitario.
# So funciona depois que existir uma release com os arquivos
# ART_TWEAKING_UTILITY.cmd e SHA256SUMS.txt.

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$repo = 'ArthurdeOliv/ART_TWEAKING_UTILITY'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$principal = [Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host 'Execute este comando em um PowerShell aberto como administrador.' -ForegroundColor Red
    return
}

try {
    $rel = Invoke-RestMethod -Uri "https://api.github.com/repos/$repo/releases/latest" -Headers @{ 'User-Agent' = 'ART-installer' }
    $cmdAsset = $rel.assets | Where-Object { $_.name -eq 'ART_TWEAKING_UTILITY.cmd' } | Select-Object -First 1
    $sumAsset = $rel.assets | Where-Object { $_.name -eq 'SHA256SUMS.txt' } | Select-Object -First 1
    if (-not $cmdAsset -or -not $sumAsset) { throw 'A release mais recente nao tem os arquivos esperados.' }

    $dir = Join-Path $env:TEMP 'ART_TWEAKING_UTILITY'
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    $cmdPath = Join-Path $dir 'ART_TWEAKING_UTILITY.cmd'

    Invoke-WebRequest -Uri $cmdAsset.browser_download_url -OutFile $cmdPath -UseBasicParsing
    $sums = (Invoke-WebRequest -Uri $sumAsset.browser_download_url -UseBasicParsing).Content
    if ($sums -is [byte[]]) { $sums = [Text.Encoding]::ASCII.GetString($sums) }
    $expected = (($sums.Trim()) -split '\s+')[0].ToLower()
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
