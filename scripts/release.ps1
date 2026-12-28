<#
.SYNOPSIS
  Prepara uma release: opcionalmente troca a versao (inclusive o numero desenhado em blocos no banner
  do menu principal), roda lint e smoke, monta o .cmd e gera o SHA256SUMS.txt.
  Nao faz commit, tag nem push.
.EXAMPLE
  .\scripts\release.ps1 -Version 0.2.4
#>
[CmdletBinding()]
param([ValidatePattern('^\d+\.\d+\.\d+$')][string]$Version)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$utf8 = New-Object System.Text.UTF8Encoding($false)
$main = Join-Path $root 'src\main.cmd'
. (Join-Path $PSScriptRoot 'banner-versao.ps1')
$old = [regex]::Match([IO.File]::ReadAllText($main), '(?m)^Set Version=(\d+\.\d+\.\d+)').Groups[1].Value
if (-not $old) { throw 'Nao achei "Set Version=" em src\main.cmd.' }

if ($Version -and $Version -ne $old) {
    # Antes de mexer em qualquer arquivo: o banner precisa mostrar a versao atual e saber desenhar a nova.
    $digits = Get-BannerDigits $root
    $bannerLines = [IO.File]::ReadAllText($main) -split "`r`n"
    $bad = Test-BannerVersion $bannerLines $old $digits
    if ($bad) { throw $bad }
    if (-not (Split-BannerVersion $Version)) { throw "A versao '$Version' nao cabe no banner do menu principal (um digito em cada parte). Redesenhe o banner a mao." }
    foreach ($d in (Split-BannerVersion $Version)) {
        if (-not $digits[$d]) { throw "Falta o desenho do digito $d em scripts\banner-digitos.txt." }
    }

    $log = Join-Path $root 'CHANGELOG.md'
    $text = [IO.File]::ReadAllText($log)
    $head = [regex]'## \[N.o lan.ado\]'
    if (-not $head.IsMatch($text)) { throw 'CHANGELOG.md sem a secao de itens nao lancados.' }
    $today = Get-Date
    $text = $head.Replace($text, { param($m) "$($m.Value)`n`n## [$Version] - $($today.ToString('yyyy-MM-dd'))" }, 1)
    [IO.File]::WriteAllText($log, $text, $utf8)

    $date = $today.ToString("dd 'de' MMMM 'de' yyyy", [Globalization.CultureInfo]'pt-BR')
    $date = [regex]::Replace($date, 'de (\w)', { param($m) 'de ' + $m.Groups[1].Value.ToUpper() })
    $date = $date.Replace([string][char]0x00E7, 'c')
    # src\lib\inline tambem mostra a versao (tela de abertura), entao entra na troca.
    $inline = @(Get-ChildItem -LiteralPath (Join-Path $root 'src\lib\inline') -Filter '*.cmd' -File | ForEach-Object { $_.FullName })
    foreach ($file in @($main, (Join-Path $root 'README.md')) + $inline) {
        $c = [IO.File]::ReadAllText($file).Replace($old, $Version)
        $c = [regex]::Replace($c, 'Atualizado em \d{1,2} de \w+ de \d{4}', "Atualizado em $date")
        [IO.File]::WriteAllText($file, $c, $utf8)
    }

    # Numero da versao desenhado em blocos no banner do menu principal
    $lines = [IO.File]::ReadAllText($main) -split "`r`n"
    $lines = Set-BannerVersion $lines $old $Version $digits
    [IO.File]::WriteAllText($main, ($lines -join "`r`n"), $utf8)
}

foreach ($step in 'scripts\lint.ps1', 'tests\smoke.ps1', 'scripts\build.ps1') {
    $global:LASTEXITCODE = 0
    & (Join-Path $root $step)
    if ($LASTEXITCODE -ne 0) { throw "$step falhou." }
}

$cmd = Join-Path $root 'dist\ART_TWEAKING_UTILITY.cmd'
$hash = (Get-FileHash -LiteralPath $cmd -Algorithm SHA256).Hash.ToLower()
[IO.File]::WriteAllText((Join-Path $root 'dist\SHA256SUMS.txt'), "$hash  ART_TWEAKING_UTILITY.cmd`n", [Text.Encoding]::ASCII)
$v = if ($Version) { $Version } else { $old }
Write-Host "Pronto. Depois do merge na main: git tag v$v ; git push origin v$v" -ForegroundColor Green
