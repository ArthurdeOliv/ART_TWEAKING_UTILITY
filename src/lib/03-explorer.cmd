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


