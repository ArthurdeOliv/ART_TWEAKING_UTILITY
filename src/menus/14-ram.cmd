:5
:RAM
cls
echo.
echo.
echo.                                             %p%███╗░░░███╗   ██████████╗   ███╗░░░███╗   ░████████╗░   █████████╗░  ██╗░░░██╗
echo.                                             %p%████╗░████║   ██╔═══════╝   ████╗░████║   ██╔═════██╗   ██╔═════██╗  ╚██╗░██╔╝
echo.                                             %p%██╔████╔██║   ████████╗░░   ██╔████╔██║   ██║░░░░░██║   █████████╔╝  ░╚████╔╝░
echo.                                             %p%██║╚██╔╝██║   ██╔═════╝░░   ██║╚██╔╝██║   ██║░░░░░██║   ██╔═════██╗  ░░╚██╔╝░░
echo.                                             %p%██║░╚═╝░██║   ██████████╗   ██║░╚═╝░██║   ╚████████╔╝   ██║░░░░░██║  ░░░██║░░░
echo.                                             %p%╚═╝░░░░░╚═╝   ╚═════════╝   ╚═╝░░░░░╚═╝   ░╚═══════╝░   ╚═╝░░░░░╚═╝  ░░░╚═╝░░░
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════%w%
echo.                                                                     Selecione quanta RAM voce tem:
echo.
echo.                                                                 %p%[%w%1%p%]%w% 4GB       %p%[%w%2%p%]%w% 8GB       %p%[%w%3%p%]%w% 12GB
echo.
echo.                                                                 %p%[%w%4%p%]%w% 16GB      %p%[%w%5%p%]%w% 24GB      %p%[%w%6%p%]%w% 32GB
echo.
echo.                                                                 %p%[%w%7%p%]%w% 48GB      %p%[%w%8%p%]%w% 64GB      %p%[%w%9%p%]%w% 128GB
echo.
echo.
echo.
echo.                                                                 %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                                                 %p%[%w%R%p%]%w% Reverter Categoria
echo.
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════%w%
echo.                                                   %w%Otimiza varios valores de registro da RAM para o melhor desempenho
echo.                                                      %W%Desativa varios recursos inuteis que atrapalham o desempenho
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.

set /p input=:
if /i %input% == 1 goto 4GB
if /i %input% == 2 goto 8GB
if /i %input% == 3 goto 12GB
if /i %input% == 4 goto 16GB
if /i %input% == 5 goto 24GB
if /i %input% == 6 goto 32GB
if /i %input% == 7 goto 48GB
if /i %input% == 8 goto 64GB
if /i %input% == 9 goto 128GB
if /i %input% == M cls & goto menu
if /i %input% == R cls & goto ram_rev

) ELSE (
echo Entrada invalida & goto MisspellRedirect16

:MisspellRedirect16
cls
echo Erro de digitacao detectado
timeout 2
goto RedirectMenu16

:RedirectMenu16
cls
goto :5

:4GB
call :art_log ram
call :artps snap_ram
chcp 437 >nul 2>&1
echo %w% - Ativando Compressao de Memoria%b%
PowerShell -Command "Enable-MMAgent -MemoryCompression" > nul 2>&1
chcp 65001 >nul 2>&1

echo %w% - Configurando Best SvcHostSplitThresholdInKB for your ram size%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control" /v "SvcHostSplitThresholdInKB" /t REG_DWORD /d "4194304" /f 


goto rest

:8GB
call :art_log ram
call :artps snap_ram
chcp 437 >nul 2>&1
echo %w% - Ativando Compressao de Memoria%b%
PowerShell -Command "Enable-MMAgent -MemoryCompression" > nul 2>&1
chcp 65001 >nul 2>&1

echo %w% - Configurando Best SvcHostSplitThresholdInKB for your ram size%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control" /v "SvcHostSplitThresholdInKB" /t REG_DWORD /d "8388608" /f 


goto rest

:12GB
call :art_log ram
call :artps snap_ram
chcp 437 >nul 2>&1
echo %w% - Ativando Compressao de Memoria%b%
PowerShell -Command "Enable-MMAgent -MemoryCompression" > nul 2>&1
chcp 65001 >nul 2>&1

echo %w% - Configurando Best SvcHostSplitThresholdInKB for your ram size%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control" /v "SvcHostSplitThresholdInKB" /t REG_DWORD /d "12582912" /f 


goto rest

:16GB
call :art_log ram
call :artps snap_ram

chcp 437 >nul 2>&1
echo %w% - Desativando Compressao de Memoria%b%
PowerShell -Command "Disable-MMAgent -MemoryCompression" > nul 2>&1
chcp 65001 >nul 2>&1

echo %w% - Configurando Best SvcHostSplitThresholdInKB for your ram size%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control" /v "SvcHostSplitThresholdInKB" /t REG_DWORD /d "16777216" /f 


goto rest

:24GB
call :art_log ram
call :artps snap_ram
chcp 437 >nul 2>&1
echo %w% - Desativando Compressao de Memoria%b%
PowerShell -Command "Disable-MMAgent -MemoryCompression" > nul 2>&1
chcp 65001 >nul 2>&1

echo %w% - Configurando Best SvcHostSplitThresholdInKB for your ram size%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control" /v "SvcHostSplitThresholdInKB" /t REG_DWORD /d "25165824" /f 


goto rest

:32GB
call :art_log ram
call :artps snap_ram
chcp 437 >nul 2>&1
echo %w% - Desativando Compressao de Memoria%b%
PowerShell -Command "Disable-MMAgent -MemoryCompression" > nul 2>&1
chcp 65001 >nul 2>&1

echo %w% - Configurando Best SvcHostSplitThresholdInKB for your ram size%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control" /v "SvcHostSplitThresholdInKB" /t REG_DWORD /d "33554432" /f 


goto rest

:48GB
call :art_log ram
call :artps snap_ram
chcp 437 >nul 2>&1
echo %w% - Desativando Compressao de Memoria%b%
PowerShell -Command "Disable-MMAgent -MemoryCompression" > nul 2>&1
chcp 65001 >nul 2>&1

echo %w% - Configurando Best SvcHostSplitThresholdInKB for your ram size%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control" /v "SvcHostSplitThresholdInKB" /t REG_DWORD /d "50331648" /f 


goto rest

:64GB
call :art_log ram
call :artps snap_ram
chcp 437 >nul 2>&1
echo %w% - Desativando Compressao de Memoria%b%
PowerShell -Command "Disable-MMAgent -MemoryCompression" > nul 2>&1
chcp 65001 >nul 2>&1

echo %w% - Configurando Best SvcHostSplitThresholdInKB for your ram size%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control" /v "SvcHostSplitThresholdInKB" /t REG_DWORD /d "67108864" /f 


goto rest

:128GB
call :art_log ram
call :artps snap_ram
chcp 437 >nul 2>&1
echo %w% - Desativando Compressao de Memoria%b%
PowerShell -Command "Disable-MMAgent -MemoryCompression" > nul 2>&1
chcp 65001 >nul 2>&1

echo %w% - Configurando Best SvcHostSplitThresholdInKB for your ram size%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control" /v "SvcHostSplitThresholdInKB" /t REG_DWORD /d "134217728" /f 


goto rest

:rest

echo %w% - Desativando Combinacao de Paginas%b%
chcp 437 >nul 2>&1
PowerShell -Command "Disable-MMAgent -PageCombining" > nul 2>&1
chcp 65001 >nul 2>&1

echo %w% - Desativando Paging Executive%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "DisablePagingExecutive" /t REG_DWORD /d "1" /f 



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


:ram_rev
cls
echo.
echo.
echo.                                             %p%███╗░░░███╗   ██████████╗   ███╗░░░███╗   ░████████╗░   █████████╗░  ██╗░░░██╗
echo.                                             %p%████╗░████║   ██╔═══════╝   ████╗░████║   ██╔═════██╗   ██╔═════██╗  ╚██╗░██╔╝
echo.                                             %p%██╔████╔██║   ████████╗░░   ██╔████╔██║   ██║░░░░░██║   █████████╔╝  ░╚████╔╝░
echo.                                             %p%██║╚██╔╝██║   ██╔═════╝░░   ██║╚██╔╝██║   ██║░░░░░██║   ██╔═════██╗  ░░╚██╔╝░░
echo.                                             %p%██║░╚═╝░██║   ██████████╗   ██║░╚═╝░██║   ╚████████╔╝   ██║░░░░░██║  ░░░██║░░░
echo.                                             %p%╚═╝░░░░░╚═╝   ╚═════════╝   ╚═╝░░░░░╚═╝   ░╚═══════╝░   ╚═╝░░░░░╚═╝  ░░░╚═╝░░░
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                                 %p%[%w%1%p%]%w% Restaurar Ajustes de Memoria (compressao, paginas, SvcHost, Paging Executive)
echo.
echo.
echo.                                                                 %p%[%w%M%p%]%w% Voltar a Memoria/RAM
echo.
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════%w%
echo.                                              %w%Cada item aqui desfaz o que o item de mesmo numero da pagina Memoria/RAM fez
echo.                                                  %w%O item 1 desfaz qualquer uma das opcoes 1 a 9 da pagina Memoria/RAM
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════%w%
echo.
set "input="
set /p input=:
if /i "!input!"=="1" goto ram_rev1
if /i "!input!"=="M" cls & goto :5
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto ram_rev

:ram_rev1
call :art_log -ram
cls
call :artps ram_revert
call :art_done
cls
goto ram_rev

