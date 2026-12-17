# ---------- MODOS ----------
# Quem escolhe o que rodar: o .cmd chama `call :artps <modo>` e este switch aponta para a funcao.
# Fica depois de todos os arquivos de funcoes, por isso o numero alto.
switch ($mode) {
    'startup' { Show-StartupManager }
    'backup'  { Invoke-ARTBackup }
    'restore' { Invoke-ARTRestore }
    'report'    { Show-Report }
    'before'    { Save-Before }
    'after'     { Save-After }
    'checks'    { Show-Checks }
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
    'disk_trim_safe' { Get-DiskTrimSafe }
    'disk_revert' { Invoke-DiskRevert }
    'cpu_extra' { Invoke-CpuExtra }
    'cpu_revert' { Invoke-CpuRevert }
    'perfil_backup' { Invoke-PerfilBackup }
    'perfil_revert' { Invoke-PerfilRevert }
    'domain_check' { Get-PcDomain }
    'vfx_apply' { Invoke-VfxApply }
    'apps_remove' { Invoke-AppsRemove }
    'console_big' { Set-ConsoleWindow }
    'gpu_detect' { Get-RecoGpu }
    'gfx_windowed' { Set-GfxWindowed }
    'reboot_prompt' { Show-RebootPrompt }
    'hpet_off' { Disable-HpetDevice }
    'ultimate_plan' { Set-UltimatePlan }
}
