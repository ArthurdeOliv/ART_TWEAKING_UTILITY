:artps
set "ART_MODE=%~1"
chcp 65001 >nul 2>&1
powershell -NoProfile -ExecutionPolicy Bypass -Command "$c=[IO.File]::ReadAllText($env:ART_FILE); $a=$c.IndexOf('#PS_ART'+'_BEGIN'); $b=$c.IndexOf('#PS_ART'+'_END'); Invoke-Expression $c.Substring($a,$b-$a)"
exit /b


