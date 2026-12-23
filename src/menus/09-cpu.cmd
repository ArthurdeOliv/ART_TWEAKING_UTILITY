:8war
chcp 437 >nul 2>&1
powershell "&  {Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show('NAO faca estes ajustes se o seu PC tem problemas de superaquecimento', 'ART Tweaking Utility', 'Ok', [System.Windows.Forms.MessageBoxIcon]::Information);}"
timeout /t 1 /nobreak > nul
chcp 65001 >nul 2>&1

:8
:cpu
cls
echo.
echo.
echo.
echo.                                                                                    %p%░█████╗░██████╗░██╗░░░██╗
echo.                                                                                    %p%██╔══██╗██╔══██╗██║░░░██║
echo.                                                                                    %p%██║░░╚═╝██████╔╝██║░░░██║
echo.                                                                                    %p%██║░░██╗██╔═══╝░██║░░░██║
echo.                                                                                    %p%╚█████╔╝██║░░░░░╚██████╔╝
echo.                                                                                    %p%░╚════╝░╚═╝░░░░░░╚═════╝░
echo.
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                         %p%[%w%1%p%]%w% Aplicar Ajustes de CPU
echo.
echo.                                                         %p%[%w%2%p%]%w% Limitar o Defender a 25%% de CPU nas verificacoes
echo.
echo.
echo.
echo.                                                         %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                                         %p%[%w%R%p%]%w% Reverter Categoria
echo.
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo.                                                 %W%Desativa Core Parking e Throttle States e mantem a CPU na frequencia maxima
echo.                                                 %W%Nao aplique se o seu PC tem problemas de superaquecimento
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo. 
set "input="
set /p input=:
if /i "!input!"=="1" goto cpu1
if /i "!input!"=="2" goto cpu2
if /i "!input!"=="M" cls & goto menu
if /i "!input!"=="R" cls & goto cpu_rev
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto cpu

:cpu1
call :art_log cpu1
cls
echo.  
echo.  
echo.
echo.                                                                                    %p%░█████╗░██████╗░██╗░░░██╗
echo.                                                                                    %p%██╔══██╗██╔══██╗██║░░░██║
echo.                                                                                    %p%██║░░╚═╝██████╔╝██║░░░██║
echo.                                                                                    %p%██║░░██╗██╔═══╝░██║░░░██║
echo.                                                                                    %p%╚█████╔╝██║░░░░░╚██████╔╝
echo.                                                                                    %p%░╚════╝░╚═╝░░░░░░╚═════╝░
echo.
timeout 1 /nobreak > NUL

call :artps snap_cpu
echo %w%- Desativando Core Parking  %b%
Reg.exe add HKLM\SYSTEM\CurrentControlSet\Control\Power /v CoreParkingDisabled /t REG_DWORD /d 1 /f
powercfg -setacvalueindex scheme_current sub_processor CPMINCORES 100
powercfg /setactive SCHEME_CURRENT

echo %w%- CPU Cooling Tweaks %b%
powercfg /setACvalueindex scheme_current SUB_PROCESSOR SYSCOOLPOL 1
powercfg /setDCvalueindex scheme_current SUB_PROCESSOR SYSCOOLPOL 1
powercfg /setactive SCHEME_CURRENT

echo %w%- Estado minimo do processador: 100 por cento (CPU sempre na frequencia maxima) %b%
powercfg -setacvalueindex scheme_current sub_processor PROCTHROTTLEMIN 100
powercfg /setactive SCHEME_CURRENT

echo %w%- Desativando Throttle States%b%
powercfg -setacvalueindex scheme_current sub_processor THROTTLING 0
powercfg /setactive SCHEME_CURRENT

echo %w%- Ajustes extras: boost agressivo, CPU hibrida e afinidade de interrupcoes%b%
call :artps cpu_extra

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


:cpu2
call :art_log cpu2
cls
call :artps cpu_defender
call :art_done
goto cpu

:cpu_rev
cls
echo.
echo.
echo.
echo.                                                                                    %p%░█████╗░██████╗░██╗░░░██╗
echo.                                                                                    %p%██╔══██╗██╔══██╗██║░░░██║
echo.                                                                                    %p%██║░░╚═╝██████╔╝██║░░░██║
echo.                                                                                    %p%██║░░██╗██╔═══╝░██║░░░██║
echo.                                                                                    %p%╚█████╔╝██║░░░░░╚██████╔╝
echo.                                                                                    %p%░╚════╝░╚═╝░░░░░░╚═════╝░
echo.
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                         %p%[%w%1%p%]%w% Restaurar Ajustes de CPU (nucleos, resfriamento, boost, EPP, interrupcoes)
echo.
echo.                                                         %p%[%w%2%p%]%w% Restaurar o Limite de CPU do Defender
echo.
echo.                                                         %p%[%w%A%p%]%w% Reverter tudo
echo.
echo.
echo.                                                         %p%[%w%M%p%]%w% Voltar a Ajustes de CPU
echo.
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo.                                             %w%Cada item aqui desfaz o que o item de mesmo numero da pagina Ajustes de CPU fez
echo.                                                             %w%Se o ART nao aplicou o item neste PC, nada muda
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo.
set "input="
set /p input=:
if /i "!input!"=="A" goto cpu_rev_a
if /i "!input!"=="1" goto cpu_rev1
if /i "!input!"=="2" goto cpu_rev2
if /i "!input!"=="M" cls & goto cpu
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto cpu_rev

:cpu_rev_a
call :art_log -cpu1
call :art_log -cpu2
cls
call :artps cpu_revert_all
call :art_done
cls
goto cpu_rev

:cpu_rev2
call :art_log -cpu2
cls
call :artps cpu_rev_defender
call :art_done
cls
goto cpu_rev

:cpu_rev1
call :art_log -cpu1
cls
call :artps cpu_revert
call :art_done
cls
goto cpu_rev

