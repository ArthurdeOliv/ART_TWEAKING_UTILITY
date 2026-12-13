:Menu
if defined ART_RECO goto reco_next
chcp 65001 >nul 2>&1
cls
echo.
echo.
echo.
echo.                                             %b%╔════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════╗
echo.                                             %b%║%p%░░░░░█████╗░██████╗░████████╗░░░░░░░░░░██╗░░░██╗████████╗██╗██╗░░░░░██╗████████╗██╗░░░██╗░░░░░░░░░░█████╗░░░░██████╗░░░░░░░██╗░░░░░░%b%%b%║
echo.                                             %b%║%p%░░░░██╔══██╗██╔══██╗╚══██╔══╝░░░░░░░░░░██║░░░██║╚══██╔══╝██║██║░░░░░██║╚══██╔══╝╚██╗░██╔╝░░░░░░░░░██╔══██╗░░░╚════██╗░░░░░███║░░░░░░%b%%b%║
echo.                                             %b%║%p%░░░░███████║██████╔╝░░░██║░░░░░░░░░░░░░██║░░░██║░░░██║░░░██║██║░░░░░██║░░░██║░░░░╚████╔╝░░░░░░░░░░██║░░██║░░░░█████╔╝░░░░░╚██║░░░░░░%b%%b%║
echo.                                             %b%║%p%░░░░██╔══██║██╔══██╗░░░██║░░░░░░░░░░░░░██║░░░██║░░░██║░░░██║██║░░░░░██║░░░██║░░░░░╚██╔╝░░░░░░░░░░░██║░░██║░░░██╔═══╝░░░░░░░██║░░░░░░%b%%b%║
echo.                                             %b%║%p%░░░░██║░░██║██║░░██║░░░██║░░░░░░░░░░░░░╚██████╔╝░░░██║░░░██║███████╗██║░░░██║░░░░░░██║░░░░░░░░░░░░╚█████╔╝██╗███████╗██╗░░░██║░░░░░░%b%%b%║
echo.                                             %b%║%p%░░░░╚═╝░░╚═╝╚═╝░░╚═╝░░░╚═╝░░░░░░░░░░░░░░╚═════╝░░░░╚═╝░░░╚═╝╚══════╝╚═╝░░░╚═╝░░░░░░╚═╝░░░░░░░░░░░░░╚════╝░╚═╝╚══════╝╚═╝░░░╚═╝░░░░░░%b%%b%║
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
echo.                                             %b%║         %p%[%w%13%p%]%w% Corrigir Arquivos            %p%[%w%14%p%]%w% Ajustes de Rede                   %p%[%w%15%p%]%w% Relatorio / Checagens               %b%         %b%║
echo.                                             %b%║                                                                                                                                    ║
echo.                                             %b%╠════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════╣
echo.                                             %b%║                                                                                                                                    ║
echo.                                             %b%║         %p%[%w%P%p%]%w% Backup / Restauracao          %p%[%w%X%p%]%w% Sair do Utilitario                                                          %b%         %b%║
echo.                                             %b%║                                                                                                                                    ║
echo.                                             %b%║                                                                                                                                    ║
echo.                                             %b%║                                                                                                                                    ║
echo.                                             %b%║                                                                                                                                    ║
echo.                                             %b%║                   %w%Feito e distribuido por ART TWEAKS, 2026 * Versao 0.2.1 * Atualizado em 12 de Dezembro de 2026 %b%                   %b%║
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
if /i %input% == 15 goto 14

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
powershell -NoProfile -ExecutionPolicy Bypass -Command "$k='HKCU:\SOFTWARE\Microsoft\DirectX\UserGpuPreferences'; if (-not (Test-Path $k)) { New-Item -Path $k -Force | Out-Null }; $v=(Get-ItemProperty -Path $k -ErrorAction SilentlyContinue).DirectXUserGlobalSettings; $h=[ordered]@{}; foreach ($p in ([string]$v -split ';')) { if ($p -match '^(.+?)=(.*)$') { $h[$Matches[1]]=$Matches[2] } }; $h['VRROptimizeEnable']='0'; $h['SwapEffectUpgradeEnable']='1'; $s=(($h.Keys | ForEach-Object { $_ + '=' + $h[$_] }) -join ';') + ';'; Set-ItemProperty -Path $k -Name DirectXUserGlobalSettings -Value $s -Type String" >nul 2>&1
exit /b

:restart_explorer
::Fecha o Explorer, espera o Windows reabri-lo sozinho e, se nao voltar, abre de novo
echo %w% - Reiniciando o Explorer (a barra de tarefas some por alguns segundos)%b%
taskkill /f /im explorer.exe >nul 2>&1
set "ART_EXP_N=0"
:restart_explorer_wait
timeout /t 2 /nobreak >nul
tasklist /fi "imagename eq explorer.exe" /nh 2>nul | find /i "explorer.exe" >nul && exit /b
set /a ART_EXP_N+=1
if %ART_EXP_N% EQU 2 start "" "%SystemRoot%\explorer.exe"
if %ART_EXP_N% LSS 5 goto restart_explorer_wait
echo %w% - O Explorer nao voltou sozinho. Se a barra de tarefas nao aparecer, pressione Ctrl+Shift+Esc, escolha Executar nova tarefa e digite explorer.exe%b%
exit /b

:ensure_explorer
::Nao fecha nada: so abre o Explorer se ele nao estiver rodando (barra de tarefas ausente)
tasklist /fi "imagename eq explorer.exe" /nh 2>nul | find /i "explorer.exe" >nul && exit /b
echo %w% - O Explorer nao estava aberto. Iniciando a barra de tarefas%b%
start "" "%SystemRoot%\explorer.exe"
exit /b


