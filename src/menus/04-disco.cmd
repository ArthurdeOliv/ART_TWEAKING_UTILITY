:12
:storage
if defined ART_RECO goto reco_next
cls
echo.
echo.
echo.                                             %p%░████████╗  ██████████╗  ░███████╗░  ███████╗░  ░██████╗░  ░████████╗░ ████████╗
echo.                                             %p%██╔══════╝  ╚═══██╔═══╝  ██╔════██╗  ██╔═══██╗  ██╔═══██╗  ██╔══════╝░ ██╔═════╝
echo.                                             %p%╚███████╗░  ░░░░██║░░░░  ██║░░░░██║  ███████╔╝  ████████║  ██║░░░░██╗░ ██████╗░░
echo.                                             %p%░╚═════██╗  ░░░░██║░░░░  ██║░░░░██║  ██╔═══██╗  ██╔═══██║  ██║░░░░╚██╗ ██╔═══╝░░
echo.                                             %p%████████╔╝  ░░░░██║░░░░  ╚███████╔╝  ██║░░░██║  ██║░░░██║  ╚████████╔╝ ████████╗
echo.                                             %p%╚═══════╝░  ░░░░╚═╝░░░░  ░╚══════╝░  ╚═╝░░░╚═╝  ╚═╝░░░╚═╝  ░╚═══════╝░ ╚═══════╝
echo.                                             %b%════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                         %p%[%w%1%p%]%w% Trim/Desfragmentar Unidades
echo.
echo.                                                         %p%[%w%2%p%]%w% Ativar Cache de Gravacao do Usuario
echo.
echo.                                                         %p%[%w%3%p%]%w% Desativar Economia de Energia do SSD/NVMe (StorPort)
echo.
echo.                                                         %p%[%w%4%p%]%w% Verificar TRIM e modo do controlador (AHCI/NVMe)
echo.
echo.                                                         %p%[%w%5%p%]%w% Otimizar SSD: desativar indexacao e defrag agendado
echo.
echo.                                                         %p%[%w%6%p%]%w% Mover pasta Temp para a unidade mais rapida
echo.
echo.
echo.                                                         %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                             %b%════════════════════════════════════════════════════════════════════════════════
echo.                                                  %W%Executa Trim e desfragmenta suas unidades e aplica algumas otimizacoes
echo.                                                                         extras de armazenamento
echo.                                             %b%════════════════════════════════════════════════════════════════════════════════
echo. 
set /p input=:
if /i %input% == 1 goto s1
if /i %input% == 2 goto s2
if /i %input% == 3 goto s3
if /i %input% == 4 goto s4
if /i %input% == 5 goto s5
if /i %input% == 6 goto s6
if /i %input% == M cls & goto menu

) ELSE (
echo Entrada invalida & goto MisspellRedirect4

:MisspellRedirect4
cls
echo Erro de digitacao detectado
timeout 2
goto RedirectMenu4


:RedirectMenu4
cls
goto :12

:s4
cls
call :artps disk_check
call :art_done
goto :12

:s5
cls
call :artps disk_ssd
call :art_done
goto :12

:s6
cls
call :artps disk_temp
call :art_done
goto :12

:s3
echo %w% - Desativando Idle Power Management do StorPort, pode levar alguns segundos %b%
set "SP_COUNT=0"
for /f "tokens=*" %%s in ('reg query "HKLM\SYSTEM\CurrentControlSet\Enum" /s /f "StorPort" ^| findstr /b "HKEY" ^| findstr /e "StorPort"') do (
Reg.exe add "%%s" /v "EnableIdlePowerManagement" /t REG_DWORD /d "0" /f >nul 2>&1 && set /a SP_COUNT+=1
)
echo %w% - Dispositivos de armazenamento ajustados: !SP_COUNT! %b%
echo %w% - Reinicie o PC para o ajuste do StorPort ter efeito. Se o numero acima for 0, seu PC nao tem esse ajuste disponivel %b%
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :12

:s1
cls
echo %w% - Otimizando todas as unidades encontradas, Trim nos SSDs e desfragmentacao nos HDs%b%
echo %w% - Pode levar alguns minutos, nao feche esta janela%b%
echo.
defrag /C /O /H /U /V
set "DEFRAG_ERR=!errorlevel!"
if not "!DEFRAG_ERR!"=="0" (
echo.
echo %w% - O defrag terminou com o codigo !DEFRAG_ERR! em alguma unidade, se ja havia outra otimizacao rodando aguarde ela acabar e tente de novo%b%
)
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto :12

:s2
cls
echo %w% - Ativando User Write Cache %b%
For /f "Delims=" %%k in ('Reg.exe Query HKLM\SYSTEM\CurrentControlSet\Enum /f "{4d36e967-e325-11ce-bfc1-08002be10318}" /d /s^|Find "HKEY"') do (
Reg.exe add "%%k\Device Parameters\Disk" /v UserWriteCacheSetting /t REG_DWORD /d 1 /f 
)

echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.
if not defined ART_RECO pause > nul
cls
goto :12
