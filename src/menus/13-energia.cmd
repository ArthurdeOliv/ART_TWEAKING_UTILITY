:10war
chcp 437 >nul 2>&1
powershell "&  {Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show('NAO faca estes ajustes se o seu PC tem problemas de superaquecimento', 'ART Tweaking Utility', 'Ok', [System.Windows.Forms.MessageBoxIcon]::Information);}"
timeout /t 1 /nobreak > nul
chcp 65001 >nul 2>&1
:10

:power
if defined ART_RECO goto reco_next
cls
echo.
echo.
echo.                                             %p%█████████╗░       ░████████╗░       ░██╗░░░░░░░██╗      ██████████╗      █████████╗░
echo.                                             %p%██╔═════██╗       ██╔═════██╗       ░██║░░██╗░░██║      ██╔═══════╝      ██╔═════██╗
echo.                                             %p%█████████╔╝       ██║░░░░░██║       ░╚██╗████╗██╔╝      ████████╗░░      █████████╔╝
echo.                                             %p%██╔══════╝░       ██║░░░░░██║       ░░████╔═████║░      ██╔═════╝░░      ██╔═════██╗
echo.                                             %p%██║░░░░░░░░       ╚████████╔╝       ░░╚██╔╝░╚██╔╝░      ██████████╗      ██║░░░░░██║
echo.                                             %p%╚═╝░░░░░░░░       ░╚═══════╝░       ░░░╚═╝░░░╚═╝░░      ╚═════════╝      ╚═╝░░░░░╚═╝
echo.                                             %b%════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                          %p%[%w%1%p%]%w% Plano de Energia Desempenho Maximo (nativo)
echo.
echo.                                                          %p%[%w%2%p%]%w% Desativar Power Throttling, Link State e mais
echo.
echo.                                                          %p%[%w%3%p%]%w% Desativar Telemetria de Energia
echo.
echo.                                                          %p%[%w%4%p%]%w% Desativar Hibernacao, Inicializacao Rapida e mais
echo.
echo.                                                          %p%[%w%5%p%]%w% Relatorio de Bateria (notebooks)
echo.
echo.
echo.                                                          %p%[%w%R%p%]%w% Reverter Categoria
echo.
echo.
echo.                                                          %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                             %b%════════════════════════════════════════════════════════════════════════════════════
echo.                                                       %w%Pode aumentar a temperatura da CPU em PCs com refrigeracao fraca
echo.                                                        %W%Desativa varios recursos inuteis de economia de energia e mais
echo.                                             %b%════════════════════════════════════════════════════════════════════════════════════
echo.
echo.

set /p input=:
if /i %input% == 1 goto p1
if /i %input% == 2 goto p2
if /i %input% == 3 goto p3
if /i %input% == 4 goto p5
if /i %input% == 5 goto pwr_bat
if /i %input% == R cls & goto power_rev
if /i %input% == M cls & goto menu

) ELSE (
echo Entrada invalida & goto MisspellRedirect15

:MisspellRedirect15
cls
echo Erro de digitacao detectado
timeout 2
goto RedirectMenu15


:RedirectMenu15
cls
goto :power



:p1
call :art_log p1
cls
call :artps snap_pwr_plan
echo %w% - Aplicando Ultimate Performance power plan%b%
chcp 437 >nul 2>&1
call :artps ultimate_plan
chcp 65001 >nul 2>&1
powercfg.cpl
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
goto :power

:p5
call :art_log p5
cls
call :artps snap_pwr_hib
echo %w% - Desativando Inicializacao Rapida (prejudica o PC, mesmo acelerando o boot em poucos segundos) %b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v "HiberbootEnabled" /t REG_DWORD /d "0" /f 

echo %w% - Desativando Hibernacao%b%
powercfg /h off
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "HibernateEnabled" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "SleepReliabilityDetailedDiagnostics" /t REG_DWORD /d "0" /f 

echo %w% - Desativando Sleep Study (prefira desligar o PC em vez de suspender) %b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v "SleepStudyDisabled" /t REG_DWORD /d "1" /f 
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :power

:p3
call :art_log p3
call :artps snap_pwr_tel
echo %w% - Desativando Log de Energia + Telemetria de Energia%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power\EnergyEstimation\TaggedEnergy" /v "DisableTaggedEnergyLogging" /t REG_DWORD /d "1" /f 
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power\EnergyEstimation\TaggedEnergy" /v "TelemetryMaxApplication" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power\EnergyEstimation\TaggedEnergy" /v "TelemetryMaxTagPerApplication" /t REG_DWORD /d "0" /f 
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :power

:P2
call :art_log p2
cls
call :artps snap_pwr_link
echo %w%- Desativando Link State Power Management %b%
FOR /F "eol=E" %%a in ('REG QUERY "HKLM\System\CurrentControlSet\Services" /s "EnableHIPM"^| FINDSTR /V "EnableHIPM"') DO (
echo %w%- Desativando HIPM %b%
Reg.exe add "%%a" /v "EnableHIPM" /t REG_DWORD /d "0" /f  > nul 
echo %w%- Desativando DIPM %b%
Reg.exe add "%%a" /v "EnableDIPM" /t REG_DWORD /d "0" /f > nul 
echo %w%- Desativando HDD Parking %b%
Reg.exe add "%%a" /v "EnableHDDParking" /t REG_DWORD /d "0" /f > nul 
FOR /F "tokens=*" %%z IN ("%%a") DO (
SET STR=%%z
SET STR=!STR:HKLM\System\CurrentControlSet\Services\=!
) > nul 
)	
echo %w% - Desativando GPU Energy Driver%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\GpuEnergyDrv" /v "Start" /t REG_DWORD /d "4" /f 

Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "EnergyEstimationEnabled" /t REG_DWORD /d "0" /f 

echo %w% - Desativando Power Throttling%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling" /v "PowerThrottlingOff" /t REG_DWORD /d "1" /f 

echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :power


:pwr_bat
cls
call :artps battery_report
call :art_done
goto :power

:power_rev
cls
echo.
echo.
echo.                                             %p%█████████╗░       ░████████╗░       ░██╗░░░░░░░██╗      ██████████╗      █████████╗░
echo.                                             %p%██╔═════██╗       ██╔═════██╗       ░██║░░██╗░░██║      ██╔═══════╝      ██╔═════██╗
echo.                                             %p%█████████╔╝       ██║░░░░░██║       ░╚██╗████╗██╔╝      ████████╗░░      █████████╔╝
echo.                                             %p%██╔══════╝░       ██║░░░░░██║       ░░████╔═████║░      ██╔═════╝░░      ██╔═════██╗
echo.                                             %p%██║░░░░░░░░       ╚████████╔╝       ░░╚██╔╝░╚██╔╝░      ██████████╗      ██║░░░░░██║
echo.                                             %p%╚═╝░░░░░░░░       ░╚═══════╝░       ░░░╚═╝░░░╚═╝░░      ╚═════════╝      ╚═╝░░░░░╚═╝
echo.                                             %b%════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                          %p%[%w%A%p%]%w% Reverter tudo
echo.
echo.                                                          %p%[%w%1%p%]%w% Restaurar o Plano de Energia
echo.
echo.                                                          %p%[%w%2%p%]%w% Restaurar Power Throttling, Link State e mais
echo.
echo.                                                          %p%[%w%3%p%]%w% Restaurar Telemetria de Energia
echo.
echo.                                                          %p%[%w%4%p%]%w% Restaurar Hibernacao, Inicializacao Rapida e mais
echo.
echo.
echo.                                                          %p%[%w%M%p%]%w% Voltar a Energia
echo.
echo.                                             %b%════════════════════════════════════════════════════════════════════════════════════
echo.                                                         %w%Cada item aqui desfaz o que o item de mesmo numero da pagina
echo.                                                             %w%Energia fez. Se o ART nao aplicou o item, nada muda
echo.                                             %b%════════════════════════════════════════════════════════════════════════════════════
echo.
set "input="
set /p input=:
if /i "!input!"=="A" goto power_rev_a
if /i "!input!"=="1" goto power_rev1
if /i "!input!"=="2" goto power_rev2
if /i "!input!"=="3" goto power_rev3
if /i "!input!"=="4" goto power_rev4
if /i "!input!"=="M" cls & goto power
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto power_rev

:power_rev_a
call :art_log -p1
call :art_log -p2
call :art_log -p3
call :art_log -p5
cls
call :artps pwr_rev_all
call :art_done
cls
goto power_rev

:power_rev1
call :art_log -p1
cls
call :artps pwr_rev_plan
call :art_done
cls
goto power_rev

:power_rev2
call :art_log -p2
cls
call :artps pwr_rev_link
call :art_done
cls
goto power_rev

:power_rev3
call :art_log -p3
cls
call :artps pwr_rev_tel
call :art_done
cls
goto power_rev

:power_rev4
call :art_log -p5
cls
call :artps pwr_rev_hib
call :art_done
cls
goto power_rev
