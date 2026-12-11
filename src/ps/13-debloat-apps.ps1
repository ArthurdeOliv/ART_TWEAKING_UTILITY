# ===================== DEBLOAT: APPS E RECURSOS INDESEJADOS =====================
# Lista = apps marcados na ferramenta de bloatware do Windows Setup (+ pacotes antigos que ja eram removidos)
function Invoke-AppsRemove {
    Write-Title 'DEBLOAT: removendo apps e recursos indesejados'

    # ---- Apps da Microsoft Store (Appx) ----
    $apps = @(
        @('3D Viewer', 'Microsoft.Microsoft3DViewer'),
        @('Dev Home', 'Microsoft.DevHome'),
        @('Remote Desktop Client', 'Microsoft.RemoteDesktop'),
        @('Tips', 'Microsoft.Getstarted'),
        @('Bing Search', 'Microsoft.BingSearch'),
        @('Get Help', 'Microsoft.GetHelp'),
        @('Mixed Reality', 'Microsoft.MixedReality.Portal'),
        @('Office 365 (Microsoft 365)', 'Microsoft.MicrosoftOfficeHub'),
        @('People', 'Microsoft.People'),
        @('Skype', 'Microsoft.SkypeApp'),
        @('To Do', 'Microsoft.Todos'),
        @('Copilot', 'Microsoft.Copilot'),
        @('Copilot (provider)', 'Microsoft.Windows.Ai.Copilot.Provider'),
        @('Family', 'MicrosoftCorporationII.MicrosoftFamily'),
        @('Movies & TV', 'Microsoft.ZuneVideo'),
        @('Outlook for Windows', 'Microsoft.OutlookForWindows'),
        @('Quick Assist (app)', 'MicrosoftCorporationII.QuickAssist'),
        @('Sticky Notes', 'Microsoft.MicrosoftStickyNotes'),
        @('Your Phone / Phone Link', 'Microsoft.YourPhone'),
        @('Phone Link (CrossDevice)', 'MicrosoftWindows.CrossDevice'),
        @('Cortana', 'Microsoft.549981C3F5F10'),
        @('Feedback Hub', 'Microsoft.WindowsFeedbackHub'),
        @('News', 'Microsoft.BingNews'),
        @('OneNote', 'Microsoft.Office.OneNote'),
        @('Solitaire Collection', 'Microsoft.MicrosoftSolitaireCollection'),
        @('Teams', 'MicrosoftTeams'),
        @('Teams (novo)', 'MSTeams'),
        @('Wallet', 'Microsoft.Wallet'),
        @('Messaging (antigo)', 'Microsoft.Messaging'),
        @('OneConnect (antigo)', 'Microsoft.OneConnect'),
        @('Print 3D (antigo)', 'Microsoft.Print3D'),
        @('3D Builder (antigo)', 'Microsoft.3dBuilder'),
        @('CommsPhone (antigo)', 'CommsPhone'),
        @('Drawboard PDF (antigo)', 'Drawboard'),
        @('Sway (antigo)', 'Microsoft.Office.Sway'),
        @('WindowsPhone (antigo)', 'WindowsPhone'),
        @('Weather (BingWeather)', 'Microsoft.BingWeather'),
        @('Maps (WindowsMaps)', 'Microsoft.WindowsMaps'),
        @('Apps Bing (Microsoft.Bing*)', 'Microsoft.Bing')
    )
    $total = $apps.Count
    $n = 0
    $prov = @(Get-AppxProvisionedPackage -Online)
    foreach ($a in $apps) {
        $n++
        $pat = '*' + $a[1] + '*'
        $inst = @(Get-AppxPackage -AllUsers -Name $pat)
        $pv = @($prov | Where-Object { $_.DisplayName -like $pat })
        if ($inst.Count -eq 0 -and $pv.Count -eq 0) {
            Write-Host ('   [--]    ({0}/{1}) {2}: ja nao esta instalado' -f $n, $total, $a[0]) -ForegroundColor DarkGray
            continue
        }
        foreach ($x in $inst) { Remove-AppxPackage -Package $x.PackageFullName -AllUsers }
        foreach ($x in $pv) { Remove-AppxProvisionedPackage -Online -PackageName $x.PackageName | Out-Null }
        if (@(Get-AppxPackage -AllUsers -Name $pat).Count -eq 0) {
            Write-Ok ('({0}/{1}) {2} removido' -f $n, $total, $a[0])
        } else {
            Write-Warn2 ('({0}/{1}) {2}: o Windows nao deixou remover' -f $n, $total, $a[0])
        }
    }

    # ---- Recursos do Windows (capabilities) ----
    Write-Host ''
    Write-Host '   Recursos do Windows (pode demorar um pouco)...' -ForegroundColor White
    $caps = @(
        @('WordPad', 'Microsoft.Windows.WordPad~~~~*'),
        @('Reconhecimento facial (Windows Hello)', 'Hello.Face*'),
        @('Gravador de Passos', 'App.StepsRecorder~~~~*'),
        @('Quick Assist', 'App.Support.QuickAssist~~~~*'),
        @('Escrita a mao (todos os idiomas)', 'Language.Handwriting~~~*'),
        @('Internet Explorer', 'Browser.InternetExplorer~~~~*')
    )
    $installed = @(Get-WindowsCapability -Online | Where-Object { $_.State -eq 'Installed' })
    foreach ($c in $caps) {
        $hit = @($installed | Where-Object { $_.Name -like $c[1] })
        if ($hit.Count -eq 0) {
            Write-Host ('   [--]    {0}: ja nao esta instalado' -f $c[0]) -ForegroundColor DarkGray
            continue
        }
        foreach ($h in $hit) { Remove-WindowsCapability -Online -Name $h.Name | Out-Null }
        $left = @(Get-WindowsCapability -Online | Where-Object { $_.Name -like $c[1] -and $_.State -eq 'Installed' })
        if ($left.Count -eq 0) { Write-Ok ($c[0] + ' removido') } else { Write-Warn2 ($c[0] + ': nao foi possivel remover agora (pode pedir reiniciar)') }
    }

    # ---- Recursos opcionais (Internet Explorer e Recall) ----
    foreach ($f in @(@('Internet Explorer (recurso opcional)', 'Internet-Explorer-Optional-amd64'), @('Recall', 'Recall'))) {
        $st = Get-WindowsOptionalFeature -Online -FeatureName $f[1]
        if (-not $st -or $st.State -eq 'Disabled') {
            Write-Host ('   [--]    {0}: ja nao esta ativo' -f $f[0]) -ForegroundColor DarkGray
        } else {
            Disable-WindowsOptionalFeature -Online -FeatureName $f[1] -NoRestart | Out-Null
            Write-Ok ($f[0] + ' desativado (pode pedir reiniciar)')
        }
    }

    # ---- OneDrive (programa tradicional, nao e app da Store) ----
    Get-Process -Name OneDrive | Stop-Process -Force
    $od = Join-Path $env:SystemRoot 'SysWOW64\OneDriveSetup.exe'
    if (-not (Test-Path $od)) { $od = Join-Path $env:SystemRoot 'System32\OneDriveSetup.exe' }
    if (Test-Path $od) {
        Start-Process -FilePath $od -ArgumentList '/uninstall' -Wait
        Write-Ok 'OneDrive desinstalado'
    } else {
        Write-Host '   [--]    OneDrive: ja nao esta instalado' -ForegroundColor DarkGray
    }

    # ---- OneSync (nao e app: e o servico de sincronizacao de Email, Calendario e Pessoas) ----
    $os = 'HKLM:\SYSTEM\CurrentControlSet\Services\OneSyncSvc'
    if (Test-Path $os) {
        Set-ItemProperty -Path $os -Name Start -Value 4
        foreach ($s in @(Get-Service -Name 'OneSyncSvc*')) { Stop-Service -Name $s.Name -Force }
        Write-Ok 'OneSync: servico desativado'
    }

    Write-Host ''
    Write-Ok 'Remocao de apps concluida. Alguns itens so somem do Menu Iniciar apos reiniciar.'
}

switch ($mode) {
    'startup' { Show-StartupManager }
    'backup'  { Invoke-ARTBackup }
    'restore' { Invoke-ARTRestore }
    'report'    { Show-Report }
    'before'    { Save-Before }
    'after'     { Save-After }
    'checks'    { Show-Checks }
    'gpudrivers' { Open-GpuDrivers }
    'usedpc'    { Show-UsedPc }
    'net_apply' { Invoke-NetApply }
    'wifi_apply' { Invoke-WifiApply }
    'net_dns' { Invoke-DnsTest }
    'net_revert' { Invoke-NetRevert }
    'game_apply' { Invoke-GameApply }
    'igpu_apply' { Invoke-IgpuApply }
    'igpu_vram' { Invoke-IgpuVram }
    'igpu_revert' { Invoke-IgpuRevert }
    'dvr_apply' { Invoke-DvrApply }
    'dvr_revert' { Invoke-DvrRevert }
    'game_profile' { Invoke-GameProfile }
    'game_revert' { Invoke-GameRevert }
    'svc_apply' { Invoke-SvcApply }
    'svc_revert' { Invoke-SvcRevert }
    'gm_on' { Invoke-GameModeOn }
    'gm_off' { Invoke-GameModeOff }
    'disk_check' { Invoke-DiskCheck }
    'disk_ssd' { Invoke-DiskSsdOpt }
    'disk_temp' { Invoke-DiskTemp }
    'disk_revert' { Invoke-DiskRevert }
    'cpu_extra' { Invoke-CpuExtra }
    'cpu_revert' { Invoke-CpuRevert }
    'vfx_apply' { Invoke-VfxApply }
    'apps_remove' { Invoke-AppsRemove }
}
