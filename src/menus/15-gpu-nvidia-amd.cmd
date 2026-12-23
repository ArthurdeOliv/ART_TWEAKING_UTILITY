:g1
call :art_log g1
cls
echo.
echo.
echo.
echo.                                                              %p%███╗░░██╗██╗░░░██╗██╗██████╗░██╗░█████╗░   ░██████╗░██████╗░██╗░░░██╗
echo.                                                              %p%████╗░██║██║░░░██║██║██╔══██╗██║██╔══██╗   ██╔════╝░██╔══██╗██║░░░██║
echo.                                                              %p%██╔██╗██║╚██╗░██╔╝██║██║░░██║██║███████║   ██║░░██╗░██████╔╝██║░░░██║
echo.                                                              %p%██║╚████║░╚████╔╝░██║██║░░██║██║██╔══██║   ██║░░╚██╗██╔═══╝░██║░░░██║
echo.                                                              %p%██║░╚███║░░╚██╔╝░░██║██████╔╝██║██║░░██║   ╚██████╔╝██║░░░░░╚██████╔╝
echo.                                                              %p%╚═╝░░╚══╝░░░╚═╝░░░╚═╝╚═════╝░╚═╝╚═╝░░╚═╝   ░╚═════╝░╚═╝░░░░░░╚═════╝░
timeout 1 /nobreak > NUL
call :artps snap_gpu_nvidia
set "GPUFOUND="
for /f "usebackq delims=" %%k in (`powershell -NoProfile -Command "Get-ChildItem 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}' | Where-Object { $_.PSChildName -match '[0-9]{4}$' -and ((Get-ItemProperty -LiteralPath $_.PSPath).MatchingDeviceId -match 'ven_10de') } | ForEach-Object { $_.Name }"`) do call :nv_class "%%k"
if not defined GPUFOUND echo %w% - Nenhuma GPU NVIDIA encontrada. Ajustes do driver ignorados.%b%




for /f "delims=" %%i in ('powershell -NoProfile -Command "(Get-CimInstance Win32_VideoController).PNPDeviceID" ^| findstr /B /L /C:"PCI\VEN_10DE"') do (
echo %w%- Excluindo GPU Device Priority %b%
Reg.exe delete "HKLM\System\CurrentControlSet\Enum\%%i\Device Parameters\Interrupt Management\Affinity Policy" /v "DevicePriority" /f >nul 2>&1

echo %w%- Removendo Msi GPU Limits %b%
Reg.exe delete "HKLM\SYSTEM\CurrentControlSet\Enum\%%i\Device Parameters\Interrupt Management\MessageSignaledInterruptProperties" /v "MessageNumberLimit" /f >nul 2>&1

echo %w%- Ativando MSI Mode on GPU if supported %b%
Reg.exe add "HKLM\System\CurrentControlSet\Enum\%%i\Device Parameters\Interrupt Management\MessageSignaledInterruptProperties" /v "MSISupported" /t REG_DWORD /d "1" /f
)

echo %w%- Ajustando cache de memoria do NTFS%b%
fsutil behavior set memoryusage 2 >nul 2>&1



echo %w% - Desativando NVIDIA Telemetria%b%
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "NvBackend" /f >nul 2>&1
Reg.exe add "HKLM\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID66610" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID64640" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID44231" /t REG_DWORD /d "0" /f 
schtasks /change /Disable /tn "NvTmRep_CrashReport1_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" >nul 2>&1
schtasks /change /Disable /tn "NvTmRep_CrashReport2_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" >nul 2>&1
schtasks /change /Disable /tn "NvTmRep_CrashReport3_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" >nul 2>&1
schtasks /change /Disable /tn "NvTmRep_CrashReport4_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" >nul 2>&1
schtasks /change /Disable /tn "NvDriverUpdateCheckDaily_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" >nul 2>&1
schtasks /change /Disable /tn "NVIDIA GeForce Experience SelfUpdate_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" >nul 2>&1
schtasks /change /Disable /tn "NvTmMon_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" >nul 2>&1

echo %w%- Desativando GpuEnergy Driver %b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\GpuEnergyDrv" /v "Start" /t REG_DWORD /d "4" /f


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


:nv_class
set "GPUFOUND=1"
echo %w% - Configurando NVIDIA Latency Tolerance%b%
Reg.exe add "%~1" /v "D3PCLatency" /t REG_DWORD /d "1" /f 
Reg.exe add "%~1" /v "F1TransitionLatency" /t REG_DWORD /d "1" /f 
Reg.exe add "%~1" /v "LOWLATENCY" /t REG_DWORD /d "1" /f 
Reg.exe add "%~1" /v "Node3DLowLatency" /t REG_DWORD /d "1" /f 
Reg.exe add "%~1" /v "PciLatencyTimerControl" /t REG_DWORD /d "20" /f 
Reg.exe add "%~1" /v "RMDeepL1EntryLatencyUsec" /t REG_DWORD /d "1" /f 
Reg.exe add "%~1" /v "RmGspcMaxFtuS" /t REG_DWORD /d "1" /f 
Reg.exe add "%~1" /v "RmGspcMinFtuS" /t REG_DWORD /d "1" /f 
Reg.exe add "%~1" /v "RmGspcPerioduS" /t REG_DWORD /d "1" /f 
Reg.exe add "%~1" /v "VRDirectFlipDPCDelayUs" /t REG_DWORD /d "1" /f 
Reg.exe add "%~1" /v "VRDirectFlipTimingMarginUs" /t REG_DWORD /d "1" /f 
Reg.exe add "%~1" /v "VRDirectJITFlipMsHybridFlipDelayUs" /t REG_DWORD /d "1" /f 
Reg.exe add "%~1" /v "vrrCursorMarginUs" /t REG_DWORD /d "1" /f 
Reg.exe add "%~1" /v "vrrDeflickerMarginUs" /t REG_DWORD /d "1" /f 
Reg.exe add "%~1" /v "vrrDeflickerMaxUs" /t REG_DWORD /d "1" /f 

exit /b



:g2
call :art_log g2
cls
echo.
echo.
echo.
echo.                                                              %p%░█████╗░███╗░░░███╗██████╗░   ░██████╗░██████╗░██╗░░░██╗
echo.                                                              %p%██╔══██╗████╗░████║██╔══██╗   ██╔════╝░██╔══██╗██║░░░██║
echo.                                                              %p%███████║██╔████╔██║██║░░██║   ██║░░██╗░██████╔╝██║░░░██║
echo.                                                              %p%██╔══██║██║╚██╔╝██║██║░░██║   ██║░░╚██╗██╔═══╝░██║░░░██║
echo.                                                              %p%██║░░██║██║░╚═╝░██║██████╔╝   ╚██████╔╝██║░░░░░╚██████╔╝
echo.                                                              %p%╚═╝░░╚═╝╚═╝░░░░░╚═╝╚═════╝░   ░╚═════╝░╚═╝░░░░░░╚═════╝░
timeout 1 /nobreak > NUL
call :artps snap_gpu_amd
set "GPUFOUND="
for /f "usebackq delims=" %%k in (`powershell -NoProfile -Command "Get-ChildItem 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}' | Where-Object { $_.PSChildName -match '[0-9]{4}$' -and ((Get-ItemProperty -LiteralPath $_.PSPath).MatchingDeviceId -match 'ven_1002') } | ForEach-Object { $_.Name }"`) do call :amd_class "%%k"
if not defined GPUFOUND echo %w% - Nenhuma GPU AMD encontrada. Ajustes do driver ignorados.%b%


for /f "delims=" %%i in ('powershell -NoProfile -Command "(Get-CimInstance Win32_VideoController).PNPDeviceID" ^| findstr /B /L /C:"PCI\VEN_1002"') do (
echo %w%- Excluindo GPU Device Priority %b%
Reg.exe delete "HKLM\System\CurrentControlSet\Enum\%%i\Device Parameters\Interrupt Management\Affinity Policy" /v "DevicePriority" /f >nul 2>&1

echo %w%- Removendo Msi GPU Limits %b%
Reg.exe delete "HKLM\SYSTEM\CurrentControlSet\Enum\%%i\Device Parameters\Interrupt Management\MessageSignaledInterruptProperties" /v "MessageNumberLimit" /f >nul 2>&1

echo %w%- Ativando MSI Mode on GPU if supported %b%
Reg.exe add "HKLM\System\CurrentControlSet\Enum\%%i\Device Parameters\Interrupt Management\MessageSignaledInterruptProperties" /v "MSISupported" /t REG_DWORD /d "1" /f
)

echo %w%- Desativando GpuEnergy Driver %b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\GpuEnergyDrv" /v "Start" /t REG_DWORD /d "4" /f





























echo %w% - Desativando AMD Logging%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\amdlog" /v "Start" /t REG_DWORD /d "4" /f 

echo %w%- Ajustes de energia e interrupcoes (AMD)%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "QosManagesIdleProcessors" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "DisableVsyncLatencyUpdate" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "DisableSensorWatchdog" /t REG_DWORD /d "1" /f
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "CoalescingTimerInterval" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "InterruptSteeringDisabled" /t REG_DWORD /d "1" /f
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "LowLatencyScalingPercentage" /t REG_DWORD /d "100" /f
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "HighPerformance" /t REG_DWORD /d "1" /f
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "HighestPerformance" /t REG_DWORD /d "1" /f
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "MinimumThrottlePercent" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "MaximumThrottlePercent" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "MaximumPerformancePercent" /t REG_DWORD /d "100" /f
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v "InitialUnparkCount" /t REG_DWORD /d "100" /f
timeout /t 1 /nobreak > NUL


echo %w%- Ajustando cache de memoria do NTFS%b%
fsutil behavior set memoryusage 2 >nul 2>&1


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


:amd_class
set "GPUFOUND=1"
echo %w% - Desativando Display Refresh Rate Override%b%
Reg.exe add "%~1" /v "3D_Refresh_Rate_Override_DEF" /t REG_DWORD /d "0" /f 

echo %w% - Desativando SnapShot%b%
Reg.exe add "%~1" /v "AllowSnapshot" /t REG_DWORD /d "0" /f 

echo %w% - Desativando Subscriptions%b%
Reg.exe add "%~1" /v "AllowSubscription" /t REG_DWORD /d "0" /f 

echo %w% - Desativando Radeon Overlay%b%
Reg.exe add "%~1" /v "AllowRSOverlay" /t REG_SZ /d "false" /f  

echo %w% - Ativando Adaptive De-Interlacing%b%
Reg.exe add "%~1" /v "Adaptive De-interlacing" /t REG_DWORD /d "1" /f 

echo %w% - Desativando Skins%b%
Reg.exe add "%~1" /v "AllowSkins" /t REG_SZ /d "false" /f  

echo %w% - Desativando Power Gating%b%
Reg.exe add "%~1" /v "DisableSAMUPowerGating" /t REG_DWORD /d "1" /f 
Reg.exe add "%~1" /v "DisableUVDPowerGatingDynamic" /t REG_DWORD /d "1" /f 
Reg.exe add "%~1" /v "DisableVCEPowerGating" /t REG_DWORD /d "1" /f 
Reg.exe add "%~1" /v "DisablePowerGating" /t REG_DWORD /d "1" /f 
Reg.exe add "%~1" /v "DisabledrmdmaPowerGating" /t REG_DWORD /d "1" /f 

echo %w% - Desativando VCESW Clock Gating%b%
Reg.exe add "%~1" /v "EnableVceSwClockGating" /t REG_DWORD /d "0" /f 

echo %w% - Desativando UVD Clock Gating%b%
Reg.exe add "%~1" /v "EnableUvdClockGating" /t REG_DWORD /d "0" /f 

echo %w% - Desativando Active State Power Management (ASPM)%b%
Reg.exe add "%~1" /v "EnableAspmL0s" /t REG_DWORD /d "0" /f 
Reg.exe add "%~1" /v "EnableAspmL1" /t REG_DWORD /d "0" /f 

echo %w% - Desativando Ultra Low Power States (ULPS) %b%
Reg.exe add "%~1" /v "EnableUlps" /t REG_DWORD /d "0" /f 
Reg.exe add "%~1" /v "EnableUlps_NA" /t REG_SZ /d "0" /f 

echo %w% - Ativando BlockWrite%b%
Reg.exe add "%~1" /v "DisableBlockWrite" /t REG_DWORD /d "0" /f 

echo %w% - Desativando Stutter Mode%b%
Reg.exe add "%~1" /v "StutterMode" /t REG_DWORD /d "0" /f 

echo %w% - Desativando GPU Memory Clock Sleep State%b%
Reg.exe add "%~1" /v "PP_SclkDeepSleepDisable" /t REG_DWORD /d "1" /f 

echo %w% - Configurando Main3D%b%
Reg.exe add "%~1\UMD" /v "Main3D_DEF" /t REG_SZ /d "1" /f 
Reg.exe add "%~1\UMD" /v "Main3D" /t REG_BINARY /d "3100" /f 

echo %w% - Configurando FlipQueueSize%b%
Reg.exe add "%~1\UMD" /v "FlipQueueSize" /t REG_BINARY /d "3100" /f 

echo %w% - Configurando Shader Cache Size%b%
Reg.exe add "%~1\UMD" /v "ShaderCache" /t REG_BINARY /d "3200" /f 

echo %w% - Configurando TFQ%b%
Reg.exe add "%~1\UMD" /v "TFQ" /t REG_BINARY /d "3200" /f 

echo %w% - Desativando GPU Power Down%b%
Reg.exe add "%~1" /v "PP_GPUPowerDownEnabled" /t REG_DWORD /d "0" /f 

exit /b



