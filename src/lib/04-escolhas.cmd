:art_log
::Guarda cada escolha para o Exportar. Linha com - na frente = revertida.
if not exist "%USERPROFILE%\ART_Backups" mkdir "%USERPROFILE%\ART_Backups" >nul 2>&1
>>"%USERPROFILE%\ART_Backups\ART_escolhas.log" echo %~1
exit /b
