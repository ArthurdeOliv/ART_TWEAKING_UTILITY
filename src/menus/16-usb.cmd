:9
:usb
cls
echo.
echo.
echo.
echo.                                                                           %p%██╗░░░██╗░██████╗██████╗░   ████████╗░██╗░░░░░░░██╗███████╗░█████╗░██╗░░██╗░██████╗
echo.                                                                           %p%██║░░░██║██╔════╝██╔══██╗   ╚══██╔══╝░██║░░██╗░░██║██╔════╝██╔══██╗██║░██╔╝██╔════╝
echo.                                                                           %p%██║░░░██║╚█████╗░██████╦╝   ░░░██║░░░░╚██╗████╗██╔╝█████╗░░███████║█████═╝░╚█████╗░
echo.                                                                           %p%██║░░░██║░╚═══██╗██╔══██╗   ░░░██║░░░░░████╔═████║░██╔══╝░░██╔══██║██╔═██╗░░╚═══██╗
echo.                                                                           %p%╚██████╔╝██████╔╝██████╦╝   ░░░██║░░░░░╚██╔╝░╚██╔╝░███████╗██║░░██║██║░╚██╗██████╔╝
echo.                                                                           %p%░╚═════╝░╚═════╝░╚═════╝░   ░░░╚═╝░░░░░░╚═╝░░░╚═╝░░╚══════╝╚═╝░░╚═╝╚═╝░░╚═╝╚═════╝░
echo.
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                         %p%[%w%1%p%]%w% Aplicar Ajustes de USB
echo.
echo.
echo.
echo.                                                         %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                                         %p%[%w%R%p%]%w% Reverter Categoria
echo.
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo.                                                 %W%Desativa a economia de energia e a suspensao seletiva dos controladores USB
echo.                                                 %W%Reinicie o PC depois de aplicar
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo. 
set "input="
set /p input=:
if /i "!input!"=="1" goto usb1
if /i "!input!"=="M" cls & goto menu
if /i "!input!"=="R" cls & goto usb_rev
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto usb

:usb1
call :art_log usb1
cls
echo.  
echo.  
echo.  
echo.                                                                           %p%██╗░░░██╗░██████╗██████╗░   ████████╗░██╗░░░░░░░██╗███████╗░█████╗░██╗░░██╗░██████╗
echo.                                                                           %p%██║░░░██║██╔════╝██╔══██╗   ╚══██╔══╝░██║░░██╗░░██║██╔════╝██╔══██╗██║░██╔╝██╔════╝
echo.                                                                           %p%██║░░░██║╚█████╗░██████╦╝   ░░░██║░░░░╚██╗████╗██╔╝█████╗░░███████║█████═╝░╚█████╗░
echo.                                                                           %p%██║░░░██║░╚═══██╗██╔══██╗   ░░░██║░░░░░████╔═████║░██╔══╝░░██╔══██║██╔═██╗░░╚═══██╗
echo.                                                                           %p%╚██████╔╝██████╔╝██████╦╝   ░░░██║░░░░░╚██╔╝░╚██╔╝░███████╗██║░░██║██║░╚██╗██████╔╝
echo.                                                                           %p%░╚═════╝░╚═════╝░╚═════╝░   ░░░╚═╝░░░░░░╚═╝░░░╚═╝░░╚══════╝╚═╝░░╚═╝╚═╝░░╚═╝╚═════╝░
timeout 1 /nobreak > NUL
call :artps snap_usb
echo %w% - Desativando Economia de Energia do USB%b%
for /f "delims=" %%i in ('powershell -NoProfile -Command "(Get-CimInstance Win32_USBController).PNPDeviceID" ^| findstr /B /L /C:"PCI\VEN_"') do (
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Enum\%%i\Device Parameters" /v "AllowIdleIrpInD3" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Enum\%%i\Device Parameters" /v "D3ColdSupported" /t REG_DWORD /d "0" /f 
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Enum\%%i\Device Parameters" /v "EnhancedPowerManagementEnabled" /t REG_DWORD /d "0" /f 
)

echo %w% - Desativando Suspensao Seletiva de USB%b%
Reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\USB" /v "DisableSelectiveSuspend" /t REG_DWORD /d "1" /f >nul 2>&1

echo %w% - Reinicie o PC para que os ajustes de USB sejam aplicados.%b%
echo.
echo.
echo.
echo.                                              %b%"═══════════════════════════════════════════════════════"
echo.                                                %w%  Concluido, pressione qualquer tecla para continuar...
echo.                                              %b%"═══════════════════════════════════════════════════════"
if not defined ART_RECO pause > nul
cls
goto menu

:k1
call :art_log k1
cls
call :artps snap_kbm
echo.
echo.
echo.
echo.
echo %w% - Desativando Teclas de Filtro (recurso inutil, um placebo)%b%
Reg.exe add "HKCU\Control Panel\Accessibility\Keyboard Response" /v "Flags" /t REG_SZ /d "0" /f
echo %w% - Desativando Teclas de Alternancia%b%
Reg.exe add "HKCU\Control Panel\Accessibility\ToggleKeys" /v "Flags" /t REG_SZ /d "58" /f
echo %w% - Desativando Teclas de Aderencia%b%
Reg.exe add "HKCU\Control Panel\Accessibility\StickyKeys" /v "Flags" /t REG_SZ /d "506" /f
echo %w% - Desativando Teclas do Mouse%b%
Reg.exe add "HKCU\Control Panel\Accessibility\MouseKeys" /v "Flags" /t REG_SZ /d "0" /f

echo %w% - Desativando Aceleracao do Mouse%b%
Reg.exe add "HKCU\Control Panel\Mouse" /v "MouseSpeed" /t REG_SZ /d "0" /f
Reg.exe add "HKCU\Control Panel\Mouse" /v "MouseThreshold1" /t REG_SZ /d "0" /f
Reg.exe add "HKCU\Control Panel\Mouse" /v "MouseThreshold2" /t REG_SZ /d "0" /f

echo %w% - Ativando 1:1 Pixel Mouse Movements%b%
Reg.exe add "HKCU\Control Panel\Mouse" /v "MouseSensitivity" /t REG_SZ /d "10" /f

echo %w% - Reduzindo Atraso de Repeticao do Teclado%b%
Reg.exe add "HKCU\Control Panel\Keyboard" /v "KeyboardDelay" /t REG_SZ /d "0" /f

echo %w% - Aumentando Taxa de Repeticao do Teclado%b%
Reg.exe add "HKCU\Control Panel\Keyboard" /v "KeyboardSpeed" /t REG_SZ /d "31" /f

echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

if not defined ART_RECO pause > nul
cls
goto kbm


:usb_rev
cls
echo.
echo.
echo.
echo.                                                                           %p%██╗░░░██╗░██████╗██████╗░   ████████╗░██╗░░░░░░░██╗███████╗░█████╗░██╗░░██╗░██████╗
echo.                                                                           %p%██║░░░██║██╔════╝██╔══██╗   ╚══██╔══╝░██║░░██╗░░██║██╔════╝██╔══██╗██║░██╔╝██╔════╝
echo.                                                                           %p%██║░░░██║╚█████╗░██████╦╝   ░░░██║░░░░╚██╗████╗██╔╝█████╗░░███████║█████═╝░╚█████╗░
echo.                                                                           %p%██║░░░██║░╚═══██╗██╔══██╗   ░░░██║░░░░░████╔═████║░██╔══╝░░██╔══██║██╔═██╗░░╚═══██╗
echo.                                                                           %p%╚██████╔╝██████╔╝██████╦╝   ░░░██║░░░░░╚██╔╝░╚██╔╝░███████╗██║░░██║██║░╚██╗██████╔╝
echo.                                                                           %p%░╚═════╝░╚═════╝░╚═════╝░   ░░░╚═╝░░░░░░╚═╝░░░╚═╝░░╚══════╝╚═╝░░╚═╝╚═╝░░╚═╝╚═════╝░
echo.
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                         %p%[%w%1%p%]%w% Restaurar Ajustes de USB
echo.
echo.
echo.                                                         %p%[%w%M%p%]%w% Voltar a Ajustes de USB
echo.
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo.                                             %w%Cada item aqui desfaz o que o item de mesmo numero da pagina Ajustes de USB fez
echo.                                                             %w%Se o ART nao aplicou o item neste PC, nada muda
echo.                                             %b%═══════════════════════════════════════════════════════════════════════════════%w%
echo.
set "input="
set /p input=:
if /i "!input!"=="1" goto usb_rev1
if /i "!input!"=="M" cls & goto usb
cls
echo Erro de digitacao detectado
timeout 1 >nul
goto usb_rev

:usb_rev1
call :art_log -usb1
cls
call :artps usb_revert
call :art_done
cls
goto usb_rev

