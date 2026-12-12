@echo off
Set Version=0.2.0

:: Color Codes
set w=[97m
set p=[92m
set b=[96m
%B%

:: Enabling ANSI Escape Sequences
Reg.exe add "HKCU\CONSOLE" /v "VirtualTerminalLevel" /t REG_DWORD /d "1" /f  > nul

::Enabling Delayed Expansion
setlocal EnabledelayedExpansion > nul

::Bigger font + maximized window (relaunches once, the argument "big" prevents a loop)
if /i "%~1"=="big" goto ART_big_done
powershell -NoProfile -Command "Add-Type -AssemblyName System.Windows.Forms; $w=[System.Windows.Forms.Screen]::PrimaryScreen.Bounds.Width; $h=[int][math]::Floor($w/195/0.55); if($h -gt 40){$h=40}; if($h -lt 16){$h=16}; $k='HKCU:\Console'; Set-ItemProperty $k FaceName 'Consolas'; Set-ItemProperty $k FontFamily 54 -Type DWord; Set-ItemProperty $k FontWeight 400 -Type DWord; Set-ItemProperty $k FontSize ($h*65536) -Type DWord; Set-ItemProperty $k ScreenBufferSize 0x0BB800D2 -Type DWord; Set-ItemProperty $k WindowSize 0x002800D2 -Type DWord" >nul 2>&1
start "" /max cmd /c ""%~f0" big"
exit /b
:ART_big_done
cls 

::Verificando privilegios de administrador (isso garante que as alterações sejam aplicadas corretamente)
chcp 65001 >nul 2>&1
cls 
echo.
echo.
echo.               %w%ART TWEAKING UTILITY V0.2.0 %B%
echo. %b%╔════════════════════════════════════════════════════╗
echo. %b%║                                                    ║
echo. %b%║   %w% Verificando privilegios de administrador... %b%    %b%║
echo. %b%║                                                    ║
echo. %b%╚════════════════════════════════════════════════════╝
ping -n 2 127.0.0.1 > nul

::Processo elevado = nivel de integridade alto (S-1-16-12288). Nao grava nada em System32
%SystemRoot%\System32\whoami.exe /groups 2>nul | %SystemRoot%\System32\find.exe "S-1-16-12288" >nul 2>&1
if %errorlevel% neq 0 (
cls 
echo.
echo.
echo. %b%╔════════════════════════════════════════════════════╗
echo. %b%║                                                    ║
echo. %b%║      %w% Executando como administrador...      %b%       %b%║
echo. %b%║                                                    ║
echo. %b%╚════════════════════════════════════════════════════╝
echo.
echo.     %w%Confirme o pedido de permissao do Windows (UAC) quando ele aparecer.%b%
echo.     %w%Esta janela fecha sozinha assim que o ART abrir como administrador.%b%
ping -n 2 127.0.0.1 > nul
chcp 437 >nul 2>&1
powershell -NoProfile -NonInteractive -Command start -verb runas -WindowStyle Maximized "'%~s0'" big >nul 2>&1
set "ART_ELEV=!errorlevel!"
chcp 65001 >nul 2>&1

if "!ART_ELEV!"=="0" exit /b


echo.
echo             O ART nao esta rodando como administrador!
echo     Algumas otimizacoes nao vao funcionar. Continuar mesmo assim?
echo.
choice /c:"CS" /n /m "%BS%               [C] Continuar  [S] Sair" & if !errorlevel! equ 2 exit /b
)


chcp 65001 >nul 2>&1

set THREADS=%NUMBER_OF_PROCESSORS% > nul
for /f "tokens=2 delims=," %%i in ('whoami /user /fo csv /nh') do set "USER_SID=%%~i"
set "ART_FILE=%~f0"
set "WINBUILD=0"
for /f %%b in ('powershell -NoProfile -Command "(Get-CimInstance Win32_OperatingSystem).BuildNumber"') do set "WINBUILD=%%b"


::Enabling Restore points 
chcp 437 >nul 2>&1
powershell -NoProfile Enable-ComputerRestore -Drive 'C:\' >nul 2>&1
Reg.exe delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore" /v "RPSessionInterval" /f  >nul 2>&1
Reg.exe delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore" /v "DisableConfig" /f >nul 2>&1
Reg.exe add "HKLM\Software\Microsoft\Windows NT\CurrentVersion\SystemRestore" /v "SystemRestorePointCreationFrequency" /t REG_DWORD /d 0 /f >nul 2>&1
chcp 65001 >nul 2>&1
%b%

CLS
echo.
echo.
echo.                                                                                                    %W%ART TWEAKING UTILITY VERSION 0.2.0
echo.
echo.                                          %p%░██╗░░░░░░░██╗            ██████████╗            ██╗░░░░░░░░           ░████████╗░           ░████████╗░           ███╗░░░███╗           ██████████╗
echo.                                          %p%░██║░░██╗░░██║            ██╔═══════╝            ██║░░░░░░░░           ██╔═════██╗           ██╔═════██╗           ████╗░████║           ██╔═══════╝
echo.                                          %p%░╚██╗████╗██╔╝            ████████╗░░            ██║░░░░░░░░           ██║░░░░░╚═╝           ██║░░░░░██║           ██╔████╔██║           ████████╗░░
echo.                                          %p%░░████╔═████║░            ██╔═════╝░░            ██║░░░░░░░░           ██║░░░░░██╗           ██║░░░░░██║           ██║╚██╔╝██║           ██╔═════╝░░
echo.                                          %p%░░╚██╔╝░╚██╔╝░            ██████████╗            ██████████╗           ╚████████╔╝           ╚████████╔╝           ██║░╚═╝░██║           ██████████╗
echo.                                          %p%░░░╚═╝░░░╚═╝░░            ╚═════════╝            ╚═════════╝           ░╚═══════╝░           ░╚═══════╝░           ╚═╝░░░░░╚═╝           ╚═════════╝
echo.                                          %b%════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.                                                                                                                 Aviso
echo.
echo.                                               Nao nos responsabilizamos por problemas/danos que isto possa causar ao seu PC. Se ocorrer algum, use Backup / Restauracao, tecla P no menu
echo.                                                                                                               principal
echo.
echo.
echo.
echo.                                          %b%════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.                                                                                                   Instrucoes * Perguntas frequentes
echo.
echo.                                                        Digite um NUMERO no teclado e pressione ENTER para escolher uma opcao. Leia todos os avisos, nao aperte botoes sem ler.
echo.
echo.                                                    Voce pode desfazer a maioria das alteracoes com a opcao Reverter de cada menu e com Backup / Restauracao [P] no menu principal.
echo.
echo.                                                                      %w%Feito e distribuido por ART TWEAKS, 2026 * Versao 0.2.0 * Atualizado em 10 de Dezembro de 2026
echo.                                          %b%════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.
echo.
echo.                                                                                   %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                   %b%║       %w% Pressione qualquer tecla para continuar...      %b%       %b%║
echo.                                                                                   %b%╚═══════════════════════════════════════════════════════════════╝
echo.
echo.
echo. 
if not defined ART_RECO pause > nul
CLS

 
:: Restore Point
