<#
.SYNOPSIS
  Monta dist\ART_TWEAKING_UTILITY.cmd juntando, em ordem, os arquivos de src\.

.DESCRIPTION
  Ordem: src\menus\*.cmd, depois src\ps\*.ps1, depois src\data\*.txt
  (cada pasta em ordem alfabetica ordinal, por isso os nomes comecam com NN-).
  A juncao e feita em BYTES, sem recodificar: final de linha CRLF e UTF-8 sem BOM
  chegam ao arquivo final exatamente como estao em src\.

.PARAMETER Check
  Nao grava nada. Compara o resultado com o ART_TWEAKING_UTILITY.cmd da raiz e
  retorna erro se forem diferentes. Use na fase de transicao, enquanto o .cmd
  da raiz ainda e versionado.

.PARAMETER UpdateRoot
  Alem de gerar dist\, copia o resultado para o ART_TWEAKING_UTILITY.cmd da raiz.

.PARAMETER Out
  Caminho de saida alternativo (usado pelo lint.ps1).
#>
[CmdletBinding()]
param(
    [switch]$Check,
    [switch]$UpdateRoot,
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
$parts += @(Get-Parts 'src\menus' '*.cmd')
$parts += @(Get-Parts 'src\ps'    '*.ps1')
$parts += @(Get-Parts 'src\data'  '*.txt')

$ms = New-Object System.IO.MemoryStream
foreach ($p in $parts) {
    $b = [System.IO.File]::ReadAllBytes($p)
    $ms.Write($b, 0, $b.Length)
}
$bytes = $ms.ToArray()
$ms.Dispose()

$hash = Get-Sha256 $bytes
$text = [System.Text.Encoding]::UTF8.GetString($bytes)
$m = [regex]::Match($text, '(?m)^Set Version=(\S+)')
$version = if ($m.Success) { $m.Groups[1].Value } else { '?' }

if ($Check) {
    $ref = Join-Path $root 'ART_TWEAKING_UTILITY.cmd'
    if (-not (Test-Path -LiteralPath $ref)) {
        Write-Host 'ERRO: nao ha ART_TWEAKING_UTILITY.cmd na raiz para comparar.' -ForegroundColor Red
        exit 1
    }
    $refHash = Get-Sha256 ([System.IO.File]::ReadAllBytes($ref))
    if ($refHash -ne $hash) {
        Write-Host 'ERRO: o resultado de src\ e diferente do ART_TWEAKING_UTILITY.cmd da raiz.' -ForegroundColor Red
        Write-Host "  src\  : $hash"
        Write-Host "  raiz  : $refHash"
        Write-Host '  Rode: .\scripts\build.ps1 -UpdateRoot   (e confira o diff antes de fazer commit)'
        exit 1
    }
    Write-Host "OK: src\ gera exatamente o .cmd da raiz (v$version, SHA256 $hash)" -ForegroundColor Green
    exit 0
}

$dir = Split-Path -Parent $Out
if ($dir -and -not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
[System.IO.File]::WriteAllBytes($Out, $bytes)
Write-Host "Gerado: $Out" -ForegroundColor Green
Write-Host "  versao $version, $($bytes.Length) bytes, $($parts.Count) arquivos, SHA256 $hash"

if ($UpdateRoot) {
    $ref = Join-Path $root 'ART_TWEAKING_UTILITY.cmd'
    [System.IO.File]::WriteAllBytes($ref, $bytes)
    Write-Host "Atualizado: $ref" -ForegroundColor Yellow
}
