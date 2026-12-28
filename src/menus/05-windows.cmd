:3
:windows
if defined ART_RECO goto reco_next
cls
echo.
echo.
echo.                                             %p%░██╗░░░░░░░██╗    ██╗    ███╗░░██╗    █████████╗░   ░████████╗░   ░██╗░░░░░░░██╗   ░█████████╗
echo.                                             %p%░██║░░██╗░░██║    ██║    ████╗░██║    ██╔═════██╗   ██╔═════██╗   ░██║░░██╗░░██║   ██╔═══════╝
echo.                                             %p%░╚██╗████╗██╔╝    ██║    ██╔██╗██║    ██║░░░░░██║   ██║░░░░░██║   ░╚██╗████╗██╔╝   ╚████████╗░
echo.                                             %p%░░████╔═████║░    ██║    ██║╚████║    ██║░░░░░██║   ██║░░░░░██║   ░░████╔═████║░   ░╚══════██╗
echo.                                             %p%░░╚██╔╝░╚██╔╝░    ██║    ██║░╚███║    █████████╔╝   ╚████████╔╝   ░░╚██╔╝░╚██╔╝░   █████████╔╝
echo.                                             %p%░░░╚═╝░░░╚═╝░░    ╚═╝    ╚═╝░░╚══╝    ╚════════╝░   ░╚═══════╝░   ░░░╚═╝░░░╚═╝░░   ╚════════╝░
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                      %p%[%w%A%p%]%w% Aplicar todas as otimizacoes da categoria Windows
echo.
echo.                                                      %p%[%w%1%p%]%w% Ajustes do Windows 11                   %p%[%w%2%p%]%w% Desativar Animacoes Inuteis
echo.
echo.                                                      %p%[%w%3%p%]%w% Desativar Notificacoes                  %p%[%w%4%p%]%w% Otimizar Pesquisa do Windows
echo.
echo.                                                      %p%[%w%5%p%]%w% Desativar Transparencia                 %p%[%w%6%p%]%w% Desativar Rel. de Erros
echo.
echo.                                                      %p%[%w%7%p%]%w% Desativar Sincronizacao                 %p%[%w%8%p%]%w% Desativar Diagnosticos
echo.
echo.                                                      %p%[%w%9%p%]%w% Desativar Apps em 2o Plano              %p%[%w%10%p%]%w% Desativar Experimentos
echo.
echo.                                                      %p%[%w%11%p%]%w% Desativar Rastreamento                 %p%[%w%12%p%]%w% Desativar Pop-ups e mais
echo.
echo.                                                      %p%[%w%13%p%]%w% Desativar Feed de Atividades           %p%[%w%14%p%]%w% Desativar SmartScreen
echo.
echo.                                                      %p%[%w%15%p%]%w% Impedir Reinstalar Apps Pre-inst.      %p%[%w%16%p%]%w% Desativar Exp. Compart.
echo.
echo.                                                      %p%[%w%17%p%]%w% Registrar So Falhas Importantes        %p%[%w%18%p%]%w% Mostrar Extensoes de Arquivos
echo.
echo.                                                      %p%[%w%19%p%]%w% Remover Home e Galeria do Explorer     %p%[%w%20%p%]%w% Finalizar Tarefa no Botao Direito
echo.
echo.                                                      %p%[%w%21%p%]%w% Barra de Tarefas a Esquerda            %p%[%w%22%p%]%w% Ocultar Apps Recentes no Iniciar
echo.
echo.                                                      %p%[%w%23%p%]%w% Ocultar Home das Configuracoes         %p%[%w%24%p%]%w% Desativar Snap Layout
echo.
echo.                                                      %p%[%w%25%p%]%w% Ativar Modo Escuro                     %p%[%w%26%p%]%w% Mostrar BSOD Detalhado
echo.
echo.                                                      %p%[%w%27%p%]%w% Mostrar Arquivos Ocultos               %p%[%w%28%p%]%w% Relogio em UTC (dual boot)
echo.
echo.                                                      %p%[%w%29%p%]%w% Logon Detalhado (mensagens de status)
echo.
echo.
echo.                                                      %p%[%w%R%p%]%w% Reverter Categoria
echo.
echo.                                                      %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════
echo.                                                            %W%Otimiza varias configuracoes do Windows para o melhor desempenho
echo.                                                           %W%Desativa varios itens incomodos como notificacoes, pop-ups e mais
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════
echo.
set /p input=:
if /i %input% == A goto WA
if /i %input% == 1 goto win11menu
if /i %input% == 2 goto w3
if /i %input% == 3 goto w2
if /i %input% == 4 goto w4
if /i %input% == 5 goto w1
if /i %input% == 6 goto w7
if /i %input% == 7 goto w8
if /i %input% == 8 goto w9
if /i %input% == 9 goto w10
if /i %input% == 10 goto w11
if /i %input% == 11 goto w14
if /i %input% == 12 goto w15
if /i %input% == 13 goto w16
if /i %input% == 14 goto w17
if /i %input% == 15 goto w18
if /i %input% == 16 goto w19
if /i %input% == 17 goto w20
if /i %input% == 18 goto ui1
if /i %input% == 19 goto ui2
if /i %input% == 20 goto ui3
if /i %input% == 21 goto ui4
if /i %input% == 22 goto ui5
if /i %input% == 23 goto ui6
if /i %input% == 24 goto ui7
if /i %input% == 25 goto ui8
if /i %input% == 26 goto ui9
if /i %input% == 27 goto ui10
if /i %input% == 28 goto ui11
if /i %input% == 29 goto ui12
if /i %input% == M cls & goto menu
if /i %input% == R cls & goto win_rev
) ELSE (
echo Entrada invalida & goto MisspellRedirect5

:MisspellRedirect5
cls
echo Erro de digitacao detectado
timeout 2
goto RedirectMenu5

:RedirectMenu5
goto :3



:w4
call :art_log w4
call :win_snap search
echo %w% - Otimizando Pesquisa do Windows%b%
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v "CortanaCapabilities" /t REG_SZ /d "" /f
Reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v "IsAssignedAccess" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v "IsWindowsHelloActive" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowSearchToUseLocation" /t REG_DWORD /d 0 /f
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchPrivacy" /t REG_DWORD /d 3 /f
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchSafeSearch" /t REG_DWORD /d 3 /f
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWeb" /t REG_DWORD /d 0 /f
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWebOverMeteredConnections" /t REG_DWORD /d 0 /f
Reg.exe add "HKLM\Software\Microsoft\PolicyManager\default\Experience\AllowCortana" /v "value" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\Software\Policies\Microsoft\SearchCompanion" /v "DisableContentFileUpdates" /t REG_DWORD /d "1" /f
Reg.exe add "HKLM\Software\Policies\Microsoft\Windows\Windows Search" /v "AllowCloudSearch" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\Software\Policies\Microsoft\Windows\Windows Search" /v "AllowCortanaAboveLock" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\Software\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f
Reg.exe add "HKLM\Software\Policies\Microsoft\Windows\Windows Search" /v "DoNotUseWebResults" /t REG_DWORD /d "1" /f
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.
if not defined ART_RECO pause > nul
cls
goto windows

:w20
call :art_log w20
call :win_snap audit
echo %w% - Registrando apenas eventos de falha importantes %b%
Auditpol /set /subcategory:"Process Termination" /success:Disable /failure:Enable
Auditpol /set /subcategory:"RPC Events" /success:Disable /failure:Enable
Auditpol /set /subcategory:"Filtering Platform Connection" /success:Disable /failure:Enable
Auditpol /set /subcategory:"DPAPI Activity" /success:Disable /failure:Disable
Auditpol /set /subcategory:"IPsec Driver" /success:Disable /failure:Enable
Auditpol /set /subcategory:"Other System Events" /success:Disable /failure:Enable
Auditpol /set /subcategory:"Security State Change" /success:Disable /failure:Enable
Auditpol /set /subcategory:"Security System Extension" /success:Disable /failure:Enable
Auditpol /set /subcategory:"System Integrity" /success:Disable /failure:Enable
Reg.exe add "HKLM\System\CurrentControlSet\Control\WMI\Autologger\AutoLogger-Diagtrack-Listener" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\System\CurrentControlSet\Control\WMI\Autologger\DiagLog" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\System\CurrentControlSet\Control\WMI\Autologger\Diagtrack-Listener" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\System\CurrentControlSet\Control\WMI\Autologger\WiFiSession" /v "Start" /t REG_DWORD /d "0" /f
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
if not defined ART_RECO pause > nul
cls
goto windows

:WA
cls
chcp 437 >nul 2>&1
powershell "&  {Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show('Isso aplicara todos os ajustes da pagina do Windows', 'ART Tweaking Utility', 'Ok', [System.Windows.Forms.MessageBoxIcon]::Information);}"
chcp 65001 >nul 2>&1
echo.
echo.
echo.
echo. 
echo. 
echo.                                              %b%╔═════════════════════════════════════════════════════════════════════════╗
echo.                                              %b%║ %w%  Pressione "S" para continuar, "N" para voltar                        %b% %b%║
echo.                                              %b%╚═════════════════════════════════════════════════════════════════════════╝


set /p input=:
if /i %input% == Y goto :WAA
if /i %input% == S goto :WAA
if /i %input% == N cls & goto windows


:waa
call :art_log WAA
cls
call :win_snap all

echo %w% - Otimizando Pesquisa do Windows%b%
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\Software\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v "CortanaCapabilities" /t REG_SZ /d "" /f
Reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v "IsAssignedAccess" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v "IsWindowsHelloActive" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowSearchToUseLocation" /t REG_DWORD /d 0 /f
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchPrivacy" /t REG_DWORD /d 3 /f
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchSafeSearch" /t REG_DWORD /d 3 /f
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWeb" /t REG_DWORD /d 0 /f
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWebOverMeteredConnections" /t REG_DWORD /d 0 /f
Reg.exe add "HKLM\Software\Microsoft\PolicyManager\default\Experience\AllowCortana" /v "value" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\Software\Policies\Microsoft\SearchCompanion" /v "DisableContentFileUpdates" /t REG_DWORD /d "1" /f
Reg.exe add "HKLM\Software\Policies\Microsoft\Windows\Windows Search" /v "AllowCloudSearch" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\Software\Policies\Microsoft\Windows\Windows Search" /v "AllowCortanaAboveLock" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\Software\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f
Reg.exe add "HKLM\Software\Policies\Microsoft\Windows\Windows Search" /v "DoNotUseWebResults" /t REG_DWORD /d "1" /f

echo %w% - Registrando apenas eventos de falha importantes %b%
Auditpol /set /subcategory:"Process Termination" /success:Disable /failure:Enable
Auditpol /set /subcategory:"RPC Events" /success:Disable /failure:Enable
Auditpol /set /subcategory:"Filtering Platform Connection" /success:Disable /failure:Enable
Auditpol /set /subcategory:"DPAPI Activity" /success:Disable /failure:Disable
Auditpol /set /subcategory:"IPsec Driver" /success:Disable /failure:Enable
Auditpol /set /subcategory:"Other System Events" /success:Disable /failure:Enable
Auditpol /set /subcategory:"Security State Change" /success:Disable /failure:Enable
Auditpol /set /subcategory:"Security System Extension" /success:Disable /failure:Enable
Auditpol /set /subcategory:"System Integrity" /success:Disable /failure:Enable
Reg.exe add "HKLM\System\CurrentControlSet\Control\WMI\Autologger\AutoLogger-Diagtrack-Listener" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\System\CurrentControlSet\Control\WMI\Autologger\DiagLog" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\System\CurrentControlSet\Control\WMI\Autologger\Diagtrack-Listener" /v "Start" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\System\CurrentControlSet\Control\WMI\Autologger\WiFiSession" /v "Start" /t REG_DWORD /d "0" /f

echo %w% - Desativando Experimentos do Windows Insider%b%
Reg.exe add "HKLM\SOFTWARE\Microsoft\PolicyManager\current\device\System" /v "AllowExperimentation" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Microsoft\PolicyManager\default\System\AllowExperimentation" /v "value" /t REG_DWORD /d "0" /f 

echo %w% - Desativando Feed de Atividades%b%
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds" /v "EnableFeeds" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft" /v "AllowNewsAndInterests" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableActivityFeed" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f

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


echo %w% - Desativando Servicos de Diagnostico%b%
sc config DiagTrack start= Disabled 
sc config dmwappushservice start= Disabled
sc config diagnosticshub.standardcollector.service start= Disabled 

echo %w% - Desativando Relatorio de Erros do Windows%b%
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "DoReport" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "LoggingDisabled" /t REG_DWORD /d "1" /f 
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\PCHealth\ErrorReporting" /v "DoReport" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f 

echo %w%- Desativando Experiencias Compartilhadas %b%
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP" /v "CdpSessionUserAuthzPolicy" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP" /v "NearShareChannelUserAuthzPolicy" /t REG_DWORD /d "0" /f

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

echo %w%- Impedindo a reinstalacao de apps pre-instalados %b%
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEnabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "OemPreInstalledAppsEnabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "ContentDeliveryAllowed" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContentEnabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEverEnabled" /t REG_DWORD /d "0" 

echo %w%- Desativando Apps em Segundo Plano %b%
Reg.exe add "HKU\!USER_SID!\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f 
Reg.exe add "HKU\!USER_SID!\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BackgroundAppGlobalToggle" /t REG_DWORD /d "0" /f 

echo %w%- Desativando Transparencia %b%
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "EnableTransparency" /t REG_DWORD /d "0" /f

echo %w% - Desativando Rastreamento e alguns diagnosticos%b%
Reg.exe add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesWithDiagnosticDataEnabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack" /v "ShowedToastAtLevel" /t REG_DWORD /d "1" /f
Reg.exe add "HKEY_CURRENT_USER\Software\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "UploadUserActivities" /t REG_DWORD /d "0" /f
Reg.exe add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "PublishUserActivities" /t REG_DWORD /d "0" /f
Reg.exe add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f
Reg.exe add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Diagnostics\Performance" /v "DisablediagnosticTracing" /t REG_DWORD /d "1" /f >nul 2>&1 
Reg.exe add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WDI\{9c5a40da-b965-4fc3-8781-88dd50a6299d}" /v "ScenarioExecutionEnabled" /t REG_DWORD /d "0" /f
schtasks /change /tn "\Microsoft\Windows\Application Experience\StartupAppTask" /Disable
schtasks /end /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector"
schtasks /change /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector" /Disable
schtasks /end /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticResolver"
schtasks /change /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticResolver" /Disable
schtasks /end /tn "\Microsoft\Windows\Power Efficiency Diagnostics\AnalyzeSystem"
schtasks /change /tn "\Microsoft\Windows\Power Efficiency Diagnostics\AnalyzeSystem" /Disable


cls 

call :vfx_apply

set "ART_UI=all"
call :artps ui_apply
::Modo escuro entra no A escolhido no menu, mas nao nos perfis (que tambem passam por aqui)
if not defined ART_RECO (
    set "ART_UI=dark"
    call :artps ui_apply
)
set "ART_UI="
if not defined ART_RECO call :restart_explorer

chcp 65001 >nul 
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.
if not defined ART_RECO pause > nul
cls
goto menu









:w19
call :art_log w19
call :win_snap share
echo %w%- Desativando Experiencias Compartilhadas %b%
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP" /v "CdpSessionUserAuthzPolicy" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP" /v "NearShareChannelUserAuthzPolicy" /t REG_DWORD /d "0" /f
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.
if not defined ART_RECO pause > nul
cls
goto :windows

:w17
call :art_log w17
call :win_snap smart
echo %w%- Desativando SmartScreen do Windows %b%
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableSmartScreen" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "SmartScreenEnabled" /t REG_SZ /d "Off" /f 
Reg.exe add "HKU\!USER_SID!\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f 
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.
if not defined ART_RECO pause > nul
cls
goto :windows

:w18
call :art_log w18
call :win_snap preinst
echo %w%- Impedindo a reinstalacao de apps pre-instalados %b%
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEnabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "OemPreInstalledAppsEnabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "ContentDeliveryAllowed" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContentEnabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEverEnabled" /t REG_DWORD /d "0" /f 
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


:w10
call :art_log w10
cls
call :win_snap bg
echo %w%- Desativando Apps em Segundo Plano %b%
Reg.exe add "HKU\!USER_SID!\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f 
Reg.exe add "HKU\!USER_SID!\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BackgroundAppGlobalToggle" /t REG_DWORD /d "0" /f 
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

 
:w1
call :art_log w1
cls
call :win_snap transp
echo %w%- Desativando Transparencia %b%
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "EnableTransparency" /t REG_DWORD /d "0" /f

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


:w14
call :art_log w14
cls
call :win_snap track
echo %w% - Desativando Rastreamento e alguns diagnosticos%b%
Reg.exe add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesWithDiagnosticDataEnabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack" /v "ShowedToastAtLevel" /t REG_DWORD /d "1" /f
Reg.exe add "HKEY_CURRENT_USER\Software\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "UploadUserActivities" /t REG_DWORD /d "0" /f
Reg.exe add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "PublishUserActivities" /t REG_DWORD /d "0" /f
Reg.exe add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f
Reg.exe add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Diagnostics\Performance" /v "DisablediagnosticTracing" /t REG_DWORD /d "1" /f >nul 2>&1 
Reg.exe add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WDI\{9c5a40da-b965-4fc3-8781-88dd50a6299d}" /v "ScenarioExecutionEnabled" /t REG_DWORD /d "0" /f
schtasks /change /tn "\Microsoft\Windows\Application Experience\StartupAppTask" /Disable
schtasks /end /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector"
schtasks /change /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector" /Disable
schtasks /end /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticResolver"
schtasks /change /tn "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticResolver" /Disable
schtasks /end /tn "\Microsoft\Windows\Power Efficiency Diagnostics\AnalyzeSystem"
schtasks /change /tn "\Microsoft\Windows\Power Efficiency Diagnostics\AnalyzeSystem" /Disable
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

:ui1
call :art_log ui1
cls
set "ART_UI=ext"
goto ui_run

:ui2
call :art_log ui2
cls
set "ART_UI=homegal"
goto ui_run

:ui3
call :art_log ui3
cls
set "ART_UI=endtask"
goto ui_run

:ui4
call :art_log ui4
cls
set "ART_UI=left"
goto ui_run

:ui5
call :art_log ui5
cls
set "ART_UI=recent"
goto ui_run

:ui6
call :art_log ui6
cls
set "ART_UI=sethome"
goto ui_run

:ui7
call :art_log ui7
cls
set "ART_UI=snap"
goto ui_run

:ui8
call :art_log ui8
cls
set "ART_UI=dark"
goto ui_run

:ui9
call :art_log ui9
cls
set "ART_UI=bsod"
goto ui_run

:ui10
call :art_log ui10
cls
set "ART_UI=hidden"
goto ui_run

:ui11
call :art_log ui11
cls
set "ART_UI=utc"
goto ui_run

:ui12
call :art_log ui12
cls
set "ART_UI=verbose"
goto ui_run

::Aplica o ajuste escolhido da interface do Windows (ART_UI) e reinicia o Explorer quando e ele que mostra a mudanca
:ui_run
call :artps ui_apply
if not "!ART_UI!"=="sethome" if not "!ART_UI!"=="bsod" if not "!ART_UI!"=="utc" if not "!ART_UI!"=="verbose" call :restart_explorer
set "ART_UI="
call :art_done
cls
goto :windows


:win_rev
cls
echo.
echo.
echo.
echo.                                             %p%░██╗░░░░░░░██╗    ██╗    ███╗░░██╗    █████████╗░   ░████████╗░   ░██╗░░░░░░░██╗   ░█████████╗
echo.                                             %p%░██║░░██╗░░██║    ██║    ████╗░██║    ██╔═════██╗   ██╔═════██╗   ░██║░░██╗░░██║   ██╔═══════╝
echo.                                             %p%░╚██╗████╗██╔╝    ██║    ██╔██╗██║    ██║░░░░░██║   ██║░░░░░██║   ░╚██╗████╗██╔╝   ╚████████╗░
echo.                                             %p%░░████╔═████║░    ██║    ██║╚████║    ██║░░░░░██║   ██║░░░░░██║   ░░████╔═████║░   ░╚══════██╗
echo.                                             %p%░░╚██╔╝░╚██╔╝░    ██║    ██║░╚███║    █████████╔╝   ╚████████╔╝   ░░╚██╔╝░╚██╔╝░   █████████╔╝
echo.                                             %p%░░░╚═╝░░░╚═╝░░    ╚═╝    ╚═╝░░╚══╝    ╚════════╝░   ░╚═══════╝░   ░░░╚═╝░░░╚═╝░░   ╚════════╝░
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                      %p%[%w%A%p%]%w% Reverter tudo
echo.
echo.                                                      %p%[%w%1%p%]%w% Restaurar Ajustes do Windows 11         %p%[%w%2%p%]%w% Restaurar Animacoes
echo.
echo.                                                      %p%[%w%3%p%]%w% Restaurar Notificacoes                  %p%[%w%4%p%]%w% Restaurar Pesquisa do Windows
echo.
echo.                                                      %p%[%w%5%p%]%w% Restaurar Transparencia                 %p%[%w%6%p%]%w% Restaurar Rel. de Erros
echo.
echo.                                                      %p%[%w%7%p%]%w% Restaurar Sincronizacao                 %p%[%w%8%p%]%w% Restaurar Diagnosticos
echo.
echo.                                                      %p%[%w%9%p%]%w% Restaurar Apps em 2o Plano              %p%[%w%10%p%]%w% Restaurar Experimentos
echo.
echo.                                                      %p%[%w%11%p%]%w% Restaurar Rastreamento                 %p%[%w%12%p%]%w% Restaurar Pop-ups e mais
echo.
echo.                                                      %p%[%w%13%p%]%w% Restaurar Feed de Atividades           %p%[%w%14%p%]%w% Restaurar SmartScreen
echo.
echo.                                                      %p%[%w%15%p%]%w% Reativar Apps Pre-instalados           %p%[%w%16%p%]%w% Restaurar Exp. Compart.
echo.
echo.                                                      %p%[%w%17%p%]%w% Restaurar Registro de Eventos          %p%[%w%18%p%]%w% Restaurar Extensoes de Arquivos
echo.
echo.                                                      %p%[%w%19%p%]%w% Restaurar Home e Galeria               %p%[%w%20%p%]%w% Restaurar Finalizar Tarefa
echo.
echo.                                                      %p%[%w%21%p%]%w% Restaurar Barra de Tarefas             %p%[%w%22%p%]%w% Restaurar Apps Recentes
echo.
echo.                                                      %p%[%w%23%p%]%w% Restaurar Home das Config.             %p%[%w%24%p%]%w% Restaurar Snap Layout
echo.
echo.                                                      %p%[%w%25%p%]%w% Restaurar Modo Escuro                  %p%[%w%26%p%]%w% Restaurar BSOD Detalhado
echo.
echo.                                                      %p%[%w%27%p%]%w% Restaurar Arquivos Ocultos             %p%[%w%28%p%]%w% Restaurar Relogio Local
echo.
echo.                                                      %p%[%w%29%p%]%w% Restaurar Logon Padrao
echo.
echo.
echo.                                                      %p%[%w%M%p%]%w% Voltar a Ajustes do Windows
echo.
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════
echo.                                                  %w%Cada item aqui desfaz o que o item de mesmo numero da pagina Ajustes do Windows fez
echo.                                                                    %w%Se o ART nao aplicou o item neste PC, nada muda
echo.                                                    %w%Itens 18 a 22, 24, 25 e 27 reiniciam o Explorer: a barra de tarefas some por alguns segundos
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════
echo.
set "input="
set /p input=:
if /i "!input!"=="A" goto win_rev_a
if /i "!input!"=="1" goto win_rev1
if /i "!input!"=="2" goto win_rev2
if /i "!input!"=="3" goto win_rev3
if /i "!input!"=="4" goto win_rev4
if /i "!input!"=="5" goto win_rev5
if /i "!input!"=="6" goto win_rev6
if /i "!input!"=="7" goto win_rev7
if /i "!input!"=="8" goto win_rev8
if /i "!input!"=="9" goto win_rev9
if /i "!input!"=="10" goto win_rev10
if /i "!input!"=="11" goto win_rev11
if /i "!input!"=="12" goto win_rev12
if /i "!input!"=="13" goto win_rev13
if /i "!input!"=="14" goto win_rev14
if /i "!input!"=="15" goto win_rev15
if /i "!input!"=="16" goto win_rev16
if /i "!input!"=="17" goto win_rev17
if /i "!input!"=="18" goto win_rev18
if /i "!input!"=="19" goto win_rev19
if /i "!input!"=="20" goto win_rev20
if /i "!input!"=="21" goto win_rev21
if /i "!input!"=="22" goto win_rev22
if /i "!input!"=="23" goto win_rev23
if /i "!input!"=="24" goto win_rev24
if /i "!input!"=="25" goto win_rev25
if /i "!input!"=="26" goto win_rev26
if /i "!input!"=="27" goto win_rev27
if /i "!input!"=="28" goto win_rev28
if /i "!input!"=="29" goto win_rev29
if /i "!input!"=="M" cls & goto windows
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto win_rev

:win_rev_a
call :art_log -w11_all
call :art_log -w11_1
call :art_log -w11_2
call :art_log -w11_3
call :art_log -w11_4
call :art_log -w3
call :art_log -w2
call :art_log -w4
call :art_log -w1
call :art_log -w7
call :art_log -w8
call :art_log -w9
call :art_log -w10
call :art_log -w11
call :art_log -w14
call :art_log -w15
call :art_log -w16
call :art_log -w17
call :art_log -w18
call :art_log -w19
call :art_log -w20
call :art_log -ui1
call :art_log -ui2
call :art_log -ui3
call :art_log -ui4
call :art_log -ui5
call :art_log -ui6
call :art_log -ui7
call :art_log -ui8
call :art_log -ui9
call :art_log -ui10
call :art_log -ui11
call :art_log -ui12
call :art_log -WAA
cls
set "ART_WIN=all"
call :artps win_revert
set "ART_WIN="
if %WINBUILD% LSS 22000 (call :restart_explorer) else (call :w11_revert_run)
call :art_done
cls
goto win_rev

:win_rev1
call :art_log -w11_all
call :art_log -w11_1
call :art_log -w11_2
call :art_log -w11_3
call :art_log -w11_4
cls
if %WINBUILD% LSS 22000 goto win_rev1_old
call :w11_revert_run
call :art_done
cls
goto win_rev

:win_rev1_old
echo.
echo %w% - Estes ajustes sao so para Windows 11. Sua build do Windows e %WINBUILD%: nada a restaurar%b%
timeout /t 3 /nobreak >nul
cls
goto win_rev

:win_rev2
call :art_log -w3
cls
call :win_rev_do vfx
goto win_rev

:win_rev3
call :art_log -w2
cls
call :win_rev_do notif
goto win_rev

:win_rev4
call :art_log -w4
cls
call :win_rev_do search
goto win_rev

:win_rev5
call :art_log -w1
cls
call :win_rev_do transp
goto win_rev

:win_rev6
call :art_log -w7
cls
call :win_rev_do erros
goto win_rev

:win_rev7
call :art_log -w8
cls
call :win_rev_do sync
goto win_rev

:win_rev8
call :art_log -w9
cls
call :win_rev_do diag
goto win_rev

:win_rev9
call :art_log -w10
cls
call :win_rev_do bg
goto win_rev

:win_rev10
call :art_log -w11
cls
call :win_rev_do exp
goto win_rev

:win_rev11
call :art_log -w14
cls
call :win_rev_do track
goto win_rev

:win_rev12
call :art_log -w15
cls
call :win_rev_do popup
goto win_rev

:win_rev13
call :art_log -w16
cls
call :win_rev_do feed
goto win_rev

:win_rev14
call :art_log -w17
cls
call :win_rev_do smart
goto win_rev

:win_rev15
call :art_log -w18
cls
call :win_rev_do preinst
goto win_rev

:win_rev16
call :art_log -w19
cls
call :win_rev_do share
goto win_rev

:win_rev17
call :art_log -w20
cls
call :win_rev_do audit
goto win_rev

:win_rev18
call :art_log -ui1
cls
call :win_rev_do ext exp
goto win_rev

:win_rev19
call :art_log -ui2
cls
call :win_rev_do homegal exp
goto win_rev

:win_rev20
call :art_log -ui3
cls
call :win_rev_do endtask exp
goto win_rev

:win_rev21
call :art_log -ui4
cls
call :win_rev_do left exp
goto win_rev

:win_rev22
call :art_log -ui5
cls
call :win_rev_do recent exp
goto win_rev

:win_rev23
call :art_log -ui6
cls
call :win_rev_do sethome
goto win_rev

:win_rev24
call :art_log -ui7
cls
call :win_rev_do snap exp
goto win_rev

:win_rev25
call :art_log -ui8
cls
call :win_rev_do dark exp
goto win_rev

:win_rev26
call :art_log -ui9
cls
call :win_rev_do bsod
goto win_rev

:win_rev27
call :art_log -ui10
cls
call :win_rev_do hidden exp
goto win_rev

:win_rev28
call :art_log -ui11
cls
call :win_rev_do utc
goto win_rev

:win_rev29
call :art_log -ui12
cls
call :win_rev_do verbose
goto win_rev

::Subrotina: restaura o grupo da opcao (ART_WIN), reinicia o Explorer se pedido (exp) e mostra o aviso de concluido
:win_rev_do
set "ART_WIN=%~1"
call :artps win_revert
if /i "%~2"=="exp" call :restart_explorer
set "ART_WIN="
call :art_done
cls
exit /b

::Subrotina: guarda o valor original da opcao (ou all) antes de aplicar. Nao muda nada no sistema
:win_snap
set "ART_WIN=%~1"
call :artps snap_win
set "ART_WIN="
exit /b

