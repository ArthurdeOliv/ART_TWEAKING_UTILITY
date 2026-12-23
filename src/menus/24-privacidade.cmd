:priv
cls
echo.
echo.
echo.                                            %p%██████╗░██████╗░██╗██╗░░░██╗░█████╗░░█████╗░██╗██████╗░░█████╗░██████╗░███████╗
echo.                                            %p%██╔══██╗██╔══██╗██║██║░░░██║██╔══██╗██╔══██╗██║██╔══██╗██╔══██╗██╔══██╗██╔════╝
echo.                                            %p%██████╔╝██████╔╝██║╚██╗░██╔╝███████║██║░░╚═╝██║██║░░██║███████║██║░░██║█████╗░░
echo.                                            %p%██╔═══╝░██╔══██╗██║░╚████╔╝░██╔══██║██║░░██╗██║██║░░██║██╔══██║██║░░██║██╔══╝░░
echo.                                            %p%██║░░░░░██║░░██║██║░░╚██╔╝░░██║░░██║╚█████╔╝██║██████╔╝██║░░██║██████╔╝███████╗
echo.                                            %p%╚═╝░░░░░╚═╝░░╚═╝╚═╝░░░╚═╝░░░╚═╝░░╚═╝░╚════╝░╚═╝╚═════╝░╚═╝░░╚═╝╚═════╝░╚══════╝
echo.                                            %b%════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                      %p%[%w%1%p%]%w% Permissoes dos Apps                                 %p%[%w%2%p%]%w% Desativar Camera na Tela de Bloqueio
echo.
echo.                                                      %p%[%w%3%p%]%w% Desativar DRM Online e Voz na Nuvem                 %p%[%w%4%p%]%w% Desativar Pedidos de Avaliacao
echo.
echo.                                                      %p%[%w%5%p%]%w% Bloquear Programas Automaticos do Fabricante        %p%[%w%6%p%]%w% Desativar Login por Digital e Rosto
echo.
echo.                                                      %p%[%w%7%p%]%w% Impedir Criptografia Automatica                     %p%[%w%8%p%]%w% Desativar Atualizacao Automatica Google/Adobe
echo.
echo.                                                      %p%[%w%9%p%]%w% Desativar Envio de Dados de Outros Programas         %p%[%w%10%p%]%w% Desativar Isolamento de Nucleo
echo.
echo.
echo.                                                      %p%[%w%M%p%]%w% Voltar ao menu                                      %p%[%w%R%p%]%w% Reverter Categoria
echo.
echo.                                            %b%════════════════════════════════════════════════════════════════════════════════════════════════════════
echo.                                                      %p%1%w% - Escolher o que apps podem acessar: camera, microfone, local...
echo.                                                      %p%2%w% - Impede usar a camera com o PC bloqueado
echo.                                                      %p%3%w% - Sem ditado online; videos protegidos antigos podem falhar
echo.                                                      %p%4%w% - O Windows para de pedir sua opiniao em avisos
echo.                                                      %p%5%w% - Bloqueia o que a placa-mae instala sozinha no boot (WPBT)
echo.                                                      %p%6%w% - Desliga o Windows Hello; entre com senha ou PIN (Risco Alto)
echo.                                                      %p%7%w% - Impede o BitLocker de ligar sozinho (Risco Alto)
echo.                                                      %p%8%w% - Chrome e Acrobat param de se atualizar
echo.                                                      %p%9%w% - Adobe, VS Code, Media Player, PowerShell e CCleaner
echo.                                                      %p%10%w% - Desliga a Integridade da Memoria; menos protecao (Risco Alto)
echo.
echo.                                                      %w%Cada ajuste guarda o valor original e pode ser desfeito na opcao R
echo.                                                      %w%Os itens 6, 7, 8 e 10 pedem confirmacao
echo.                                            %b%════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
set "input="
set /p input=:
if /i "!input!"=="1" goto priv_acc
if /i "!input!"=="2" set "ART_PV=camlock" & set "ART_PVBACK=priv" & goto priv_run
if /i "!input!"=="3" set "ART_PV=drm" & set "ART_PVBACK=priv" & goto priv_run
if /i "!input!"=="4" set "ART_PV=feedback" & set "ART_PVBACK=priv" & goto priv_run
if /i "!input!"=="5" set "ART_PV=wpbt" & set "ART_PVBACK=priv" & goto priv_run
if /i "!input!"=="6" goto priv6
if /i "!input!"=="7" goto priv7
if /i "!input!"=="8" goto priv8
if /i "!input!"=="9" set "ART_PV=telemetry" & set "ART_PVBACK=priv" & goto priv_run
if /i "!input!"=="10" goto priv10
if /i "!input!"=="M" cls & goto menu
if /i "!input!"=="R" cls & goto priv_rev
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto priv

:priv6
cls
echo.
echo %w% - ATENCAO: o Windows Hello por digital e rosto para de funcionar.%b%
echo %w%   Confira antes se voce sabe a senha ou o PIN.%b%
echo.
choice /c:SN /n /m "   Desativar a biometria? [S] Sim  [N] Nao "
if errorlevel 2 cls & goto priv
set "ART_PV=bio"
set "ART_PVBACK=priv"
goto priv_run

:priv7
cls
echo.
echo %w% - ATENCAO: o disco pode ficar sem criptografia, e os dados desprotegidos em caso de roubo.%b%
echo %w%   Unidades ja criptografadas nao sao alteradas.%b%
echo.
choice /c:SN /n /m "   Impedir a criptografia automatica? [S] Sim  [N] Nao "
if errorlevel 2 cls & goto priv
set "ART_PV=bitlocker"
set "ART_PVBACK=priv"
goto priv_run

:priv8
cls
echo.
echo %w% - ATENCAO: Chrome, Acrobat e outros deixam de receber correcoes sozinhos.%b%
echo %w%   Voce tera que atualizar manualmente.%b%
echo.
choice /c:SN /n /m "   Desativar os atualizadores? [S] Sim  [N] Nao "
if errorlevel 2 cls & goto priv
set "ART_PV=updaters"
set "ART_PVBACK=priv"
goto priv_run

:priv10
cls
echo.
echo %w% - ATENCAO: o PC fica mais exposto a drivers maliciosos.%b%
echo %w%   Alguns jogos com anti-cheat podem exigir este recurso ligado.%b%
echo.
choice /c:SN /n /m "   Desativar o Isolamento de Nucleo? [S] Sim  [N] Nao "
if errorlevel 2 cls & goto priv
set "ART_PV=isolation"
set "ART_PVBACK=priv"
goto priv_run

:priv_run
call :art_log pv:!ART_PV!
cls
call :artps priv_apply
set "ART_PV="
call :art_done
cls
goto %ART_PVBACK%

:priv_rev
cls
echo.
echo.
echo.                                            %p%██████╗░██████╗░██╗██╗░░░██╗░█████╗░░█████╗░██╗██████╗░░█████╗░██████╗░███████╗
echo.                                            %p%██╔══██╗██╔══██╗██║██║░░░██║██╔══██╗██╔══██╗██║██╔══██╗██╔══██╗██╔══██╗██╔════╝
echo.                                            %p%██████╔╝██████╔╝██║╚██╗░██╔╝███████║██║░░╚═╝██║██║░░██║███████║██║░░██║█████╗░░
echo.                                            %p%██╔═══╝░██╔══██╗██║░╚████╔╝░██╔══██║██║░░██╗██║██║░░██║██╔══██║██║░░██║██╔══╝░░
echo.                                            %p%██║░░░░░██║░░██║██║░░╚██╔╝░░██║░░██║╚█████╔╝██║██████╔╝██║░░██║██████╔╝███████╗
echo.                                            %p%╚═╝░░░░░╚═╝░░╚═╝╚═╝░░░╚═╝░░░╚═╝░░╚═╝░╚════╝░╚═╝╚═════╝░╚═╝░░╚═╝╚═════╝░╚══════╝
echo.                                            %b%════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                      %p%[%w%1%p%]%w% Restaurar Permissoes dos Apps                           %p%[%w%2%p%]%w% Restaurar Camera na Tela de Bloqueio
echo.
echo.                                                      %p%[%w%3%p%]%w% Restaurar DRM Online e Voz na Nuvem                     %p%[%w%4%p%]%w% Restaurar Pedidos de Avaliacao
echo.
echo.                                                      %p%[%w%5%p%]%w% Restaurar Programas Automaticos do Fabricante           %p%[%w%6%p%]%w% Restaurar Login por Digital e Rosto
echo.
echo.                                                      %p%[%w%7%p%]%w% Restaurar Criptografia Automatica                       %p%[%w%8%p%]%w% Restaurar Atualizacao Automatica Google/Adobe
echo.
echo.                                                      %p%[%w%9%p%]%w% Restaurar Envio de Dados de Outros Programas            %p%[%w%10%p%]%w% Restaurar Isolamento de Nucleo
echo.
echo.
echo.                                                      %p%[%w%A%p%]%w% Reverter tudo                                       %p%[%w%M%p%]%w% Voltar ao menu de Privacidade
echo.
echo.                                            %b%════════════════════════════════════════════════════════════════════════════════════════════════════════
echo.                                                      %w%Cada item aqui desfaz o que o item de mesmo numero fez
echo.                                            %b%════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
set "input="
set /p input=:
if /i "!input!"=="A" set "ART_PV=all" & set "ART_PVBACK=priv_rev" & goto priv_undo
if /i "!input!"=="1" set "ART_PV=acc-all" & set "ART_PVBACK=priv_rev" & goto priv_undo
if /i "!input!"=="2" set "ART_PV=camlock" & set "ART_PVBACK=priv_rev" & goto priv_undo
if /i "!input!"=="3" set "ART_PV=drm" & set "ART_PVBACK=priv_rev" & goto priv_undo
if /i "!input!"=="4" set "ART_PV=feedback" & set "ART_PVBACK=priv_rev" & goto priv_undo
if /i "!input!"=="5" set "ART_PV=wpbt" & set "ART_PVBACK=priv_rev" & goto priv_undo
if /i "!input!"=="6" set "ART_PV=bio" & set "ART_PVBACK=priv_rev" & goto priv_undo
if /i "!input!"=="7" set "ART_PV=bitlocker" & set "ART_PVBACK=priv_rev" & goto priv_undo
if /i "!input!"=="8" set "ART_PV=updaters" & set "ART_PVBACK=priv_rev" & goto priv_undo
if /i "!input!"=="9" set "ART_PV=telemetry" & set "ART_PVBACK=priv_rev" & goto priv_undo
if /i "!input!"=="10" set "ART_PV=isolation" & set "ART_PVBACK=priv_rev" & goto priv_undo
if /i "!input!"=="M" cls & goto priv
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto priv_rev

:priv_undo
call :art_log -pv:!ART_PV!
cls
call :artps priv_revert
set "ART_PV="
call :art_done
cls
goto %ART_PVBACK%

:priv_acc
cls
echo.
echo.
echo.                                            %p%██████╗░██████╗░██╗██╗░░░██╗░█████╗░░█████╗░██╗██████╗░░█████╗░██████╗░███████╗
echo.                                            %p%██╔══██╗██╔══██╗██║██║░░░██║██╔══██╗██╔══██╗██║██╔══██╗██╔══██╗██╔══██╗██╔════╝
echo.                                            %p%██████╔╝██████╔╝██║╚██╗░██╔╝███████║██║░░╚═╝██║██║░░██║███████║██║░░██║█████╗░░
echo.                                            %p%██╔═══╝░██╔══██╗██║░╚████╔╝░██╔══██║██║░░██╗██║██║░░██║██╔══██║██║░░██║██╔══╝░░
echo.                                            %p%██║░░░░░██║░░██║██║░░╚██╔╝░░██║░░██║╚█████╔╝██║██████╔╝██║░░██║██████╔╝███████╗
echo.                                            %p%╚═╝░░░░░╚═╝░░╚═╝╚═╝░░░╚═╝░░░╚═╝░░╚═╝░╚════╝░╚═╝╚═════╝░╚═╝░░╚═╝╚═════╝░╚══════╝
echo.                                            %b%════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                      %p%[%w%1%p%]%w% Bloquear Localizacao                                %p%[%w%2%p%]%w% Bloquear Camera
echo.
echo.                                                      %p%[%w%3%p%]%w% Bloquear Microfone                                  %p%[%w%4%p%]%w% Bloquear Arquivos e Pastas
echo.
echo.                                                      %p%[%w%5%p%]%w% Bloquear Informacoes da Conta                       %p%[%w%6%p%]%w% Bloquear Contatos
echo.
echo.                                                      %p%[%w%7%p%]%w% Bloquear E-mail                                     %p%[%w%8%p%]%w% Bloquear Calendario
echo.
echo.                                                      %p%[%w%9%p%]%w% Bloquear Chamadas e Historico                       %p%[%w%10%p%]%w% Bloquear Mensagens
echo.
echo.                                                      %p%[%w%11%p%]%w% Bloquear Tarefas                                   %p%[%w%12%p%]%w% Bloquear Radios
echo.
echo.                                                      %p%[%w%13%p%]%w% Bloquear Diagnostico de Apps                       %p%[%w%14%p%]%w% Bloquear Atividade e Movimento
echo.
echo.
echo.                                                      %p%[%w%T%p%]%w% Bloquear todos                                      %p%[%w%M%p%]%w% Voltar
echo.
echo.                                                      %p%[%w%R%p%]%w% Reverter Categoria
echo.
echo.                                            %b%════════════════════════════════════════════════════════════════════════════════════════════════════════
echo.                                                      %w%Bloquear camera ou microfone quebra chamadas de video, inclusive em programas comuns
echo.                                                      %w%Notificacoes ja sao tratadas em outro menu
echo.                                            %b%════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
set "input="
set /p input=:
if /i "!input!"=="1" set "ART_PV=acc-location" & set "ART_PVBACK=priv_acc" & goto priv_run
if /i "!input!"=="2" set "ART_PV=acc-webcam" & set "ART_PVBACK=priv_acc" & goto priv_run
if /i "!input!"=="3" set "ART_PV=acc-microphone" & set "ART_PVBACK=priv_acc" & goto priv_run
if /i "!input!"=="4" set "ART_PV=acc-files" & set "ART_PVBACK=priv_acc" & goto priv_run
if /i "!input!"=="5" set "ART_PV=acc-account" & set "ART_PVBACK=priv_acc" & goto priv_run
if /i "!input!"=="6" set "ART_PV=acc-contacts" & set "ART_PVBACK=priv_acc" & goto priv_run
if /i "!input!"=="7" set "ART_PV=acc-email" & set "ART_PVBACK=priv_acc" & goto priv_run
if /i "!input!"=="8" set "ART_PV=acc-calendar" & set "ART_PVBACK=priv_acc" & goto priv_run
if /i "!input!"=="9" set "ART_PV=acc-calls" & set "ART_PVBACK=priv_acc" & goto priv_run
if /i "!input!"=="10" set "ART_PV=acc-messages" & set "ART_PVBACK=priv_acc" & goto priv_run
if /i "!input!"=="11" set "ART_PV=acc-tasks" & set "ART_PVBACK=priv_acc" & goto priv_run
if /i "!input!"=="12" set "ART_PV=acc-radios" & set "ART_PVBACK=priv_acc" & goto priv_run
if /i "!input!"=="13" set "ART_PV=acc-diag" & set "ART_PVBACK=priv_acc" & goto priv_run
if /i "!input!"=="14" set "ART_PV=acc-motion" & set "ART_PVBACK=priv_acc" & goto priv_run
if /i "!input!"=="T" goto priv_accall
if /i "!input!"=="M" cls & goto priv
if /i "!input!"=="R" cls & goto priv_accrev
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto priv_acc

:priv_accall
cls
echo.
echo %w% - ATENCAO: camera, microfone e localizacao deixam de funcionar nos programas.%b%
echo.
choice /c:SN /n /m "   Bloquear todos os acessos? [S] Sim  [N] Nao "
if errorlevel 2 cls & goto priv_acc
set "ART_PV=acc-all"
set "ART_PVBACK=priv_acc"
goto priv_run

:priv_accrev
cls
echo.
echo.
echo.                                            %p%██████╗░██████╗░██╗██╗░░░██╗░█████╗░░█████╗░██╗██████╗░░█████╗░██████╗░███████╗
echo.                                            %p%██╔══██╗██╔══██╗██║██║░░░██║██╔══██╗██╔══██╗██║██╔══██╗██╔══██╗██╔══██╗██╔════╝
echo.                                            %p%██████╔╝██████╔╝██║╚██╗░██╔╝███████║██║░░╚═╝██║██║░░██║███████║██║░░██║█████╗░░
echo.                                            %p%██╔═══╝░██╔══██╗██║░╚████╔╝░██╔══██║██║░░██╗██║██║░░██║██╔══██║██║░░██║██╔══╝░░
echo.                                            %p%██║░░░░░██║░░██║██║░░╚██╔╝░░██║░░██║╚█████╔╝██║██████╔╝██║░░██║██████╔╝███████╗
echo.                                            %p%╚═╝░░░░░╚═╝░░╚═╝╚═╝░░░╚═╝░░░╚═╝░░╚═╝░╚════╝░╚═╝╚═════╝░╚═╝░░╚═╝╚═════╝░╚══════╝
echo.                                            %b%════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                      %p%[%w%1%p%]%w% Restaurar Localizacao                               %p%[%w%2%p%]%w% Restaurar Camera
echo.
echo.                                                      %p%[%w%3%p%]%w% Restaurar Microfone                                 %p%[%w%4%p%]%w% Restaurar Arquivos e Pastas
echo.
echo.                                                      %p%[%w%5%p%]%w% Restaurar Informacoes da Conta                      %p%[%w%6%p%]%w% Restaurar Contatos
echo.
echo.                                                      %p%[%w%7%p%]%w% Restaurar E-mail                                    %p%[%w%8%p%]%w% Restaurar Calendario
echo.
echo.                                                      %p%[%w%9%p%]%w% Restaurar Chamadas e Historico                      %p%[%w%10%p%]%w% Restaurar Mensagens
echo.
echo.                                                      %p%[%w%11%p%]%w% Restaurar Tarefas                                  %p%[%w%12%p%]%w% Restaurar Radios
echo.
echo.                                                      %p%[%w%13%p%]%w% Restaurar Diagnostico de Apps                      %p%[%w%14%p%]%w% Restaurar Atividade e Movimento
echo.
echo.
echo.                                                      %p%[%w%A%p%]%w% Reverter tudo                                       %p%[%w%M%p%]%w% Voltar
echo.
echo.                                            %b%════════════════════════════════════════════════════════════════════════════════════════════════════════
echo.                                                      %w%Cada item aqui desfaz o que o item de mesmo numero fez
echo.                                            %b%════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
set "input="
set /p input=:
if /i "!input!"=="A" set "ART_PV=acc-all" & set "ART_PVBACK=priv_accrev" & goto priv_undo
if /i "!input!"=="1" set "ART_PV=acc-location" & set "ART_PVBACK=priv_accrev" & goto priv_undo
if /i "!input!"=="2" set "ART_PV=acc-webcam" & set "ART_PVBACK=priv_accrev" & goto priv_undo
if /i "!input!"=="3" set "ART_PV=acc-microphone" & set "ART_PVBACK=priv_accrev" & goto priv_undo
if /i "!input!"=="4" set "ART_PV=acc-files" & set "ART_PVBACK=priv_accrev" & goto priv_undo
if /i "!input!"=="5" set "ART_PV=acc-account" & set "ART_PVBACK=priv_accrev" & goto priv_undo
if /i "!input!"=="6" set "ART_PV=acc-contacts" & set "ART_PVBACK=priv_accrev" & goto priv_undo
if /i "!input!"=="7" set "ART_PV=acc-email" & set "ART_PVBACK=priv_accrev" & goto priv_undo
if /i "!input!"=="8" set "ART_PV=acc-calendar" & set "ART_PVBACK=priv_accrev" & goto priv_undo
if /i "!input!"=="9" set "ART_PV=acc-calls" & set "ART_PVBACK=priv_accrev" & goto priv_undo
if /i "!input!"=="10" set "ART_PV=acc-messages" & set "ART_PVBACK=priv_accrev" & goto priv_undo
if /i "!input!"=="11" set "ART_PV=acc-tasks" & set "ART_PVBACK=priv_accrev" & goto priv_undo
if /i "!input!"=="12" set "ART_PV=acc-radios" & set "ART_PVBACK=priv_accrev" & goto priv_undo
if /i "!input!"=="13" set "ART_PV=acc-diag" & set "ART_PVBACK=priv_accrev" & goto priv_undo
if /i "!input!"=="14" set "ART_PV=acc-motion" & set "ART_PVBACK=priv_accrev" & goto priv_undo
if /i "!input!"=="M" cls & goto priv_acc
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto priv_accrev
