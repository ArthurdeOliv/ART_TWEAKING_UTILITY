# ---------- OTIMIZACOES GERAIS ----------
# HPET: desativa o High Precision Event Timer no Gerenciador de Dispositivos (menu 1, Otimizacoes Gerais).
function Disable-HpetDevice {
    $d = @(Get-PnpDevice -ErrorAction SilentlyContinue | Where-Object { $_.InstanceId -like 'ACPI\PNP0103*' })
    if ($d.Count -eq 0) {
        Write-Host '   HPET nao encontrado neste PC, nada a desativar.'
    }
    else {
        foreach ($x in $d) {
            try {
                Disable-PnpDevice -InstanceId $x.InstanceId -Confirm:$false -ErrorAction Stop
                Write-Host ('   HPET desativado no Gerenciador de Dispositivos: ' + $x.FriendlyName)
            }
            catch {
                Write-Host '   Nao foi possivel desativar o HPET (precisa de administrador).'
            }
        }
    }
}

