:c3
cls
echo.
echo.
echo.
echo.                                    %p%░█████╗░░█████╗░███╗░░░███╗██████╗░██╗░░░░░███████╗████████╗███████╗   ░█████╗░██╗░░░░░███████╗░█████╗░███╗░░██╗
echo.                                    %p%██╔══██╗██╔══██╗████╗░████║██╔══██╗██║░░░░░██╔════╝╚══██╔══╝██╔════╝   ██╔══██╗██║░░░░░██╔════╝██╔══██╗████╗░██║
echo.                                    %p%██║░░╚═╝██║░░██║██╔████╔██║██████╔╝██║░░░░░█████╗░░░░░██║░░░█████╗░░   ██║░░╚═╝██║░░░░░█████╗░░███████║██╔██╗██║
echo.                                    %p%██║░░██╗██║░░██║██║╚██╔╝██║██╔═══╝░██║░░░░░██╔══╝░░░░░██║░░░██╔══╝░░   ██║░░██╗██║░░░░░██╔══╝░░██╔══██║██║╚████║
echo.                                    %p%╚█████╔╝╚█████╔╝██║░╚═╝░██║██║░░░░░███████╗███████╗░░░██║░░░███████╗   ╚█████╔╝███████╗███████╗██║░░██║██║░╚███║
echo.                                    %p%░╚════╝░░╚════╝░╚═╝░░░░░╚═╝╚═╝░░░░░╚══════╝╚══════╝░░░╚═╝░░░╚══════╝   ░╚════╝░╚══════╝╚══════╝╚═╝░░╚═╝╚═╝░░╚══╝
echo.                                    %b%════════════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                Isto vai excluir:
echo.                                                  - Arquivos temporarios e o cache de download do Windows Update
echo.                                                  - Caches de shader: NVIDIA, AMD e DirectX. Os jogos recriam no proximo inicio
echo.                                                  - Caches de navegadores: Chrome, Edge, Brave e Firefox. Logins e favoritos sao mantidos
echo.                                                  - Cache de miniaturas, relatorios de erro e crash dumps
echo.                                                  - Cache DNS e a Lixeira
echo.                                                  - Limpeza de Disco (cleanmgr). A pasta Downloads e a Windows.old nao sao tocadas
echo.
echo.                                                Feche seus navegadores e jogos antes. A ultima etapa pode levar alguns minutos.
echo.
echo.                                    %b%════════════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
choice /c SN /n /m "                                                          Continuar? [S] Sim  [N] Nao "
if errorlevel 2 goto c3_cancel
call :art_log c3
cls
set "FREE_BEFORE=0"
set "FREE_AFTER=0"
for /f %%f in ('powershell -NoProfile -Command "[math]::Round(([IO.DriveInfo]$env:SystemDrive).AvailableFreeSpace/1MB)"') do set "FREE_BEFORE=%%f"
echo %w% - Limpando temp files...%b%
del /f /s /q "%TEMP%\*" >nul 2>&1
for /d %%d in ("%TEMP%\*") do rd /s /q "%%d" >nul 2>&1
del /f /s /q "%SystemRoot%\Temp\*" >nul 2>&1
for /d %%d in ("%SystemRoot%\Temp\*") do rd /s /q "%%d" >nul 2>&1
echo %w% - Limpando Windows Update cache...%b%
set "WU_WAS="
sc query wuauserv | find "RUNNING" >nul 2>&1 && set "WU_WAS=1"
net stop wuauserv >nul 2>&1
net stop bits >nul 2>&1
del /f /s /q "%SystemRoot%\SoftwareDistribution\Download\*" >nul 2>&1
for /d %%d in ("%SystemRoot%\SoftwareDistribution\Download\*") do rd /s /q "%%d" >nul 2>&1
if defined WU_WAS net start wuauserv >nul 2>&1
echo %w% - Limpando shader caches...%b%
rd /s /q "%LocalAppData%\NVIDIA\DXCache" >nul 2>&1
rd /s /q "%LocalAppData%\NVIDIA\GLCache" >nul 2>&1
rd /s /q "%LocalAppData%\AMD\DxCache" >nul 2>&1
rd /s /q "%LocalAppData%\D3DSCache" >nul 2>&1
echo %w% - Limpando browser caches...%b%
for %%b in ("%LocalAppData%\Google\Chrome\User Data" "%LocalAppData%\Microsoft\Edge\User Data" "%LocalAppData%\BraveSoftware\Brave-Browser\User Data") do (
    for /d %%p in ("%%~b\Default" "%%~b\Profile *") do (
        rd /s /q "%%~p\Cache" >nul 2>&1
        rd /s /q "%%~p\Code Cache" >nul 2>&1
        rd /s /q "%%~p\GPUCache" >nul 2>&1
    )
)
for /d %%p in ("%LocalAppData%\Mozilla\Firefox\Profiles\*") do rd /s /q "%%p\cache2" >nul 2>&1
echo %w% - Limpando thumbnails, error reports and crash dumps...%b%
del /f /q "%LocalAppData%\Microsoft\Windows\Explorer\thumbcache_*.db" >nul 2>&1
rd /s /q "%ProgramData%\Microsoft\Windows\WER\ReportQueue" >nul 2>&1
rd /s /q "%ProgramData%\Microsoft\Windows\WER\ReportArchive" >nul 2>&1
rd /s /q "%LocalAppData%\CrashDumps" >nul 2>&1
del /f /q "%SystemRoot%\MEMORY.DMP" >nul 2>&1
del /f /q "%SystemRoot%\Minidump\*" >nul 2>&1
echo %w% - Limpando DNS and emptying the Recycle Bin...%b%
ipconfig /flushdns >nul 2>&1
powershell -NoProfile -Command "Clear-RecycleBin -Force -ErrorAction SilentlyContinue" >nul 2>&1
echo %w% - Executando Disk Cleanup (cleanmgr /sagerun), this can take a few minutes...%b%
powershell -NoProfile -Command "Get-ChildItem 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches' | Where-Object { $_.PSChildName -notin 'DownloadsFolder','Previous Installations' } | ForEach-Object { New-ItemProperty -Path $_.PSPath -Name StateFlags0099 -PropertyType DWord -Value 2 -Force | Out-Null }" >nul 2>&1
cleanmgr /sagerun:99
powershell -NoProfile -Command "Get-ChildItem 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches' | ForEach-Object { Remove-ItemProperty -Path $_.PSPath -Name StateFlags0099 -ErrorAction SilentlyContinue }" >nul 2>&1
echo %w% - Limpando old Windows components, this can take a few minutes...%b%
Dism /Online /Cleanup-Image /StartComponentCleanup >nul 2>&1
for /f %%f in ('powershell -NoProfile -Command "[math]::Round(([IO.DriveInfo]$env:SystemDrive).AvailableFreeSpace/1MB)"') do set "FREE_AFTER=%%f"
set /a FREED=FREE_AFTER-FREE_BEFORE
if %FREED% LSS 0 set "FREED=0"
echo.
echo %w% Limpeza Completa concluida. Espaco liberado: cerca de %FREED% MB%b%
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.
if not defined ART_RECO pause > nul
cls
goto :4

:c3_cancel
cls
goto :4

exit /b

