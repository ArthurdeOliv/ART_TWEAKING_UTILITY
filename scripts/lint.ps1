<#
.SYNOPSIS
  Verificacoes automaticas do ART Tweaking Utility.

.DESCRIPTION
  1. Arquivos de src\ em CRLF e sem BOM.
  2. Monta o .cmd em uma pasta temporaria e confere:
     - nenhum label duplicado;
     - todo "goto X" / "call :X" aponta para um label que existe
       (destinos dinamicos, com % ou !, e goto :eof sao ignorados);
     - marcadores #PS_ART_BEGIN e #PS_ART_END presentes e na ordem certa.
  3. Faz o parse do bloco PowerShell embutido. Por padrao, problemas aqui
     sao AVISOS; use -StrictPs para transformar em erro. Funcoes com o mesmo
     nome em dois lugares do bloco sao sempre ERRO.
  4. Roda o PSScriptAnalyzer (se estiver instalado) no bloco PowerShell
     embutido e nos .ps1 do projeto (scripts\, tests\ e install.ps1). Por padrao, os achados sao AVISOS;
     -StrictAnalyzer transforma achados de severidade Error em erro e
     -Details lista cada achado.

  Retorna codigo 1 se houver erro.
#>
[CmdletBinding()]
param(
    [switch]$StrictPs,
    [switch]$StrictAnalyzer,
    [switch]$Details
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$errors = New-Object System.Collections.Generic.List[string]
$warnings = New-Object System.Collections.Generic.List[string]

# ---- 1. final de linha e BOM -------------------------------------------------
$latin1 = [System.Text.Encoding]::GetEncoding(28591)
foreach ($f in (Get-ChildItem -LiteralPath (Join-Path $root 'src') -Recurse -File | Where-Object { $_.Extension -ne '.md' })) {
    $rel = $f.FullName.Substring($root.Length + 1)
    $b = [System.IO.File]::ReadAllBytes($f.FullName)
    if ($b.Length -ge 3 -and $b[0] -eq 0xEF -and $b[1] -eq 0xBB -and $b[2] -eq 0xBF) {
        $errors.Add("${rel}: tem BOM (UTF-8 com assinatura). Salve como UTF-8 sem BOM.")
    }
    $s = $latin1.GetString($b)
    if ([regex]::IsMatch($s, "(?<!\r)\n")) {
        $errors.Add("${rel}: tem final de linha LF. Salve com CRLF.")
    }
}

# JSON de data/ precisa ser valido (o build nao le esses arquivos, entao nada mais avisaria).
foreach ($json in (Get-ChildItem -LiteralPath (Join-Path $root 'data') -Recurse -Filter '*.json' -File)) {
    try { Get-Content -LiteralPath $json.FullName -Raw -Encoding UTF8 | ConvertFrom-Json -ErrorAction Stop | Out-Null }
    catch { $errors.Add("JSON invalido: data\...\$($json.Name): $($_.Exception.Message)") }
}

# ---- 2. build temporario -----------------------------------------------------
$tmp = Join-Path ([System.IO.Path]::GetTempPath()) ('art_lint_' + [guid]::NewGuid().ToString('N') + '.cmd')
try {
    & (Join-Path $PSScriptRoot 'build.ps1') -Out $tmp | Out-Null
    $text = [System.IO.File]::ReadAllText($tmp, [System.Text.Encoding]::UTF8)
}
finally {
    if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue }
}

$iBegin = $text.IndexOf('#PS_ART_BEGIN')
$iEnd = $text.IndexOf('#PS_ART_END')
if ($iBegin -lt 0 -or $iEnd -lt 0 -or $iEnd -lt $iBegin) {
    $errors.Add('Marcadores #PS_ART_BEGIN / #PS_ART_END ausentes ou fora de ordem.')
    $iBegin = $text.Length
}

# 2a. labels e saltos (apenas a parte em batch, antes do bloco PowerShell)
$batchLines = $text.Substring(0, $iBegin) -split "`r`n"
$labels = New-Object 'System.Collections.Generic.Dictionary[string,int]' ([System.StringComparer]::OrdinalIgnoreCase)
for ($i = 0; $i -lt $batchLines.Count; $i++) {
    $m = [regex]::Match($batchLines[$i], '^:([^:\s]\S*)')
    if ($m.Success) {
        $name = $m.Groups[1].Value
        if ($labels.ContainsKey($name)) {
            $errors.Add("Label duplicado ':$name' (linhas $($labels[$name]) e $($i + 1) do arquivo montado).")
        }
        else { $labels[$name] = $i + 1 }
    }
}
for ($i = 0; $i -lt $batchLines.Count; $i++) {
    foreach ($m in [regex]::Matches($batchLines[$i], '(?i)\b(?:goto|call)\s+:?([^\s&|)>"]+)')) {
        $t = $m.Groups[1].Value
        if ($t -ieq 'eof') { continue }
        if ($t.Contains('%') -or $t.Contains('!')) { continue }
        if (-not $labels.ContainsKey($t)) {
            $errors.Add("Linha $($i + 1) do arquivo montado: salta para ':$t', que nao existe.")
        }
    }
}

# ---- 3. parse do PowerShell embutido ----------------------------------------
if ($iEnd -gt $iBegin) {
    $ps = $text.Substring($iBegin, $iEnd - $iBegin)
    $tokens = $null
    $perr = $null
    $ast = [System.Management.Automation.Language.Parser]::ParseInput($ps, [ref]$tokens, [ref]$perr)
    foreach ($e in $perr) {
        $msg = "PowerShell embutido, linha $($e.Extent.StartLineNumber) do bloco: $($e.Message)"
        if ($StrictPs) { $errors.Add($msg) } else { $warnings.Add($msg) }
    }

    # Funcao com o mesmo nome em dois lugares: a segunda sobrescreve a primeira sem aviso.
    # Costuma ser um arquivo antigo esquecido em src\ps depois de renomear ou dividir.
    $defs = $ast.FindAll({ param($n) $n -is [System.Management.Automation.Language.FunctionDefinitionAst] }, $true)
    foreach ($g in @($defs | Group-Object Name | Where-Object { $_.Count -gt 1 })) {
        $errors.Add("Funcao PowerShell duplicada no bloco embutido: $($g.Name) ($($g.Count) definicoes). Confira se sobrou algum arquivo antigo em src\ps.")
    }
}

# ---- 4. PSScriptAnalyzer (opcional) ------------------------------------------
# Regras que conflitam com o estilo do projeto (Write-Host nos menus, nomes de
# funcoes, variaveis globais do utilitario) ficam de fora.
$excluded = @('PSAvoidUsingWriteHost', 'PSUseApprovedVerbs', 'PSUseSingularNouns',
    'PSUseShouldProcessForStateChangingFunctions', 'PSAvoidGlobalVars',
    'PSUseBOMForUnicodeEncodedFile', 'PSAvoidUsingPositionalParameters')

if (Get-Module -ListAvailable -Name PSScriptAnalyzer) {
    $targets = New-Object System.Collections.Generic.List[object]
    $embeddedTmp = $null
    if ($iEnd -gt $iBegin) {
        $embeddedTmp = Join-Path ([System.IO.Path]::GetTempPath()) ('art_embedded_' + [guid]::NewGuid().ToString('N') + '.ps1')
        [System.IO.File]::WriteAllText($embeddedTmp, $text.Substring($iBegin, $iEnd - $iBegin), (New-Object System.Text.UTF8Encoding($true)))
        $targets.Add([pscustomobject]@{ Label = 'bloco PowerShell embutido'; Path = $embeddedTmp })
    }
    foreach ($pattern in @('scripts\*.ps1', 'tests\*.ps1', 'install.ps1')) {
        foreach ($f in @(Get-ChildItem -Path (Join-Path $root $pattern) -File -ErrorAction SilentlyContinue)) {
            $targets.Add([pscustomobject]@{ Label = $f.FullName.Substring($root.Length + 1); Path = $f.FullName })
        }
    }
    try {
        foreach ($t in $targets) {
            $found = @(Invoke-ScriptAnalyzer -Path $t.Path -Severity Error, Warning -ExcludeRule $excluded -ErrorAction SilentlyContinue)
            if ($found.Count -eq 0) { continue }
            $top = (($found | Group-Object RuleName | Sort-Object Count -Descending | Select-Object -First 5 |
                    ForEach-Object { "$($_.Name) x$($_.Count)" }) -join ', ')
            $msg = "PSScriptAnalyzer em $($t.Label): $($found.Count) achado(s) ($top)."
            $errs = @($found | Where-Object { $_.Severity -eq 'Error' })
            if ($StrictAnalyzer -and $errs.Count -gt 0) { $errors.Add("$msg Erros: $($errs.Count).") }
            else { $warnings.Add($msg) }
            if ($Details) {
                foreach ($x in $found) { Write-Host "        [$($x.Severity)] $($x.RuleName) linha $($x.Line): $($x.Message)" }
            }
        }
    }
    finally {
        if ($embeddedTmp -and (Test-Path -LiteralPath $embeddedTmp)) { Remove-Item -LiteralPath $embeddedTmp -Force -ErrorAction SilentlyContinue }
    }
}
else {
    $warnings.Add('PSScriptAnalyzer nao esta instalado; verificacao pulada. Instale com: Install-Module PSScriptAnalyzer -Scope CurrentUser')
}

# ---- resultado ---------------------------------------------------------------
foreach ($w in $warnings) { Write-Host "AVISO: $w" -ForegroundColor Yellow }
foreach ($e in $errors) { Write-Host "ERRO:  $e" -ForegroundColor Red }
if ($errors.Count -gt 0) {
    Write-Host "Lint falhou: $($errors.Count) erro(s), $($warnings.Count) aviso(s)." -ForegroundColor Red
    exit 1
}
Write-Host "Lint ok: $($labels.Count) labels, $($warnings.Count) aviso(s)." -ForegroundColor Green
exit 0