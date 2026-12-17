# ===================== RESTORE =====================
function Restore-ArtBackupDir($sel) {
    Write-Host '   Restaurando valores do registro...' -ForegroundColor Cyan
    $regCount = 0
    foreach ($r in @(Get-ChildItem -LiteralPath (Join-Path $sel.FullName 'registry') -Filter '*.reg')) {
        & reg.exe import $r.FullName 2>$null | Out-Null
        if ($LASTEXITCODE -eq 0) { $regCount++ }
    }

    Write-Host '   Restaurando o tipo de inicializacao dos servicos...' -ForegroundColor Cyan
    $svcFixed = 0
    $svcCsv = Join-Path $sel.FullName 'services.csv'
    if (Test-Path -LiteralPath $svcCsv) {
        $map = @{ 'Auto' = 'auto'; 'Manual' = 'demand'; 'Disabled' = 'disabled' }
        $now = @{}
        Get-CimInstance Win32_Service | ForEach-Object { $now[$_.Name] = $_.StartMode }
        foreach ($s in @(Import-Csv -LiteralPath $svcCsv)) {
            if ($map.ContainsKey($s.StartMode) -and $now.ContainsKey($s.Name) -and ($now[$s.Name] -ne $s.StartMode)) {
                & sc.exe config $s.Name start= $map[$s.StartMode] 2>$null | Out-Null
                $svcFixed++
            }
        }
    }

    Write-Host '   Restaurando tarefas agendadas...' -ForegroundColor Cyan
    $taskFixed = 0
    $taskCsv = Join-Path $sel.FullName 'tasks.csv'
    if (Test-Path -LiteralPath $taskCsv) {
        $off = @{}
        Get-ScheduledTask | Where-Object { $_.State -eq 'Disabled' } | ForEach-Object { $off[$_.TaskPath + $_.TaskName] = $true }
        foreach ($t in @(Import-Csv -LiteralPath $taskCsv)) {
            if (($t.State -ne 'Disabled') -and $off.ContainsKey($t.TaskPath + $t.TaskName)) {
                Enable-ScheduledTask -TaskPath $t.TaskPath -TaskName $t.TaskName | Out-Null
                $taskFixed++
            }
        }
    }
    Write-Host ''
    Write-Host ('   Concluido. Arquivos de registro importados: {0} | servicos corrigidos: {1} | tarefas reativadas: {2}' -f $regCount, $svcFixed, $taskFixed) -ForegroundColor Green
    Write-Host '   Valores que nao existiam antes dos ajustes permanecem como estao. Reinicie o PC para finalizar.' -ForegroundColor Yellow
}

function Invoke-ARTRestore {
    $root = Join-Path $env:USERPROFILE 'ART_Backups'
    $dirs = @(Get-ChildItem -LiteralPath $root -Directory | Sort-Object Name -Descending)
    Write-Host ''
    if ($dirs.Count -eq 0) { Write-Host '   Nenhum backup encontrado. Crie um primeiro (opcao 2).' -ForegroundColor Yellow; return }
    Write-Host '   Backups disponiveis (mais recentes primeiro):' -ForegroundColor Cyan
    $i = 0
    foreach ($d in $dirs) { $i++; Write-Host ('   [{0}] {1}' -f $i, $d.Name) }
    Write-Host ''
    $in = (Read-Host '   Numero do backup a restaurar (Enter para cancelar)').Trim()
    if ($in -notmatch '^\d+$') { Write-Host '   Cancelado.' -ForegroundColor Yellow; return }
    $num = [int]$in
    if ($num -lt 1 -or $num -gt $dirs.Count) { Write-Host '   Cancelado.' -ForegroundColor Yellow; return }
    $sel = $dirs[$num - 1]
    $sure = (Read-Host ('   Restaurar as configuracoes salvas em ' + $sel.Name + '? Digite S para confirmar')).Trim()
    if ($sure -notmatch '^[SsYy]$') { Write-Host '   Cancelado.' -ForegroundColor Yellow; return }

    Restore-ArtBackupDir $sel
}


