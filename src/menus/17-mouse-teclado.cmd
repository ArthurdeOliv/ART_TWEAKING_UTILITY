:2
:kbm
if defined ART_RECO goto reco_next
cls
echo.
echo.
echo.                                             %p%██╗░░██╗                 █████████╗░                 ███╗░░░███╗
echo.                                             %p%██║░██╔╝                 ██╔═════██╗                 ████╗░████║
echo.                                             %p%█████═╝░                 █████████╦╝                 ██╔████╔██║
echo.                                             %p%██╔═██╗░                 ██╔═════██╗                 ██║╚██╔╝██║
echo.                                             %p%██║░╚██╗                 █████████╦╝                 ██║░╚═╝░██║
echo.                                             %p%╚═╝░░╚═╝                 ╚════════╝░                 ╚═╝░░░░░╚═╝
echo.                                             %b%════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                   %p%[%w%1%p%]%w% Aplicar Otimizacoes de Registro (Mouse/Teclado)
echo.
echo.                                                   %p%[%w%2%p%]%w% Definir Tamanho da Fila de Dados
echo.
echo.                                                   %p%[%w%3%p%]%w% Ligar o NumLock ao Iniciar o Windows
echo.
echo.
echo.                                                   %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                                   %p%[%w%R%p%]%w% Reverter Categoria
echo.
echo.
echo.                                                                %p%%w%%w%%w%Feito por ART TWEAKS® 2026
echo.                                             %b%════════════════════════════════════════════════════════════════
echo.                                                   %w%Otimiza varias configuracoes de registro de mouse e
echo.                                                                         teclado
echo.                                             %b%════════════════════════════════════════════════════════════════
echo.

set /p input=:
if /i %input% == 1 goto k1
if /i %input% == 2 goto k2
if /i %input% == 3 goto numlock
if /i %input% == M cls & goto menu
if /i %input% == R cls & goto kbm_rev

) ELSE (
echo Entrada invalida & goto MisspellRedirect17

:MisspellRedirect17
cls
echo Erro de digitacao detectado
timeout 2
goto RedirectMenu17


:RedirectMenu17
cls
goto :kbm

:numlock
call :art_log numlock
cls
call :artps numlock_on
call :art_done
goto kbm

:k2
cls
echo.
echo.
echo.

echo.                                             %p%██╗░░██╗                                   █████████╗░                                  ███╗░░░███╗
echo.                                             %p%██║░██╔╝                                   ██╔═════██╗                                  ████╗░████║
echo.                                             %p%█████═╝░                                   █████████╦╝                                  ██╔████╔██║
echo.                                             %p%██╔═██╗░                                   ██╔═════██╗                                  ██║╚██╔╝██║
echo.                                             %p%██║░╚██╗                                   █████████╦╝                                  ██║░╚═╝░██║
echo.                                             %p%╚═╝░░╚═╝                                   ╚════════╝░                                  ╚═╝░░░░░╚═╝
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════════════════════════
echo.
echo.                                                             %p%[%w%1%p%]%w% 14 (CPU topo)      %p%[%w%2%p%]%w% 17 (CPU media)      %p%[%w%3%p%]%w% 20 (CPU basica)
echo.
echo.
echo.                                                             %p%[%w%R%p%]%w% Reverter Categoria
echo.
echo.                                                             %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════════════════════════
echo.                                                                   %w%Quanto menor o valor, menor a latencia dos perifericos
echo.                                                      %w%Mas pode causar travadas de mouse/teclado em PCs mais fracos se o valor for alto
echo.
echo.                                                             %w%Em caso de duvida, escolha o valor conforme o desempenho da sua CPU
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════════════════════════
echo.
set /p input=: 
if /i %input% == 1 goto 14v
if /i %input% == 2 goto 17v
if /i %input% == 3 goto 20v
if /i %input% == R cls & goto kbm_rev
if /i %input% == M cls & goto menu

) ELSE (
echo Entrada invalida & goto MisspellRedirect18

:MisspellRedirect18
cls
echo Erro de digitacao detectado
timeout 2 
goto Redirectmouse


:Redirectmouse
cls
goto :kbm

:14v
call :art_log 14v
call :artps snap_kbmq
echo %w% - 14 %b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\mouclass\Parameters" /v "MouseDataQueueSize" /t REG_DWORD /d "20" /f
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters" /v "KeyboardDataQueueSize" /t REG_DWORD /d "20" /f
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

:17v
call :art_log 17v
call :artps snap_kbmq
echo %w% - 17 %b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\mouclass\Parameters" /v "MouseDataQueueSize" /t REG_DWORD /d "23" /f
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters" /v "KeyboardDataQueueSize" /t REG_DWORD /d "23" /f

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


:20v
call :art_log 20v
call :artps snap_kbmq
echo %w% - 20 %b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\mouclass\Parameters" /v "MouseDataQueueSize" /t REG_DWORD /d "32" /f
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters" /v "KeyboardDataQueueSize" /t REG_DWORD /d "32" /f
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


:kbm_rev
cls
echo.
echo.
echo.
echo.                                             %p%██╗░░██╗                 █████████╗░                 ███╗░░░███╗
echo.                                             %p%██║░██╔╝                 ██╔═════██╗                 ████╗░████║
echo.                                             %p%█████═╝░                 █████████╦╝                 ██╔████╔██║
echo.                                             %p%██╔═██╗░                 ██╔═════██╗                 ██║╚██╔╝██║
echo.                                             %p%██║░╚██╗                 █████████╦╝                 ██║░╚═╝░██║
echo.                                             %p%╚═╝░░╚═╝                 ╚════════╝░                 ╚═╝░░░░░╚═╝
echo.                                             %b%════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                   %p%[%w%A%p%]%w% Reverter tudo
echo.
echo.                                                   %p%[%w%1%p%]%w% Restaurar Otimizacoes de Registro (Mouse/Teclado)
echo.
echo.                                                   %p%[%w%2%p%]%w% Restaurar Tamanho da Fila de Dados
echo.
echo.                                                   %p%[%w%3%p%]%w% Restaurar o NumLock
echo.
echo.
echo.                                                   %p%[%w%M%p%]%w% Voltar a Mouse e Teclado
echo.
echo.                                             %b%════════════════════════════════════════════════════════════════
echo.                                               %w%Cada item aqui desfaz o que o item de mesmo numero da pagina
echo.                                               %w%Mouse e Teclado fez. Se o ART nao aplicou o item, nada muda
echo.                                             %b%════════════════════════════════════════════════════════════════
echo.
set "input="
set /p input=:
if /i "!input!"=="A" goto kbm_rev_a
if /i "!input!"=="1" goto kbm_rev1
if /i "!input!"=="2" goto kbm_rev2
if /i "!input!"=="3" goto kbm_rev3
if /i "!input!"=="M" cls & goto kbm
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto kbm_rev

:kbm_rev_a
call :art_log -k1
call :art_log -14v
call :art_log -17v
call :art_log -20v
call :art_log -numlock
cls
call :artps kbm_rev_all
call :art_done
cls
goto kbm_rev

:kbm_rev1
call :art_log -k1
cls
call :artps kbm_rev_reg
call :art_done
cls
goto kbm_rev

:kbm_rev2
call :art_log -14v
call :art_log -17v
call :art_log -20v
cls
call :artps kbm_rev_fila
call :art_done
cls
goto kbm_rev


:kbm_rev3
call :art_log -numlock
cls
call :artps kbm_rev_num
call :art_done
cls
goto kbm_rev
