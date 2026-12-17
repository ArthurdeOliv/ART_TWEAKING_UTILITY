<#
.SYNOPSIS
  Funcoes para o numero da versao desenhado em blocos no banner do menu principal (src\main.cmd).

.DESCRIPTION
  Usado por scripts\release.ps1 (troca o numero) e tests\smoke.ps1 (confere que ele bate com
  "Set Version="). Os desenhos dos digitos ficam em scripts\banner-digitos.txt, em UTF-8: este
  arquivo fica so em ASCII porque o Windows PowerShell 5.1 le .ps1 sem BOM como ANSI.

  O banner mostra a versao com tres digitos (maior.menor.correcao). Versao com numero de dois
  digitos (0.10.0) nao cabe: o banner precisa ser redesenhado a mao.
#>

# Distancia, em caracteres, do comeco de cada digito (maior, menor, correcao) ate o fim da linha.
function Get-BannerOffsets { return @(41, 30, 17) }

function Split-BannerVersion([string]$Version) {
    $m = [regex]::Match($Version, '^(\d)\.(\d)\.(\d)$')
    if (-not $m.Success) { return $null }
    return @($m.Groups[1].Value, $m.Groups[2].Value, $m.Groups[3].Value)
}

# Le scripts\banner-digitos.txt e devolve um hashtable: '0'..'9' -> as 6 linhas do desenho.
function Get-BannerDigits([string]$Root) {
    $path = Join-Path (Join-Path $Root 'scripts') 'banner-digitos.txt'
    $enc = New-Object System.Text.UTF8Encoding($false)
    $lines = [System.IO.File]::ReadAllLines($path, $enc)
    $map = @{}
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match '^(\d):\s*$') {
            $d = $Matches[1]
            $rows = @()
            for ($k = 1; $k -le 6; $k++) { $rows += $lines[$i + $k] }
            $map[$d] = $rows
            $i += 6
        }
    }
    return $map
}

# Indice da primeira das 6 linhas do banner (as linhas "echo." com %p% logo depois de :Menu), ou -1.
function Find-BannerStart([string[]]$Lines) {
    $menu = -1
    for ($i = 0; $i -lt $Lines.Count; $i++) {
        if ($Lines[$i] -ceq ':Menu') { $menu = $i; break }
    }
    if ($menu -lt 0) { return -1 }
    $last = [Math]::Min($Lines.Count - 6, $menu + 30)
    for ($i = $menu + 1; $i -lt $last; $i++) {
        if ($Lines[$i].StartsWith('echo.') -and $Lines[$i].Contains('%p%')) { return $i }
    }
    return -1
}

# Devolve $null se o banner mostra $Version; senao, uma frase dizendo o problema.
function Test-BannerVersion([string[]]$Lines, [string]$Version, $Digits) {
    $want = Split-BannerVersion $Version
    if (-not $want) { return "A versao '$Version' nao cabe no banner (precisa de um digito em cada parte)." }
    $first = Find-BannerStart $Lines
    if ($first -lt 0) { return 'Nao achei as linhas do banner de versao depois de :Menu em src\main.cmd.' }
    $offs = Get-BannerOffsets
    for ($s = 0; $s -lt 3; $s++) {
        $g = $Digits[$want[$s]]
        if (-not $g) { return ('Falta o desenho do digito ' + $want[$s] + ' em scripts\banner-digitos.txt.') }
        for ($k = 0; $k -lt 6; $k++) {
            $row = $Lines[$first + $k]
            $w = $g[$k].Length
            $at = $row.Length - $offs[$s]
            if ($at -lt 0 -or ($at + $w) -gt $row.Length -or $row.Substring($at, $w) -cne $g[$k]) {
                return "O banner do menu principal nao mostra a versao $Version (confira o digito $($s + 1) em src\main.cmd)."
            }
        }
    }
    return $null
}

# Troca no banner os digitos de $Old por os de $New. Falha se o banner nao mostra $Old.
function Set-BannerVersion([string[]]$Lines, [string]$Old, [string]$New, $Digits) {
    $bad = Test-BannerVersion $Lines $Old $Digits
    if ($bad) { throw $bad }
    $from = Split-BannerVersion $Old
    $to = Split-BannerVersion $New
    if (-not $to) { throw "A versao '$New' nao cabe no banner (precisa de um digito em cada parte). Redesenhe o banner a mao." }
    $first = Find-BannerStart $Lines
    $offs = Get-BannerOffsets
    for ($s = 0; $s -lt 3; $s++) {
        if ($from[$s] -eq $to[$s]) { continue }
        $og = $Digits[$from[$s]]
        $ng = $Digits[$to[$s]]
        if (-not $ng) { throw ('Falta o desenho do digito ' + $to[$s] + ' em scripts\banner-digitos.txt.') }
        for ($k = 0; $k -lt 6; $k++) {
            if ($og[$k].Length -ne $ng[$k].Length) { throw 'Os digitos do banner precisam ter a mesma largura.' }
            $row = $Lines[$first + $k]
            $at = $row.Length - $offs[$s]
            $Lines[$first + $k] = $row.Substring(0, $at) + $ng[$k] + $row.Substring($at + $og[$k].Length)
        }
    }
    return $Lines
}
