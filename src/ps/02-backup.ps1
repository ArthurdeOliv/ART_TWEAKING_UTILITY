# ===================== BACKUP =====================
function Invoke-ARTBackup {
    $root = Join-Path $env:USERPROFILE 'ART_Backups'
    $dir = Join-Path $root (Get-Date -Format 'yyyy-MM-dd_HH-mm-ss')
    $regDir = Join-Path $dir 'registry'
    New-Item -ItemType Directory -Path $regDir -Force | Out-Null
    Write-Host ''
    Write-Host '   Salvando as chaves de registro usadas por esta ferramenta...' -ForegroundColor Cyan
    $keys = @([regex]::Matches($c, '(?m)^#BKEY (.+?)\s*$') | ForEach-Object { $_.Groups[1].Value })
    $n = 0
    $saved = 0
    foreach ($k in $keys) {
        $n++
        $f = Join-Path $regDir ('{0:000}.reg' -f $n)
        & reg.exe export $k $f /y 2>$null | Out-Null
        if (($LASTEXITCODE -eq 0) -and (Test-Path -LiteralPath $f)) { $saved++ }
    }
    Write-Host '   Salvando o tipo de inicializacao dos servicos...' -ForegroundColor Cyan
    Get-CimInstance Win32_Service | Select-Object Name, StartMode | Export-Csv -LiteralPath (Join-Path $dir 'services.csv') -NoTypeInformation
    Write-Host '   Salvando o estado das tarefas agendadas...' -ForegroundColor Cyan
    Get-ScheduledTask | Select-Object TaskPath, TaskName, State | Export-Csv -LiteralPath (Join-Path $dir 'tasks.csv') -NoTypeInformation
    $global:ArtLastBackup = $dir
    Write-Host ''
    Write-Host ('   Backup salvo em: ' + $dir) -ForegroundColor Green
    Write-Host ('   Chaves de registro salvas: {0} de {1} (chaves que nao existem neste PC sao ignoradas)' -f $saved, $keys.Count) -ForegroundColor Green
}

