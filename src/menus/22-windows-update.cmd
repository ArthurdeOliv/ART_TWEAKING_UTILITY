:16
:wupd
cls
echo.
echo.
echo.
echo.                                                  %p%██╗░░░░░░░██╗██╗███╗░░██╗██████╗░░█████╗░██╗░░░░░░░██╗░██████╗   ██╗░░░██╗██████╗░██████╗░░█████╗░████████╗███████╗
echo.                                                  %p%██║░░██╗░░██║██║████╗░██║██╔══██╗██╔══██╗██║░░██╗░░██║██╔════╝   ██║░░░██║██╔══██╗██╔══██╗██╔══██╗╚══██╔══╝██╔════╝
echo.                                                  %p%╚██╗████╗██╔╝██║██╔██╗██║██║░░██║██║░░██║╚██╗████╗██╔╝╚█████╗░   ██║░░░██║██████╔╝██║░░██║███████║░░░██║░░░█████╗░░
echo.                                                  %p%░████╔═████║░██║██║╚████║██║░░██║██║░░██║░████╔═████║░░╚═══██╗   ██║░░░██║██╔═══╝░██║░░██║██╔══██║░░░██║░░░██╔══╝░░
echo.                                                  %p%░╚██╔╝░╚██╔╝░██║██║░╚███║██████╔╝╚█████╔╝░╚██╔╝░╚██╔╝░██████╔╝   ╚██████╔╝██║░░░░░██████╔╝██║░░██║░░░██║░░░███████╗
echo.                                                  %p%░░╚═╝░░░╚═╝░░╚═╝╚═╝░░╚══╝╚═════╝░░╚════╝░░░╚═╝░░░╚═╝░░╚═════╝░   ░╚═════╝░╚═╝░░░░░╚═════╝░╚═╝░░╚═╝░░░╚═╝░░░╚══════╝
echo.
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                         %p%[%w%1%p%]%w% Otimizacao de Entrega (nao enviar partes para outros PCs)
echo.
echo.                                                         %p%[%w%2%p%]%w% Conexao Limitada (nao baixar em rede com franquia)
echo.
echo.                                                         %p%[%w%3%p%]%w% Drivers (nao instalar pelo Windows Update)
echo.
echo.                                                         %p%[%w%4%p%]%w% So Seguranca (adiar atualizacoes de recursos por 1 ano)
echo.
echo.                                                         %p%[%w%5%p%]%w% Estender o Limite de Pausa das atualizacoes
echo.
echo.
echo.                                                         %p%[%w%R%p%]%w% Modo Padrao (remover tudo o que o ART mudou aqui)
echo.
echo.                                                         %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo.                                                     %W%Ajustes por politica do Windows Update, todos desfeitos pela opcao R
echo.                                                     %W%So Seguranca adia as atualizacoes de recursos; as de seguranca continuam
echo.                                                     %W%Em Windows Home ou PC de empresa algumas politicas podem ser ignoradas
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo. 
set "input="
set /p input=:
if /i "!input!"=="1" goto wu1
if /i "!input!"=="2" goto wu2
if /i "!input!"=="3" goto wu3
if /i "!input!"=="4" goto wu4
if /i "!input!"=="5" goto wu5
if /i "!input!"=="R" goto wu_rev
if /i "!input!"=="M" cls & goto menu
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto wupd

:wu1
cls
set "ART_WU=entrega"
goto wu_run

:wu2
cls
set "ART_WU=limitada"
goto wu_run

:wu3
cls
set "ART_WU=drivers"
goto wu_run

:wu4
cls
set "ART_WU=seguranca"
goto wu_run

:wu5
cls
set "ART_WU=pausa"
goto wu_run

::Aplica o ajuste do Windows Update escolhido (ART_WU) e volta para o menu
:wu_run
call :artps wu_apply
set "ART_WU="
call :art_done
cls
goto wupd

::Modo padrao: desfaz tudo o que o ART mudou no Windows Update
:wu_rev
cls
call :artps wu_revert
call :art_done
cls
goto wupd
