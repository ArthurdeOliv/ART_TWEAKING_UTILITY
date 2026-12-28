:11
:Debloat
if defined ART_RECO goto reco_next
cls
echo.
echo.
echo.                                             %p%█████████╗░    ██████████╗   █████████╗░   ██╗░░░░░░░   ░███████╗░   ░███████╗░   ███████████╗
echo.                                             %p%██╔═════██╗    ██╔═══════╝   ██╔═════██╗   ██║░░░░░░░   ██╔════██╗   ██╔════██╗   ╚════██╔═══╝
echo.                                             %p%██║░░░░░██║    ████████╗░░   █████████╦╝   ██║░░░░░░░   ██║░░░░██║   █████████║   ░░░░░██║░░░░
echo.                                             %p%██║░░░░░██║    ██╔═════╝░░   ██╔═════██╗   ██║░░░░░░░   ██║░░░░██║   ██╔════██║   ░░░░░██║░░░░
echo.                                             %p%█████████╔╝    ██████████╗   █████████╦╝   █████████╗   ╚███████╔╝   ██║░░░░██║   ░░░░░██║░░░░
echo.                                             %p%╚════════╝░    ╚═════════╝   ╚════════╝░   ╚════════╝   ░╚══════╝░   ╚═╝░░░░╚═╝   ░░░░░╚═╝░░░░
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                       %p%[%w%A%p%]%w% Aplicar tudo
echo.
echo.                                                       %p%[%w%1%p%]%w% Desativar Telemetria                   %p%[%w%2%p%]%w% Desinstalar Apps Inuteis
echo.
echo.                                                       %p%[%w%3%p%]%w% Desativar Telem. Office                %p%[%w%4%p%]%w% Desativar Impressao e Mapas
echo.
echo.                                                       %p%[%w%5%p%]%w% Desinstalar Cortana                    %p%[%w%6%p%]%w% Desativar Autologgers
echo.
echo.                                                       %p%[%w%7%p%]%w% Desativar Programa de Experiencia      %p%[%w%8%p%]%w% Otimizar Servicos (preset seguro)
echo.
echo.                                                       %p%[%w%9%p%]%w% Modo Jogo (pausar ou retomar servicos pesados)
echo.
echo.                                                       %p%[%w%10%p%]%w% Desativar Game DVR e Game Bar
echo.
echo.                                                       %p%[%w%11%p%]%w% Remover Fax e Digitalizacao           %p%[%w%12%p%]%w% Remover Windows Media Player
echo.
echo.                                                       %p%[%w%13%p%]%w% Desativar Hyper-V                     %p%[%w%14%p%]%w% Remover Apps do Windows
echo.
echo.                                                       %p%[%w%15%p%]%w% Desativar Update da Store             %p%[%w%16%p%]%w% Apagar Usuario default0
echo.
echo.                                                       %p%[%w%17%p%]%w% Debloat do Brave                      %p%[%w%18%p%]%w% Debloat do Edge
echo.
echo.                                                       %p%[%w%19%p%]%w% Remover Web Experience (Win11)        %p%[%w%20%p%]%w% Remover Apps de Terceiros
echo.
echo.                                                       %p%[%w%21%p%]%w% Remover Extensoes de Midia            %p%[%w%22%p%]%w% Remover Microsoft Store (Risco Alto)
echo.
echo.                                                       %p%[%w%23%p%]%w% Remover Microsoft Edge (Risco Alto)    %p%[%w%24%p%]%w% Desativar Telemetria do VS Code
echo.
echo.                                                       %p%[%w%25%p%]%w% Desativar Download de Mapas           %p%[%w%26%p%]%w% Remover Apps do Xbox
echo.
echo.                                                       %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                                       %p%[%w%R%p%]%w% Reverter Categoria
echo.
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════
echo.                                                                         %w%Nao desative o que voce realmente usa!
echo.
echo.                                                                   %w%Desinstala e desativa recursos inuteis do Windows
echo.                                                       %w%Remove bloatware do sistema que roda em segundo plano consumindo recursos
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════
echo.

set /p input=:
if /i %input% == A goto AD
if /i %input% == 1 goto d2
if /i %input% == 2 goto d4
if /i %input% == 3 goto d5
if /i %input% == 4 goto d6
if /i %input% == 5 goto d7
if /i %input% == 6 goto d9
if /i %input% == 7 goto d10
if /i %input% == 8 goto d11
if /i %input% == 9 goto d12
if /i %input% == 10 goto d13
if /i %input% == 11 goto d_fax
if /i %input% == 12 goto d_wmp
if /i %input% == 13 goto d_hyperv
if /i %input% == 14 set "ART_DX=g:win" & goto dx_run
if /i %input% == 15 set "ART_DX=store-au" & goto dx_run
if /i %input% == 16 set "ART_DX=default0" & goto dx_run
if /i %input% == 17 set "ART_DX=brave" & goto dx_run
if /i %input% == 18 set "ART_DX=edge-pol" & goto dx_run
if /i %input% == 19 set "ART_DX=g:webexp" & goto dx_run
if /i %input% == 20 set "ART_DX=g:third" & goto dx_run
if /i %input% == 21 set "ART_DX=g:media" & goto dx_run
if /i %input% == 22 set "ART_DX=store" & goto dx_run
if /i %input% == 23 set "ART_DX=edge" & goto dx_run
if /i %input% == 24 set "ART_DX=vscode" & goto dx_run
if /i %input% == 25 set "ART_DX=maps" & goto dx_run
if /i %input% == 26 set "ART_DX=xbox" & goto dx_run
if /i %input% == M cls & goto menu
if /i %input% == R cls & goto debloat_revert
) ELSE (
echo Entrada invalida & goto MisspellRedirect9

:MisspellRedirect9
cls
echo Erro de digitacao detectado
timeout 2
goto RedirectMenu9

:RedirectMenu9
goto :11

:AD
cls
chcp 437 >nul 2>&1
powershell "&  {Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show('Isso aplicara todos os ajustes desta pagina. Deseja continuar?', 'ART Tweaking Utility', 'Ok', [System.Windows.Forms.MessageBoxIcon]::Information);}"
chcp 65001 >nul 2>&1
echo.
echo.
echo.
echo. 
echo.                                              %b%"═══════════════════════════════════════════════════════════════"
echo.                                                %w%  Pressione "S" para continuar, "N" para voltar
echo.                                              %b%"═══════════════════════════════════════════════════════════════"

set /p input=:
if /i %input% == Y goto :DA
if /i %input% == S goto :DA
if /i %input% == N cls & goto debloat
cls & goto debloat

:d11
call :art_log d11
cls
call :artps svc_apply
call :art_done
goto :11

:d12
cls
echo.
echo %w% Modo Jogo: pausa servicos pesados enquanto voce joga e retoma depois%b%
echo.
choice /c:PRM /n /m "   [P] Pausar   [R] Retomar   [M] Voltar  "
if errorlevel 3 cls & goto :11
if errorlevel 2 goto d12r
call :art_log d12
call :artps gm_on
call :art_done
goto :11

:d12r
call :artps gm_off
call :art_done
goto :11

:d13
call :art_log d13
cls
call :artps dvr_apply
call :art_done
goto :11

:d_fax
cls
echo.
echo %w% Remover Fax e Digitalizacao: o app Fax e Scanner do Windows deixa de funcionar%b%
echo.
choice /c:SN /n /m "   [S] Remover   [N] Voltar  "
if errorlevel 2 cls & goto :11
call :art_log d_fax
call :artps fax_off
call :art_done
goto :11

:d_wmp
cls
echo.
echo %w% Remover Windows Media Player: o player classico deixa de estar disponivel%b%
echo.
choice /c:SN /n /m "   [S] Remover   [N] Voltar  "
if errorlevel 2 cls & goto :11
call :art_log d_wmp
call :artps wmp_off
call :art_done
goto :11

:dx_run
cls
call :artps debloat_extra
set "ART_DX="
pause
goto :11

:d_hyperv
cls
echo.
echo %w% Desativar Hyper-V: maquinas virtuais do Hyper-V e o Windows Sandbox podem parar de funcionar%b%
echo.
choice /c:SN /n /m "   [S] Desativar   [N] Voltar  "
if errorlevel 2 cls & goto :11
call :art_log d_hyperv
call :artps hyperv_off
call :art_done
goto :11

:d2
call :art_log d2
echo %w% - Desativando Telemetria pelo Agendador de Tarefas %b%
schtasks /end /tn "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Customer Experience Improvement Program\BthSQM" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\BthSQM" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Customer Experience Improvement Program\KernelCeipTask" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\KernelCeipTask" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Customer Experience Improvement Program\Uploader" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\Uploader" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Application Experience\ProgramDataUpdater" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\ProgramDataUpdater" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Application Experience\StartupAppTask" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\StartupAppTask" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticResolver" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticResolver" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Power Efficiency Diagnostics\AnalyzeSystem" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Power Efficiency Diagnostics\AnalyzeSystem" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Shell\FamilySafetyMonitor" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Shell\FamilySafetyMonitor" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Shell\FamilySafetyRefresh" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Shell\FamilySafetyRefresh" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Shell\FamilySafetyUpload" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Shell\FamilySafetyUpload" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Autochk\Proxy" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Autochk\Proxy" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Maintenance\WinSAT" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Maintenance\WinSAT" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Application Experience\AitAgent" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\AitAgent" /Disable >nul 2>&1
::O perfil Escritorio mantem os relatorios de erro
if not "!ART_RECO!!PROFILE!"=="1office" (
    schtasks /end /tn "\Microsoft\Windows\Windows Error Reporting\QueueReporting" >nul 2>&1
    schtasks /change /tn "\Microsoft\Windows\Windows Error Reporting\QueueReporting" /Disable >nul 2>&1
)
schtasks /end /tn "\Microsoft\Windows\CloudExperienceHost\CreateObjectTask" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\CloudExperienceHost\CreateObjectTask" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\DiskFootprint\Diagnostics" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\DiskFootprint\Diagnostics" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\PI\Sqm-Tasks" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\PI\Sqm-Tasks" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\NetTrace\GatherNetworkInfo" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\NetTrace\GatherNetworkInfo" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\AppID\SmartScreenSpecific" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\AppID\SmartScreenSpecific" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Office\OfficeTelemetryAgentFallBack2016" >nul 2>&1
schtasks /change /tn "\Microsoft\Office\OfficeTelemetryAgentFallBack2016" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Office\OfficeTelemetryAgentLogOn2016" >nul 2>&1
schtasks /change /tn "\Microsoft\Office\OfficeTelemetryAgentLogOn2016" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Office\OfficeTelemetryAgentLogOn" >nul 2>&1
schtasks /change /TN "\Microsoft\Office\OfficeTelemetryAgentLogOn" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Office\Office 15 Subscription Heartbeat" >nul 2>&1
schtasks /change /TN "\Microsoft\Office\Office 15 Subscription Heartbeat" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Device Information\Device" >nul 2>&1
schtasks /change /TN "\Microsoft\Windows\Device Information\Device" /Disable >nul 2>&1
timeout /t 1 /nobreak > NUL
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.
if not defined ART_RECO pause > nul
cls

goto :debloat
:d9
call :art_log d9
echo %w% - Desativando Autologgers%b%
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\AppModel" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\AppModel" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Cellcore" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Cellcore" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Circular Kernel Context Logger" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Circular Kernel Context Logger" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\CloudExperienceHostOobe" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\CloudExperienceHostOobe" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DataMarket" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DataMarket" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DefenderApiLogger" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DefenderApiLogger" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DefenderAuditLogger" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DefenderAuditLogger" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DiagLog" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DiagLog" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\HolographicDevice" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\HolographicDevice" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\iclsClient" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\iclsClient" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\iclsProxy" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\iclsProxy" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\LwtNetLog" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\LwtNetLog" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Mellanox-Kernel" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Mellanox-Kernel" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Microsoft-Windows-AssignedAccess-Trace" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Microsoft-Windows-AssignedAccess-Trace" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Microsoft-Windows-Setup" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Microsoft-Windows-Setup" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\NBSMBLOGGER" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\NBSMBLOGGER" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\PEAuthLog" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\PEAuthLog" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\RdrLog" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\RdrLog" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\ReadyBoot" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\ReadyBoot" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SetupPlatform" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SetupPlatform" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SetupPlatformTel" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SetupPlatformTel" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SocketHeciServer" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SocketHeciServer" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SpoolerLogger" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SpoolerLogger" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SQMLogger" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SQMLogger" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\TCPIPLOGGER" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\TCPIPLOGGER" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\TileStore" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\TileStore" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Tpm" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Tpm" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\TPMProvisioningService" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\TPMProvisioningService" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\UBPM" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\UBPM" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WdiContextLog" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WdiContextLog" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WFP-IPsec Trace" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WFP-IPsec Trace" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiDriverIHVSession" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiDriverIHVSession" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiDriverIHVSessionRepro" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiDriverIHVSessionRepro" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiSession" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiSession" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WinPhoneCritical" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WinPhoneCritical" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\WUDF" /v "LogEnable" /t REG_DWORD /d "0" /f  
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\WUDF" /v "LogLevel" /t REG_DWORD /d "0" /f  
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableThirdPartySuggestions" /t REG_DWORD /d "1" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "1" /f 
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Lsa\Credssp" /v "DebugLogLevel" /t REG_DWORD /d "0" /f 
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.
if not defined ART_RECO pause > nul
cls
goto :debloat

:DA
call :art_log DA
call :artps svc_apply
call :artps dvr_apply
::1

echo %w% - Desativando Telemetria pelo Agendador de Tarefas %b%
schtasks /end /tn "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Application Experience\ProgramDataUpdater" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\ProgramDataUpdater" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Application Experience\StartupAppTask" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\StartupAppTask" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticResolver" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticResolver" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Power Efficiency Diagnostics\AnalyzeSystem" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Power Efficiency Diagnostics\AnalyzeSystem" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Shell\FamilySafetyMonitor" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Shell\FamilySafetyMonitor" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Shell\FamilySafetyRefresh" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Shell\FamilySafetyRefresh" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Shell\FamilySafetyUpload" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Shell\FamilySafetyUpload" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Autochk\Proxy" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Autochk\Proxy" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Maintenance\WinSAT" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Maintenance\WinSAT" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Application Experience\AitAgent" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\AitAgent" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Windows Error Reporting\QueueReporting" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Windows Error Reporting\QueueReporting" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\CloudExperienceHost\CreateObjectTask" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\CloudExperienceHost\CreateObjectTask" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\DiskFootprint\Diagnostics" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\DiskFootprint\Diagnostics" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\PI\Sqm-Tasks" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\PI\Sqm-Tasks" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\NetTrace\GatherNetworkInfo" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\NetTrace\GatherNetworkInfo" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\AppID\SmartScreenSpecific" >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\AppID\SmartScreenSpecific" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Office\OfficeTelemetryAgentFallBack2016" >nul 2>&1
schtasks /change /tn "\Microsoft\Office\OfficeTelemetryAgentFallBack2016" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Office\OfficeTelemetryAgentLogOn2016" >nul 2>&1
schtasks /change /tn "\Microsoft\Office\OfficeTelemetryAgentLogOn2016" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Office\OfficeTelemetryAgentLogOn" >nul 2>&1
schtasks /change /TN "\Microsoft\Office\OfficeTelemetryAgentLogOn" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Office\Office 15 Subscription Heartbeat" >nul 2>&1
schtasks /change /TN "\Microsoft\Office\Office 15 Subscription Heartbeat" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Device Information\Device" >nul 2>&1
schtasks /change /TN "\Microsoft\Windows\Device Information\Device" /Disable >nul 2>&1
timeout /t 1 /nobreak > NUL

echo %w% - Desativando Autologgers%b%
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\AppModel" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\AppModel" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Cellcore" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Cellcore" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Circular Kernel Context Logger" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Circular Kernel Context Logger" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\CloudExperienceHostOobe" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\CloudExperienceHostOobe" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DataMarket" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DataMarket" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DefenderApiLogger" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DefenderApiLogger" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DefenderAuditLogger" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DefenderAuditLogger" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DiagLog" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DiagLog" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\HolographicDevice" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\HolographicDevice" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\iclsClient" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\iclsClient" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\iclsProxy" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\iclsProxy" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\LwtNetLog" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\LwtNetLog" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Mellanox-Kernel" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Mellanox-Kernel" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Microsoft-Windows-AssignedAccess-Trace" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Microsoft-Windows-AssignedAccess-Trace" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Microsoft-Windows-Setup" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Microsoft-Windows-Setup" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\NBSMBLOGGER" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\NBSMBLOGGER" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\PEAuthLog" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\PEAuthLog" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\RdrLog" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\RdrLog" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\ReadyBoot" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\ReadyBoot" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SetupPlatform" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SetupPlatform" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SetupPlatformTel" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SetupPlatformTel" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SocketHeciServer" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SocketHeciServer" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SpoolerLogger" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SpoolerLogger" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SQMLogger" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SQMLogger" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\TCPIPLOGGER" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\TCPIPLOGGER" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\TileStore" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\TileStore" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Tpm" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Tpm" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\TPMProvisioningService" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\TPMProvisioningService" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\UBPM" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\UBPM" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WdiContextLog" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WdiContextLog" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WFP-IPsec Trace" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WFP-IPsec Trace" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiDriverIHVSession" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiDriverIHVSession" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiDriverIHVSessionRepro" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiDriverIHVSessionRepro" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiSession" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiSession" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WinPhoneCritical" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WinPhoneCritical" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\WUDF" /v "LogEnable" /t REG_DWORD /d "0" /f  
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\WUDF" /v "LogLevel" /t REG_DWORD /d "0" /f  
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableThirdPartySuggestions" /t REG_DWORD /d "1" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "1" /f 
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Lsa\Credssp" /v "DebugLogLevel" /t REG_DWORD /d "0" /f 

echo %w% - Desativando Programa de Melhoria da Experiencia do Cliente%b%
schtasks /end /tn "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" > nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Customer Experience Improvement Program\BthSQM" > nul 2>&1 
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\BthSQM" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Customer Experience Improvement Program\KernelCeipTask" > nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\KernelCeipTask" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" > nul 2>&1 
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Customer Experience Improvement Program\Uploader" > nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\Uploader" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" > nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Application Experience\ProgramDataUpdater" > nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\ProgramDataUpdater" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Application Experience\StartupAppTask" > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Shell\FamilySafetyMonitor" > nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Shell\FamilySafetyMonitor" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Shell\FamilySafetyRefresh" > nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Shell\FamilySafetyRefresh" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Shell\FamilySafetyUpload" > nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Shell\FamilySafetyUpload" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Maintenance\WinSAT" > nul 2>&1

::2
echo %w% - Desativando Servicos de Impressao e Mapas  %b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\Spooler" /v "Start" /t REG_DWORD /d "4" /f
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\PrintNotify" /v "Start" /t REG_DWORD /d "4" /f
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\MapsBroker" /v "Start" /t REG_DWORD /d "4" /f

::3
echo %w% - Desativando Telemetria do Office  %b%
Reg.exe add "HKCU\Software\Microsoft\Office\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Common" /v "sendcustomerdata" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Common\Feedback" /v "Enabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Common\Feedback" /v "includescreenshot" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Outlook\Options\Mail" /v "EnableLogging" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Word\Options" /v "EnableLogging" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\Common\ClientTelemetry" /v "SendTelemetry" /t REG_DWORD /d "3" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Common" /v "qmEnable" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Common" /v "updatereliabilitydata" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Common\General" /v "shownfirstrunoptin" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Common\General" /v "skydrivesigninoption" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Common\ptwatson" /v "ptwoptin" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Firstrun" /v "Disablemovie" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM" /v "Enablelogging" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM" /v "EnableUpload" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM" /v "EnableFileObfuscation" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "accesssolution" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "olksolution" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "onenotesolution" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "pptsolution" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "projectsolution" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "publishersolution" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "visiosolution" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "wdsolution" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "xlsolution" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "agave" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "appaddins" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "comaddins" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "documentfiles" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "templatefiles" /t REG_DWORD /d "1" /f

::7
call :artps apps_remove

::8
echo %w% - Desativando Servicos e Recursos Relacionados a Cortana%b%
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCloudSearch" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortanaAboveLock" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowSearchToUseLocation" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWeb" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWebOverMeteredConnections" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f 


chcp 437 >nul 
timeout /t 1 /nobreak > NUL
echo %w% - Desinstalando Cortana%b%
Powershell -Command "Get-appxpackage -allusers *Microsoft.549981C3F5F10* | Remove-AppxPackage" 
timeout /t 1 /nobreak > NUL
chcp 65001 >nul 

echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :menu



:d6 
call :art_log d6
cls
echo %w% - Desativando Servicos de Impressao e Mapas  %b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\Spooler" /v "Start" /t REG_DWORD /d "4" /f
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\PrintNotify" /v "Start" /t REG_DWORD /d "4" /f
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\MapsBroker" /v "Start" /t REG_DWORD /d "4" /f
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :debloat

:d5
call :art_log d5
cls
echo %w% - Desativando Telemetria do Office  %b%
Reg.exe add "HKCU\Software\Microsoft\Office\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Common" /v "sendcustomerdata" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Common\Feedback" /v "Enabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Common\Feedback" /v "includescreenshot" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Outlook\Options\Mail" /v "EnableLogging" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Word\Options" /v "EnableLogging" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\Common\ClientTelemetry" /v "SendTelemetry" /t REG_DWORD /d "3" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Common" /v "qmEnable" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Common" /v "updatereliabilitydata" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Common\General" /v "shownfirstrunoptin" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Common\General" /v "skydrivesigninoption" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Common\ptwatson" /v "ptwoptin" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\Firstrun" /v "Disablemovie" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM" /v "Enablelogging" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM" /v "EnableUpload" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM" /v "EnableFileObfuscation" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "accesssolution" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "olksolution" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "onenotesolution" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "pptsolution" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "projectsolution" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "publishersolution" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "visiosolution" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "wdsolution" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "xlsolution" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "agave" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "appaddins" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "comaddins" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "documentfiles" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "templatefiles" /t REG_DWORD /d "1" /f
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :debloat

:w8
call :art_log w8
cls
call :win_snap sync
echo %w% - Desativando Sincronizacao de Configuracoes%b%
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Accessibility" /v "Enabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\AppSync" /v "Enabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\BrowserSettings" /v "Enabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Credentials" /v "Enabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\DesktopTheme" /v "Enabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Language" /v "Enabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\PackageState" /v "Enabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Personalization" /v "Enabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\StartLayout" /v "Enabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Windows" /v "Enabled" /t REG_DWORD /d "0" /f 
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :windows

:w7
call :art_log w7
call :win_snap erros
echo %w% - Desativando Relatorio de Erros do Windows%b%
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "DoReport" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "LoggingDisabled" /t REG_DWORD /d "1" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\PCHealth\ErrorReporting" /v "DoReport" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f 
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :windows

:w9
call :art_log w9
call :win_snap diag
echo %w% - Desativando Servicos de Diagnostico%b%
sc stop DiagTrack > nul 2>&1
sc config DiagTrack start= Disabled > nul 2>&1
sc stop dmwappushservice > nul 2>&1
sc config dmwappushservice start= Disabled > nul 2>&1
sc stop diagnosticshub.standardcollector.service > nul 2>&1
sc config diagnosticshub.standardcollector.service start= Disabled > nul 2>&1
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :windows

:w2
call :art_log w2
cls
call :win_snap notif
echo %w% - Desativando Notificacoes%b%
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\PushNotifications" /v "ToastEnabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v "NOC_GLOBAL_SETTING_ALLOW_NOTIFICATION_SOUND" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v "NOC_GLOBAL_SETTING_ALLOW_CRITICAL_TOASTS_ABOVE_LOCK" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\QuietHours" /v "Enabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\windows.immersivecontrolpanel_cw5n1h2txyewy!microsoft.windows.immersivecontrolpanel" /v "Enabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.AutoPlay" /v "Enabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.LowDisk" /v "Enabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.Print.Notification" /v "Enabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.WiFiNetworkManager" /v "Enabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableNotificationCenter" /t REG_DWORD /d "1" /f
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :windows

:d7
call :art_log d7
cls
echo %w% - Desativando Cortana%b%
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCloudSearch" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortanaAboveLock" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowSearchToUseLocation" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWeb" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWebOverMeteredConnections" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f 


chcp 437 >nul 
timeout /t 1 /nobreak > NUL
Powershell -Command "Get-appxpackage -allusers *Microsoft.549981C3F5F10* | Remove-AppxPackage" 
timeout /t 1 /nobreak > NUL
chcp 65001 >nul 
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :debloat

:w3
call :art_log w3
cls 

call :vfx_apply
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :windows

::Subrotina: aplica direto os efeitos visuais em Personalizar, sem abrir a janela Opcoes de Desempenho
::Desmarcados: caixas de combinacao, animacoes da barra de tarefas, controles e janelas, itens de menu, dicas, menus,
::Peek, retangulo de selecao translucido, sombras sob janelas e mouse, rolagem suave, miniaturas salvas da barra
::Marcados: conteudo da janela ao arrastar, miniaturas em vez de icones, fontes suaves, sombras nos rotulos de icones
:vfx_apply
echo %w% - Aplicando efeitos visuais personalizados%b%
call :artps vfx_apply
echo %w% - Alguns efeitos so aparecem apos sair e entrar na conta ou reiniciar o Explorer%b%
exit /b

:d10
call :art_log d10
cls
echo %w% - Desativando Programa de Melhoria da Experiencia do Cliente%b%
schtasks /end /tn "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" > nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Customer Experience Improvement Program\BthSQM" > nul 2>&1 
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\BthSQM" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Customer Experience Improvement Program\KernelCeipTask" > nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\KernelCeipTask" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" > nul 2>&1 
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Customer Experience Improvement Program\Uploader" > nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\Uploader" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" > nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Application Experience\ProgramDataUpdater" > nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\ProgramDataUpdater" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Application Experience\StartupAppTask" > nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\StartupAppTask" /Disable >nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Shell\FamilySafetyMonitor" > nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Shell\FamilySafetyMonitor" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Shell\FamilySafetyRefresh" > nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Shell\FamilySafetyRefresh" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Shell\FamilySafetyUpload" > nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Shell\FamilySafetyUpload" /Disable > nul 2>&1
schtasks /end /tn "\Microsoft\Windows\Maintenance\WinSAT" > nul 2>&1
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :debloat

:w16
call :art_log w16
call :win_snap feed
echo %w% - Desativando Feed de Atividades%b%
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds" /v "EnableFeeds" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft" /v "AllowNewsAndInterests" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableActivityFeed" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :windows

:w15
call :art_log w15
call :win_snap popup
echo %w% - Desativando Pop-ups, baloes de dica e mais%b%
Reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "DisallowShaking" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "EnableBalloonTips" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowSyncProviderNotifications" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userNotificationListener" /v "Value" /t REG_SZ /d "Deny" /f
Reg.exe add "HKLM\Software\Policies\Microsoft\Windows\AdvertisingInfo" /v "DisabledByGroupPolicy" /t REG_DWORD /d "1" /f
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :windows


:w11
call :art_log w11
call :win_snap exp
echo %w% - Desativando Experimentos do Windows Insider%b%
Reg.exe add "HKLM\SOFTWARE\Microsoft\PolicyManager\current\device\System" /v "AllowExperimentation" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Microsoft\PolicyManager\default\System\AllowExperimentation" /v "value" /t REG_DWORD /d "0" /f 

echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :windows



:d4
call :art_log d4
cls
call :artps apps_remove

chcp 65001 > nul
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.
if not defined ART_RECO pause > nul
cls
goto :debloat



:debloat_revert
chcp 65001 >nul 2>&1
echo.
echo.
echo.                                             %p%█████████╗░    ██████████╗   █████████╗░   ██╗░░░░░░░   ░███████╗░   ░███████╗░   ███████████╗
echo.                                             %p%██╔═════██╗    ██╔═══════╝   ██╔═════██╗   ██║░░░░░░░   ██╔════██╗   ██╔════██╗   ╚════██╔═══╝
echo.                                             %p%██║░░░░░██║    ████████╗░░   █████████╦╝   ██║░░░░░░░   ██║░░░░██║   █████████║   ░░░░░██║░░░░
echo.                                             %p%██║░░░░░██║    ██╔═════╝░░   ██╔═════██╗   ██║░░░░░░░   ██║░░░░██║   ██╔════██║   ░░░░░██║░░░░
echo.                                             %p%█████████╔╝    ██████████╗   █████████╦╝   █████████╗   ╚███████╔╝   ██║░░░░██║   ░░░░░██║░░░░
echo.                                             %p%╚════════╝░    ╚═════════╝   ╚════════╝░   ╚════════╝   ░╚══════╝░   ╚═╝░░░░╚═╝   ░░░░░╚═╝░░░░
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                        %p%[%w%A%p%]%w% Reverter tudo
echo.
echo.                                                        %p%[%w%1%p%]%w% Reativar Telemetria                   %p%[%w%2%p%]%w% Reinstalar Apps Removidos
echo.
echo.                                                        %p%[%w%3%p%]%w% Reativar Telem. Office                %p%[%w%4%p%]%w% Reativar Impressao e Mapas
echo.
echo.                                                        %p%[%w%5%p%]%w% Restaurar Pesquisa/Cortana            %p%[%w%6%p%]%w% Restaurar Autologgers
echo.
echo.                                                        %p%[%w%7%p%]%w% Reativar Programa de Experiencia       %p%[%w%8%p%]%w% Reativar Servicos Otimizados
echo.
echo.                                                        %p%[%w%9%p%]%w% Retomar Servicos do Modo Jogo
echo.
echo.                                                        %p%[%w%10%p%]%w% Reativar Game DVR e Game Bar
echo.
echo.                                                        %p%[%w%11%p%]%w% Reinstalar Fax e Digitalizacao        %p%[%w%12%p%]%w% Reinstalar Windows Media Player
echo.
echo.                                                        %p%[%w%13%p%]%w% Reativar Hyper-V
echo.                                                        %p%[%w%15%p%]%w% Restaurar update da Store
echo.                                                        %p%[%w%17%p%]%w% Reverter debloat do Brave
echo.                                                        %p%[%w%18%p%]%w% Reverter debloat do Edge
echo.                                                        %p%[%w%24%p%]%w% Restaurar Telemetria do VS Code
echo.                                                        %p%[%w%25%p%]%w% Restaurar Download de Mapas
echo.                                                        %p%[%w%26%p%]%w% Reinstalar Apps do Xbox
echo.
echo.
echo.                                                        %p%[%w%M%p%]%w% Voltar ao Debloat
echo.
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════
echo.                                                        %w%Cada item aqui desfaz o que o item de mesmo numero da pagina Debloat fez
echo.                                                           %w%Apps removidos so voltam se a Microsoft Store ainda tiver o pacote
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════
echo.
set "input="
set /p input=:
if /i "!input!"=="A" goto rvd_all
if "!input!"=="1" call :art_log -d2 & call :rvd_tasks & goto rvd_done
if "!input!"=="2" call :art_log -d4 & call :rvd_apps & goto rvd_done
if "!input!"=="3" call :art_log -d5 & call :rvd_office & goto rvd_done
if "!input!"=="4" call :art_log -d6 & call :rvd_print & goto rvd_done
if "!input!"=="5" call :art_log -d7 & call :rvd_cortana & goto rvd_done
if "!input!"=="6" call :art_log -d9 & call :rvd_autolog & goto rvd_done
if "!input!"=="7" call :art_log -d10 & call :rvd_exp & goto rvd_done
if "!input!"=="8" call :art_log -d11 & call :rvd_svc & goto rvd_done
if "!input!"=="9" call :art_log -d12 & call :art_log -reco_gm & call :rvd_gm & goto rvd_done
if "!input!"=="10" call :art_log -d13 & call :rvd_dvr & goto rvd_done
if "!input!"=="11" call :art_log -d_fax & call :rvd_fax & goto rvd_done
if "!input!"=="12" call :art_log -d_wmp & call :rvd_wmp & goto rvd_done
if "!input!"=="13" call :art_log -d_hyperv & call :rvd_hyperv & goto rvd_done
if "!input!"=="15" set "ART_DX=rev:store-au" & call :artps debloat_extra & set "ART_DX=" & goto rvd_done
if "!input!"=="17" set "ART_DX=rev:brave" & call :artps debloat_extra & set "ART_DX=" & goto rvd_done
if "!input!"=="18" set "ART_DX=rev:edge-pol" & call :artps debloat_extra & set "ART_DX=" & goto rvd_done
if "!input!"=="24" set "ART_DX=rev:vscode" & call :artps debloat_extra & set "ART_DX=" & goto rvd_done
if "!input!"=="25" set "ART_DX=rev:maps" & call :artps debloat_extra & set "ART_DX=" & goto rvd_done
if "!input!"=="26" set "ART_DX=rev:xbox" & call :artps debloat_extra & set "ART_DX=" & goto rvd_done
if /i "!input!"=="M" cls & goto debloat
echo Entrada invalida
timeout /t 1 /nobreak >nul
goto debloat_revert

:rvd_all
call :art_log -d2
call :art_log -d4
call :art_log -d5
call :art_log -d6
call :art_log -d7
call :art_log -d9
call :art_log -d10
call :art_log -d11
call :art_log -d12
call :art_log -reco_gm
call :art_log -d13
call :art_log -d_fax
call :art_log -d_wmp
call :art_log -d_hyperv
call :art_log -DA
call :rvd_tasks
call :rvd_apps
call :rvd_office
call :rvd_print
call :rvd_cortana
call :rvd_autolog
call :rvd_exp
call :rvd_svc
call :rvd_gm
call :rvd_dvr
call :rvd_fax
call :rvd_wmp
call :rvd_hyperv
set "ART_DX=rev:all"
call :artps debloat_extra
set "ART_DX="

:rvd_done
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.
if not defined ART_RECO pause > nul
cls
goto debloat_revert

:rvd_dvr
call :artps dvr_revert
exit /b

::Reverte Fax e Digitalizacao (opcao 11)
:rvd_fax
call :artps fax_on
exit /b

::Reverte Windows Media Player (opcao 12)
:rvd_wmp
call :artps wmp_on
exit /b

::Reverte Hyper-V (opcao 13): reativa somente o que o ART desativou
:rvd_hyperv
call :artps hyperv_on
exit /b

:rvd_svc
call :artps svc_revert
exit /b

:rvd_gm
call :artps gm_off
exit /b

::Reverte Telemetria (opcao 1): reativa todas as tarefas agendadas que o Debloat desativou
:rvd_tasks
echo %w% - Reativando tarefas agendadas de telemetria e diagnostico%b%
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\BthSQM" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\KernelCeipTask" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\Uploader" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\ProgramDataUpdater" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\StartupAppTask" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticResolver" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Power Efficiency Diagnostics\AnalyzeSystem" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Shell\FamilySafetyMonitor" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Shell\FamilySafetyRefresh" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Shell\FamilySafetyUpload" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Autochk\Proxy" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Maintenance\WinSAT" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\AitAgent" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Windows Error Reporting\QueueReporting" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\CloudExperienceHost\CreateObjectTask" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\DiskFootprint\Diagnostics" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\PI\Sqm-Tasks" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\NetTrace\GatherNetworkInfo" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\AppID\SmartScreenSpecific" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Office\OfficeTelemetryAgentFallBack2016" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Office\OfficeTelemetryAgentLogOn2016" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Office\OfficeTelemetryAgentLogOn" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Office\Office 15 Subscription Heartbeat" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Device Information\Device" /Enable >nul 2>&1
exit /b

::Reverte Apps Inuteis (opcao 2): registra de novo os apps que ainda existem no disco
:rvd_apps
echo %w% - Reinstalando apps padrao do Windows, pode levar alguns minutos%b%
chcp 437 > nul
powershell -NoProfile -Command "Get-AppxPackage -AllUsers | ForEach-Object { if ($_.InstallLocation) { $m = Join-Path $_.InstallLocation 'AppxManifest.xml'; if (Test-Path $m) { Add-AppxPackage -DisableDevelopmentMode -Register $m -ErrorAction SilentlyContinue } } }" >nul 2>&1
chcp 65001 > nul
echo %w% - Apps cujos arquivos foram apagados pelo Debloat nao voltam por aqui, reinstale pela Microsoft Store%b%
exit /b

::Reverte Telemetria do Office (opcao 3): apaga os valores criados, o padrao do Office e nao ter nenhum deles
:rvd_office
echo %w% - Restaurando telemetria padrao do Office%b%
Reg.exe delete "HKCU\Software\Microsoft\Office\Common\ClientTelemetry" /v "DisableTelemetry" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Microsoft\Office\16.0\Common" /v "sendcustomerdata" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Microsoft\Office\16.0\Common\Feedback" /v "Enabled" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Microsoft\Office\16.0\Common\Feedback" /v "includescreenshot" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Microsoft\Office\16.0\Outlook\Options\Mail" /v "EnableLogging" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Microsoft\Office\16.0\Word\Options" /v "EnableLogging" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Microsoft\Office\Common\ClientTelemetry" /v "SendTelemetry" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Microsoft\Office\16.0\Common" /v "qmEnable" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Microsoft\Office\16.0\Common" /v "updatereliabilitydata" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Microsoft\Office\16.0\Common\General" /v "shownfirstrunoptin" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Microsoft\Office\16.0\Common\General" /v "skydrivesigninoption" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Microsoft\Office\16.0\Common\ptwatson" /v "ptwoptin" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Microsoft\Office\16.0\Firstrun" /v "Disablemovie" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Microsoft\Office\16.0\OSM" /v "Enablelogging" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Microsoft\Office\16.0\OSM" /v "EnableUpload" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Microsoft\Office\16.0\OSM" /v "EnableFileObfuscation" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /f >nul 2>&1
exit /b

::Reverte Impressao e Mapas (opcao 4): Spooler automatico, PrintNotify manual, MapsBroker automatico atrasado (padroes do Windows)
:rvd_print
echo %w% - Reativando Servicos de Impressao e Mapas%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\Spooler" /v "Start" /t REG_DWORD /d "2" /f >nul 2>&1
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\PrintNotify" /v "Start" /t REG_DWORD /d "3" /f >nul 2>&1
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\MapsBroker" /v "Start" /t REG_DWORD /d "2" /f >nul 2>&1
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\MapsBroker" /v "DelayedAutostart" /t REG_DWORD /d "1" /f >nul 2>&1
sc start Spooler >nul 2>&1
exit /b

::Reverte Cortana (opcao 5): remove as politicas de pesquisa e tenta registrar o app de novo
:rvd_cortana
echo %w% - Restaurando Pesquisa do Windows e Cortana%b%
Reg.exe delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /f >nul 2>&1
Reg.exe delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCloudSearch" /f >nul 2>&1
Reg.exe delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortanaAboveLock" /f >nul 2>&1
Reg.exe delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowSearchToUseLocation" /f >nul 2>&1
Reg.exe delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWeb" /f >nul 2>&1
Reg.exe delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWebOverMeteredConnections" /f >nul 2>&1
Reg.exe delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /f >nul 2>&1
chcp 437 > nul
powershell -NoProfile -Command "Get-AppxPackage -AllUsers *Microsoft.549981C3F5F10* | ForEach-Object { if ($_.InstallLocation) { Add-AppxPackage -DisableDevelopmentMode -Register (Join-Path $_.InstallLocation 'AppxManifest.xml') -ErrorAction SilentlyContinue } }" >nul 2>&1
chcp 65001 > nul
echo %w% - A Cortana foi descontinuada pela Microsoft, se o app foi removido ele nao volta, so as configuracoes de pesquisa%b%
exit /b

::Reverte Autologgers (opcao 6): Start=1 so nos que existem, sem criar chaves novas, mais os ajustes extras da opcao
:rvd_autolog
echo %w% - Restaurando Autologgers e ajustes extras%b%
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\AppModel" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\AppModel" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Cellcore" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Cellcore" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Circular Kernel Context Logger" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Circular Kernel Context Logger" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\CloudExperienceHostOobe" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\CloudExperienceHostOobe" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DataMarket" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DataMarket" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DefenderApiLogger" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DefenderApiLogger" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DefenderAuditLogger" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DefenderAuditLogger" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DiagLog" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DiagLog" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\HolographicDevice" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\HolographicDevice" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\iclsClient" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\iclsClient" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\iclsProxy" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\iclsProxy" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\LwtNetLog" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\LwtNetLog" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Mellanox-Kernel" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Mellanox-Kernel" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Microsoft-Windows-AssignedAccess-Trace" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Microsoft-Windows-AssignedAccess-Trace" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Microsoft-Windows-Setup" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Microsoft-Windows-Setup" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\NBSMBLOGGER" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\NBSMBLOGGER" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\PEAuthLog" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\PEAuthLog" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\RdrLog" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\RdrLog" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\ReadyBoot" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\ReadyBoot" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SetupPlatform" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SetupPlatform" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SetupPlatformTel" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SetupPlatformTel" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SocketHeciServer" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SocketHeciServer" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SpoolerLogger" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SpoolerLogger" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SQMLogger" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SQMLogger" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\TCPIPLOGGER" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\TCPIPLOGGER" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\TileStore" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\TileStore" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Tpm" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Tpm" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\TPMProvisioningService" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\TPMProvisioningService" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\UBPM" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\UBPM" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WdiContextLog" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WdiContextLog" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WFP-IPsec Trace" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WFP-IPsec Trace" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiDriverIHVSession" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiDriverIHVSession" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiDriverIHVSessionRepro" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiDriverIHVSessionRepro" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiSession" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiSession" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WinPhoneCritical" >nul 2>&1 && Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WinPhoneCritical" /v "Start" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\WUDF" /v "LogEnable" /f >nul 2>&1
Reg.exe delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\WUDF" /v "LogLevel" /f >nul 2>&1
Reg.exe delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableThirdPartySuggestions" /f >nul 2>&1
Reg.exe delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /f >nul 2>&1
Reg.exe delete "HKLM\SYSTEM\CurrentControlSet\Control\Lsa\Credssp" /v "DebugLogLevel" /f >nul 2>&1
exit /b

::Reverte Programa de Experiencia (opcao 7): reativa as tarefas CEIP, Compatibilidade e Family Safety
:rvd_exp
echo %w% - Reativando Programa de Melhoria da Experiencia do Cliente%b%
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\BthSQM" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\KernelCeipTask" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Customer Experience Improvement Program\Uploader" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\ProgramDataUpdater" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Application Experience\StartupAppTask" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Shell\FamilySafetyMonitor" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Shell\FamilySafetyRefresh" /Enable >nul 2>&1
schtasks /change /tn "\Microsoft\Windows\Shell\FamilySafetyUpload" /Enable >nul 2>&1
exit /b

