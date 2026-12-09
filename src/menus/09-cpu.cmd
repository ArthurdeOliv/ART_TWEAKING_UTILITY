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
echo.
echo.
echo.                                                         %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo.                                                 %W%Desativa Core Parking e Throttle States e mantem a CPU na frequencia maxima
echo.                                                 %W%Nao aplique se o seu PC tem problemas de superaquecimento
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo. 
set "input="
set /p input=:
if /i "!input!"=="1" goto cpu1
if /i "!input!"=="M" cls & goto menu
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto cpu

:cpu1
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

