:1 
cls
echo.
echo.
echo.                                             %p%░████████╗░  █████████╗  ███╗░░██╗  █████████╗  ████████╗░  ░██████╗░ ██╗░░░░░░
echo.                                             %p%██╔══════╝░  ██╔══════╝  ████╗░██║  ██╔══════╝  ██╔════██╗  ██╔═══██╗ ██║░░░░░░
echo.                                             %p%██║░░░░██╗░  ███████╗░░  ██╔██╗██║  ███████╗░░  ████████╔╝  ████████║ ██║░░░░░░
echo.                                             %p%██║░░░░╚██╗  ██╔════╝░░  ██║╚████║  ██╔════╝░░  ██╔════██╗  ██╔═══██║ ██║░░░░░░
echo.                                             %p%╚████████╔╝  █████████╗  ██║░╚███║  █████████╗  ██║░░░░██║  ██║░░░██║ ████████╗
echo.                                             %p%░╚═══════╝░  ╚════════╝  ╚═╝░░╚══╝  ╚════════╝  ╚═╝░░░░╚═╝  ╚═╝░░░╚═╝ ╚═══════╝
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                         %p%[%w%1%p%]%w% Aplicar Otimizacoes Gerais de Latencia e Desempenho
echo.
echo.
echo.
echo.                                                         %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                                         %p%[%w%R%p%]%w% Reverter Categoria
echo.
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo.                                                 %W%Aplica otimizacoes gerais no registro, bcdedit, jogos em janela e mais!
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo. 
echo. 

set /p input=:
if /i %input% == 1 goto general
if /i %input% == M CLS & goto menu
if /i %input% == R CLS & goto geral_rev

) ELSE (
echo Entrada invalida & goto MisspellRedirect13 

:MisspellRedirect13
cls
echo Erro de digitacao detectado
timeout 2
goto RedirectMenu13
:RedirectMenu13
cls
goto :1

:general
call :art_log general
CLS
echo.
echo.
echo.                                                          %p%░██████╗░███████╗███╗░░██╗███████╗██████╗░░█████╗░██╗░░░░░
echo.                                                          %p%██╔════╝░██╔════╝████╗░██║██╔════╝██╔══██╗██╔══██╗██║░░░░░
echo.                                                          %p%██║░░██╗░█████╗░░██╔██╗██║█████╗░░██████╔╝███████║██║░░░░░
echo.                                                          %p%██║░░╚██╗██╔══╝░░██║╚████║██╔══╝░░██╔══██╗██╔══██║██║░░░░░
echo.                                                          %p%╚██████╔╝███████╗██║░╚███║███████╗██║░░██║██║░░██║███████╗
echo.                                                          %p%░╚═════╝░╚══════╝╚═╝░░╚══╝╚══════╝╚═╝░░╚═╝╚═╝░░╚═╝╚══════╝
echo.
echo.

call :artps snap_geral
::microsoft multimedia
echo %w% - Microsoft Mulitimedia Tweaks%b%
Reg.exe add "HKCU\SOFTWARE\Microsoft\Games" /v "FpsAll" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Games" /v "FpsStatusGames" /t REG_DWORD /d "10" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Games" /v "FpsStatusGamesAll" /t REG_DWORD /d "4" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Games" /v "GameFluidity" /t REG_DWORD /d "1" /f

::bcd
echo %w% - Desativando Dynamic Tick%b%
bcdedit /set Disabledynamictick yes >nul 2>&1
echo %w% - Desativando High Precision Event Timer (HPET)%b%
bcdedit /deletevalue useplatformclock  >nul 2>&1
echo %w% - Desativando Synthetic Timers%b%
bcdedit /set useplatformtick yes  >nul 2>&1

echo %w% - Desativando High Precision Event Timer no Gerenciador de Dispositivos (Dispositivos do sistema)%b%
call :artps hpet_off

::Timer do kernel
echo %w% - Garantindo GlobalTimerResolutionRequest = 1%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" /v "GlobalTimerResolutionRequest" /t REG_DWORD /d "1" /f >nul 2>&1

::Mouse e acessibilidade
echo %w% - Garantindo MouseThreshold1 e MouseThreshold2 em 0%b%
Reg.exe add "HKCU\Control Panel\Mouse" /v "MouseThreshold1" /t REG_SZ /d "0" /f >nul 2>&1
Reg.exe add "HKCU\Control Panel\Mouse" /v "MouseThreshold2" /t REG_SZ /d "0" /f >nul 2>&1
echo %w% - Desativando Teclas de Filtro%b%
Reg.exe add "HKCU\Control Panel\Accessibility\Keyboard Response" /v "Flags" /t REG_SZ /d "0" /f >nul 2>&1
::Teclas de Aderencia: atalho (Shift x5), icone na barra, bloqueio com 2 toques, desligar com 2 teclas e som, tudo desativado (26 = recurso disponivel + confirmacao + som de atalho, sem nenhuma opcao ativa)
echo %w% - Desativando opcoes das Teclas de Aderencia (atalho, icone, bloqueio, desligar com 2 teclas, som)%b%
Reg.exe add "HKCU\Control Panel\Accessibility\StickyKeys" /v "Flags" /t REG_SZ /d "26" /f >nul 2>&1
::Teclas do Mouse: Flags em 0 (desativadas, sem atalho, sem aviso, sem som, sem icone, sem CTRL/SHIFT)
echo %w% - Configurando Teclas do Mouse (Flags em 0: desativadas, sem atalho/aviso/som/icone)%b%
Reg.exe add "HKCU\Control Panel\Accessibility\MouseKeys" /v "Flags" /t REG_SZ /d "0" /f >nul 2>&1
Reg.exe add "HKCU\Control Panel\Accessibility\MouseKeys" /v "MaximumSpeed" /t REG_SZ /d "80" /f >nul 2>&1
Reg.exe add "HKCU\Control Panel\Accessibility\MouseKeys" /v "TimeToMaximumSpeed" /t REG_SZ /d "3000" /f >nul 2>&1

::nfts
echo %w% - NFTS Tweaks%b%
fsutil behavior set memoryusage 2 >nul 2>&1
fsutil behavior set Disablelastaccess 1 >nul 2>&1

::mmcss
echo %w% - MMCSS Priority For Low Latency%b%
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Low Latency" /v "Affinity" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Low Latency" /v "Background Only" /t REG_SZ /d "False" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Low Latency" /v "BackgroundPriority" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Low Latency" /v "Clock Rate" /t REG_DWORD /d "10000" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Low Latency" /v "GPU Priority" /t REG_DWORD /d "8" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Low Latency" /v "Priority" /t REG_DWORD /d "2" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Low Latency" /v "Scheduling Category" /t REG_SZ /d "Medium" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Low Latency" /v "SFIO Priority" /t REG_SZ /d "High" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Low Latency" /v "Latency Sensitive" /t REG_SZ /d "True" /f
echo %w% - MMCSS Priority For Games%b%
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Affinity" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Background Only" /t REG_SZ /d "False" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "BackgroundPriority" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Clock Rate" /t REG_DWORD /d "10000" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "GPU Priority" /t REG_DWORD /d "8" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Priority" /t REG_DWORD /d "2" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Scheduling Category" /t REG_SZ /d "High" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "SFIO Priority" /t REG_SZ /d "High" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Latency Sensitive" /t REG_SZ /d "True" /f

::win32priority
echo %w% - Configurando Win32Priority%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl" /v "Win32PrioritySeparation" /t REG_DWORD /d "38" /f 

 
::Menu Show Delay
echo %w% - Removendo atraso do menu%b%
Reg.exe add "HKCU\Control Panel\Desktop" /v "MenuShowDelay" /t REG_SZ /d "0" /f


::CSRSS priority
echo %w% - Configurando CSRSS IO and CPU Priority to Realtime%b%
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\csrss.exe\PerfOptions" /v "CpuPriorityClass" /t REG_DWORD /d "4" /f 
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\csrss.exe\PerfOptions" /v "IoPriority" /t REG_DWORD /d "3" /f 

::Chaves LatencyTolerance removidas: nao trazem ganho comprovado

::SetSystemResponsivness
echo %w% - Configurando System Responsiveness%b%
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v "SystemResponsiveness" /t REG_DWORD /d "0" /f 

::GameMode
echo %w% - Ativando Modo Jogo%b%
Reg.exe add "HKCU\SOFTWARE\Microsoft\GameBar" /v "AllowAutoGameMode" /t REG_DWORD /d "1" /f 
Reg.exe add "HKCU\SOFTWARE\Microsoft\GameBar" /v "AutoGameModeEnabled" /t REG_DWORD /d "1" /f 

::Jogos em janela, VRR e Overlay (antiga opcao 14)
call :gfx_windowed

::Confere se o Explorer (barra de tarefas) continua aberto; se nao estiver, abre
call :ensure_explorer

timeout 3 > nul
cls 
goto miti


:geral_rev
cls
echo.
echo.
echo.                                             %p%░████████╗░  █████████╗  ███╗░░██╗  █████████╗  ████████╗░  ░██████╗░ ██╗░░░░░░
echo.                                             %p%██╔══════╝░  ██╔══════╝  ████╗░██║  ██╔══════╝  ██╔════██╗  ██╔═══██╗ ██║░░░░░░
echo.                                             %p%██║░░░░██╗░  ███████╗░░  ██╔██╗██║  ███████╗░░  ████████╔╝  ████████║ ██║░░░░░░
echo.                                             %p%██║░░░░╚██╗  ██╔════╝░░  ██║╚████║  ██╔════╝░░  ██╔════██╗  ██╔═══██║ ██║░░░░░░
echo.                                             %p%╚████████╔╝  █████████╗  ██║░╚███║  █████████╗  ██║░░░░██║  ██║░░░██║ ████████╗
echo.                                             %p%░╚═══════╝░  ╚════════╝  ╚═╝░░╚══╝  ╚════════╝  ╚═╝░░░░╚═╝  ╚═╝░░░╚═╝ ╚═══════╝
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                         %p%[%w%1%p%]%w% Restaurar Otimizacoes Gerais de Latencia e Desempenho
echo.
echo.
echo.                                                         %p%[%w%M%p%]%w% Voltar a Otimizacoes Gerais
echo.
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo.                                             %w%Cada item aqui desfaz o que o item de mesmo numero da pagina Otimizacoes Gerais fez
echo.                                                             %w%Se o ART nao aplicou o item neste PC, nada muda
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo.
set "input="
set /p input=:
if /i "!input!"=="1" goto geral_rev1
if /i "!input!"=="M" cls & goto :1
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto geral_rev

:geral_rev1
call :art_log -general
call :art_log -mitioff
call :art_log -mition
cls
call :artps geral_revert
call :art_done
cls
goto geral_rev

