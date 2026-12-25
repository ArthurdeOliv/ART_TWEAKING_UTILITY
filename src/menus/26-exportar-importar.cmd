:exportar
cls
call :artps choices_export
timeout /t 3 >nul
cls
goto menu

:pf_import
cls
set "ART_OUT=%TEMP%\ART_import.txt"
del "%ART_OUT%" >nul 2>&1
call :artps choices_import
if not exist "%ART_OUT%" pause & goto profile
set "IMP_N=0"
for /f "usebackq delims=" %%i in ("%ART_OUT%") do (
    set /a IMP_N+=1
    set "IMP_!IMP_N!=%%i"
)
del "%ART_OUT%" >nul 2>&1
set /a IMP_N+=1
set "IMP_!IMP_N!="
set "ART_PERFIL=import"
echo %w% - Salvando um backup antes de importar%b%
call :artps perfil_backup
set "PROFILE=import"
set "ART_RECO=1"
set "RECO_STEP=0"
goto reco_next

:imp_next
set "IMP_ID="
for %%n in (!RECO_STEP!) do set "IMP_ID=!IMP_%%n!"
if not defined IMP_ID goto imp_end
if "!IMP_ID:~0,3!"=="ia:" set "ART_IA=!IMP_ID:~3!" & call :art_log !IMP_ID! & call :artps ia_apply & set "ART_IA=" & goto reco_next
if "!IMP_ID:~0,3!"=="pv:" set "ART_PV=!IMP_ID:~3!" & call :art_log !IMP_ID! & call :artps priv_apply & set "ART_PV=" & goto reco_next
if "!IMP_ID:~0,3!"=="wu:" set "ART_WU=!IMP_ID:~3!" & call :art_log !IMP_ID! & call :artps wu_apply & set "ART_WU=" & goto reco_next
if "!IMP_ID:~0,4!"=="app:" set "ART_APP=!IMP_ID:~4!" & call :artps apps & set "ART_APP=" & goto reco_next
if "!IMP_ID:~0,3!"=="dx:" set "ART_DX=!IMP_ID:~3!" & call :artps debloat_extra & set "ART_DX=" & goto reco_next
if "!IMP_ID!"=="pf:office_plan" call :art_log !IMP_ID! & call :artps office_plan & goto reco_next
goto !IMP_ID!

:imp_end
set "ART_RECO="
set "ART_PERFIL="
set "PROFILE=manual"
echo.
echo %w% - Importacao concluida. Reinicie o PC para finalizar.%b%
pause
goto menu
