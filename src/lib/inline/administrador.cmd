::Verificando privilegios de administrador (isso garante que as alterações sejam aplicadas corretamente)
chcp 65001 >nul 2>&1
cls 
echo.
echo.
echo.               %w%ART TWEAKING UTILITY V0.2.7 %B%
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
echo.     %w%Confirme o pedido de permissao do Windows quando ele aparecer.%b%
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

