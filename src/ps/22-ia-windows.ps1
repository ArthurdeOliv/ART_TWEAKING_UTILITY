# ---------- IA DO WINDOWS (menu 16) ----------
# O .cmd escolhe a funcao pela variavel ART_IA: clicktodo, notepad, paint, pacotes ou arquivos
# (e "all" na reversao). Um grupo de estado por funcao (ia-clicktodo, ia-notepad, ia-paint, ia-pacotes, ia-arquivos).
# Copilot e Recall continuam no menu 3; aqui fica o restante.

function Test-IaBuild($min) {
    if ([Environment]::OSVersion.Version.Build -ge $min) { return $true }
    Write-Warn2 ('Este recurso nao existe nesta versao do Windows (precisa do build ' + $min + ' ou mais novo). Nada foi alterado.')
    return $false
}

# Remove um pacote para todos os usuarios e para usuarios novos. Guarda o manifesto para tentar reinstalar.
function Remove-IaPackage($pattern, $group) {
    $found = 0
    foreach ($p in @(Get-AppxPackage -AllUsers -Name $pattern -ErrorAction SilentlyContinue)) {
        $found++
        if ($p.NonRemovable) { Write-Warn2 ('Protegido pelo Windows, mantido: ' + $p.Name); continue }
        try {
            $manifest = ''
            if ($p.InstallLocation) { $manifest = Join-Path $p.InstallLocation 'AppxManifest.xml' }
            Remove-AppxPackage -Package $p.PackageFullName -AllUsers -ErrorAction Stop
            Add-ArtState $group 'appx' $p.Name $manifest $true '' ''
            Write-Ok ('Removido: ' + $p.Name)
        } catch { Write-Warn2 ('Nao foi possivel remover: ' + $p.Name) }
    }
    foreach ($pp in @(Get-AppxProvisionedPackage -Online -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -like $pattern })) {
        try { Remove-AppxProvisionedPackage -Online -PackageName $pp.PackageName -ErrorAction Stop | Out-Null }
        catch { Write-Warn2 ('Continua sendo instalado em usuarios novos: ' + $pp.DisplayName) }
    }
    return $found
}

function Invoke-IaApply {
    $what = [string]$env:ART_IA
    Write-Title 'IA DO WINDOWS'

    if ($what -eq 'clicktodo') {
        if (-not (Test-IaBuild 26100)) { return }
        foreach ($hive in @('HKLM:', 'HKCU:')) {
            Set-RegVal 'ia-clicktodo' ($hive + '\SOFTWARE\Policies\Microsoft\Windows\WindowsAI') 'DisableClickToDo' 1 'DWord'
        }
        Write-Ok 'Click To Do desativado (reinicie o PC)'
    }
    elseif ($what -eq 'notepad') {
        if (-not (Test-IaBuild 22000)) { return }
        Set-RegVal 'ia-notepad' 'HKLM:\SOFTWARE\Policies\WindowsNotepad' 'DisableAIFeatures' 1 'DWord'
        Write-Ok 'IA do Bloco de Notas desativada (feche e abra o Bloco de Notas)'
    }
    elseif ($what -eq 'paint') {
        if (-not (Test-IaBuild 22000)) { return }
        $k = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint'
        foreach ($n in @('DisableCocreator', 'DisableGenerativeFill', 'DisableImageCreator')) {
            Set-RegVal 'ia-paint' $k $n 1 'DWord'
        }
        Write-Ok 'Cocreator, preenchimento generativo e criador de imagens do Paint desativados'
    }
    elseif ($what -eq 'pacotes') {
        $total = 0
        foreach ($n in @('Microsoft.Windows.Ai.Copilot.Provider', 'Microsoft.Windows.AIHub', 'Microsoft.MicrosoftOfficeHub')) {
            $total += @(Remove-IaPackage $n 'ia-pacotes')[-1]
        }
        if ($total -eq 0) { Write-Warn2 'Nenhum desses pacotes de IA esta instalado neste PC.' }
    }
    elseif ($what -eq 'arquivos') {
        # So o que o Windows deixa remover pelas ferramentas dele: nada e apagado a forca em pastas do sistema
        $total = @(Remove-IaPackage 'WindowsWorkload.*' 'ia-arquivos')[-1]
        if ($total -eq 0) { Write-Warn2 'Nenhum modelo de IA local encontrado (normal fora de PCs Copilot+).' }
        $recall = Join-Path $env:LOCALAPPDATA 'CoreAIPlatform.00'
        if (Test-Path -LiteralPath $recall) {
            Remove-Item -LiteralPath $recall -Recurse -Force -ErrorAction SilentlyContinue
            if (Test-Path -LiteralPath $recall) { Write-Warn2 'Parte dos dados do Recall esta em uso. Reinicie e repita.' }
            else { Write-Ok 'Dados salvos pelo Recall apagados' }
        } else { Write-Ok 'Nao ha dados do Recall para apagar' }
    }
    else { Write-Warn2 ('Ajuste de IA desconhecido: ' + $what) }
}

# Tenta registrar de novo os pacotes removidos. O que nao voltar fica anotado e e listado na tela.
function Restore-IaPackages($group) {
    $keep = @()
    $n = 0
    foreach ($x in @(Get-ArtState)) {
        if ($x.G -ne $group) { $keep += $x; continue }
        $ok = $false
        if ($x.N -and (Test-Path -LiteralPath $x.N)) {
            try { Add-AppxPackage -DisableDevelopmentMode -Register $x.N -ErrorAction Stop; $ok = $true } catch { $ok = $false }
        }
        if ($ok) { Write-Ok ('Reinstalado: ' + $x.P); $n++ }
        else { $keep += $x; Write-Warn2 ('Reinstale pela Microsoft Store ou Windows Update: ' + $x.P) }
    }
    Save-ArtState $keep
    return $n
}

function Invoke-IaRevert {
    $what = [string]$env:ART_IA
    Write-Title 'IA DO WINDOWS: reversao'
    $map = @{ clicktodo = 'ia-clicktodo'; notepad = 'ia-notepad'; paint = 'ia-paint' }
    $groups = @()
    if ($what -eq 'all') { $groups = @($map.Values) }
    elseif ($map.ContainsKey($what)) { $groups = @($map[$what]) }

    $n = 0
    if ($groups.Count -gt 0) { $n += @(Restore-ArtState $groups)[-1] }
    if (($what -eq 'all') -or ($what -eq 'pacotes')) { $n += @(Restore-IaPackages 'ia-pacotes')[-1] }
    if (($what -eq 'all') -or ($what -eq 'arquivos')) { $n += @(Restore-IaPackages 'ia-arquivos')[-1] }
    if (($what -eq 'all') -or ($what -eq 'arquivos')) {
        Write-Warn2 'Dados do Recall apagados nao voltam.'
    }
    if ($n -gt 0) { Write-Ok ('Itens restaurados: ' + $n) }
    else { Write-Warn2 'Nenhum item foi restaurado.' }
}
