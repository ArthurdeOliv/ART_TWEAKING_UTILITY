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
echo.
echo.                                                          %p%[%w%R%p%]%w% Reverter ajustes de energia (exceto plano de energia)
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
if /i %input% == R goto r16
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
cls
echo %w% - Aplicando Ultimate Performance power plan%b%
chcp 437 >nul 2>&1
powershell -NoProfile -Command "$l = powercfg /list | Out-String; if ($l -match '([0-9a-fA-F-]{36})\s+\(ART Ultimate Performance\)') { $g = $Matches[1] } else { $o = powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 | Out-String; if ($o -match '([0-9a-fA-F-]{36})') { $g = $Matches[1]; powercfg /changename $g 'ART Ultimate Performance' | Out-Null } }; if ($g) { powercfg /setactive $g; Write-Host ' Ultimate Performance plan is now active' } else { powercfg /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c 2>$null; if ($LASTEXITCODE -eq 0) { Write-Host ' Ultimate Performance is not available here, High Performance is active' } else { Write-Host ' No performance power plan is available on this PC' } }"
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
cls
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
cls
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


