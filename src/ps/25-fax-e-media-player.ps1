# ===================== FAX E MEDIA PLAYER (menu Debloat, opcoes 11 e 12) =====================
# Conforme a versao do Windows, cada um aparece como "capability", como recurso
# opcional ou como os dois. So o que estava ativo e anotado para a reversao.

function Get-ArtRecursoInfo($id) {
    if ($id -eq 'fax') { return @{ Nome = 'Fax e Digitalizacao'; Cap = 'Print.Fax.Scan*'; Feat = 'FaxServicesClientPackage' } }
    return @{ Nome = 'Windows Media Player'; Cap = 'Media.WindowsMediaPlayer*'; Feat = 'WindowsMediaPlayer' }
}

function Remove-ArtRecurso($id) {
    $i = Get-ArtRecursoInfo $id
    Write-Title ('Remover ' + $i.Nome)
    Write-Host '   Aguarde, isso pode demorar alguns minutos...' -ForegroundColor White
    try {
        $caps = @(Get-WindowsCapability -Online -ErrorAction Stop | Where-Object { $_.Name -like $i.Cap -and [string]$_.State -like 'Install*' })
        $feats = @(Get-WindowsOptionalFeature -Online -ErrorAction Stop | Where-Object { $_.FeatureName -eq $i.Feat -and [string]$_.State -like 'Enable*' })
    } catch {
        Write-Warn2 ('Nao foi possivel consultar os recursos do Windows: ' + $_.Exception.Message)
        return
    }
    if (($caps.Count + $feats.Count) -eq 0) {
        Write-Warn2 ($i.Nome + ' ja nao esta instalado. Nada foi alterado.')
        return
    }

    # Anota tudo antes, porque remover um pode desligar o outro.
    foreach ($c in $caps) { Add-ArtState $id 'cap' 'windows' $c.Name $true 'Installed' '' }
    foreach ($f in $feats) { Add-ArtState $id 'feat' 'windows' $f.FeatureName $true 'Enabled' '' }

    $fail = 0
    foreach ($f in $feats) {
        try { Disable-WindowsOptionalFeature -Online -FeatureName $f.FeatureName -NoRestart -ErrorAction Stop -WarningAction SilentlyContinue | Out-Null }
        catch { $fail++; Write-Warn2 $_.Exception.Message }
    }
    foreach ($c in $caps) {
        try { Remove-WindowsCapability -Online -Name $c.Name -ErrorAction Stop | Out-Null }
        catch { $fail++; Write-Warn2 $_.Exception.Message }
    }
    if ($fail -eq 0) { Write-Ok ($i.Nome + ' removido. Reinicie o PC para concluir.') }
    else { Write-Warn2 ($i.Nome + ': nao foi possivel remover tudo.') }
}

function Restore-ArtRecurso($id) {
    $i = Get-ArtRecursoInfo $id
    Write-Title ('Reinstalar ' + $i.Nome)
    $mine = @(Get-ArtState | Where-Object { $_.G -eq $id })
    if ($mine.Count -eq 0) {
        Write-Warn2 'Nada para restaurar: o ART nao removeu este recurso neste PC (ou ele ja foi revertido).'
        return
    }
    Write-Host '   Aguarde, o Windows pode precisar baixar os arquivos...' -ForegroundColor White
    $keep = @(Get-ArtState | Where-Object { $_.G -ne $id })
    $fail = 0
    # Capability primeiro, depois o recurso opcional.
    foreach ($x in @($mine | Sort-Object T)) {
        try {
            if ($x.T -eq 'cap') { Add-WindowsCapability -Online -Name $x.N -ErrorAction Stop | Out-Null }
            else { Enable-WindowsOptionalFeature -Online -FeatureName $x.N -All -NoRestart -ErrorAction Stop -WarningAction SilentlyContinue | Out-Null }
        } catch {
            # Mantem o registro para poder tentar de novo.
            $keep += $x
            $fail++
            Write-Warn2 $_.Exception.Message
        }
    }
    Save-ArtState $keep
    if ($fail -eq 0) { Write-Ok ($i.Nome + ' reinstalado. Reinicie o PC para concluir.') }
    else { Write-Warn2 'Nao foi possivel reinstalar tudo. Confira a internet e o Windows Update e tente de novo.' }
}
