::Menu F: atalhos para telas do Windows. So abre janelas, nao altera nada.
:atalhos
cls
echo.
echo.
echo.
echo.                                                %p%░███████╗░  ██████████╗  ░███████╗░  ██╗░░░░░░░  ██╗░░░░██╗  ░███████╗░  ░████████╗
echo.                                                %p%██╔════██╗  ╚═══██╔═══╝  ██╔════██╗  ██║░░░░░░░  ██║░░░░██║  ██╔════██╗  ██╔══════╝
echo.                                                %p%█████████║  ░░░░██║░░░░  █████████║  ██║░░░░░░░  █████████║  ██║░░░░██║  ╚███████╗░
echo.                                                %p%██╔════██║  ░░░░██║░░░░  ██╔════██║  ██║░░░░░░░  ██╔════██║  ██║░░░░██║  ░╚═════██╗
echo.                                                %p%██║░░░░██║  ░░░░██║░░░░  ██║░░░░██║  █████████╗  ██║░░░░██║  ╚███████╔╝  ████████╔╝
echo.                                                %p%╚═╝░░░░╚═╝  ░░░░╚═╝░░░░  ╚═╝░░░░╚═╝  ╚════════╝  ╚═╝░░░░╚═╝  ░╚══════╝░  ╚═══════╝░
echo.                                        %b%════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                       %p%[%w%1%p%]%w% Configuracoes                                %p%[%w%10%p%]%w% Servicos
echo.
echo.                                                       %p%[%w%2%p%]%w% Gerenciador de Dispositivos                  %p%[%w%11%p%]%w% Visualizador de Eventos
echo.
echo.                                                       %p%[%w%3%p%]%w% Painel de Controle                           %p%[%w%12%p%]%w% Editor do Registro
echo.
echo.                                                       %p%[%w%4%p%]%w% Memoria Virtual                              %p%[%w%13%p%]%w% Programas e Recursos
echo.
echo.                                                       %p%[%w%5%p%]%w% Efeitos Visuais                              %p%[%w%14%p%]%w% Conexoes de Rede
echo.
echo.                                                       %p%[%w%6%p%]%w% Configuracao do Sistema (msconfig)           %p%[%w%15%p%]%w% Opcoes de Energia
echo.
echo.                                                       %p%[%w%7%p%]%w% Diagnostico do DirectX (dxdiag)              %p%[%w%16%p%]%w% Som
echo.
echo.                                                       %p%[%w%8%p%]%w% Gerenciamento de Disco                       %p%[%w%17%p%]%w% Informacoes do Sistema
echo.
echo.                                                       %p%[%w%9%p%]%w% Gerenciador de Tarefas                       %p%[%w%18%p%]%w% Monitor de Recursos
echo.
echo.                                                       %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                        %b%════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
set "input="
set /p input=:
if "!input!"=="1" start "" ms-settings:
if "!input!"=="2" start "" devmgmt.msc
if "!input!"=="3" start "" control.exe
if "!input!"=="4" start "" SystemPropertiesPerformance.exe /pagefile
if "!input!"=="5" start "" SystemPropertiesPerformance.exe
if "!input!"=="6" start "" msconfig.exe
if "!input!"=="7" start "" dxdiag.exe
if "!input!"=="8" start "" diskmgmt.msc
if "!input!"=="9" start "" taskmgr.exe
if "!input!"=="10" start "" services.msc
if "!input!"=="11" start "" eventvwr.msc
if "!input!"=="12" start "" regedit.exe
if "!input!"=="13" start "" appwiz.cpl
if "!input!"=="14" start "" ncpa.cpl
if "!input!"=="15" start "" powercfg.cpl
if "!input!"=="16" start "" mmsys.cpl
if "!input!"=="17" start "" msinfo32.exe
if "!input!"=="18" start "" resmon.exe
if /i "!input!"=="M" goto menu
goto atalhos
