:: Restore Point
:restorepoint
cls
echo.
echo.
echo.                                                                                           %W%ART TWEAKING UTILITY VERSION 0.2.7
echo.
echo.                                                   %p%███████╗░ ████████╗ ░███████╗ █████████╗ ░██████╗░ ███████╗░ ███████╗     ██████╗░░█████╗░██╗███╗░░██╗█████████╗
echo.                                                   %p%██╔═══██╗ ██╔═════╝ ██╔═════╝ ╚═══██╔══╝ ██╔═══██╗ ██╔═══██╗ ██╔════╝     ██╔══██╗██╔══██╗██║████╗░██║╚═══██╔══╝
echo.                                                   %p%███████╔╝ ██████╗░░ ╚██████╗░ ░░░░██║░░░ ██║░░░██║ ███████╔╝ █████╗░░     ██████╔╝██║░░██║██║██╔██╗██║░░░░██║░░░
echo.                                                   %p%██╔═══██╗ ██╔═══╝░░ ░╚════██╗ ░░░░██║░░░ ██║░░░██║ ██╔═══██╗ ██╔══╝░░     ██╔═══╝░██║░░██║██║██║╚████║░░░░██║░░░
echo.                                                   %p%██║░░░██║ ████████╗ ███████╔╝ ░░░░██║░░░ ╚██████╔╝ ██║░░░██║ ███████╗     ██║░░░░░╚█████╔╝██║██║░╚███║░░░░██║░░░
echo.                                                   %p%╚═╝░░░╚═╝ ╚═══════╝ ╚══════╝░ ░░░░╚═╝░░░ ░╚═════╝░ ╚═╝░░░╚═╝ ╚══════╝     ╚═╝░░░░░░╚════╝░╚═╝╚═╝░░╚══╝░░░░╚═╝░░░
echo.                                                   %b%╔══════════════════════════════════════════════════════════════════════════════════════════════════════════════╗
echo.                                                   %b%║                   %w% Deseja criar um ponto de restauracao?                                  %b%                   %b%║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%║             %p%[%w%1%p%]%w% Criar ponto de restauracao       %p%[%w%2%p%]%w% Pular                                     %b%              %b%║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%╠══════════════════════════════════════════════════════════════════════════════════════════════════════════════╣
echo.                                                   %b%║     %W% Permite restaurar seu PC as mesmas configuracoes de quando o ponto foi criado                     %b%      %b%║
echo.                                                   %b%║          %W% Voce pode usar um ponto de restauracao depois, dentro do utilitario, se quiser           %b%          %b%║
echo.                                                   %b%╚══════════════════════════════════════════════════════════════════════════════════════════════════════════════╝
echo. 
 
set /p input=:
if /i %input% == 1 goto createRP
if /i %input% == 2 goto profile

) ELSE (
echo Entrada invalida & goto MisspellRedirect1

:MisspellRedirect1
cls
echo Erro de digitacao detectado
timeout 2
goto RedirectMenu1

:RedirectMenu1
goto restorepoint

:createRP
cls 
echo.
echo.
echo.
echo.                                                                  %p%██████╗░███████╗░██████╗████████╗░█████╗░██████╗░███████╗   ██████╗░░█████╗░██╗███╗░░██╗████████╗
echo.                                                                  %p%██╔══██╗██╔════╝██╔════╝╚══██╔══╝██╔══██╗██╔══██╗██╔════╝   ██╔══██╗██╔══██╗██║████╗░██║╚══██╔══╝
echo.                                                                  %p%██████╔╝█████╗░░╚█████╗░░░░██║░░░██║░░██║██████╔╝█████╗░░   ██████╔╝██║░░██║██║██╔██╗██║░░░██║░░░
echo.                                                                  %p%██╔══██╗██╔══╝░░░╚═══██╗░░░██║░░░██║░░██║██╔══██╗██╔══╝░░   ██╔═══╝░██║░░██║██║██║╚████║░░░██║░░░
echo.                                                                  %p%██║░░██║███████╗██████╔╝░░░██║░░░╚█████╔╝██║░░██║███████╗   ██║░░░░░╚█████╔╝██║██║░╚███║░░░██║░░░
echo.                                                                  %p%╚═╝░░╚═╝╚══════╝╚═════╝░░░░╚═╝░░░░╚════╝░╚═╝░░╚═╝╚══════╝   ╚═╝░░░░░░╚════╝░╚═╝╚═╝░░╚══╝░░░╚═╝░░░
echo.
echo. %w% Criando ponto de restauracao... %b%
chcp 437 >nul
powershell -NoProfile -Command "Checkpoint-Computer -Description 'ART Tweaks Restore Point' -RestorePointType MODIFY_SETTINGS" >nul 2>&1
echo. %w% Salvando backup do registro, servicos e tarefas agendadas... %b%
call :artps backup
chcp 65001 >nul
echo.
echo. %w% Pressione qualquer tecla para continuar... %b%
if not defined ART_RECO pause > nul
cls
goto profile

