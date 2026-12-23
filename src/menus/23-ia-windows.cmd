:iawin
cls
echo.
echo.
echo.                                             %p%██╗░█████╗░   ██╗░░░░░░░██╗██╗███╗░░██╗██████╗░░█████╗░██╗░░░░░░░██╗░██████╗
echo.                                             %p%██║██╔══██╗   ██║░░██╗░░██║██║████╗░██║██╔══██╗██╔══██╗██║░░██╗░░██║██╔════╝
echo.                                             %p%██║███████║   ╚██╗████╗██╔╝██║██╔██╗██║██║░░██║██║░░██║╚██╗████╗██╔╝╚█████╗░
echo.                                             %p%██║██╔══██║   ░████╔═████║░██║██║╚████║██║░░██║██║░░██║░████╔═████║░░╚═══██╗
echo.                                             %p%██║██║░░██║   ░╚██╔╝░╚██╔╝░██║██║░╚███║██████╔╝╚█████╔╝░╚██╔╝░╚██╔╝░██████╔╝
echo.                                             %p%╚═╝╚═╝░░╚═╝   ░░╚═╝░░░╚═╝░░╚═╝╚═╝░░╚══╝╚═════╝░░╚════╝░░░╚═╝░░░╚═╝░░╚═════╝░
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                       %p%[%w%1%p%]%w% Desativar Click To Do                          %p%[%w%2%p%]%w% Desativar IA no Bloco de Notas
echo.
echo.                                                       %p%[%w%3%p%]%w% Desativar IA no Paint                          %p%[%w%4%p%]%w% Remover Pacotes de IA
echo.
echo.                                                       %p%[%w%5%p%]%w% Remover Arquivos de IA (Risco Alto)
echo.
echo.
echo.                                                       %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                                       %p%[%w%R%p%]%w% Reverter Categoria
echo.
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════
echo.                                                       %w%Copilot e Recall sao desativados no menu 3, Ajustes do Windows
echo.                                                       %w%Click To Do, Bloco de Notas e Paint valem so no Windows 11
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
set "input="
set /p input=:
if /i "!input!"=="1" set "ART_IA=clicktodo" & goto ia_run
if /i "!input!"=="2" set "ART_IA=notepad" & goto ia_run
if /i "!input!"=="3" set "ART_IA=paint" & goto ia_run
if /i "!input!"=="4" goto ia4
if /i "!input!"=="5" goto ia5
if /i "!input!"=="M" cls & goto menu
if /i "!input!"=="R" cls & goto iawin_rev
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto iawin

:ia4
cls
echo.
echo %w% - Remove o provedor do Copilot, o AI Hub e o app Microsoft 365 Copilot (antigo Office).%b%
echo %w%   Alguns so voltam reinstalando pela Microsoft Store.%b%
echo.
choice /c:SN /n /m "   Remover os pacotes de IA? [S] Sim  [N] Nao "
if errorlevel 2 cls & goto iawin
set "ART_IA=pacotes"
goto ia_run

::Risco alto: pede confirmacao antes de apagar
:ia5
cls
echo.
echo %w% - ATENCAO: remove os modelos de IA locais e APAGA as capturas salvas pelo Recall.%b%
echo %w%   Isso e dificil de desfazer: os dados do Recall nao voltam.%b%
echo.
choice /c:SN /n /m "   Remover os arquivos de IA? [S] Sim  [N] Nao "
if errorlevel 2 cls & goto iawin
set "ART_IA=arquivos"
goto ia_run

:ia_run
call :art_log ia:!ART_IA!
cls
call :artps ia_apply
set "ART_IA="
call :art_done
cls
goto iawin

:iawin_rev
cls
echo.
echo.
echo.                                             %p%██╗░█████╗░   ██╗░░░░░░░██╗██╗███╗░░██╗██████╗░░█████╗░██╗░░░░░░░██╗░██████╗
echo.                                             %p%██║██╔══██╗   ██║░░██╗░░██║██║████╗░██║██╔══██╗██╔══██╗██║░░██╗░░██║██╔════╝
echo.                                             %p%██║███████║   ╚██╗████╗██╔╝██║██╔██╗██║██║░░██║██║░░██║╚██╗████╗██╔╝╚█████╗░
echo.                                             %p%██║██╔══██║   ░████╔═████║░██║██║╚████║██║░░██║██║░░██║░████╔═████║░░╚═══██╗
echo.                                             %p%██║██║░░██║   ░╚██╔╝░╚██╔╝░██║██║░╚███║██████╔╝╚█████╔╝░╚██╔╝░╚██╔╝░██████╔╝
echo.                                             %p%╚═╝╚═╝░░╚═╝   ░░╚═╝░░░╚═╝░░╚═╝╚═╝░░╚══╝╚═════╝░░╚════╝░░░╚═╝░░░╚═╝░░╚═════╝░
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                       %p%[%w%A%p%]%w% Reverter tudo
echo.
echo.                                                       %p%[%w%1%p%]%w% Restaurar Click To Do                          %p%[%w%2%p%]%w% Restaurar IA no Bloco de Notas
echo.
echo.                                                       %p%[%w%3%p%]%w% Restaurar IA no Paint                          %p%[%w%4%p%]%w% Reinstalar Pacotes de IA
echo.
echo.                                                       %p%[%w%5%p%]%w% Reinstalar Arquivos de IA
echo.
echo.
echo.                                                       %p%[%w%M%p%]%w% Voltar ao menu de IA
echo.
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════
echo.                                                       %w%Cada item aqui desfaz o que o item de mesmo numero fez
echo.                                                       %w%Pacotes que nao puderem ser reinstalados sao listados na tela
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
set "input="
set /p input=:
if /i "!input!"=="A" set "ART_IA=all" & goto iar_run
if "!input!"=="1" set "ART_IA=clicktodo" & goto iar_run
if "!input!"=="2" set "ART_IA=notepad" & goto iar_run
if "!input!"=="3" set "ART_IA=paint" & goto iar_run
if "!input!"=="4" set "ART_IA=pacotes" & goto iar_run
if "!input!"=="5" set "ART_IA=arquivos" & goto iar_run
if /i "!input!"=="M" cls & goto iawin
echo Entrada invalida
timeout /t 1 /nobreak >nul
goto iawin_rev

:iar_run
call :art_log -ia:!ART_IA!
cls
call :artps ia_revert
set "ART_IA="
call :art_done
cls
goto iawin_rev
