:15
:network
if defined ART_RECO goto reco_next
cls
echo.
echo.
echo.
echo.                                                             %p%███████╗░  ████████╗  ███████╗░  ████████╗
echo.                                                             %p%██╔═══██╗  ██╔═════╝  ██╔═══██╗  ██╔═════╝
echo.                                                             %p%███████╔╝  ██████╗░░  ██║░░░██║  ██████╗░░
echo.                                                             %p%██╔═══██╗  ██╔═══╝░░  ██║░░░██║  ██╔═══╝░░
echo.                                                             %p%██║░░░██║  ████████╗  ███████╔╝  ████████╗
echo.                                                             %p%╚═╝░░░╚═╝  ╚═══════╝  ╚══════╝░  ╚═══════╝
echo.                                             %b%════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                         %p%[%w%1%p%]%w% Aplicar otimizacoes de rede (placa e TCP)
echo.
echo.                                                         %p%[%w%2%p%]%w% Testar e aplicar o DNS mais rapido
echo.
echo.                                                         %p%[%w%3%p%]%w% Aprimorar Wi-Fi (ajustes, canais vizinhos, teste de estabilidade)
echo.
echo.                                                         %p%[%w%R%p%]%w% Reverter ajustes de rede
echo.
echo.
echo.                                                         %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                             %b%════════════════════════════════════════════════════════════════════════════════
echo.                                                    %W%Desativa economia de energia da placa, Gigabit Lite, EEE e Nagle
echo.                                                    %W%Coloca velocidade e duplex no maximo e ajusta RSS e TCP
echo.                                                    %W%A placa reinicia e a conexao cai por alguns segundos
echo.                                             %b%════════════════════════════════════════════════════════════════════════════════
echo. 
set "input="
set /p input=:
if /i "%input%"=="1" goto net_do1
if /i "%input%"=="2" goto net_do2
if /i "%input%"=="3" goto net_do3
if /i "%input%"=="R" goto net_dor
if /i "%input%"=="M" cls & goto menu
goto network

:net_do1
cls
call :artps net_apply
call :art_done
goto network

:net_do2
cls
call :artps net_dns
call :art_done
goto network

:net_do3
cls
call :artps wifi_apply
call :art_done
goto network

:net_dor
cls
call :artps net_revert
call :art_done
goto network

::Caixa padrao de conclusao para os menus novos
:art_done
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.
if not defined ART_RECO pause > nul
cls
exit /b


