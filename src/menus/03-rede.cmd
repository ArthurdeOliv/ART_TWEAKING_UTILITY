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
echo.                                                         %p%[%w%4%p%]%w% Preferir IPv4 em vez de IPv6
echo.
echo.                                                         %p%[%w%5%p%]%w% Redefinir rede (limpar cache DNS e renovar o IP)
echo.
echo.                                                         %p%[%w%R%p%]%w% Reverter Categoria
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
if /i "%input%"=="4" goto net_do4
if /i "%input%"=="5" goto net_do5
if /i "%input%"=="R" cls & goto net_rev
if /i "%input%"=="M" cls & goto menu
goto network

:net_do1
call :art_log net_do1
cls
call :artps net_apply
call :art_done
goto network

:net_do2
call :art_log net_do2
cls
call :artps net_dns
call :art_done
goto network

:net_do3
call :art_log net_do3
cls
call :artps wifi_apply
call :art_done
goto network

:net_do4
call :art_log net_do4
cls
call :artps net_ipv4
call :art_done
goto network

:net_do5
cls
echo.
echo %w% A conexao vai cair por alguns segundos. Em acesso remoto, voce pode ser desconectado.%b%
echo.
choice /c SN /n /m "Continuar? [S] Sim  [N] Nao "
if errorlevel 2 goto network
call :art_log net_do5
echo %w% - Limpando o cache DNS...%b%
ipconfig /flushdns >nul 2>&1
echo %w% - Liberando e renovando o IP...%b%
ipconfig /release >nul 2>&1 & ipconfig /renew >nul 2>&1
call :art_done
goto network

:net_rev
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
echo.                                                         %p%[%w%A%p%]%w% Reverter tudo
echo.
echo.                                                         %p%[%w%1%p%]%w% Restaurar Otimizacoes de Rede (placa e TCP)
echo.
echo.                                                         %p%[%w%2%p%]%w% Restaurar o DNS
echo.
echo.                                                         %p%[%w%3%p%]%w% Restaurar os Ajustes de Wi-Fi
echo.
echo.                                                         %p%[%w%4%p%]%w% Restaurar a Preferencia de IPv6
echo.
echo.
echo.                                                         %p%[%w%M%p%]%w% Voltar a Rede
echo.
echo.                                             %b%════════════════════════════════════════════════════════════════════════════════
echo.                                                       %w%Cada item aqui desfaz o que o item de mesmo numero da pagina
echo.                                                             %w%Rede fez. Se o ART nao aplicou o item, nada muda
echo.                                             %b%════════════════════════════════════════════════════════════════════════════════
echo.
set "input="
set /p input=:
if /i "!input!"=="A" goto net_rev_a
if /i "!input!"=="1" goto net_rev1
if /i "!input!"=="2" goto net_rev2
if /i "!input!"=="3" goto net_rev3
if /i "!input!"=="4" goto net_rev4
if /i "!input!"=="M" cls & goto network
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto net_rev

:net_rev_a
call :art_log -net_do1
call :art_log -net_do2
call :art_log -net_do3
call :art_log -net_do4
cls
call :artps net_revert
call :art_done
cls
goto net_rev

:net_rev1
call :art_log -net_do1
cls
call :artps net_rev_placa
call :art_done
cls
goto net_rev

:net_rev2
call :art_log -net_do2
cls
call :artps net_rev_dns
call :art_done
cls
goto net_rev

:net_rev3
call :art_log -net_do3
cls
call :artps net_rev_wifi
call :art_done
cls
goto net_rev

:net_rev4
call :art_log -net_do4
cls
call :artps net_rev_ipv4
call :art_done
cls
goto net_rev

::Caixa padrao de conclusao para os menus novos
