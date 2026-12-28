<#
.SYNOPSIS
  Monta dist\ART_TWEAKING_UTILITY.cmd juntando, em ordem, os arquivos de src\.

.DESCRIPTION
  Ordem: src\main.cmd, src\lib\*.cmd, src\menus\*.cmd, depois src\ps\*.ps1, depois src\data\*.txt
  (cada pasta em ordem alfabetica ordinal, por isso os nomes comecam com NN-).
  A juncao e feita em BYTES, sem recodificar: final de linha CRLF e UTF-8 sem BOM
  chegam ao arquivo final exatamente como estao em src\.

.PARAMETER Out
  Caminho de saida alternativo (usado pelo lint.ps1). Por padrao: dist\ART_TWEAKING_UTILITY.cmd.
#>
[CmdletBinding()]
param(
    [string]$Out
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
if (-not $Out) { $Out = Join-Path $root 'dist\ART_TWEAKING_UTILITY.cmd' }

function Get-Parts([string]$sub, [string]$filter) {
    $dir = Join-Path $root $sub
    if (-not (Test-Path -LiteralPath $dir)) { throw "Pasta nao encontrada: $dir" }
    $names = @(Get-ChildItem -LiteralPath $dir -Filter $filter -File | ForEach-Object { $_.FullName })
    if ($names.Count -eq 0) { throw "Nenhum arquivo $filter em $dir" }
    [Array]::Sort($names, [System.StringComparer]::Ordinal)
    return $names
}

function Get-Sha256([byte[]]$bytes) {
    $sha = [System.Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '').ToLower() }
    finally { $sha.Dispose() }
}

$parts = @()
$parts += @(Join-Path $root 'src\main.cmd')
$parts += @(Get-Parts 'src\lib'   '*.cmd')
$parts += @(Get-Parts 'src\menus' '*.cmd')
$parts += @(Get-Parts 'src\ps'    '*.ps1')
$parts += @(Get-Parts 'src\data'  '*.txt')

$ms = New-Object System.IO.MemoryStream
foreach ($p in $parts) {
    $b = [System.IO.File]::ReadAllBytes($p)
    # "::#incluir <arquivo>" no main.cmd vira o conteudo do arquivo, no mesmo lugar (partes que rodam em sequencia).
    if ($p -like '*main.cmd') {
        $t = [System.Text.Encoding]::UTF8.GetString($b)
        $t = [regex]::Replace($t, '(?m)^::#incluir (\S+)\r\n', { param($m) [System.IO.File]::ReadAllText((Join-Path $root $m.Groups[1].Value), [System.Text.Encoding]::UTF8) })
        $b = (New-Object System.Text.UTF8Encoding $false).GetBytes($t)
    }
    $ms.Write($b, 0, $b.Length)
    # Cada peca precisa terminar em quebra de linha; senao o primeiro label da peca seguinte gruda na ultima linha.
    if (($b.Length -gt 0) -and ($b[$b.Length - 1] -ne 10) -and ($p -notlike '*.txt')) { $ms.Write([byte[]](13, 10), 0, 2) }
}
# Lista de apps do menu 18: data\apps.json vai no fim do .cmd, entre marcadores, em CRLF.
$json = [System.IO.File]::ReadAllText((Join-Path $root 'data\apps.json'), [System.Text.Encoding]::UTF8).TrimEnd() -replace "`r?`n", "`r`n"
$apps = [System.Text.Encoding]::UTF8.GetBytes("`r`n#APPS_BEGIN`r`n$json`r`n#APPS_END`r`n")
$ms.Write($apps, 0, $apps.Length)
$bytes = $ms.ToArray()
$ms.Dispose()

$hash = Get-Sha256 $bytes
$text = [System.Text.Encoding]::UTF8.GetString($bytes)
$m = [regex]::Match($text, '(?m)^Set Version=(\S+)')
$version = if ($m.Success) { $m.Groups[1].Value } else { '?' }

$dir = Split-Path -Parent $Out
if ($dir -and -not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
[System.IO.File]::WriteAllBytes($Out, $bytes)
Write-Host "Gerado: $Out" -ForegroundColor Green
Write-Host "  versao $version, $($bytes.Length) bytes, $($parts.Count) arquivos, SHA256 $hash"
