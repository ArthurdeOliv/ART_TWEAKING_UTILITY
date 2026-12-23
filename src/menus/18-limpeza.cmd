:4
:clean
if defined ART_RECO goto reco_next
cls
echo.
echo.
echo.                       %p%░████████╗░                  ██╗░░░░░░░░                  ██████████╗                  ░████████╗░                 ███╗░░██╗
echo.                       %p%██╔═════██╗                  ██║░░░░░░░░                  ██╔═══════╝                  ██╔═════██╗                 ████╗░██║
echo.                       %p%██║░░░░░╚═╝                  ██║░░░░░░░░                  ████████╗░░                  ██████████║                 ██╔██╗██║
echo.                       %p%██║░░░░░██╗                  ██║░░░░░░░░                  ██╔═════╝░░                  ██╔═════██║                 ██║╚████║
echo.                       %p%╚████████╔╝                  ██████████╗                  ██████████╗                  ██║░░░░░██║                 ██║░╚███║
echo.                       %p%░╚═══════╝░                  ╚═════════╝                  ╚═════════╝                  ╚═╝░░░░░╚═╝                 ╚═╝░░╚══╝
echo.                       %b%════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                           %p%[%w%1%p%]%w% Limpar Dados Temporarios                                                         %p%[%w%2%p%]%w% Limpeza de Disco do Windows
echo.
echo.                           %p%[%w%3%p%]%w% Limpeza Completa: temp, cache do Update, shaders, navegadores, lixeira, DNS
echo.
echo.                           %p%[%w%4%p%]%w% Limpar Historico dos Navegadores: Chrome, Edge, Brave e Firefox
echo.
echo.
echo.                           %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                       %b%════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════
echo.                                                                 %W%Limpa varios dados temporarios do seu PC
echo.                                                             %W%Exclui drivers antigos, cache, logs e muito mais
echo.                       %b%════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════
echo. 
set /p input=:
if /i %input% == 1 goto c1
if /i %input% == 2 goto c2
if /i %input% == 3 goto c3
if /i %input% == 4 goto c4

if /i %input% == M cls & goto menu

) ELSE (
echo Entrada invalida & goto MisspellRedirect19

:MisspellRedirect19
cls
echo Erro de digitacao detectado
timeout 2
goto RedirectMenu18


:RedirectMenu18
cls
goto :4


:c1
call :art_log c1
cls
echo %w% - Limpando arquivos temporarios do usuario...%b%
del /f /s /q "%TEMP%\*" >nul 2>&1
for /d %%d in ("%TEMP%\*") do rd /s /q "%%d" >nul 2>&1
echo %w% - Limpando arquivos temporarios do Windows...%b%
del /f /s /q "%SystemRoot%\Temp\*" >nul 2>&1
for /d %%d in ("%SystemRoot%\Temp\*") do rd /s /q "%%d" >nul 2>&1
echo %w% -  Limpando Useless Device Data...%b%
chcp 437 > nul
@echo on
POWERSHELL "$Devices = Get-PnpDevice | ? Status -eq Unknown;foreach ($Device in $Devices) { &\"pnputil\" /remove-device $Device.InstanceId }"
@echo off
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
goto :4

:c4
call :art_log c4
cls
call :artps hist_clean
call :art_done
goto :4

:c2
call :art_log c2
cls
start /wait cleanmgr.exe
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :4


:6
cls
call :artps startup
cls
goto menu


