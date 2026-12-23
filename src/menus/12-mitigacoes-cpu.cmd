:miti 
if defined ART_RECO goto menu
echo.
echo.
echo.                                              %p%███╗░░░███╗ ██╗ █████████╗ ██╗ ░███████╗░ ░██████╗░ █████████╗ ██╗░██████╗░███╗░░██╗░███████╗
echo.                                              %p%████╗░████║ ██║ ╚═══██╔══╝ ██║ ██╔═════╝░ ██╔═══██╗ ╚═══██╔══╝ ██║██╔═══██╗████╗░██║██╔═════╝
echo.                                              %p%██╔████╔██║ ██║ ░░░░██║░░░ ██║ ██║░░░██╗░ ████████║ ░░░░██║░░░ ██║██║░░░██║██╔██╗██║╚██████╗░
echo.                                              %p%██║╚██╔╝██║ ██║ ░░░░██║░░░ ██║ ██║░░░╚██╗ ██╔═══██║ ░░░░██║░░░ ██║██║░░░██║██║╚████║░╚════██╗
echo.                                              %p%██║░╚═╝░██║ ██║ ░░░░██║░░░ ██║ ╚███████╔╝ ██║░░░██║ ░░░░██║░░░ ██║╚██████╔╝██║░╚███║███████╔╝
echo.                                              %p%╚═╝░░░░░╚═╝ ╚═╝ ░░░░╚═╝░░░ ╚═╝ ░╚══════╝░ ╚═╝░░░╚═╝ ░░░░╚═╝░░░ ╚═╝░╚═════╝░╚═╝░░╚══╝╚══════╝░
echo.                                              %b%═════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                             %p%[%w%1%p%]%w% Desativar Mitigacoes      %p%[%w%2%p%]%w% Ativar Mitigacoes (reverter)
echo.
echo.
echo.                                                             %p%[%w%X%p%]%w% Pular
echo.
echo.                                              %b%═════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.                                                      Mitigacoes protegem contra ataques baseados em memoria, mas custam desempenho
echo.                                                 Isto desativa varias basicas que causam perda de desempenho mas nao sao tao importantes
echo.                                              %b%═════════════════════════════════════════════════════════════════════════════════════════════%w%
         
set "input="
set /p input=:
if /i "!input!"=="1" goto mitioff
if /i "!input!"=="2" goto mition
if /i "!input!"=="X" goto menu

) ELSE (
echo %w%- Entrada invalida %b% & goto MisspellRedirect14

:MisspellRedirect14
cls
echo %w%- Erro de digitacao detectado  %b%
timeout 2
goto RedirectMenu14

:RedirectMenu14
goto miti

:mitioff
call :art_log mitioff
::disable basic mitigations
echo %w% - Desativando VirtualizationBasedSecurity%b%
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard" /v "EnableVirtualizationBasedSecurity" /t REG_DWORD /d "0" /f 
echo %w% - Desativando HVCIMATRequired%b%
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard" /v "HVCIMATRequired" /t REG_DWORD /d "0" /f 
echo %w% - Desativando Spectre And Meltdown%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "FeatureSettings" /t REG_DWORD /d "1" /f 
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "FeatureSettingsOverride" /t REG_DWORD /d "3" /f 
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "FeatureSettingsOverrideMask" /t REG_DWORD /d "3" /f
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


:mition
call :art_log mition
echo %w% - Ativando Isolation Memory Integrity%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" /v "Enabled" /t REG_DWORD /d "1" /f
echo %w% - Ativando VirtualizationBasedSecurity%b%
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard" /v "EnableVirtualizationBasedSecurity" /t REG_DWORD /d "1" /f 
echo %w% - Ativando HVCIMAT%b%
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard" /v "HVCIMATRequired" /t REG_DWORD /d "1" /f 
echo %w% - Ativando ExceptionChainValidation%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" /v "DisableExceptionChainValidation" /t REG_DWORD /d "0" /f 
echo %w% - Ativando Sehop%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" /v "KernelSEHOPEnabled" /t REG_DWORD /d "1" /f
echo %w% - Ativando CFG%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "EnableCfg" /t REG_DWORD /d "1" /f 
echo %w% - Ativando Protection Mode%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager" /v "ProtectionMode" /t REG_DWORD /d "1" /f 
echo %w% - Ativando Spectre And Meltdown%b%
Reg.exe delete "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "FeatureSettings" /f 
Reg.exe delete "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "FeatureSettingsOverride" /f 
Reg.exe delete "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "FeatureSettingsOverrideMask" /f
echo %w% - Ativando Address Space Layout Randomization%b%
Reg.exe delete "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "MoveImages" /f >nul 2>&1
 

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









