@echo off
Set Version=0.2.7

:: Color Codes
set w=[97m
set p=[92m
set b=[96m
%B%

:: Enabling ANSI Escape Sequences
Reg.exe add "HKCU\CONSOLE" /v "VirtualTerminalLevel" /t REG_DWORD /d "1" /f  > nul

::Enabling Delayed Expansion
setlocal EnabledelayedExpansion > nul

::Bigger font + maximized window (relaunches once, the argument "big" prevents a loop)
if /i "%~1"=="big" goto ART_big_done
set "ART_FILE=%~f0"
call :artps console_big >nul 2>&1
start "" /max cmd /c ""%~f0" big"
exit /b
:ART_big_done
cls 

::Verificando privilegios de administrador (isso garante que as alterações sejam aplicadas corretamente)
chcp 65001 >nul 2>&1
cls 
echo.
echo.
echo.               %w%ART TWEAKING UTILITY V0.2.7 %B%
echo. %b%╔════════════════════════════════════════════════════╗
echo. %b%║                                                    ║
echo. %b%║   %w% Verificando privilegios de administrador... %b%    %b%║
echo. %b%║                                                    ║
echo. %b%╚════════════════════════════════════════════════════╝
ping -n 2 127.0.0.1 > nul

::Processo elevado = nivel de integridade alto (S-1-16-12288). Nao grava nada em System32
%SystemRoot%\System32\whoami.exe /groups 2>nul | %SystemRoot%\System32\find.exe "S-1-16-12288" >nul 2>&1
if %errorlevel% neq 0 (
cls 
echo.
echo.
echo. %b%╔════════════════════════════════════════════════════╗
echo. %b%║                                                    ║
echo. %b%║      %w% Executando como administrador...      %b%       %b%║
echo. %b%║                                                    ║
echo. %b%╚════════════════════════════════════════════════════╝
echo.
echo.     %w%Confirme o pedido de permissao do Windows quando ele aparecer.%b%
echo.     %w%Esta janela fecha sozinha assim que o ART abrir como administrador.%b%
ping -n 2 127.0.0.1 > nul
chcp 437 >nul 2>&1
powershell -NoProfile -NonInteractive -Command start -verb runas -WindowStyle Maximized "'%~s0'" big >nul 2>&1
set "ART_ELEV=!errorlevel!"
chcp 65001 >nul 2>&1

if "!ART_ELEV!"=="0" exit /b


echo.
echo             O ART nao esta rodando como administrador!
echo     Algumas otimizacoes nao vao funcionar. Continuar mesmo assim?
echo.
choice /c:"CS" /n /m "%BS%               [C] Continuar  [S] Sair" & if !errorlevel! equ 2 exit /b
)


chcp 65001 >nul 2>&1

set THREADS=%NUMBER_OF_PROCESSORS% > nul
for /f "tokens=2 delims=," %%i in ('whoami /user /fo csv /nh') do set "USER_SID=%%~i"
set "ART_FILE=%~f0"
set "WINBUILD=0"
for /f %%b in ('powershell -NoProfile -Command "(Get-CimInstance Win32_OperatingSystem).BuildNumber"') do set "WINBUILD=%%b"


::Enabling Restore points 
chcp 437 >nul 2>&1
powershell -NoProfile Enable-ComputerRestore -Drive 'C:\' >nul 2>&1
Reg.exe delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore" /v "RPSessionInterval" /f  >nul 2>&1
Reg.exe delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore" /v "DisableConfig" /f >nul 2>&1
Reg.exe add "HKLM\Software\Microsoft\Windows NT\CurrentVersion\SystemRestore" /v "SystemRestorePointCreationFrequency" /t REG_DWORD /d 0 /f >nul 2>&1
chcp 65001 >nul 2>&1
%b%

CLS
echo.
echo.
echo.                                                                                                    %W%ART TWEAKING UTILITY VERSION 0.2.7
echo.
echo.                                          %p%░██╗░░░░░░░██╗            ██████████╗            ██╗░░░░░░░░           ░████████╗░           ░████████╗░           ███╗░░░███╗           ██████████╗
echo.                                          %p%░██║░░██╗░░██║            ██╔═══════╝            ██║░░░░░░░░           ██╔═════██╗           ██╔═════██╗           ████╗░████║           ██╔═══════╝
echo.                                          %p%░╚██╗████╗██╔╝            ████████╗░░            ██║░░░░░░░░           ██║░░░░░╚═╝           ██║░░░░░██║           ██╔████╔██║           ████████╗░░
echo.                                          %p%░░████╔═████║░            ██╔═════╝░░            ██║░░░░░░░░           ██║░░░░░██╗           ██║░░░░░██║           ██║╚██╔╝██║           ██╔═════╝░░
echo.                                          %p%░░╚██╔╝░╚██╔╝░            ██████████╗            ██████████╗           ╚████████╔╝           ╚████████╔╝           ██║░╚═╝░██║           ██████████╗
echo.                                          %p%░░░╚═╝░░░╚═╝░░            ╚═════════╝            ╚═════════╝           ░╚═══════╝░           ░╚═══════╝░           ╚═╝░░░░░╚═╝           ╚═════════╝
echo.                                          %b%════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.                                                                                                                 Aviso
echo.
echo.                                               Nao nos responsabilizamos por problemas/danos que isto possa causar ao seu PC. Se ocorrer algum, use Backup / Restauracao, tecla P no menu
echo.                                                                                                               principal
echo.
echo.
echo.
echo.                                          %b%════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.                                                                                                   Instrucoes * Perguntas frequentes
echo.
echo.                                                        Digite um NUMERO no teclado e pressione ENTER para escolher uma opcao. Leia todos os avisos, nao aperte botoes sem ler.
echo.
echo.                                                    Voce pode desfazer a maioria das alteracoes com a opcao Reverter de cada menu e com Backup / Restauracao [P] no menu principal.
echo.
echo.                                                                      %w%Feito e distribuido por ART TWEAKS, 2026 * Versao 0.2.7 * Atualizado em 24 de Dezembro de 2026
echo.                                          %b%════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.
echo.
echo.                                                                                   %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                   %b%║       %w% Pressione qualquer tecla para continuar...      %b%       %b%║
echo.                                                                                   %b%╚═══════════════════════════════════════════════════════════════╝
echo.
echo.
echo. 
if not defined ART_RECO pause > nul
CLS

 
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
echo.                                                   %b%║               %p%[%w%1%p%]%w% Recomendado          %p%[%w%2%p%]%w% Escritorio          %p%[%w%3%p%]%w% Importar          %p%[%w%4%p%]%w% Manual              %b%║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%╠══════════════════════════════════════════════════════════════════════════════════════════════════════════════╣
echo.                                                   %b%║   %w%[1] Aplica sozinho os ajustes recomendados de todos os menus, com foco em desempenho para jogos            %b%%b%║
echo.                                                   %b%║   %w%    (detecta a sua RAM e GPU), sem pausas: Gerais, Mouse/Teclado, Windows, Limpeza, RAM, GPU,              %b%%b%║
echo.                                                   %b%║   %w%    CPU, USB, Energia, Debloat, Disco e Rede. Pode levar alguns minutos.                                   %b%%b%║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%║   %w%[2] Aplica sozinho os ajustes de um PC de escritorio (trabalho, estudo e uso leve), sem pausas:            %b%%b%║
echo.                                                   %b%║   %w%    Windows, Limpeza, RAM (detecta a sua), USB, Energia, Debloat e Disco.       Nao mexe em GPU,           %b%%b%║
echo.                                                   %b%║   %w%    CPU, Mouse/Teclado nem Gerais. A Limpeza de Disco do Windows abre uma janela: feche-a para seguir.     %b%%b%║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%║   %w%[3] Repete neste PC as opcoes salvas com Exportar (menu principal, letra E). Mostra a lista antes.         %b%║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%║   %w%[4] Abre o menu principal para voce escolher, categoria por categoria, o que aplicar.                      %b%║
echo.                                                   %b%║   %w%    Nada e aplicado sem voce pedir.                                                                        %b%║
echo.                                                   %b%╚══════════════════════════════════════════════════════════════════════════════════════════════════════════════╝
echo. 
set "input="
set /p input=:
if "!input!"=="1" goto pf_sum_reco
if "!input!"=="2" goto pf_sum_office
if "!input!"=="3" goto pf_import
if "!input!"=="4" goto pf_used
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto profile

::Resumo antes de aplicar: Recomendado e Escritorio, com opcao de reverter
:pf_sum_reco
set "ART_PERFIL=reco"
if not defined PF_DOM call :pf_dom_check
cls
echo.
echo.
echo.
echo.                                                             %p%██████╗░███████╗░█████╗░░█████╗░███╗░░░███╗███████╗███╗░░██╗██████╗░░█████╗░██████╗░░█████╗░
echo.                                                             %p%██╔══██╗██╔════╝██╔══██╗██╔══██╗████╗░████║██╔════╝████╗░██║██╔══██╗██╔══██╗██╔══██╗██╔══██╗
if "!PF_DOM!"=="1" echo.                                                   %b%╠══════════════════════════════════════════════════════════════════════════════════════════════════════════════╣
if "!PF_DOM!"=="1" echo.                                                   %b%║   %w%[AVISO] Este PC parece fazer parte de uma empresa, com dominio ou conta de trabalho.%b%                       ║
if "!PF_DOM!"=="1" echo.                                                   %b%║   %w%    As politicas da empresa podem desfazer estes ajustes ou ir contra as regras da TI.%b%                     ║
if "!PF_DOM!"=="1" echo.                                                   %b%║   %w%    Ao escolher [1], o ART pergunta se a TI autorizou antes de aplicar.%b%                                    ║
echo.                                                             %p%██████╔╝█████╗░░██║░░╚═╝██║░░██║██╔████╔██║█████╗░░██╔██╗██║██║░░██║███████║██║░░██║██║░░██║
echo.                                                             %p%██╔══██╗██╔══╝░░██║░░██╗██║░░██║██║╚██╔╝██║██╔══╝░░██║╚████║██║░░██║██╔══██║██║░░██║██║░░██║
echo.                                                             %p%██║░░██║███████╗╚█████╔╝╚█████╔╝██║░╚═╝░██║███████╗██║░╚███║██████╔╝██║░░██║██████╔╝╚█████╔╝
echo.                                                             %p%╚═╝░░╚═╝╚══════╝░╚════╝░░╚════╝░╚═╝░░░░░╚═╝╚══════╝╚═╝░░╚══╝╚═════╝░╚═╝░░╚═╝╚═════╝░░╚════╝░
echo.                                                   %b%╔══════════════════════════════════════════════════════════════════════════════════════════════════════════════╗
echo.                                                   %b%║               %w%Perfil Recomendado: resumo antes de aplicar%b%                                                    ║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%║               %p%[%w%1%p%]%w% Aplicar este perfil        %p%[%w%R%p%]%w% Reverter tudo que o perfil fez        %p%[%w%M%p%]%w% Voltar            ║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%╠══════════════════════════════════════════════════════════════════════════════════════════════════════════════╣
echo.                                                   %b%║   %w%[1] Salva um backup e aplica sozinho, sem pausas: Gerais, Mouse/Teclado, Windows, Limpeza, RAM,%b%            ║
echo.                                                   %b%║   %w%    GPU, CPU, USB, Energia, Debloat, Disco e Rede. Detecta a sua RAM e a sua GPU. Foco em jogos.%b%           ║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%║   %w%    Inclui remover apps pre-instalados, plano Desempenho Maximo, desativar a hibernacao, trocar o DNS%b%      ║
echo.                                                   %b%║   %w%    e ajustes de Wi-Fi e de rede. Nao e indicado para PC de empresa.%b%                                       ║
echo.                                                   %b%║   %w%    Tambem muda a interface do Windows: barra de tarefas a esquerda e extensoes de arquivos visiveis.%b%      ║
echo.                                                   %b%║   %w%    Desativa o Click To Do e a IA do Paint, remove pacotes de IA e modelos de IA locais.%b%                   ║
echo.                                                   %b%║   %w%    APAGA os dados salvos pelo Recall, que nao voltam nem com a opcao R.%b%                                   ║
echo.                                                   %b%║   %w%    Privacidade: sem camera no bloqueio e sem pedidos de avaliacao.%b%                                        ║
echo.                                                   %b%║   %w%    ATENCAO: impede o BitLocker de ligar sozinho.%b%                                                          ║
echo.                                                   %b%║   %w%    ATENCAO: Google e Adobe param de se atualizar sozinhos.%b%                                                ║
echo.                                                   %b%║   %w%    Desliga o Sensor de Armazenamento, prefere IPv4 e limita o Defender a 25%% de CPU.%b%                      ║
echo.                                                   %b%║   %w%    ATENCAO: remove o Fax e o Windows Media Player.%b%                                                        ║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%║   %w%[R] Restaura o backup salvo antes de aplicar e desfaz os ajustes que o ART registrou.%b%                      ║
echo.                                                   %b%║   %w%    Apps apagados pelo Debloat nao voltam por aqui.%b%                                                        ║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%║   %w%[M] Volta para a escolha de perfil.%b%                                                                        ║
echo.                                                   %b%╚══════════════════════════════════════════════════════════════════════════════════════════════════════════════╝
echo. 
set "input="
set /p input=:
if /i "!input!"=="1" goto pf_confirm
if /i "!input!"=="R" goto pf_revert
if /i "!input!"=="M" cls & goto profile
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto pf_sum_reco

:pf_sum_office
set "ART_PERFIL=office"
if not defined PF_DOM call :pf_dom_check
cls
echo.
echo.
echo.
echo.                                                                       %p%███████╗░██████╗░█████╗░██████╗░██╗████████╗░█████╗░██████╗░██╗░█████╗░
if "!PF_DOM!"=="1" echo.                                                   %b%╠══════════════════════════════════════════════════════════════════════════════════════════════════════════════╣
if "!PF_DOM!"=="1" echo.                                                   %b%║   %w%[AVISO] Este PC parece fazer parte de uma empresa, com dominio ou conta de trabalho.%b%                       ║
if "!PF_DOM!"=="1" echo.                                                   %b%║   %w%    As politicas da empresa podem desfazer estes ajustes ou ir contra as regras da TI.%b%                     ║
if "!PF_DOM!"=="1" echo.                                                   %b%║   %w%    Ao escolher [1], o ART pergunta se a TI autorizou antes de aplicar.%b%                                    ║
echo.                                                                       %p%██╔════╝██╔════╝██╔══██╗██╔══██╗██║╚══██╔══╝██╔══██╗██╔══██╗██║██╔══██╗
echo.                                                                       %p%█████╗░░╚█████╗░██║░░╚═╝██████╔╝██║░░░██║░░░██║░░██║██████╔╝██║██║░░██║
echo.                                                                       %p%██╔══╝░░░╚═══██╗██║░░██╗██╔══██╗██║░░░██║░░░██║░░██║██╔══██╗██║██║░░██║
echo.                                                                       %p%███████╗██████╔╝╚█████╔╝██║░░██║██║░░░██║░░░╚█████╔╝██║░░██║██║╚█████╔╝
echo.                                                                       %p%╚══════╝╚═════╝░░╚════╝░╚═╝░░╚═╝╚═╝░░░╚═╝░░░░╚════╝░╚═╝░░╚═╝╚═╝░╚════╝░
echo.                                                   %b%╔══════════════════════════════════════════════════════════════════════════════════════════════════════════════╗
echo.                                                   %b%║               %w%Perfil Escritorio: resumo antes de aplicar%b%                                                     ║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%║               %p%[%w%1%p%]%w% Aplicar este perfil        %p%[%w%R%p%]%w% Reverter tudo que o perfil fez        %p%[%w%M%p%]%w% Voltar            ║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%╠══════════════════════════════════════════════════════════════════════════════════════════════════════════════╣
echo.                                                   %b%║   %w%[1] Salva um backup e aplica sozinho, sem pausas: Windows, Limpeza, RAM, USB, Energia, Debloat e Disco.%b%    ║
echo.                                                   %b%║   %w%    Foco em PC de trabalho, estudo e uso leve. A Limpeza de Disco do Windows abre uma janela: feche-a.%b%     ║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%║   %w%    Nao mexe em GPU, CPU, Mouse/Teclado, Gerais, DNS, Wi-Fi, hibernacao nem cache de gravacao.%b%             ║
echo.                                                   %b%║   %w%    Teams, Outlook, OneNote e OneDrive continuam instalados.%b%                                               ║
echo.                                                   %b%║   %w%    Desktop usa Alto desempenho; HD e desfragmentado (pode demorar).%b%                                       ║
echo.                                                   %b%║   %w%    Mede o ANTES sozinho. Compare depois no menu C, opcao 3.%b%                                               ║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%║   %w%[R] Restaura o backup salvo antes de aplicar e desfaz os ajustes que o ART registrou.%b%                      ║
echo.                                                   %b%║   %w%    Apps apagados pelo Debloat nao voltam por aqui.%b%                                                        ║
echo.                                                   %b%║                                                                                                              ║
echo.                                                   %b%║   %w%[M] Volta para a escolha de perfil.%b%                                                                        ║
echo.                                                   %b%╚══════════════════════════════════════════════════════════════════════════════════════════════════════════════╝
echo. 
set "input="
set /p input=:
if /i "!input!"=="1" goto pf_confirm
if /i "!input!"=="R" goto pf_revert
if /i "!input!"=="M" cls & goto profile
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto pf_sum_office

:pf_dom_check
set "PF_DOM=0"
set "ART_OUT=%TEMP%\ART_dominio.txt"
del "%ART_OUT%" >nul 2>&1
call :artps domain_check >nul 2>&1
if exist "%ART_OUT%" set /p PF_DOM=<"%ART_OUT%"
del "%ART_OUT%" >nul 2>&1
exit /b

::Se o PC for de empresa (dominio ou conta de trabalho), pede o aval da TI antes de aplicar o perfil
:pf_confirm
if not "!PF_DOM!"=="1" goto pf_go
cls
echo.
echo.
echo %w% - Este PC parece fazer parte de uma empresa, com dominio ou conta de trabalho.%b%
echo %w%   As politicas da empresa podem desfazer estes ajustes ou ir contra as regras da TI.%b%
echo.
choice /c:"SN" /n /m "   A TI autorizou? [S] Sim, aplicar  [N] Nao, voltar "
if !errorlevel! equ 2 goto pf_confirm_back
goto pf_go

:pf_confirm_back
if "!ART_PERFIL!"=="office" goto pf_sum_office
goto pf_sum_reco

:pf_go
cls
echo %w% - Salvando um backup antes de aplicar o perfil%b%
call :artps perfil_backup
if "!ART_PERFIL!"=="office" goto pf_office
goto pf_reco

:pf_revert
cls
set "ART_OUT=%TEMP%\ART_perfil.txt"
del "%ART_OUT%" >nul 2>&1
call :artps perfil_revert
set "PF_OK="
if exist "%ART_OUT%" set /p PF_OK=<"%ART_OUT%"
del "%ART_OUT%" >nul 2>&1
if "!PF_OK!"=="1" goto pf_rev_run
echo.
pause > nul
cls
goto profile

:pf_rev_run
call :art_log -*
echo %w% - Desfazendo os ajustes do Debloat e da Energia%b%
if "!ART_PERFIL!"=="office" goto pf_rev_office
call :rvd_tasks
call :rvd_apps
call :rvd_office
call :rvd_print
call :rvd_cortana
call :rvd_autolog
call :rvd_exp
call :rvd_svc
call :rvd_gm
powercfg -restoredefaultschemes >nul 2>&1
goto pf_rev_end

:pf_rev_office
call :rvd_tasks
call :rvd_office
call :rvd_cortana
call :rvd_autolog
call :rvd_exp
call :rvd_svc
call :rvd_dvr
call :rvd_gm

:pf_rev_end
call :art_done
cls
echo.
echo %w% - Perfil revertido. Reinicie o PC para finalizar.%b%
echo.
timeout 3 >nul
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
if /i "!PROFILE!"=="import" goto imp_next
if /i "!PROFILE!"=="office" goto off_s!RECO_STEP!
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
set "ART_OUT=%TEMP%\ART_gpu.txt"
del "%ART_OUT%" >nul 2>&1
call :artps gpu_detect >nul 2>&1
if exist "%ART_OUT%" set /p RECO_GPU=<"%ART_OUT%"
del "%ART_OUT%" >nul 2>&1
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
call :art_log ia:clicktodo
call :art_log ia:paint
call :art_log ia:pacotes
call :art_log ia:arquivos
::IA do Windows (menu 16): opcoes 1, 3, 4 e 5, sem perguntas. A IA do Bloco de Notas fica de fora
echo %w% - Desativando e removendo recursos de IA do Windows%b%
set "ART_IA=clicktodo"
call :artps ia_apply
set "ART_IA=paint"
call :artps ia_apply
set "ART_IA=pacotes"
call :artps ia_apply
set "ART_IA=arquivos"
call :artps ia_apply
set "ART_IA="
goto reco_next

:reco_s38
call :art_log pv:camlock
call :art_log pv:feedback
call :art_log pv:bitlocker
call :art_log pv:updaters
::Privacidade (menu 17): opcoes 2, 4, 7 e 8, sem perguntas. O resumo do perfil avisa os riscos
echo %w% - Ajustando privacidade e seguranca%b%
set "ART_PV=camlock"
call :artps priv_apply
set "ART_PV=feedback"
call :artps priv_apply
set "ART_PV=bitlocker"
call :artps priv_apply
set "ART_PV=updaters"
call :artps priv_apply
set "ART_PV="
goto reco_next

:reco_s39
call :art_log s7
call :art_log net_do4
call :art_log cpu2
call :art_log d_fax
call :art_log d_wmp
::Sensor de Armazenamento (menu 12, opcao 7), preferir IPv4 (menu 14, opcao 4) e Defender a 25%% (menu 8, opcao 2)
echo %w% - Ajustando armazenamento, rede e Defender%b%
call :artps disk_storsense
call :artps net_ipv4
call :artps cpu_defender
::Menu 11, opcoes 11 e 12, sem perguntas. O resumo do perfil avisa
echo %w% - Removendo Fax e Media Player%b%
call :artps fax_off
call :artps wmp_off
goto reco_next

:reco_s40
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
call :art_log reco_gm
cls
call :artps gm_on
call :art_done
goto :11


::Perfil Escritorio: mesmo mecanismo do Recomendado (ART_RECO=1 e reco_next), com os passos abaixo.
:pf_office
set "PROFILE=office"
set "ART_RECO=1"
set "RECO_STEP=0"
cls
echo.
echo.
echo.
echo.                                                                  %p%██████╗░██████╗░░█████╗░███████╗██╗██╗░░░░░███████╗
echo.                                                                  %p%██╔══██╗██╔══██╗██╔══██╗██╔════╝██║██║░░░░░██╔════╝
echo.                                                                  %p%██████╔╝██████╔╝██║░░██║█████╗░░██║██║░░░░░█████╗░░
echo.                                                                  %p%██╔═══╝░██╔══██╗██║░░██║██╔══╝░░██║██║░░░░░██╔══╝░░
echo.                                                                  %p%██║░░░░░██║░░██║╚█████╔╝██║░░░░░██║███████╗███████╗
echo.                                                                  %p%╚═╝░░░░░╚═╝░░╚═╝░╚════╝░╚═╝░░░░░╚═╝╚══════╝╚══════╝
echo.
echo. %w% Perfil: Escritorio    %b%
echo.
echo %w% - Aplicando os ajustes de escritorio automaticamente. Nao feche esta janela, pode levar alguns minutos.%b%
echo.
::Mede o ANTES para comparar depois no menu C
call :artps before_auto
goto reco_next

::Windows 2
:off_s1
goto w3

::Windows 5
:off_s2
goto w1

::Windows 8
:off_s3
goto w9

::Windows 9
:off_s4
goto w10

::Windows 10
:off_s5
goto w11

::Windows 12
:off_s6
goto w15

::Windows 13
:off_s7
goto w16

::Windows 15
:off_s8
goto w18

::Windows 16
:off_s9
goto w19

::Windows 26 (BSOD detalhado)
:off_s10
goto ui9

::Limpeza 1
:off_s11
goto c1

::Limpeza 2
:off_s12
goto c2

::RAM (detecta e aplica a equivalente)
:off_s13
goto reco_s6

::USB 1
:off_s14
goto usb1

::Energia 3
:off_s15
goto p3

::Energia: Alto desempenho so em desktop
:off_s16
call :art_log pf:office_plan
call :artps office_plan
goto reco_next

::Debloat 1
:off_s17
goto d2

::Debloat 3
:off_s18
goto d5

::Debloat 5
:off_s19
goto d7

::Debloat 6
:off_s20
goto d9

::Debloat 7
:off_s21
goto d10

::Servicos: lista propria do Escritorio
:off_s22
goto off_svc

::Debloat 10
:off_s23
goto d13

::Debloat: desativar Modo Jogo (retomar servicos)
:off_s24
goto off_gm

::Disco 3
:off_s25
goto s3

::Disco 4
:off_s26
goto s4

::Disco 1 (Trim/Desfragmentar): SSD com TRIM ativo, ou PC so com HD
:off_s27
set "OFF_TRIM=0"
set "ART_OUT=%TEMP%\ART_trim.txt"
del "%ART_OUT%" >nul 2>&1
call :artps disk_trim_safe >nul 2>&1
if exist "%ART_OUT%" set /p OFF_TRIM=<"%ART_OUT%"
del "%ART_OUT%" >nul 2>&1
if "!OFF_TRIM!"=="1" goto s1
echo %w% - Tipo de disco ou TRIM nao confirmado neste PC, pulando o Trim/Desfragmentar%b%
goto reco_next

:off_s28
set "ART_RECO="
cls
echo.
echo.
echo.
echo %w% - Ajustes do perfil Escritorio aplicados. Reinicie o PC para finalizar.%b%
echo %w% - Depois de reiniciar, use o menu C, opcao 3, para comparar o antes e o depois.%b%
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
pause > nul
cls
goto menu

::Servicos do perfil Escritorio
:off_svc
call :art_log off_svc
cls
call :artps svc_office
call :art_done
goto :11

::Debloat, Modo Jogo: desativa (retoma os servicos pausados), sem perguntar
:off_gm
call :art_log -reco_gm
call :art_log -d12
cls
call :artps gm_off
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
call :art_log -*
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


:Menu
if defined ART_RECO goto reco_next
chcp 65001 >nul 2>&1
cls
echo.
echo.
echo.
echo.                                             %b%╔════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════╗
echo.                                             %b%║%p%░░░░░█████╗░██████╗░████████╗░░░░░░░░░░██╗░░░██╗████████╗██╗██╗░░░░░██╗████████╗██╗░░░██╗░░░░░░░░░░█████╗░░░░██████╗░░░░░░███████╗░░%b%%b%║
echo.                                             %b%║%p%░░░░██╔══██╗██╔══██╗╚══██╔══╝░░░░░░░░░░██║░░░██║╚══██╔══╝██║██║░░░░░██║╚══██╔══╝╚██╗░██╔╝░░░░░░░░░██╔══██╗░░░╚════██╗░░░░░╚════██║░░%b%%b%║
echo.                                             %b%║%p%░░░░███████║██████╔╝░░░██║░░░░░░░░░░░░░██║░░░██║░░░██║░░░██║██║░░░░░██║░░░██║░░░░╚████╔╝░░░░░░░░░░██║░░██║░░░░█████╔╝░░░░░░░░░██╔╝░░%b%%b%║
echo.                                             %b%║%p%░░░░██╔══██║██╔══██╗░░░██║░░░░░░░░░░░░░██║░░░██║░░░██║░░░██║██║░░░░░██║░░░██║░░░░░╚██╔╝░░░░░░░░░░░██║░░██║░░░██╔═══╝░░░░░░░░░██╔╝░░░%b%%b%║
echo.                                             %b%║%p%░░░░██║░░██║██║░░██║░░░██║░░░░░░░░░░░░░╚██████╔╝░░░██║░░░██║███████╗██║░░░██║░░░░░░██║░░░░░░░░░░░░╚█████╔╝██╗███████╗██╗░░░░░██║░░░░%b%%b%║
echo.                                             %b%║%p%░░░░╚═╝░░╚═╝╚═╝░░╚═╝░░░╚═╝░░░░░░░░░░░░░░╚═════╝░░░░╚═╝░░░╚═╝╚══════╝╚═╝░░░╚═╝░░░░░░╚═╝░░░░░░░░░░░░░╚════╝░╚═╝╚══════╝╚═╝░░░░░╚═╝░░░░%b%%b%║
echo.                                             %b%╠════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════╣
echo.                                             %b%║                                                                                                                                    ║
echo.                                             %b%║         %p%[%w%1%p%]%w% Otimizacoes Gerais            %p%[%w%2%p%]%w% Otimizacao de Mouse e Teclado      %p%[%w%3%p%]%w% Ajustes do Windows                   %b%         %b%║
echo.                                             %b%║                                                                                                                                    ║
echo.                                             %b%║         %p%[%w%4%p%]%w% Limpeza do PC                 %p%[%w%5%p%]%w% Otimizacao de Memoria/RAM          %p%[%w%6%p%]%w% Gerenciador de Inicializacao         %b%         %b%║
echo.                                             %b%║                                                                                                                                    ║
echo.                                             %b%║         %p%[%w%7%p%]%w% Ajustes de GPU                %p%[%w%8%p%]%w% Ajustes de CPU                     %p%[%w%9%p%]%w% Ajustes de USB                       %b%         %b%║
echo.                                             %b%║                                                                                                                                    ║
echo.                                             %b%║         %p%[%w%10%p%]%w% Ajustes de Energia           %p%[%w%11%p%]%w% Debloat do Sistema                %p%[%w%12%p%]%w% Ajustes de Disco                    %b%         %b%║
echo.                                             %b%║                                                                                                                                    ║
echo.                                             %b%║         %p%[%w%13%p%]%w% Corrigir Arquivos            %p%[%w%14%p%]%w% Ajustes de Rede                   %p%[%w%15%p%]%w% Windows Update                      %b%         %b%║
echo.                                             %b%║                                                                                                                                    ║
echo.                                             %b%║         %p%[%w%16%p%]%w% IA do Windows                %p%[%w%17%p%]%w% Privacidade e Seguranca           %p%[%w%18%p%]%w% Instalar Apps                                %b%║
echo.                                             %b%║                                                                                                                                    ║
echo.                                             %b%╠════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════╣
echo.                                             %b%║                                                                                                                                    ║
echo.                                             %b%║         %p%[%w%P%p%]%w% Backup / Restauracao          %p%[%w%X%p%]%w% Sair do Utilitario                 %p%[%w%C%p%]%w% Relatorio / Checagens                %b%         %b%║
echo.                                             %b%║                                                                                                                                    ║
echo.                                             %b%║         %p%[%w%E%p%]%w% Exportar Escolhas                                                    %p%[%w%F%p%]%w% Atalhos do Sistema                            %b%║
echo.                                             %b%║                                                                                                                                    ║
echo.                                             %b%║                                                                                                                                    ║
echo.                                             %b%║                   %w%Feito e distribuido por ART TWEAKS, 2026 * Versao 0.2.7 * Atualizado em 24 de Dezembro de 2026 %b%                  %b%║
echo.                                             %b%║                                                                                                                                    ║
echo.                                             %b%╚════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════╝



set /p input=:
if /i %input% == 1 goto 1
if /i %input% == 2 goto 2
if /i %input% == 3 goto 3
if /i %input% == 4 goto 4
if /i %input% == 5 goto 5
if /i %input% == 6 goto 6
if /i %input% == 7 goto 7
if /i %input% == 8 goto 8war
if /i %input% == 9 goto 9
if /i %input% == 10 goto 10war 
if /i %input% == 11 goto 11war
if /i %input% == 12 goto 12
if /i %input% == 13 goto 13
if /i %input% == 14 goto 15
if /i %input% == 15 goto wupd
if /i %input% == 16 goto iawin
if /i %input% == 17 goto priv
if /i %input% == 18 goto apps
if /i %input% == C goto 14
if /i %input% == E goto exportar
if /i %input% == F goto atalhos

if /i %input% == P goto backupmenu
if /i %input% == X goto Exit

) ELSE (
echo Entrada invalida & goto MisspellRedirect2

:MisspellRedirect2
cls
echo Erro de digitacao detectado
timeout 1 
goto RedirectMenu2

:RedirectMenu2
cls
goto menu

::Subrotina chamada pela opcao 1 (Otimizacoes Gerais): jogos em janela e Overlay, antiga opcao 14
:gfx_windowed
::MPO agora e controlado em GPU > Ajustes de Jogos e Tela (nao e mais restaurado aqui)
echo %w% - Respeitando a configuracao de tela cheia de cada jogo%b%
Reg.exe add "HKCU\System\GameConfigStore" /v "GameDVR_HonorUserFSEBehaviorMode" /t REG_DWORD /d "1" /f >nul 2>&1
if %WINBUILD% LSS 22000 exit /b
echo %w% - Ativando otimizacoes de jogos em janela e desativando VRR em janela, sem apagar as outras opcoes de graficos%b%
call :artps gfx_windowed >nul 2>&1
exit /b
