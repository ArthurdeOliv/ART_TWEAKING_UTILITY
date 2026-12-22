# ===================== PERFIS: BACKUP E REVERSAO =====================
# Antes de aplicar um perfil o ART guarda um backup e anota qual e. Reverter restaura esse backup
# e desfaz os ajustes registrados no historico do ART. O cmd faz o resto (Debloat, energia).
function Get-PerfilPointer { Join-Path (Join-Path $env:USERPROFILE 'ART_Backups') ('ART_Perfil_' + $env:ART_PERFIL + '.txt') }

function Invoke-PerfilBackup {
    $ptr = Get-PerfilPointer
    if (Test-Path -LiteralPath $ptr) {
        $old = (Get-Content -LiteralPath $ptr -Raw).Trim()
        if ($old -and (Test-Path -LiteralPath $old)) {
            Write-Ok ('Ja existe um backup deste perfil, ele continua sendo o ponto de volta: ' + (Split-Path -Leaf $old))
            return
        }
    }
    $global:ArtLastBackup = $null
    Invoke-ARTBackup
    if ($global:ArtLastBackup -and (Test-Path -LiteralPath $global:ArtLastBackup)) {
        Set-Content -LiteralPath $ptr -Value $global:ArtLastBackup -Encoding UTF8
    } else { Write-Warn2 'Nao foi possivel guardar o backup. O perfil sera aplicado, mas a reversao completa nao estara disponivel.' }
}

function Invoke-PerfilRevert {
    $ptr = Get-PerfilPointer
    $dir = ''
    if (Test-Path -LiteralPath $ptr) { $dir = (Get-Content -LiteralPath $ptr -Raw).Trim() }
    Write-Title 'REVERTER O PERFIL'
    if ((-not $dir) -or (-not (Test-Path -LiteralPath $dir))) {
        Write-Warn2 'Nao ha backup deste perfil neste PC. Ou ele ainda nao foi aplicado, ou a pasta do backup foi apagada.'
        return
    }
    Write-Host ('   Vai voltar ao estado salvo em ' + (Split-Path -Leaf $dir) + ' e desfazer os ajustes registrados pelo ART.') -ForegroundColor Cyan
    Write-Host '   Apps apagados pelo Debloat nao voltam por aqui.' -ForegroundColor Yellow
    if ((Read-Host '   Digite S para reverter').Trim() -notmatch '^[SsYy]$') { Write-Host '   Cancelado.' -ForegroundColor Yellow; return }
    Restore-ArtBackupDir (Get-Item -LiteralPath $dir)
    $appx = @('ia-pacotes', 'ia-arquivos')
    # fax, wmp e hyperv usam os tipos cap/feat, que o Restore-ArtState nao trata (apagaria o registro sem restaurar).
    $recursos = @('fax', 'wmp', 'hyperv')
    $groups = @(Get-ArtState | ForEach-Object { $_.G } | Where-Object { ($appx + $recursos) -notcontains $_ } | Sort-Object -Unique)
    if ($groups.Count) {
        $n = @(Restore-ArtState $groups)[-1]
        Write-Ok ('Ajustes do historico do ART desfeitos: ' + $n)
    }
    if ($env:ART_PERFIL -ne 'office') {
        foreach ($g in $appx) { [void](Restore-IaPackages $g) }
        $feitos = @(Get-ArtState | ForEach-Object { $_.G })
        foreach ($g in @('fax', 'wmp')) { if ($feitos -contains $g) { Restore-ArtRecurso $g } }
        if ($feitos -contains 'hyperv') { Enable-ArtHyperV }
    }
    Remove-Item -LiteralPath $ptr -Force
    Set-Content -LiteralPath $env:ART_OUT -Value '1' -Encoding ASCII
}


# Escreve 1 em $env:ART_OUT se o PC faz parte de um dominio ou de uma conta de trabalho (Entra ID), senao 0.
function Get-PcDomain {
    $r = '0'
    try {
        if ((Get-CimInstance Win32_ComputerSystem).PartOfDomain) { $r = '1' }
    } catch { $r = '0' }
    if ($r -eq '0') {
        try {
            $ds = (& (Join-Path $env:SystemRoot 'System32\dsregcmd.exe') /status 2>$null | Out-String)
            if ($ds -match 'AzureAdJoined\s*:\s*YES') { $r = '1' }
        } catch { $r = '0' }
    }
    [IO.File]::WriteAllText($env:ART_OUT, $r, [Text.Encoding]::ASCII)
}
