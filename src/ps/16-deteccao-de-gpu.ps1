# ---------- DETECCAO DE GPU ----------
# Usado pelo perfil Recomendado. Grava o resultado (ex.: [NV][INTEL][IGPU]) em $env:ART_OUT,
# arquivo que o .cmd le em seguida. Sem GPU encontrada, grava um texto vazio.
function Get-RecoGpu {
    $v = @(Get-CimInstance Win32_VideoController | Where-Object { $_.PNPDeviceID -like 'PCI\VEN_*' })
    $o = ''
    if (@($v | Where-Object { $_.PNPDeviceID -like '*VEN_10DE*' }).Count) { $o += '[NV]' }
    if (@($v | Where-Object { $_.PNPDeviceID -like '*VEN_1002*' }).Count) { $o += '[AMD]' }
    $i = @($v | Where-Object { $_.PNPDeviceID -like '*VEN_8086*' })
    if ($i.Count) {
        $o += '[INTEL]'
        if (@($i | Where-Object { $_.Name -notmatch 'Arc' }).Count) { $o += '[IGPU]' }
    }
    [IO.File]::WriteAllText($env:ART_OUT, $o, [Text.Encoding]::ASCII)
}

