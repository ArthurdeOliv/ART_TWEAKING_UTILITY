:13
cls
echo.
echo.

echo.                                             %p%██████████╗   ██╗   ██╗░░██╗           █████████╗░   ██╗  ░█████████╗  ░████████╗░
echo.                                             %p%██╔═══════╝   ██║   ╚██╗██╔╝           ██╔═════██╗   ██║  ██╔═══════╝  ██╔═════██╗
echo.                                             %p%████████╗░░   ██║   ░╚███╔╝░           ██║░░░░░██║   ██║  ╚████████╗░  ██║░░░░░╚═╝
echo.                                             %p%██╔═════╝░░   ██║   ░██╔██╗░           ██║░░░░░██║   ██║  ░╚══════██╗  ██║░░░░░██╗
echo.                                             %p%██║░░░░░░░░   ██║   ██╔╝╚██╗           █████████╔╝   ██║  █████████╔╝  ╚████████╔╝
echo.                                             %p%╚═╝░░░░░░░░   ╚═╝   ╚═╝░░╚═╝           ╚════════╝░   ╚═╝  ╚════════╝░  ░╚═══════╝░
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════%w%
echo.
echo.                                                                     %p%[%w%1%p%]%w% Corrigir Arquivos Corrompidos
echo.
echo.
echo.                                                                     %p%[%w%M%p%]%w% Voltar ao menu
echo.
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════
echo.                                                %w%Repara a imagem do Windows (DISM) e os arquivos protegidos do sistema (SFC)
echo.                                                                                  e depois
echo.                                                 %w%limpa componentes antigos. Nao instala atualizacoes. Pode levar de 10 a 40
echo.                                                                                  minutos.
echo.                                             %b%══════════════════════════════════════════════════════════════════════════════════

set /p input=:
if /i %input% == 1 goto f1
if /i %input% == M cls & goto menu

) ELSE (
echo %w%- Entrada invalida %b% & goto MisspellRedirect8

:MisspellRedirect8
cls
echo %w%- Erro de digitacao detectado  %b%
timeout 2
goto RedirectMenu8


:RedirectMenu8
cls
goto :13

:f1
call :art_log f1
echo %w% - Etapa 1 de 3: DISM RestoreHealth, verifica e repara a imagem do Windows, pode parecer travado em 20 a 40 porcento, e normal%b%
DISM /Online /Cleanup-Image /RestoreHealth
set "DISM_ERR=!errorlevel!"
if not "!DISM_ERR!"=="0" (
echo.
echo %w% - O DISM terminou com o erro !DISM_ERR!, a causa mais comum e o Windows Update sem acesso, veja C:\Windows\Logs\DISM\dism.log%b%
)
echo.
echo %w% - Etapa 2 de 3: SFC, verifica e repara os arquivos protegidos do sistema%b%
sfc /scannow
echo.
echo %w% - Etapa 3 de 3: DISM StartComponentCleanup, remove componentes antigos do WinSxS%b%
DISM /Online /Cleanup-Image /StartComponentCleanup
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


:11war
chcp 437 >nul 2>&1
powershell "&  {Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show('Obs: se quiser reverter algo, use a categoria de reversoes na pagina principal do utilitario', 'ART Tweaking Utility', 'Ok', [System.Windows.Forms.MessageBoxIcon]::Information);}"
chcp 65001 >nul 2>&1

