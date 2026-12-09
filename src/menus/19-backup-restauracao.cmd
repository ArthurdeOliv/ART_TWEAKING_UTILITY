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

::Opcao D do menu geral: baixa a pasta tools do repositorio no GitHub e salva ao lado deste .cmd
:dl_tools
cls
echo.
echo %w% - Baixando a pasta tools do GitHub...%b%
echo %w%   Destino: %~dp0tools%b%
echo.
chcp 437 >nul
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; try { [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; $z=Join-Path $env:TEMP 'ART_repo.zip'; $x=Join-Path $env:TEMP 'ART_repo_x'; if(Test-Path $x){Remove-Item $x -Recurse -Force}; Invoke-WebRequest -UseBasicParsing -Uri 'https://github.com/ArthurdeOliv/ART_TWEAKING_UTILITY/archive/refs/heads/main.zip' -OutFile $z; Expand-Archive -Path $z -DestinationPath $x -Force; $root=Get-ChildItem $x -Directory | Select-Object -First 1; $src=Join-Path $root.FullName 'tools'; if(-not (Test-Path $src)){ throw 'Pasta tools nao encontrada no repositorio' }; $dst=Join-Path '%~dp0' 'tools'; New-Item -ItemType Directory -Path $dst -Force | Out-Null; Copy-Item -Path (Join-Path $src '*') -Destination $dst -Recurse -Force; Remove-Item $z -Force; Remove-Item $x -Recurse -Force; exit 0 } catch { Write-Host $_.Exception.Message; exit 1 }"
set "dl_err=!errorlevel!"
chcp 65001 >nul
echo.
if not "!dl_err!"=="0" goto dl_tools_fail
echo %w% - Concluido. Pasta tools atualizada em: %~dp0tools%b%
start "" explorer "%~dp0tools"
goto dl_tools_end
:dl_tools_fail
echo %w% - Falhou. Verifique sua conexao com a internet e tente novamente.%b%
:dl_tools_end
echo.
echo %w% Pressione qualquer tecla para voltar ao menu...%b%
if not defined ART_RECO pause > nul
goto menu


