:e
:revert
cls
echo.
echo.
echo.                                           %p%█████████╗░       ██████████╗       ██╗░░░██╗       ██████████╗       █████████╗░      ███████████╗
echo.                                           %p%██╔═════██╗       ██╔═══════╝       ██║░░░██║       ██╔═══════╝       ██╔═════██╗      ╚════██╔═══╝
echo.                                           %p%█████████╔╝       ████████╗░░       ╚██╗░██╔╝       ████████╗░░       █████████╔╝      ░░░░░██║░░░░
echo.                                           %p%██╔═════██╗       ██╔═════╝░░       ░╚████╔╝░       ██╔═════╝░░       ██╔═════██╗      ░░░░░██║░░░░
echo.                                           %p%██║░░░░░██║       ██████████╗       ░░╚██╔╝░░       ██████████╗       ██║░░░░░██║      ░░░░░██║░░░░
echo.                                           %p%╚═╝░░░░░╚═╝       ╚═════════╝       ░░░╚═╝░░░       ╚═════════╝       ╚═╝░░░░░╚═╝      ░░░░░╚═╝░░░░
echo.                                           %b%═══════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.                                                                    %w%Use estas opcoes para reverter certas otimizacoes
echo.
echo.
echo.                                               %p%[%w%1%p%]%w% Restaurar planos de energia padrao
echo.
echo.                                               %p%[%w%2%p%]%w% Reinstalar apps padrao do Windows
echo.
echo.                                               %p%[%w%3%p%]%w% Ativar Servicos XBOX
echo.
echo.                                               %p%[%w%4%p%]%w% Ativar GameDVR
echo.
echo.                                               %p%[%w%5%p%]%w% Ativar Notificacoes
echo.
echo.                                               %p%[%w%6%p%]%w% Ativar Bluetooth
echo.
echo.                                               %p%[%w%7%p%]%w% Ativar Inicializacao Rapida, Hibernacao e Sleep Study (nao recomendado, prejudica o PC)
echo.
echo.                                               %p%[%w%8%p%]%w% Ativar Power Throttling
echo.
echo.                                               %p%[%w%9%p%]%w% Ativar Manutencao
echo.
echo.                                               %p%[%w%10%p%]%w% Ativar Servicos de Impressao e Mapas
echo.
echo.                                               %p%[%w%11%p%]%w% Reverter Ajustes do Windows 11 (Copilot, Recall, Widgets, menu classico)
echo.
echo.                                               %p%[%w%12%p%]%w% Ativar SmartScreen do Windows
echo.
echo.                                               %p%[%w%13%p%]%w% Ativar Diagnosticos
echo.
echo.                                               %p%[%w%14%p%]%w% Ativar Relatorio de Erros
echo.
echo.                                               %p%[%w%15%p%]%w% Reverter todos os ajustes de energia
echo.
echo.                                               %p%[%w%16%p%]%w% Reativar Gerenciamento de Energia Ocioso do StorPort
echo.
echo.                                               %p%[%w%17%p%]%w% Reverter Ajustes de Rede (placa, Nagle, DNS, TCP, IPv4)
echo.
echo.                                               %p%[%w%18%p%]%w% Reverter Jogos e Tela (HAGS, MPO, tela cheia, perfis por jogo)
echo.
echo.                                               %p%[%w%19%p%]%w% Reverter Disco (cache de gravacao, StorPort, indexacao, defrag agendado, pasta Temp, Sensor)
echo.
echo.                                               %p%[%w%20%p%]%w% Reverter CPU (nucleos, resfriamento, boost, EPP, afinidade de interrupcoes, Defender)
echo.
echo.                                               %p%[%w%21%p%]%w% Reverter GPU integrada Intel (plano grafico, efeitos visuais, memoria de video)
echo.
echo.                                               %p%[%w%22%p%]%w% Reverter Interface do Windows (extensoes, Home e Galeria, barra, Iniciar, Snap)
echo.
echo.                                               %p%[%w%23%p%]%w% Reverter Windows Update (todos os ajustes)
echo.
echo.
echo.                                               %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                           %b%═══════════════════════════════════════════════════════════════════════════════════════════════════
echo.                                                      %W%Permite reverter varias configuracoes sem precisar de um ponto de restauracao
echo.                                                %W%O que nao estiver listado aqui pode ser desfeito em Backup / Restauracao, tecla P no menu
echo.                                                                                        principal
echo.                                           %b%═══════════════════════════════════════════════════════════════════════════════════════════════════
echo.
set /p input=:
if /i %input% == 1 goto r1
if /i %input% == 2 goto r2
if /i %input% == 3 goto r3
if /i %input% == 4 goto r4
if /i %input% == 5 goto r5
if /i %input% == 6 goto r6
if /i %input% == 7 goto r7
if /i %input% == 8 goto r8
if /i %input% == 9 goto r9
if /i %input% == 10 goto r10
if /i %input% == 11 goto r12
if /i %input% == 12 goto r13
if /i %input% == 13 goto r14
if /i %input% == 14 goto r15
if /i %input% == 15 goto r16
if /i %input% == 16 goto r_storport
if /i %input% == 17 goto r_net
if /i %input% == 18 goto r_game
if /i %input% == 19 goto r_disk
if /i %input% == 20 goto r_cpu
if /i %input% == 21 goto r_igpu
if /i %input% == 22 goto r_ui
if /i %input% == 23 goto r_wu
if /i %input% == M cls & goto menu

) ELSE (
echo Entrada invalida & goto MisspellRedirect10

:MisspellRedirect10
cls
echo Erro de digitacao detectado
timeout 2
goto RedirectMenu10


:RedirectMenu10
cls
goto :e

:r_net
call :art_log -net_do1
call :art_log -net_do2
call :art_log -net_do3
call :art_log -net_do4
cls
call :artps net_revert
call :art_done
goto :e

:r_game
call :art_log -g1
call :art_log -g2
call :art_log -g3
call :art_log -gm_apply
call :art_log -gm_prof
cls
call :artps game_revert
call :art_done
goto :e

:r_disk
call :art_log -s2
call :art_log -s3
call :art_log -s5
call :art_log -s6
call :art_log -s7
cls
call :artps disk_revert
call :art_done
goto :e

:r_ui
call :art_log -ui1
call :art_log -ui2
call :art_log -ui3
call :art_log -ui4
call :art_log -ui5
call :art_log -ui6
call :art_log -ui7
call :art_log -ui8
call :art_log -ui9
cls
call :artps ui_revert
call :restart_explorer
call :art_done
goto :e

:r_wu
call :art_log -wu:entrega
call :art_log -wu:limitada
call :art_log -wu:drivers
call :art_log -wu:seguranca
call :art_log -wu:pausa
call :art_log -wu:desativar
cls
set "ART_WU=all"
call :artps wu_revert
set "ART_WU="
call :art_done
goto :e

:r_igpu
call :art_log -gm_igpu
cls
call :artps igpu_revert
call :art_done
goto :e

:r_cpu
call :art_log -cpu1
call :art_log -cpu2
cls
call :artps cpu_revert_all
call :art_done
goto :e

:r_storport
call :art_log -s3
echo %w% - Restaurando Idle Power Management do StorPort ao padrao%b%
for /f "tokens=*" %%s in ('reg query "HKLM\SYSTEM\CurrentControlSet\Enum" /s /f "StorPort" ^| findstr /b "HKEY" ^| findstr /e "StorPort"') do Reg.exe delete "%%s" /v "EnableIdlePowerManagement" /f >nul 2>&1
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :E

:r16
echo %w% - Ativando Log de Energia + Telemetria de Energia%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power\EnergyEstimation\TaggedEnergy" /v "DisableTaggedEnergyLogging" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power\EnergyEstimation\TaggedEnergy" /v "TelemetryMaxApplication" /t REG_DWORD /d "1" /f 
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power\EnergyEstimation\TaggedEnergy" /v "TelemetryMaxTagPerApplication" /t REG_DWORD /d "1" /f 

echo %w%- Ativando Link State Power Management %b%
FOR /F "eol=E" %%a in ('REG QUERY "HKLM\System\CurrentControlSet\Services" /s "EnableHIPM"^| FINDSTR /V "EnableHIPM"') DO (
echo %w%- Ativando HIPM %b%
Reg.exe add "%%a" /v "EnableHIPM" /t REG_DWORD /d "1" /f  > nul 
echo %w%- Ativando DIPM %b%
Reg.exe add "%%a" /v "EnableDIPM" /t REG_DWORD /d "1" /f > nul 
echo %w%- Ativando HDD Parking %b%
Reg.exe add "%%a" /v "EnableHDDParking" /t REG_DWORD /d "1" /f > nul 
FOR /F "tokens=*" %%z IN ("%%a") DO (
SET STR=%%z
SET STR=!STR:HKLM\System\CurrentControlSet\Services\=!
) > nul 
)
	
echo %w% - Ativando GPU Energy Driver%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\GpuEnergyDrv" /v "Start" /t REG_DWORD /d "2" /f 

Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "EnergyEstimationEnabled" /t REG_DWORD /d "1" /f 

echo %w% - Ativando Power Throttling%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling" /v "PowerThrottlingOff" /t REG_DWORD /d "0" /f 

echo %w% - Ativando Inicializacao Rapida, Hibernacao e Sleep Study%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v "HiberbootEnabled" /t REG_DWORD /d "1" /f 
powercfg /h on
Reg.exe delete "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v "SleepStudyDisabled" /f >nul 2>&1
Reg.exe delete "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "SleepReliabilityDetailedDiagnostics" /f >nul 2>&1
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :E

:r15
echo %w% - Ativando Relatorio de Erros  %b%
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "DoReport" /t REG_DWORD /d "1" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "LoggingDisabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\PCHealth\ErrorReporting" /v "DoReport" /t REG_DWORD /d "1" /f 
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "0" /f 
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :e

:r14
echo %w% - Ativando Diagnosticos %b%
sc config DPS start= auto
sc config DiagTrack start= demand 
sc config dmwappushservice start= demand 
sc config diagnosticshub.standardcollector.service start= demand 
schtasks /change /tn "\Microsoft\Windows\Application Experience\StartupAppTask" /Enable
schtasks /change /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector" /Enable
schtasks /change /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticResolver" /Enable
schtasks /change /tn "\Microsoft\Windows\Power Efficiency Diagnostics\AnalyzeSystem" /Enable
Reg.exe add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesWithDiagnosticDataEnabled" /t REG_DWORD /d "1" /f
Reg.exe add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack" /v "ShowedToastAtLevel" /t REG_DWORD /d "0" /f
Reg.exe add "HKEY_CURRENT_USER\Software\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "1" /f
Reg.exe add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "UploadUserActivities" /t REG_DWORD /d "1" /f
Reg.exe add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "PublishUserActivities" /t REG_DWORD /d "1" /f
Reg.exe add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f
Reg.exe delete "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Attachments" /v "SaveZoneInformation" /f >nul 2>&1
Reg.exe add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Diagnostics\Performance" /v "DisablediagnosticTracing" /t REG_DWORD /d "0" /f >nul 2>&1 
Reg.exe add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WDI\{9c5a40da-b965-4fc3-8781-88dd50a6299d}" /v "ScenarioExecutionEnabled" /t REG_DWORD /d "1" /f
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :e

:r13
echo %w% - Ativando SmartScreen do Windows  %b%
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableSmartScreen" /t REG_DWORD /d "1" /f 
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "SmartScreenEnabled" /t REG_SZ /d "On" /f 
Reg.exe add "HKU\!USER_SID!\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "1" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableSmartScreen" /t REG_DWORD /d "1" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\MicrosoftEdge\PhishingFilter" /v "DontReportInfectionInformation" /t REG_DWORD /d "1" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\SmartScreen" /v "ConfigureAppInstallControlEnabled" /t REG_DWORD /d "1" /f
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :e


:r10
call :rvd_print
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :e

:r9
echo %w% - Ativando Manutencao %b%
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Schedule\Maintenance" /v "MaintenanceDisabled" /t REG_DWORD /d "0" /f 
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :e

:r8
echo %w% - Ativando Power Throttling%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling" /v "PowerThrottlingOff" /t REG_DWORD /d "0" /f 

echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :e

:r7
echo %w% - Ativando Inicializacao Rapida%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v "HiberbootEnabled" /t REG_DWORD /d "1" /f 
timeout /t 1 /nobreak > NUL

echo %w% - Ativando Hibernacao%b%
powercfg /h on
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "HibernateEnabled" /t REG_DWORD /d "1" /f 
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "SleepReliabilityDetailedDiagnostics" /t REG_DWORD /d "1" /f 
timeout /t 1 /nobreak > NUL

echo %w% - Ativando Sleep Study%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v "SleepStudyDisabled" /t REG_DWORD /d "0" /f 

echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :e

:r6
echo %w% - Ativando Bluetooth%b%
Reg.exe add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\BTAGService" /v "Start" /t REG_DWORD /d "2" /f
Reg.exe add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\bthserv" /v "Start" /t REG_DWORD /d "2" /f
Reg.exe add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\BthAvctpSvc" /v "Start" /t REG_DWORD /d "2" /f
Reg.exe add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\BluetoothUserService" /v "Start" /t REG_DWORD /d "2" /f
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :e

:r5
cls
echo %w% - Ativando Notificacoes%b%
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\PushNotifications" /v "ToastEnabled" /t REG_DWORD /d "1" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v "NOC_GLOBAL_SETTING_ALLOW_NOTIFICATION_SOUND" /t REG_DWORD /d "1" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v "NOC_GLOBAL_SETTING_ALLOW_CRITICAL_TOASTS_ABOVE_LOCK" /t REG_DWORD /d "1" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\QuietHours" /v "Enabled" /t REG_DWORD /d "1" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\windows.immersivecontrolpanel_cw5n1h2txyewy!microsoft.windows.immersivecontrolpanel" /v "Enabled" /t REG_DWORD /d "1" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.AutoPlay" /v "Enabled" /t REG_DWORD /d "1" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.LowDisk" /v "Enabled" /t REG_DWORD /d "1" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.Print.Notification" /v "Enabled" /t REG_DWORD /d "1" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.SecurityAndMaintenance" /v "Enabled" /t REG_DWORD /d "1" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.WiFiNetworkManager" /v "Enabled" /t REG_DWORD /d "1" /f 
Reg.exe add "HKCU\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableNotificationCenter" /t REG_DWORD /d "0" /f
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto menu

:r4
echo %w% - Ativando Gamedvr Services%b%
Reg.exe add "HKCU\Software\Microsoft\GameBar" /v "UseNexusForGameBarEnabled" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\GameBar" /v "GameDVR_Enabled" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v "AppCaptureEnabled" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v "AudioCaptureEnabled" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v "CursorCaptureEnabled" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v "HistoricalCaptureEnabled" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\System\GameConfigStore" /v "GameDVR_Enabled" /t REG_DWORD /d "1" /f
Reg.exe add "HKLM\Software\Policies\Microsoft\Windows\GameDVR" /v "AllowgameDVR" /t REG_DWORD /d "1" /f
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto menu

:r3
echo %w% - Ativando Servicos Xbox%b%
sc config xbgm start= demand
sc config XblAuthManager start= demand
sc config XblGameSave start= demand
sc config XboxGipSvc start= demand
sc config XboxNetApiSvc start= demand
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto menu

:r2
call :art_log -d4
call :rvd_apps

echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto menu

:r1
call :art_log -p1
call :art_log -P2
call :art_log -p3
call :art_log -p5
echo %w% - Redefinindo planos de energia%b%
powercfg -restoredefaultschemes
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto menu



:exit
cls
echo.
echo.
chcp 437 >nul 2>&1
rem A janela de pergunta fica em src\ps\17-janela-e-avisos.ps1 (Show-RebootPrompt). Codigo de saida: 1 = Sim, 0 = Nao
call :artps reboot_prompt
set "ART_REBOOT=%errorlevel%"
chcp 65001 >nul 2>&1
if "%ART_REBOOT%"=="1" shutdown /r /t 5 /c "ART Utility: reiniciando para aplicar os ajustes"
cls
exit





