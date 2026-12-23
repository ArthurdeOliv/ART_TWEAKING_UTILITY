:wupd
cls
echo.
echo.
echo.                                             %p%██╗░░░░░░░██╗██╗███╗░░██╗██████╗░░█████╗░██╗░░░░░░░██╗░██████╗   ██╗░░░██╗██████╗░██████╗░░█████╗░████████╗███████╗
echo.                                             %p%██║░░██╗░░██║██║████╗░██║██╔══██╗██╔══██╗██║░░██╗░░██║██╔════╝   ██║░░░██║██╔══██╗██╔══██╗██╔══██╗╚══██╔══╝██╔════╝
echo.                                             %p%╚██╗████╗██╔╝██║██╔██╗██║██║░░██║██║░░██║╚██╗████╗██╔╝╚█████╗░   ██║░░░██║██████╔╝██║░░██║███████║░░░██║░░░█████╗░░
echo.                                             %p%░████╔═████║░██║██║╚████║██║░░██║██║░░██║░████╔═████║░░╚═══██╗   ██║░░░██║██╔═══╝░██║░░██║██╔══██║░░░██║░░░██╔══╝░░
echo.                                             %p%░╚██╔╝░╚██╔╝░██║██║░╚███║██████╔╝╚█████╔╝░╚██╔╝░╚██╔╝░██████╔╝   ╚██████╔╝██║░░░░░██████╔╝██║░░██║░░░██║░░░███████╗
echo.                                             %p%░░╚═╝░░░╚═╝░░╚═╝╚═╝░░╚══╝╚═════╝░░╚════╝░░░╚═╝░░░╚═╝░░╚═════╝░   ░╚═════╝░╚═╝░░░░░╚═════╝░╚═╝░░╚═╝░░░╚═╝░░░╚══════╝
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                       %p%[%w%1%p%]%w% Nao Enviar Atualizacoes a Outros PCs          %p%[%w%2%p%]%w% Nao Baixar Atualizacoes em Rede Limitada
echo.
echo.                                                       %p%[%w%3%p%]%w% Nao Instalar Drivers pelo Windows Update      %p%[%w%4%p%]%w% Adiar Atualizacoes de Recursos por 1 Ano
echo.
echo.                                                       %p%[%w%5%p%]%w% Permitir Pausar Atualizacoes por Mais Tempo   %p%[%w%6%p%]%w% Desativar o Windows Update (Risco Alto)
echo.
echo.
echo.
echo.
echo.                                                       %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                                       %p%[%w%R%p%]%w% Reverter Categoria
echo.
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.                                                         %w%Em Windows Home ou PC de empresa algumas politicas podem ser ignoradas
echo.
echo.                                                             %w%Controla como o Windows Update baixa e instala as atualizacoes
echo.                                                          %w%O item 6 desativa o Windows Update. Tudo pode ser revertido na opcao R
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.

set "input="
set /p input=:
if /i "!input!"=="1" goto wu1
if /i "!input!"=="2" goto wu2
if /i "!input!"=="3" goto wu3
if /i "!input!"=="4" goto wu4
if /i "!input!"=="5" goto wu5
if /i "!input!"=="6" goto wu6
if /i "!input!"=="M" cls & goto menu
if /i "!input!"=="R" cls & goto wupd_rev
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

::Risco alto: pede confirmacao antes de desativar
:wu6
cls
echo.
echo %w% - ATENCAO: o PC deixa de receber correcoes de seguranca.%b%
echo %w%   A Microsoft Store e a instalacao de recursos do Windows tambem podem parar de funcionar.%b%
echo %w%   Para voltar: Windows Update, opcao R, item 6.%b%
echo.
choice /c:SN /n /m "   Desativar o Windows Update? [S] Sim  [N] Nao "
if errorlevel 2 cls & goto wupd
set "ART_WU=desativar"
goto wu_run

::Aplica a funcao do Windows Update escolhida (ART_WU) e volta para o menu
:wu_run
call :art_log wu:!ART_WU!
call :artps wu_apply
set "ART_WU="
call :art_done
cls
goto wupd

:wupd_rev
cls
echo.
echo.
echo.                                             %p%██╗░░░░░░░██╗██╗███╗░░██╗██████╗░░█████╗░██╗░░░░░░░██╗░██████╗   ██╗░░░██╗██████╗░██████╗░░█████╗░████████╗███████╗
echo.                                             %p%██║░░██╗░░██║██║████╗░██║██╔══██╗██╔══██╗██║░░██╗░░██║██╔════╝   ██║░░░██║██╔══██╗██╔══██╗██╔══██╗╚══██╔══╝██╔════╝
echo.                                             %p%╚██╗████╗██╔╝██║██╔██╗██║██║░░██║██║░░██║╚██╗████╗██╔╝╚█████╗░   ██║░░░██║██████╔╝██║░░██║███████║░░░██║░░░█████╗░░
echo.                                             %p%░████╔═████║░██║██║╚████║██║░░██║██║░░██║░████╔═████║░░╚═══██╗   ██║░░░██║██╔═══╝░██║░░██║██╔══██║░░░██║░░░██╔══╝░░
echo.                                             %p%░╚██╔╝░╚██╔╝░██║██║░╚███║██████╔╝╚█████╔╝░╚██╔╝░╚██╔╝░██████╔╝   ╚██████╔╝██║░░░░░██████╔╝██║░░██║░░░██║░░░███████╗
echo.                                             %p%░░╚═╝░░░╚═╝░░╚═╝╚═╝░░╚══╝╚═════╝░░╚════╝░░░╚═╝░░░╚═╝░░╚═════╝░   ░╚═════╝░╚═╝░░░░░╚═════╝░╚═╝░░╚═╝░░░╚═╝░░░╚══════╝
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                       %p%[%w%A%p%]%w% Reverter tudo
echo.
echo.                                                       %p%[%w%1%p%]%w% Restaurar Envio de Atualizacoes a Outros PCs  %p%[%w%2%p%]%w% Restaurar Download em Rede Limitada
echo.
echo.                                                       %p%[%w%3%p%]%w% Restaurar Drivers pelo Windows Update         %p%[%w%4%p%]%w% Restaurar Atualizacoes de Recursos
echo.
echo.                                                       %p%[%w%5%p%]%w% Restaurar o Limite de Pausa das Atualizacoes  %p%[%w%6%p%]%w% Reativar o Windows Update
echo.
echo.
echo.                                                       %p%[%w%M%p%]%w% Voltar ao Windows Update
echo.
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.                                                        %w%Cada item aqui desfaz o que o item de mesmo numero da pagina Windows Update fez
echo.                                                           %w%Se o ART nao aplicou o item neste PC, nada muda
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
set "input="
set /p input=:
if /i "!input!"=="A" set "ART_WU=all" & goto wur_run
if "!input!"=="1" set "ART_WU=entrega" & goto wur_run
if "!input!"=="2" set "ART_WU=limitada" & goto wur_run
if "!input!"=="3" set "ART_WU=drivers" & goto wur_run
if "!input!"=="4" set "ART_WU=seguranca" & goto wur_run
if "!input!"=="5" set "ART_WU=pausa" & goto wur_run
if "!input!"=="6" set "ART_WU=desativar" & goto wur_run
if /i "!input!"=="M" cls & goto wupd
echo Entrada invalida
timeout /t 1 /nobreak >nul
goto wupd_rev

:wur_run
call :art_log -wu:!ART_WU!
call :artps wu_revert
set "ART_WU="
call :art_done
cls
goto wupd_rev
