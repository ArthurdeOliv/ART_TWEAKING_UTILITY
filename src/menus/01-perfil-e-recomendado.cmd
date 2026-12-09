:restorepoint
cls
echo.
echo.
echo.                                                                                           %W%ART TWEAKING UTILITY VERSION 0.1.4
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

:profile
cls
echo.
echo.
echo.
echo.                                                   %p%█████████╗░        █████████╗░       ░████████╗░       ██████████╗       ██╗       ██╗░░░░░░░░       ██████████╗
echo.                                                   %p%██╔═════██╗        ██╔═════██╗       ██╔═════██╗       ██╔═══════╝       ██║       ██║░░░░░░░░       ██╔═══════╝
echo.                                                   %p%█████████╔╝        █████████╔╝       ██║░░░░░██║       ████████╗░░       ██║       ██║░░░░░░░░       ████████╗░░
echo.                                                   %p%██╔══════╝░        ██╔═════██╗       ██║░░░░░██║       ██╔═════╝░░       ██║       ██║░░░░░░░░       ██╔═════╝░░
echo.                                                   %p%██║░░░░░░░░        ██║░░░░░██║       ╚████████╔╝       ██║░░░░░░░░       ██║       ██████████╗       ██████████╗
echo.                                                   %p%╚═╝░░░░░░░░        ╚═╝░░░░░╚═╝       ░╚═══════╝░       ╚═╝░░░░░░░░       ╚═╝       ╚═════════╝       ╚═════════╝
echo.                                                   %b%╔══════════════════════════════════════════════════════════════════════════════════════════════════════════════╗
echo.                                                   %b%║                   %w% Qual perfil descreve o seu PC?                                         %b%                   %b%║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%║               %p%[%w%1%p%]%w% Recomendado                     %p%[%w%2%p%]%w% Manual                                  %b%               %b%║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%╠══════════════════════════════════════════════════════════════════════════════════════════════════════════════╣
echo.                                                   %b%║   %w%[1] Aplica sozinho os ajustes recomendados de todos os menus (detecta a sua RAM e GPU),                    %b%%b%║
echo.                                                   %b%║   %w%    sem pausas: Gerais, Mouse/Teclado, Windows, Limpeza, RAM, GPU, CPU, USB, Energia,                      %b%%b%║
echo.                                                   %b%║   %w%    Debloat, Disco e Rede. No final baixa a pasta Tools. Pode levar alguns minutos.                        %b%%b%║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%║   %w%[2] Abre o menu principal para voce escolher, categoria por categoria, o que aplicar.                      %b%%b%║
echo.                                                   %b%║   %w%    Nada e aplicado sem voce pedir.                                                                        %b%%b%║
echo.                                                   %b%╚══════════════════════════════════════════════════════════════════════════════════════════════════════════════╝
echo. 
set "input="
set /p input=:
if "!input!"=="1" goto pf_reco
if "!input!"=="2" goto pf_used
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto profile

:pf_reco
set "PROFILE=reco"
set "ART_RECO=1"
set "RECO_STEP=0"
cls
echo.
echo.
echo.                                                                  %p%██████╗░██████╗░░█████╗░███████╗██╗██╗░░░░░███████╗
echo.                                                                  %p%██╔══██╗██╔══██╗██╔══██╗██╔════╝██║██║░░░░░██╔════╝
echo.                                                                  %p%██████╔╝██████╔╝██║░░██║█████╗░░██║██║░░░░░█████╗░░
echo.                                                                  %p%██╔═══╝░██╔══██╗██║░░██║██╔══╝░░██║██║░░░░░██╔══╝░░
echo.                                                                  %p%██║░░░░░██║░░██║╚█████╔╝██║░░░░░██║███████╗███████╗
echo.                                                                  %p%╚═╝░░░░░╚═╝░░╚═╝░╚════╝░╚═╝░░░░░╚═╝╚══════╝╚══════╝
echo.
echo. %w% Perfil: Recomendado    %b%
echo.
echo %w% - Aplicando os ajustes recomendados automaticamente. Nao feche esta janela, pode levar alguns minutos.%b%
echo.
goto reco_next

:reco_next
set /a RECO_STEP+=1
goto reco_s!RECO_STEP!

:reco_s1
goto general

:reco_s2
goto k1

:reco_s3
goto 14v

:reco_s4
goto waa

:reco_s5
goto c1

:reco_s6
set "RECO_RAMMB="
for /f "usebackq delims=" %%r in (`powershell -NoProfile -Command "[math]::Floor((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1MB)"`) do set "RECO_RAMMB=%%r"
if not defined RECO_RAMMB goto reco_next
set /a RECO_RAMGB=(RECO_RAMMB+600)/1024
set "RECO_RAMGO=4GB"
if !RECO_RAMGB! geq 8 set "RECO_RAMGO=8GB"
if !RECO_RAMGB! geq 12 set "RECO_RAMGO=12GB"
if !RECO_RAMGB! geq 16 set "RECO_RAMGO=16GB"
if !RECO_RAMGB! geq 24 set "RECO_RAMGO=24GB"
if !RECO_RAMGB! geq 32 set "RECO_RAMGO=32GB"
if !RECO_RAMGB! geq 48 set "RECO_RAMGO=48GB"
if !RECO_RAMGB! geq 64 set "RECO_RAMGO=64GB"
if !RECO_RAMGB! geq 128 set "RECO_RAMGO=128GB"
echo %w% - RAM detectada: ~!RECO_RAMGB! GB, aplicando o perfil !RECO_RAMGO!%b%
goto !RECO_RAMGO!

:reco_s7
set "RECO_GPU=[none]"
for /f "usebackq delims=" %%g in (`powershell -NoProfile -Command "$v=@(Get-CimInstance Win32_VideoController | Where-Object { $_.PNPDeviceID -like 'PCI\VEN_*' }); $o=''; if (@($v | Where-Object { $_.PNPDeviceID -like '*VEN_10DE*' }).Count) { $o+='[NV]' }; if (@($v | Where-Object { $_.PNPDeviceID -like '*VEN_1002*' }).Count) { $o+='[AMD]' }; $i=@($v | Where-Object { $_.PNPDeviceID -like '*VEN_8086*' }); if ($i.Count) { $o+='[INTEL]'; if (@($i | Where-Object { $_.Name -notmatch 'Arc' }).Count) { $o+='[IGPU]' } }; $o"`) do set "RECO_GPU=%%g"
echo %w% - GPU detectada: !RECO_GPU!%b%
goto reco_next

:reco_s8
if not "!RECO_GPU:[NV]=!"=="!RECO_GPU!" goto g1
goto reco_next

:reco_s9
if not "!RECO_GPU:[AMD]=!"=="!RECO_GPU!" goto g2
goto reco_next

:reco_s10
if not "!RECO_GPU:[INTEL]=!"=="!RECO_GPU!" goto g3
goto reco_next

:reco_s11
if not "!RECO_GPU:[IGPU]=!"=="!RECO_GPU!" goto gm_igpu
goto reco_next

:reco_s12
goto gm_apply

:reco_s13
goto cpu1

:reco_s14
goto usb1

:reco_s15
goto p1

:reco_s16
goto P2

:reco_s17
goto p3

:reco_s18
goto p5

:reco_s19
goto d2

:reco_s20
goto d4

:reco_s21
goto d5

:reco_s22
goto d6

:reco_s23
goto d7

:reco_s24
goto d9

:reco_s25
goto d10

:reco_s26
goto d11

:reco_s27
goto reco_gm

:reco_s28
goto s1

:reco_s29
goto s2

:reco_s30
goto s3

:reco_s31
goto s4

:reco_s32
goto s5

:reco_s33
goto s6

:reco_s34
goto net_do1

:reco_s35
goto net_do2

:reco_s36
goto net_do3

:reco_s37
goto dl_tools

:reco_s38
set "ART_RECO="
cls
echo.
echo.
echo.
echo %w% - Ajustes recomendados aplicados. Reinicie o PC para finalizar.%b%
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
pause > nul
cls
goto menu

::Opcao 9 do Debloat (Modo Jogo) no perfil Recomendado: pausa os servicos pesados sem perguntar
:reco_gm
cls
call :artps gm_on
call :art_done
goto :11


:pf_used
set "PROFILE=manual"
cls
goto menu


:14
cls
echo.
echo.
echo.
echo.                                         %p%█████████╗░     ██████████╗     █████████╗░    ░████████╗░    █████████╗░    ███████████╗
echo.                                         %p%██╔═════██╗     ██╔═══════╝     ██╔═════██╗    ██╔═════██╗    ██╔═════██╗    ╚════██╔═══╝
echo.                                         %p%█████████╔╝     ████████╗░░     █████████╔╝    ██║░░░░░██║    █████████╔╝    ░░░░░██║░░░░
echo.                                         %p%██╔═════██╗     ██╔═════╝░░     ██╔══════╝░    ██║░░░░░██║    ██╔═════██╗    ░░░░░██║░░░░
echo.                                         %p%██║░░░░░██║     ██████████╗     ██║░░░░░░░░    ╚████████╔╝    ██║░░░░░██║    ░░░░░██║░░░░
echo.                                         %p%╚═╝░░░░░╚═╝     ╚═════════╝     ╚═╝░░░░░░░░    ░╚═══════╝░    ╚═╝░░░░░╚═╝    ░░░░░╚═╝░░░░
echo.                                         %b%═════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                             %p%[%w%1%p%]%w% Relatorio do PC                    %p%[%w%4%p%]%w% Verificacoes de Hardware
echo.
echo.                                             %p%[%w%2%p%]%w% Antes/Depois: salvar ANTES         %p%[%w%3%p%]%w% Antes/Depois: salvar DEPOIS e comparar
echo.
echo.                                             %p%[%w%5%p%]%w% PC em uso: o que esta pesando
echo.
echo.                                             %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                         %b%═════════════════════════════════════════════════════════════════════════════════════════
echo.                                            %W%Relatorio do PC: CPU, GPU, RAM, tipo de disco, notebook ou desktop, driver de video
echo.                                                                              e espaco livre
echo.                                            %W%Antes/Depois: processos, servicos, RAM em uso e tempo de boot. Salve ANTES, aplique
echo.                                                                    os ajustes, reinicie e salve DEPOIS
echo.                                              %W%Verificacoes: RAM abaixo da velocidade nominal, taxa de atualizacao do monitor,
echo.                                                                   saude do SSD e driver de video antigo
echo.                                             %W%PC em uso: top processos por RAM, itens de inicializacao e servicos de terceiros.
echo.                                                                          So mostra, voce decide
echo.                                         %b%═════════════════════════════════════════════════════════════════════════════════════════
set "input="
set /p input=:
if /i "!input!"=="1" goto t14_1
if /i "!input!"=="2" goto t14_2
if /i "!input!"=="3" goto t14_3
if /i "!input!"=="4" goto t14_4
if /i "!input!"=="5" goto t14_5
if /i "!input!"=="M" cls & goto menu
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto 14

:t14_1
cls
call :artps report
goto t14_end
:t14_2
cls
call :artps before
goto t14_end
:t14_3
cls
call :artps after
goto t14_end
:t14_5
cls
call :artps usedpc
goto t14_end
:t14_4
cls
call :artps checks
goto t14_end
:t14_end
echo.
echo. %w% Pressione qualquer tecla para continuar... %b%
if not defined ART_RECO pause > nul
cls
goto 14

:artps
set "ART_MODE=%~1"
chcp 65001 >nul 2>&1
powershell -NoProfile -ExecutionPolicy Bypass -Command "$c=[IO.File]::ReadAllText($env:ART_FILE); $a=$c.IndexOf('#PS_ART'+'_BEGIN'); $b=$c.IndexOf('#PS_ART'+'_END'); Invoke-Expression $c.Substring($a,$b-$a)"
exit /b


:soon
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.
if not defined ART_RECO pause > nul
cls
goto menu

:restore
cls
rstrui.exe
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.
if not defined ART_RECO pause > nul
cls
goto menu


