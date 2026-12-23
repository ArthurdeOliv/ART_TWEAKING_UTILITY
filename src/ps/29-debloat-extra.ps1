# ===================== DEBLOAT EXTRA (menu 11, opcao 14) =====================
function Test-ArtYes($q) { (Read-Host ('   ' + $q + ' [S/N]')).Trim() -match '^[Ss]$' }

# Ponto de restauracao uma vez por sessao, antes da primeira alteracao.
function New-ArtDbxPoint {
    if ($script:dbxPoint) { return }
    try { Checkpoint-Computer -Description 'ART Debloat Extra' -RestorePointType MODIFY_SETTINGS -WarningVariable w -ErrorAction Stop
          if ($w) { Write-Warn2 'O Windows nao criou um ponto novo (ja ha um das ultimas 24 h).' } else { Write-Ok 'Ponto de restauracao criado' } }
    catch { Write-Warn2 'Nao foi possivel criar o ponto de restauracao.'; if (-not (Test-ArtYes 'Continuar sem ele?')) { throw 'cancelado' } }
    $script:dbxPoint = $true
}

function Add-ArtDbxLog($id) {
    $dir = Join-Path $env:USERPROFILE 'ART_Backups'
    if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
    Add-Content -LiteralPath (Join-Path $dir 'ART_escolhas.log') -Value $id -Encoding ASCII
}

# id|grupo|nome|pacote. O id "dx:..." e o que vai para o Exportar/Importar.
function Get-ArtDbxTable {
    @'
clipchamp|win|Clipchamp|Clipchamp.Clipchamp
groove|win|Groove / Media Player novo|Microsoft.ZuneMusic
mail|win|Mail e Calendario|microsoft.windowscommunicationsapps
whiteboard|win|Whiteboard|Microsoft.Whiteboard
outlook|win|Outlook novo|Microsoft.OutlookForWindows
teams|win|Teams|MSTeams
news|win|Noticias|Microsoft.BingNews
weather|win|Clima|Microsoft.BingWeather
maps|win|Mapas|Microsoft.WindowsMaps
solitaire|win|Solitaire|Microsoft.MicrosoftSolitaireCollection
sticky|win|Notas Autoadesivas|Microsoft.MicrosoftStickyNotes
phone|win|Phone Link|Microsoft.YourPhone
feedback|win|Hub de Comentarios|Microsoft.WindowsFeedbackHub
movies|win|Filmes e TV|Microsoft.ZuneVideo
candy|third|Candy Crush|*CandyCrush*
spotify|third|Spotify|SpotifyAB.SpotifyMusic
netflix|third|Netflix|*Netflix*
facebook|third|Facebook|*Facebook*
instagram|third|Instagram|*Instagram*
linkedin|third|LinkedIn|*LinkedIn*
tiktok|third|TikTok|*TikTok*
disney|third|Disney+|*Disney*
mcafee|third|McAfee (app)|*McAfee*
heif|media|HEIF (fotos de celular)|Microsoft.HEIFImageExtension
hevc|media|HEVC (videos)|Microsoft.HEVCVideoExtension*
vp9|media|VP9 (videos da web)|Microsoft.VP9VideoExtensions
raw|media|RAW (cameras)|Microsoft.RawImageExtension
webp|media|WebP (imagens)|Microsoft.WebpImageExtension
webexp|webexp|Windows Web Experience Pack|MicrosoftWindows.Client.WebExperience
store-au|one|Desativar atualizacao automatica da Store|
default0|one|Apagar usuario default0|
brave|one|Debloat do Brave|
edge-pol|one|Debloat do Edge|
store|one|REMOVER a Microsoft Store|
edge|one|REMOVER o Microsoft Edge|
'@ -split "`r?`n" | ForEach-Object { $c = $_.Split('|'); [pscustomobject]@{ Id = 'dx:' + $c[0]; Key = $c[0]; Group = $c[1]; Name = $c[2]; Pkg = $c[3] } }
}

function Remove-ArtDbxApp($app) {
    if (-not (Get-AppxPackage -AllUsers -Name $app.Pkg)) { Write-Host ('   ' + $app.Name + ': nao esta instalado'); return }
    New-ArtDbxPoint
    Get-AppxPackage -AllUsers -Name $app.Pkg | ForEach-Object { Remove-AppxPackage -Package $_.PackageFullName -AllUsers }
    Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like $app.Pkg } | ForEach-Object { Remove-AppxProvisionedPackage -Online -PackageName $_.PackageName | Out-Null }
    if (Get-AppxPackage -AllUsers -Name $app.Pkg) { Write-Warn2 ($app.Name + ': o Windows nao deixou remover') }
    else { Write-Ok ($app.Name + ' removido'); Add-ArtDbxLog $app.Id }
}

function Select-ArtDbxApps($group) {
    $found = @(Get-ArtDbxTable | Where-Object { $_.Group -eq $group -and (Get-AppxPackage -AllUsers -Name $_.Pkg) })
    if (-not $found.Count) { Write-Host '   Nada da lista esta instalado.'; return }
    for ($i = 0; $i -lt $found.Count; $i++) { Write-Host ('   {0,2}  {1}' -f ($i + 1), $found[$i].Name) }
    if ($group -eq 'media') { Write-Warn2 'Fotos e videos nesses formatos podem deixar de abrir.' }
    if ($group -eq 'webexp') { Write-Warn2 'Os Widgets deixam de funcionar.' }
    if ($group -eq 'third') { Write-Warn2 'McAfee instalado como programa sai por Aplicativos instalados.' }
    $a = (Read-Host '   Numeros para remover (ex.: 1 3), T todos, Enter cancela').Trim()
    if (-not $a) { return }
    $pick = if ($a -eq 'T') { $found } else { $a -split '[ ,]+' | Where-Object { $_ -match '^\d{1,3}$' -and [int]$_ -ge 1 -and [int]$_ -le $found.Count } | Select-Object -Unique | ForEach-Object { $found[[int]$_ - 1] } }
    if (-not $pick) { return }
    $pick | ForEach-Object { Write-Host ('   - ' + $_.Name) }
    if (Test-ArtYes 'Remover estes apps?') { $pick | ForEach-Object { Remove-ArtDbxApp $_ } }
}

function Set-ArtDbxPolicy($group, $path, $values) {
    New-ArtDbxPoint
    foreach ($n in $values.Keys) { Set-RegVal $group $path $n $values[$n] 'DWord' }
    Write-Ok 'Aplicado. Reinicie o app (ou o PC). Para desfazer, use R no menu Debloat.'
    Add-ArtDbxLog ('dx:' + $group.Substring(4))
}

function Remove-ArtDefault0 {
    $users = @(Get-LocalUser | Where-Object { $_.Name -in 'default0', 'defaultuser0' -and $_.Name -ne $env:USERNAME })
    if (-not $users.Count) { Write-Host '   Nenhum usuario default0 encontrado.'; return }
    Write-Warn2 'Apaga a conta e a pasta de perfil. Nao tem volta.'
    if (-not $env:ART_RECO -and -not (Test-ArtYes ('Apagar ' + (($users | ForEach-Object { $_.Name }) -join ', ') + '?'))) { return }
    New-ArtDbxPoint
    foreach ($u in $users) {
        $prof = Get-CimInstance Win32_UserProfile | Where-Object { $_.SID -eq $u.SID.Value }
        if ($prof.Loaded) { Write-Warn2 ($u.Name + ' esta em uso. Reinicie e tente de novo.'); continue }
        if ($prof) { $prof | Remove-CimInstance }
        Remove-LocalUser -SID $u.SID
        if (Get-LocalUser -Name $u.Name) { Write-Warn2 ($u.Name + ': nao foi possivel apagar') } else { Write-Ok ($u.Name + ' apagado'); Add-ArtDbxLog 'dx:default0' }
    }
}

function Remove-ArtStore {
    Write-Warn2 'RISCO ALTO: sem a Store nao da para instalar nem atualizar apps dela.'
    if (-not $env:ART_RECO -and (Read-Host '   Digite REMOVER para continuar').Trim() -cne 'REMOVER') { return }
    New-ArtDbxPoint
    Get-AppxPackage -AllUsers -Name Microsoft.WindowsStore | ForEach-Object { Remove-AppxPackage -Package $_.PackageFullName -AllUsers }
    Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq 'Microsoft.WindowsStore' } | ForEach-Object { Remove-AppxProvisionedPackage -Online -PackageName $_.PackageName | Out-Null }
    if (Get-AppxPackage -AllUsers -Name Microsoft.WindowsStore) { Write-Warn2 'O Windows nao deixou remover.' } else { Write-Ok 'Store removida. Para tentar reinstalar: wsreset -i'; Add-ArtDbxLog 'dx:store' }
}

function Remove-ArtEdge {
    Write-Warn2 'RISCO ALTO: pode afetar Widgets, Pesquisa e links do Windows. O WebView2 e mantido.'
    Write-Warn2 'Muitas versoes do Windows bloqueiam a remocao.'
    if (-not $env:ART_RECO -and (Read-Host '   Digite REMOVER para continuar').Trim() -cne 'REMOVER') { return }
    $setup = Get-ChildItem "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\*\Installer\setup.exe" | Select-Object -Last 1
    if (-not $setup) { Write-Host '   Edge nao encontrado.'; return }
    New-ArtDbxPoint
    Get-Process msedge | Stop-Process -Force
    Start-Process $setup.FullName -ArgumentList '--uninstall --system-level --force-uninstall' -Wait
    if (Test-Path "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe") { Write-Warn2 'O Windows bloqueou: o Edge continua instalado.' }
    else { Write-Ok 'Edge removido. Para voltar: winget install --id Microsoft.Edge -e'; Add-ArtDbxLog 'dx:edge' }
}

# Uma acao por chamada, escolhida em ART_DX: g:<grupo> (lista), rev:<id|all> (reverter) ou um id (menu e importar).
function Invoke-ArtDbx {
    $dx = $env:ART_DX
    $ask = { param($q) $env:ART_RECO -or (Test-ArtYes $q) }
    try {
        if ($dx -like 'g:*') {
            if ($dx -eq 'g:webexp' -and [Environment]::OSVersion.Version.Build -lt 22000) { Write-Warn2 'Somente Windows 11.' }
            else { Select-ArtDbxApps $dx.Substring(2) }
        } elseif ($dx -like 'rev:*') {
            $keys = if ($dx -eq 'rev:all') { @((Get-ArtDbxTable).Key) } else { @($dx.Substring(4)) }
            Restore-ArtState @($keys | ForEach-Object { 'dbx_' + $_ })
            $keys | ForEach-Object { Add-ArtDbxLog ('-dx:' + $_) }
            Write-Ok 'Revertido. Apps removidos so voltam pela Microsoft Store.'
        } else {
            switch ($dx) {
                'store-au' { if (& $ask 'Os apps da Store deixam de atualizar sozinhos. Aplicar? (no Windows Home pode nao ter efeito)') {
                        Set-ArtDbxPolicy 'dbx_store-au' 'HKLM:\SOFTWARE\Policies\Microsoft\WindowsStore' @{ AutoDownload = 2 } } }
                'brave' { if (& $ask 'Desativar Rewards, carteira e IA do Brave?') {
                        Set-ArtDbxPolicy 'dbx_brave' 'HKLM:\SOFTWARE\Policies\BraveSoftware\Brave' @{ BraveRewardsDisabled = 1; BraveWalletDisabled = 1; BraveAIChatEnabled = 0 } } }
                'edge-pol' { if (& $ask 'Aplicar? O Edge passa a mostrar "gerenciado pela organizacao".') {
                        Set-ArtDbxPolicy 'dbx_edge-pol' 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' @{ DiagnosticData = 0; PersonalizationReportingEnabled = 0; ShowRecommendationsEnabled = 0
                            SpotlightExperiencesAndRecommendationsEnabled = 0; EdgeShoppingAssistantEnabled = 0; HubsSidebarEnabled = 0
                            EdgeCollectionsEnabled = 0; NewTabPageContentEnabled = 0; PromotionalTabsEnabled = 0 } } }
                'default0' { Remove-ArtDefault0 }
                'store' { Remove-ArtStore }
                'edge' { Remove-ArtEdge }
                default { $app = Get-ArtDbxTable | Where-Object { $_.Key -eq $dx -and $_.Pkg }; if ($app) { Remove-ArtDbxApp $app } }
            }
        }
    } catch { Write-Warn2 ('Interrompido: ' + $_.Exception.Message) }
}
