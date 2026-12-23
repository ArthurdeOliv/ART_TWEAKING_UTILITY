:backupmenu
cls
echo.
echo.
echo.
echo.                                %p%██████╗░░█████╗░░█████╗░██╗░░██╗██╗░░░██╗██████╗░   ░░░░░░██╗   ██████╗░███████╗░██████╗████████╗░█████╗░██████╗░███████╗
echo.                                %p%██╔══██╗██╔══██╗██╔══██╗██║░██╔╝██║░░░██║██╔══██╗   ░░░░░██╔╝   ██╔══██╗██╔════╝██╔════╝╚══██╔══╝██╔══██╗██╔══██╗██╔════╝
echo.                                %p%██████╦╝███████║██║░░╚═╝█████═╝░██║░░░██║██████╔╝   ░░░░██╔╝░   ██████╔╝█████╗░░╚█████╗░░░░██║░░░██║░░██║██████╔╝█████╗░░
echo.                                %p%██╔══██╗██╔══██║██║░░██╗██╔═██╗░██║░░░██║██╔═══╝░   ░░░██╔╝░░   ██╔══██╗██╔══╝░░░╚═══██╗░░░██║░░░██║░░██║██╔══██╗██╔══╝░░
echo.                                %p%██████╦╝██║░░██║╚█████╔╝██║░╚██╗╚██████╔╝██║░░░░░   ░░██╔╝░░░   ██║░░██║███████╗██████╔╝░░░██║░░░╚█████╔╝██║░░██║███████╗
echo.                                %p%╚═════╝░╚═╝░░╚═╝░╚════╝░╚═╝░░╚═╝░╚═════╝░╚═╝░░░░░   ░░╚═╝░░░░   ╚═╝░░╚═╝╚══════╝╚═════╝░░░░╚═╝░░░░╚════╝░╚═╝░░╚═╝╚══════╝
echo.                                %b%═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                       %p%[%w%1%p%]%w% Criar um Ponto de Restauracao agora
echo.
echo.                                                       %p%[%w%2%p%]%w% Fazer backup das configuracoes: registro, servicos e tarefas agendadas
echo.
echo.                                                       %p%[%w%3%p%]%w% Restaurar um backup de configuracoes
echo.
echo.                                                       %p%[%w%4%p%]%w% Abrir Restauracao do Sistema do Windows
echo.
echo.                                                       %p%[%w%5%p%]%w% Abrir a pasta de backups
echo.
echo.
echo.                                                       %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                %b%═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.                                                                %W%Os backups ficam na sua pasta de usuario, em ART_Backups
echo.                                              %W%Restaurar traz de volta os valores antigos. Valores criados do zero pelos ajustes permanecem
echo.                                               %W%Nao coberto: bcdedit, planos de energia, opcoes NTFS. Use um Ponto de Restauracao para isso
echo.                                %b%═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
set "input="
set /p input=:
if /i "%input%"=="1" goto bk_rp
if /i "%input%"=="2" goto bk_export
if /i "%input%"=="3" goto bk_restore
if /i "%input%"=="4" goto restore
if /i "%input%"=="5" goto bk_open
if /i "%input%"=="M" goto menu
goto backupmenu

:bk_rp
cls
echo %w% - Creating a restore point...%b%
chcp 437 >nul
powershell -NoProfile -Command "Checkpoint-Computer -Description 'ART Tweaks Restore Point' -RestorePointType MODIFY_SETTINGS" >nul 2>&1
chcp 65001 >nul
echo %w% - Concluido. Se falhou, ative a Protecao do Sistema da unidade C: no Windows.%b%
if not defined ART_RECO pause > nul
goto backupmenu

:bk_export
cls
call :artps backup
echo.
echo %w% Pressione qualquer tecla para continuar...%b%
if not defined ART_RECO pause > nul
goto backupmenu

:bk_restore
call :art_log -*
cls
call :artps restore
echo.
echo %w% Pressione qualquer tecla para continuar...%b%
if not defined ART_RECO pause > nul
goto backupmenu

:bk_open
if not exist "%USERPROFILE%\ART_Backups" md "%USERPROFILE%\ART_Backups"
start "" explorer "%USERPROFILE%\ART_Backups"
goto backupmenu

