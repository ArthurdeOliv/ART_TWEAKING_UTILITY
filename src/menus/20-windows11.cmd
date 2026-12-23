:win11menu
if %WINBUILD% LSS 22000 goto w11_notsupported
cls
echo.
echo.
echo.
echo.                      %p%░██╗░░░░░░░██╗██╗███╗░░██╗██████╗░░█████╗░░██╗░░░░░░░██╗░██████╗   ░░███╗░░░░███╗░░   ████████╗░██╗░░░░░░░██╗███████╗░█████╗░██╗░░██╗░██████╗
echo.                      %p%░██║░░██╗░░██║██║████╗░██║██╔══██╗██╔══██╗░██║░░██╗░░██║██╔════╝   ░████║░░░████║░░   ╚══██╔══╝░██║░░██╗░░██║██╔════╝██╔══██╗██║░██╔╝██╔════╝
echo.                      %p%░╚██╗████╗██╔╝██║██╔██╗██║██║░░██║██║░░██║░╚██╗████╗██╔╝╚█████╗░   ██╔██║░░██╔██║░░   ░░░██║░░░░╚██╗████╗██╔╝█████╗░░███████║█████═╝░╚█████╗░
echo.                      %p%░░████╔═████║░██║██║╚████║██║░░██║██║░░██║░░████╔═████║░░╚═══██╗   ╚═╝██║░░╚═╝██║░░   ░░░██║░░░░░████╔═████║░██╔══╝░░██╔══██║██╔═██╗░░╚═══██╗
echo.                      %p%░░╚██╔╝░╚██╔╝░██║██║░╚███║██████╔╝╚█████╔╝░░╚██╔╝░╚██╔╝░██████╔╝   ███████╗███████╗   ░░░██║░░░░░╚██╔╝░╚██╔╝░███████╗██║░░██║██║░╚██╗██████╔╝
echo.                      %p%░░░╚═╝░░░╚═╝░░╚═╝╚═╝░░╚══╝╚═════╝░░╚════╝░░░░╚═╝░░░╚═╝░░╚═════╝░   ╚══════╝╚══════╝   ░░░╚═╝░░░░░░╚═╝░░░╚═╝░░╚══════╝╚═╝░░╚═╝╚═╝░░╚═╝╚═════╝░
echo.                      %b%═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                                     %p%[%w%A%p%]%w% Aplicar todos os ajustes do Windows 11
echo.
echo.                                                                     %p%[%w%1%p%]%w% Desativar Copilot
echo.
echo.                                                                     %p%[%w%2%p%]%w% Desativar Recall e analise de dados por IA
echo.
echo.                                                                     %p%[%w%3%p%]%w% Desativar Widgets
echo.
echo.                                                                     %p%[%w%4%p%]%w% Menu classico do botao direito
echo.
echo.
echo.                                                                     %p%[%w%R%p%]%w% Reverter estes ajustes
echo.
echo.                                                                     %p%[%w%M%p%]%w% Voltar aos Ajustes do Windows
echo.
echo.                      %b%═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.                                                        %W%Baseado em politicas, resiste melhor a atualizacoes do que remover o app
echo.                                                      %W%O menu classico reinicia o Explorer, a barra de tarefas pisca por um segundo
echo.                      %b%═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
set "input="
set /p input=:
if /i "%input%"=="A" goto w11_all
if /i "%input%"=="1" goto w11_1
if /i "%input%"=="2" goto w11_2
if /i "%input%"=="3" goto w11_3
if /i "%input%"=="4" goto w11_4
if /i "%input%"=="R" goto r12
if /i "%input%"=="M" goto windows
goto win11menu

:w11_notsupported
cls
echo.
echo %w% Estes ajustes sao so para Windows 11. Sua build do Windows e %WINBUILD%.%b%
timeout /t 3 /nobreak > nul
cls
goto windows

:w11_1
call :art_log w11_1
call :w11_copilot
goto w11_done
:w11_2
call :art_log w11_2
call :w11_recall
goto w11_done
:w11_3
call :art_log w11_3
call :w11_widgets
goto w11_done
:w11_4
call :art_log w11_4
call :w11_ctx
goto w11_done
:w11_all
call :art_log w11_all
call :w11_copilot
call :w11_recall
call :w11_widgets
call :w11_ctx
goto w11_done

:w11_done
call :ensure_explorer
echo.
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.
if not defined ART_RECO pause > nul
cls
goto win11menu

:w11_copilot
echo %w% - Desativando Windows Copilot%b%
Reg.exe add "HKCU\Software\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowCopilotButton" /t REG_DWORD /d "0" /f >nul 2>&1
powershell -NoProfile -Command "Get-AppxPackage -AllUsers -Name Microsoft.Copilot | Remove-AppxPackage -AllUsers" >nul 2>&1
exit /b

:w11_recall
echo %w% - Desativando Recall and AI data analysis%b%
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe add "HKCU\Software\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f >nul 2>&1
Dism /Online /Disable-Feature /FeatureName:Recall /NoRestart >nul 2>&1
exit /b

:w11_widgets
echo %w% - Desativando Widgets%b%
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Dsh" /v "AllowNewsAndInterests" /t REG_DWORD /d "0" /f >nul 2>&1
Reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarDa" /t REG_DWORD /d "0" /f >nul 2>&1
taskkill /f /im Widgets.exe >nul 2>&1
taskkill /f /im WidgetService.exe >nul 2>&1
exit /b

:w11_ctx
echo %w% - Ativando the classic right-click menu%b%
Reg.exe add "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" /ve /d "" /f >nul 2>&1
call :restart_explorer
exit /b

:r12
call :art_log -w11_all
call :art_log -w11_1
call :art_log -w11_2
call :art_log -w11_3
call :art_log -w11_4
cls
call :w11_revert_run
echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║  %w% * Concluido * Pressione qualquer tecla para continuar...  %b%  %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.
if not defined ART_RECO pause > nul
cls
goto :e

::Subrotina: desfaz os ajustes do Windows 11 (Copilot, Recall, Widgets, menu classico). Usada pelo menu Reverter e pelo menu de reversao do menu 3
:w11_revert_run
echo %w% - Revertendo Windows 11 tweaks%b%
Reg.exe delete "HKCU\Software\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /f >nul 2>&1
Reg.exe delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /f >nul 2>&1
Reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowCopilotButton" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /f >nul 2>&1
Reg.exe delete "HKLM\SOFTWARE\Policies\Microsoft\Dsh" /v "AllowNewsAndInterests" /f >nul 2>&1
Reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarDa" /t REG_DWORD /d "1" /f >nul 2>&1
Reg.exe delete "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}" /f >nul 2>&1
call :restart_explorer
echo %w% - O app Copilot e o Recall podem ser reinstalados pela Store e pelos Recursos do Windows%b%
exit /b


