:7
:gpu
if defined ART_RECO goto reco_next
cls
echo.
echo.
echo.                                             %p%░█████████╗░                █████████╗░               ██╗░░░░░░██╗
echo.                                             %p%██╔═══════╝░                ██╔═════██╗               ██║░░░░░░██║
echo.                                             %p%██║░░░░░██╗░                █████████╔╝               ██║░░░░░░██║
echo.                                             %p%██║░░░░░╚██╗                ██╔══════╝░               ██║░░░░░░██║
echo.                                             %p%╚█████████╔╝                ██║░░░░░░░░               ╚█████████╔╝
echo.                                             %p%░╚════════╝░                ╚═╝░░░░░░░░               ░╚════════╝░
echo.                                             %b%══════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                          %p%[%w%1%p%]%w% Aplicar Otimizacoes para GPU NVIDIA
echo.
echo.                                                          %p%[%w%2%p%]%w% Aplicar Otimizacoes para GPU AMD
echo.
echo.                                                          %p%[%w%3%p%]%w% Aplicar Otimizacoes para GPU Intel
echo.
echo.                                                          %p%[%w%4%p%]%w% Ajustes de Jogos e Tela (HAGS, MPO, tela cheia)
echo.
echo.                                                          %p%[%w%5%p%]%w% Perfil por jogo (prioridade de CPU e GPU de um jogo)
echo.
echo.                                                          %p%[%w%6%p%]%w% GPU integrada Intel (plano grafico, efeitos visuais, memoria de video)
echo.
echo.
echo.
echo.                                                          %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                                          %p%[%w%R%p%]%w% Reverter Categoria
echo.
echo.                                             %b%══════════════════════════════════════════════════════════════════
echo.                                                           %w%Opcoes 1 a 3: tipo de GPU    4 a 6: jogos e GPU integrada
echo.
echo.                                                         %W%Otimiza sua GPU ajustando configuracoes 3D
echo.                                                        %W%Desativando economia de energia e muito mais
echo.                                             %b%══════════════════════════════════════════════════════════════════
echo.
set /p input=:
if /i %input% == 1 goto g1
if /i %input% == 2 goto g2
if /i %input% == 3 goto g3
if /i %input% == 4 goto gm_apply
if /i %input% == 5 goto gm_prof
if /i %input% == 6 goto gm_igpu
if /i %input% == M cls & goto menu
if /i %input% == R cls & goto gpu_rev

) ELSE (
echo Entrada invalida & goto MisspellRedirect12

:MisspellRedirect12
cls
echo Erro de digitacao detectado
timeout 2
goto RedirectMenu12


:RedirectMenu12
cls
goto :7


:gm_apply
call :art_log gm_apply
cls
call :artps game_apply
call :art_done
goto :7

:gm_igpu
call :art_log gm_igpu
cls
call :artps igpu_apply
call :art_done
goto :7

:gm_prof
call :art_log gm_prof
cls
call :artps game_profile
call :art_done
goto :7

:g3
call :art_log g3
cls
echo.
echo.
echo.                                                          %p%██╗███╗░░██╗████████╗███████╗██╗░░░░░   ░██████╗░██████╗░██╗░░░██╗
echo.                                                          %p%██║████╗░██║╚══██╔══╝██╔════╝██║░░░░░   ██╔════╝░██╔══██╗██║░░░██║
echo.                                                          %p%██║██╔██╗██║░░░██║░░░█████╗░░██║░░░░░   ██║░░██╗░██████╔╝██║░░░██║
echo.                                                          %p%██║██║╚████║░░░██║░░░██╔══╝░░██║░░░░░   ██║░░╚██╗██╔═══╝░██║░░░██║
echo.                                                          %p%██║██║░╚███║░░░██║░░░███████╗███████╗   ╚██████╔╝██║░░░░░╚██████╔╝
echo.                                                          %p%╚═╝╚═╝░░╚══╝░░░╚═╝░░░╚══════╝╚══════╝   ░╚═════╝░╚═╝░░░░░░╚═════╝░
echo.
echo.
call :artps snap_gpu_intel
echo %w% - Intel Gpu Tweaks%b%
set "GPUFOUND="
for /f "usebackq delims=" %%k in (`powershell -NoProfile -Command "Get-ChildItem 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}' | Where-Object { $_.PSChildName -match '[0-9]{4}$' -and ((Get-ItemProperty -LiteralPath $_.PSPath).MatchingDeviceId -match 'ven_8086') } | ForEach-Object { $_.Name }"`) do call :intel_class "%%k"
if not defined GPUFOUND echo %w% - Nenhuma GPU Intel encontrada. Ajustes do driver Intel ignorados.%b%


if defined GPUFOUND call :artps igpu_vram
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

:intel_class
set "GPUFOUND=1"
Reg.exe add "%~1" /v "Disable_OverlayDSQualityEnhancement" /t REG_DWORD /d "1" /f
Reg.exe add "%~1" /v "IncreaseFixedSegment" /t REG_DWORD /d "1" /f
Reg.exe add "%~1" /v "AdaptiveVsyncEnable" /t REG_DWORD /d "0" /f
Reg.exe add "%~1" /v "DisablePFonDP" /t REG_DWORD /d "1" /f
exit /b


:gpu_rev
cls
echo.
echo.
echo.                                             %p%░█████████╗░                █████████╗░               ██╗░░░░░░██╗
echo.                                             %p%██╔═══════╝░                ██╔═════██╗               ██║░░░░░░██║
echo.                                             %p%██║░░░░░██╗░                █████████╔╝               ██║░░░░░░██║
echo.                                             %p%██║░░░░░╚██╗                ██╔══════╝░               ██║░░░░░░██║
echo.                                             %p%╚█████████╔╝                ██║░░░░░░░░               ╚█████████╔╝
echo.                                             %p%░╚════════╝░                ╚═╝░░░░░░░░               ░╚════════╝░
echo.                                             %b%══════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                          %p%[%w%A%p%]%w% Reverter tudo
echo.
echo.                                                          %p%[%w%1%p%]%w% Restaurar GPU NVIDIA
echo.
echo.                                                          %p%[%w%2%p%]%w% Restaurar GPU AMD
echo.
echo.                                                          %p%[%w%3%p%]%w% Restaurar GPU Intel
echo.
echo.                                                          %p%[%w%4%p%]%w% Restaurar Jogos e Tela (HAGS, MPO, tela cheia)
echo.
echo.                                                          %p%[%w%5%p%]%w% Restaurar Perfil por Jogo
echo.
echo.                                                          %p%[%w%6%p%]%w% Restaurar GPU Integrada Intel
echo.
echo.
echo.                                                          %p%[%w%M%p%]%w% Voltar a Ajustes de GPU
echo.
echo.                                             %b%══════════════════════════════════════════════════════════════════%w%
echo.                                             %w%Cada item aqui desfaz o que o item de mesmo numero da pagina Ajustes de GPU fez
echo.                                                      %w%Se o ART nao aplicou o item neste PC, nada muda
echo.                                             %b%══════════════════════════════════════════════════════════════════%w%
echo.
set "input="
set /p input=:
if /i "!input!"=="A" goto gpu_rev_a
if /i "!input!"=="1" goto gpu_rev1
if /i "!input!"=="2" goto gpu_rev2
if /i "!input!"=="3" goto gpu_rev3
if /i "!input!"=="4" goto gpu_rev4
if /i "!input!"=="5" goto gpu_rev5
if /i "!input!"=="6" goto gpu_rev6
if /i "!input!"=="M" cls & goto :7
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto gpu_rev

:gpu_rev_a
call :art_log -g1
call :art_log -g2
call :art_log -g3
call :art_log -gm_apply
call :art_log -gm_prof
call :art_log -gm_igpu
cls
call :artps gpu_rev_all
call :art_done
cls
goto gpu_rev

:gpu_rev1
call :art_log -g1
cls
call :artps gpu_rev_nvidia
call :art_done
cls
goto gpu_rev

:gpu_rev2
call :art_log -g2
cls
call :artps gpu_rev_amd
call :art_done
cls
goto gpu_rev

:gpu_rev3
call :art_log -g3
cls
call :artps gpu_rev_intel
call :art_done
cls
goto gpu_rev

:gpu_rev4
call :art_log -gm_apply
cls
call :artps game_rev_tela
call :art_done
cls
goto gpu_rev

:gpu_rev5
call :art_log -gm_prof
cls
call :artps game_rev_perfil
call :art_done
cls
goto gpu_rev

:gpu_rev6
call :art_log -gm_igpu
cls
call :artps igpu_revert
call :art_done
cls
goto gpu_rev

