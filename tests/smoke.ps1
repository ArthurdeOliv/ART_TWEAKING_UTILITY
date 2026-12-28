<#
.SYNOPSIS
  Teste de fumaca do ART Tweaking Utility.

.DESCRIPTION
  Monta o .cmd em uma pasta temporaria e confere que ele esta inteiro, lista os
  menus e confere que cada opcao e cada modo do PowerShell tem tratamento.
  O teste NAO altera o sistema de quem roda: so le arquivos de src\ e escreve na
  pasta temporaria (apagada no fim). Ele nao executa o utilitario.

  O que e conferido:
   1. O build gera o arquivo, e duas montagens seguidas geram o mesmo SHA256.
   2. Arquivo montado: comeca com "@echo off", sem BOM, so CRLF, tamanho minimo,
      #PS_ART_BEGIN e #PS_ART_END uma vez cada, labels de entrada (:artps, :Menu,
      :ART_big_done) e a guarda "big" que evita a janela abrir em loop.
   3. "Set Version=" existe e tem uma secao [versao] no CHANGELOG.md, e o numero
      da versao desenhado em blocos no banner do menu principal bate com ele.
   4. Lista os menus (label, linha, opcoes). Toda opcao mostrada na tela
      ("[%w%N%p%]") precisa ter um "if ... %input% == N" logo depois do "set /p".
      Opcao tratada que nao aparece na tela vira AVISO.
   5. Todo "call :artps <modo>" tem um caso no switch ($mode). Caso do switch que
      ninguem chama vira AVISO.
   6. Nenhuma letra acentuada nas linhas de batch que nao sejam comentario
      (regra do projeto: menus sem acentos).
   7. O bloco PowerShell embutido faz parse no Windows PowerShell 5.1, que e o
      que o .cmd usa de verdade. Pulado se o powershell.exe nao existir.

  Retorna codigo 1 se houver erro. Complementa o scripts\lint.ps1 e nao repete as
  checagens dele (labels duplicados, goto sem label, funcoes duplicadas etc.).

.PARAMETER DryRun
  Mostra os comandos que cada opcao do Debloat rodaria, sem executar nada.

.PARAMETER Quiet
  Nao imprime a lista de menus.
#>
[CmdletBinding()]
param(
    [switch]$Quiet,
    [switch]$DryRun
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
. (Join-Path (Join-Path $root 'scripts') 'banner-versao.ps1')
$errors = New-Object System.Collections.Generic.List[string]
$warnings = New-Object System.Collections.Generic.List[string]

function Get-Sha256Text([byte[]]$bytes) {
    $sha = [System.Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '').ToLower() }
    finally { $sha.Dispose() }
}

# Numeros primeiro (1, 2, 10), depois letras (A, D, M)
function Get-SortedKeys($keys) {
    $nums = @($keys | Where-Object { $_ -match '^\d+$' } | Sort-Object { [int]$_ })
    $rest = @($keys | Where-Object { $_ -notmatch '^\d+$' } | Sort-Object)
    return @($nums + $rest)
}

$tmpDir = Join-Path ([System.IO.Path]::GetTempPath()) ('art_smoke_' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tmpDir -Force | Out-Null

$menus = New-Object System.Collections.Generic.List[object]
$promptCount = 0
$called = @{}
$version = '?'
$hashA = '?'

try {
    # ---- 1. build, duas vezes --------------------------------------------------
    $build = Join-Path (Join-Path $root 'scripts') 'build.ps1'
    $outA = Join-Path $tmpDir 'a\ART_TWEAKING_UTILITY.cmd'
    $outB = Join-Path $tmpDir 'b\ART_TWEAKING_UTILITY.cmd'
    try {
        & $build -Out $outA | Out-Null
        & $build -Out $outB | Out-Null
    }
    catch {
        $errors.Add("Build falhou: $($_.Exception.Message)")
    }

    if ((Test-Path -LiteralPath $outA) -and (Test-Path -LiteralPath $outB)) {
        $bytes = [System.IO.File]::ReadAllBytes($outA)
        $bytesB = [System.IO.File]::ReadAllBytes($outB)
        $hashA = Get-Sha256Text $bytes
        if ($hashA -ne (Get-Sha256Text $bytesB)) {
            $errors.Add('Build nao reproduzivel: duas montagens seguidas geraram arquivos diferentes.')
        }

        # ---- 2. estrutura do arquivo montado ----------------------------------
        if ($bytes.Length -lt 100000) {
            $errors.Add("Arquivo montado pequeno demais ($($bytes.Length) bytes; o esperado e pelo menos 100000). Falta algum arquivo de src\?")
        }
        if ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF) {
            $errors.Add('Arquivo montado tem BOM (UTF-8 com assinatura). O cmd nao aceita.')
        }
        $latin1 = [System.Text.Encoding]::GetEncoding(28591)
        $raw = $latin1.GetString($bytes)
        if ($raw -notmatch '^@echo off\r\n') {
            $errors.Add('O arquivo montado nao comeca com "@echo off" seguido de CRLF. Confira a ordem dos arquivos de src\menus.')
        }
        if ([regex]::IsMatch($raw, '(?<!\r)\n')) { $errors.Add('Arquivo montado tem final de linha LF solto (precisa ser CRLF).') }
        if ([regex]::IsMatch($raw, '\r(?!\n)')) { $errors.Add('Arquivo montado tem CR solto, sem LF depois.') }

        $text = [System.Text.Encoding]::UTF8.GetString($bytes)
        $nBegin = [regex]::Matches($text, '#PS_ART_BEGIN').Count
        $nEnd = [regex]::Matches($text, '#PS_ART_END').Count
        $ib = $text.IndexOf('#PS_ART_BEGIN')
        $ie = $text.IndexOf('#PS_ART_END')
        $valid = $true
        if ($nBegin -ne 1 -or $nEnd -ne 1) {
            $errors.Add("Marcadores do PowerShell embutido: #PS_ART_BEGIN x$nBegin e #PS_ART_END x$nEnd (o esperado e 1 de cada).")
            $valid = $false
        }
        elseif ($ie -lt $ib) {
            $errors.Add('#PS_ART_END aparece antes de #PS_ART_BEGIN.')
            $valid = $false
        }

        foreach ($need in @('artps', 'Menu', 'ART_big_done')) {
            if ($text -notmatch ('(?im)^:' + [regex]::Escape($need) + '\s*$')) {
                $errors.Add("Label de entrada ausente no arquivo montado: ':$need'.")
            }
        }
        if ($text -notmatch '(?i)if\s+/i\s+"%~1"=="big"\s+goto\s+ART_big_done') {
            $errors.Add('Guarda do argumento "big" ausente: sem ela o .cmd reabre a propria janela em loop.')
        }

        # ---- 3. versao x CHANGELOG ---------------------------------------------
        $mv = [regex]::Match($text, '(?m)^Set Version=(\S+)')
        if (-not $mv.Success) {
            $errors.Add('Nao achei "Set Version=" no arquivo montado.')
        }
        else {
            $version = $mv.Groups[1].Value
            $clPath = Join-Path $root 'CHANGELOG.md'
            if (-not (Test-Path -LiteralPath $clPath)) {
                $errors.Add('CHANGELOG.md nao encontrado.')
            }
            else {
                $cl = [System.IO.File]::ReadAllText($clPath, [System.Text.Encoding]::UTF8)
                if ($cl -notmatch ('(?m)^## \[' + [regex]::Escape($version) + '\]')) {
                    $errors.Add("A versao do script ($version) nao tem uma secao '## [$version]' no CHANGELOG.md.")
                }
            }

            # Numero da versao desenhado em blocos no banner do menu principal
            $bannerErr = Test-BannerVersion ($text -split "`r`n") $version (Get-BannerDigits $root)
            if ($bannerErr) { $errors.Add($bannerErr) }
        }

        if ($valid) {
            $lines = $text.Substring(0, $ib) -split "`r`n"
            $ps = $text.Substring($ib, $ie - $ib)

            # ---- 4. menus: opcao mostrada x opcao tratada ------------------------
            $labelIdx = New-Object System.Collections.Generic.List[int]
            $labelName = New-Object System.Collections.Generic.List[string]
            for ($i = 0; $i -lt $lines.Count; $i++) {
                $ml = [regex]::Match($lines[$i], '^:([^:\s]\S*)')
                if ($ml.Success) { $labelIdx.Add($i); $labelName.Add($ml.Groups[1].Value) }
            }
            $reSetP = New-Object System.Text.RegularExpressions.Regex('(?i)set\s+/p\s+"?input=')
            $reShown = New-Object System.Text.RegularExpressions.Regex('%p%\[%w%([^%]+?)%p%\]')
            $reHandled = New-Object System.Text.RegularExpressions.Regex('(?i)\bif\s+(?:/i\s+)?"?(?:%input%|!input!)"?\s*==\s*"?([^"\s]+)"?')
            for ($i = 0; $i -lt $lines.Count; $i++) {
                if (-not $reSetP.IsMatch($lines[$i])) { continue }
                $li = -1
                for ($k = 0; $k -lt $labelIdx.Count; $k++) {
                    if ($labelIdx[$k] -le $i) { $li = $k } else { break }
                }
                if ($li -lt 0) { continue }
                $name = $labelName[$li]

                $shown = New-Object 'System.Collections.Generic.HashSet[string]'
                for ($j = $labelIdx[$li]; $j -lt $i; $j++) {
                    foreach ($mm in $reShown.Matches($lines[$j])) { [void]$shown.Add($mm.Groups[1].Value.Trim().ToUpperInvariant()) }
                }
                $handled = New-Object 'System.Collections.Generic.HashSet[string]'
                $last = [Math]::Min($lines.Count, $i + 71)
                for ($j = $i + 1; $j -lt $last; $j++) {
                    if ($lines[$j] -match '^:[^:\s]') { break }
                    foreach ($mm in $reHandled.Matches($lines[$j])) { [void]$handled.Add($mm.Groups[1].Value.Trim().ToUpperInvariant()) }
                }

                if ($shown.Count -eq 0) { $promptCount++; continue }
                foreach ($key in $shown) {
                    if (-not $handled.Contains($key)) {
                        $errors.Add("Menu ':$name' (linha $($i + 1)): a opcao [$key] aparece na tela, mas nao tem tratamento depois do 'set /p'.")
                    }
                }
                foreach ($key in $handled) {
                    if (-not $shown.Contains($key)) {
                        $warnings.Add("Menu ':$name' (linha $($i + 1)): a opcao [$key] e tratada, mas nao aparece na tela.")
                    }
                }
                $menus.Add([pscustomobject]@{ Name = $name; Line = $i + 1; Keys = (Get-SortedKeys $shown) })
            }
            if ($menus.Count -lt 10) {
                $errors.Add("Achei so $($menus.Count) menus no arquivo montado (o esperado e dezenas). O formato das opcoes mudou ou faltam arquivos em src\menus.")
            }
            if (-not ($menus | Where-Object { $_.Name -ieq 'Menu' })) {
                $errors.Add("O menu principal (':Menu') nao foi encontrado entre os menus com opcoes.")
            }

            # ---- 5. modos do PowerShell: call :artps x switch ($mode) -----------
            for ($i = 0; $i -lt $lines.Count; $i++) {
                foreach ($mm in [regex]::Matches($lines[$i], '(?i)\bcall\s+:artps\s+([^\s&|)>"]+)')) {
                    $mode = $mm.Groups[1].Value
                    if ($mode.Contains('%') -or $mode.Contains('!')) { continue }
                    if (-not $called.ContainsKey($mode)) { $called[$mode] = $i + 1 }
                }
            }
            $sw = [regex]::Match($ps, '(?ms)^switch\s*\(\s*\$mode\s*\)\s*\{(.*?)^\}')
            if (-not $sw.Success) {
                $errors.Add('Nao achei o switch ($mode) no PowerShell embutido (src\ps\98-modos.ps1).')
            }
            else {
                $cases = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
                foreach ($mm in [regex]::Matches($sw.Groups[1].Value, '(?m)^\s*''([^'']+)''\s*\{')) { [void]$cases.Add($mm.Groups[1].Value) }
                foreach ($mode in @($called.Keys | Sort-Object)) {
                    if (-not $cases.Contains($mode)) {
                        $errors.Add("'call :artps $mode' (linha $($called[$mode]) do arquivo montado) nao tem caso no switch (`$mode). O menu chamaria e nada aconteceria.")
                    }
                }
                foreach ($c in $cases) {
                    if (-not $called.ContainsKey($c)) {
                        $warnings.Add("O modo '$c' existe no switch (`$mode), mas nenhum menu chama 'call :artps $c'.")
                    }
                }
            }

            # ---- 6. acentos nas linhas de batch -----------------------------------
            $reAcc = New-Object System.Text.RegularExpressions.Regex('[\u00C0-\u00D6\u00D8-\u00F6\u00F8-\u00FF]')
            $accHits = 0
            for ($i = 0; $i -lt $lines.Count; $i++) {
                if ($lines[$i] -match '^\s*(::|rem\b)') { continue }
                if ($reAcc.IsMatch($lines[$i])) {
                    $accHits++
                    if ($accHits -le 5) { $errors.Add("Linha $($i + 1) do arquivo montado tem letra acentuada (os menus sao sem acentos).") }
                }
            }
            if ($accHits -gt 5) { $errors.Add("... e mais $($accHits - 5) linhas com letra acentuada.") }

            # ---- 7. parse no Windows PowerShell 5.1 -------------------------------
            $psExe = Get-Command powershell.exe -ErrorAction SilentlyContinue
            if (-not $psExe) {
                $warnings.Add('powershell.exe (Windows PowerShell 5.1) nao encontrado; o parse do bloco embutido foi pulado.')
            }
            else {
                $psFile = Join-Path $tmpDir 'embedded.ps1'
                [System.IO.File]::WriteAllText($psFile, $ps, (New-Object System.Text.UTF8Encoding($true)))
                $code = '$t=$null;$e=$null;[void][System.Management.Automation.Language.Parser]::ParseFile($env:ART_SMOKE_PS,[ref]$t,[ref]$e);foreach($x in $e){''{0}|{1}'' -f $x.Extent.StartLineNumber,$x.Message};if($e.Count -gt 0){exit 1}else{exit 0}'
                $enc = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($code))
                $env:ART_SMOKE_PS = $psFile
                $savedPref = $ErrorActionPreference
                $ErrorActionPreference = 'Continue'
                try {
                    $out = @(& powershell.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -EncodedCommand $enc 2>&1)
                    $rc = $LASTEXITCODE
                }
                finally {
                    $ErrorActionPreference = $savedPref
                    Remove-Item -Path Env:\ART_SMOKE_PS -ErrorAction SilentlyContinue
                }
                if ($rc -ne 0) {
                    $errors.Add("O PowerShell embutido tem erro de sintaxe no Windows PowerShell 5.1 (as chamadas 'call :artps' falhariam):")
                    foreach ($o in @($out | Select-Object -First 10)) {
                        $parts = ([string]$o) -split '\|', 2
                        if ($parts.Count -eq 2) { $errors.Add("    linha $($parts[0]) do bloco: $($parts[1])") }
                        else { $errors.Add("    $o") }
                    }
                }
            }
        }
    }
    else {
        $errors.Add('O build nao gerou o arquivo; as demais checagens foram puladas.')
    }
}
finally {
    Remove-Item -LiteralPath $tmpDir -Recurse -Force -ErrorAction SilentlyContinue
}

# ---- simulacao do Debloat ----------------------------------------------------
# Segue cada opcao do menu 11 pelo codigo-fonte e junta os comandos que alteram o sistema.
# Nada e executado. Com -DryRun, os comandos sao mostrados.
$batch = @(Get-ChildItem -LiteralPath (Join-Path $root 'src') -Recurse -Filter '*.cmd' -File | ForEach-Object { [System.IO.File]::ReadAllLines($_.FullName) })
$labelAt = @{}
for ($i = 0; $i -lt $batch.Count; $i++) { if ($batch[$i] -match '^:([^:\s]\S*)') { $labelAt[$Matches[1]] = $i } }
$reAction = '(?i)\b(reg(\.exe)?\s+(add|delete)|sc(\.exe)?\s+(config|stop)|schtasks\b|dism\b|taskkill\b|bcdedit\b|net\s+stop|powershell(\.exe)?\s|call\s+:artps)'
function Get-ArtActions([string]$label, $seen) {
    if (-not $labelAt.ContainsKey($label) -or $seen.ContainsKey($label)) { return }
    $seen[$label] = $true
    for ($j = $labelAt[$label] + 1; $j -lt $batch.Count; $j++) {
        $l = $batch[$j].Trim()
        if ($l -match '^(::|rem\b|echo\b)') { continue }
        if ($l -match $reAction) { $l }
        if ($l -match '(?i)\bcall\s+:(?!artps|art_)(\S+)') { Get-ArtActions $Matches[1] $seen }
        if ($l -match '(?i)^goto\s+:?(\S+)') {
            if ($Matches[1] -notmatch '(?i)^(11|debloat|menu|reco_next|eof)$') { Get-ArtActions $Matches[1] $seen }
            return
        }
        if ($l -match '(?i)^exit\b') { return }
    }
}
$simulated = 0
foreach ($line in [System.IO.File]::ReadAllLines((Join-Path (Join-Path (Join-Path $root 'src') 'menus') '07-debloat.cmd'))) {
    if ($line -notmatch '(?i)^if /i %input% == (A|\d+) (set "ART_DX=([^"]+)" & )?(cls & )?goto :?(\S+)') { continue }
    $key = $Matches[1]; $dx = $Matches[3]; $label = $Matches[5]
    if ($label -eq 'AD') { $label = 'DA' }   # AD so pede a confirmacao; quem aplica e o DA
    $actions = if ($dx) { @("call :artps debloat_extra (ART_DX=$dx)") } else { @(Get-ArtActions $label @{}) }
    $simulated++
    if (-not $actions.Count) { $errors.Add("Debloat, opcao ${key}: nenhum comando encontrado a partir de :$label.") }
    if ($DryRun) {
        Write-Host "[DryRun] Debloat $key (:$label) - $($actions.Count) comando(s)" -ForegroundColor Cyan
        $actions | ForEach-Object { Write-Host "    $_" }
    }
}
if ($simulated -eq 0) { $errors.Add('Simulacao do Debloat: nenhuma opcao encontrada no menu.') }

# ---- lista de menus ----------------------------------------------------------
if (-not $Quiet -and $menus.Count -gt 0) {
    Write-Host ''
    Write-Host "Menus encontrados no .cmd montado (versao $version):" -ForegroundColor Cyan
    foreach ($mn in $menus) {
        Write-Host ('  {0,-22} linha {1,5}   {2,2} opcoes: {3}' -f (':' + $mn.Name), $mn.Line, @($mn.Keys).Count, (@($mn.Keys) -join ' '))
    }
    Write-Host "  (mais $promptCount telas de confirmacao S/N)"
    Write-Host ''
}

# ---- resultado ---------------------------------------------------------------
foreach ($w in $warnings) { Write-Host "AVISO: $w" -ForegroundColor Yellow }
foreach ($e in $errors) { Write-Host "ERRO:  $e" -ForegroundColor Red }
if ($errors.Count -gt 0) {
    Write-Host "Teste de fumaca falhou: $($errors.Count) erro(s), $($warnings.Count) aviso(s)." -ForegroundColor Red
    exit 1
}
Write-Host "Teste de fumaca ok: versao $version, $($menus.Count) menus, $($called.Count) modos do PowerShell, $($warnings.Count) aviso(s), SHA256 $hashA" -ForegroundColor Green
exit 0
