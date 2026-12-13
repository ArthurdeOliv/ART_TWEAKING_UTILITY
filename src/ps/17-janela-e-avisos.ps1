# ---------- JANELA E AVISOS ----------
# Fonte, tamanho e janela do console, gravados em HKCU:\Console. O .cmd chama isto antes de reabrir a si mesmo maximizado.
function Set-ConsoleWindow {
    Add-Type -AssemblyName System.Windows.Forms
    $w = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds.Width
    $h = [int][math]::Floor($w / 195 / 0.55)
    if ($h -gt 40) { $h = 40 }
    if ($h -lt 16) { $h = 16 }
    $k = 'HKCU:\Console'
    Set-ItemProperty $k FaceName 'Consolas'
    Set-ItemProperty $k FontFamily 54 -Type DWord
    Set-ItemProperty $k FontWeight 400 -Type DWord
    Set-ItemProperty $k FontSize ($h * 65536) -Type DWord
    Set-ItemProperty $k ScreenBufferSize 0x0BB800D2 -Type DWord
    Set-ItemProperty $k WindowSize 0x002800D2 -Type DWord
}

# Pergunta se o usuario quer reiniciar o PC ao sair. O codigo de saida e lido pelo .cmd: 1 = Sim, 0 = Nao.
function Show-RebootPrompt {
    Add-Type -AssemblyName System.Windows.Forms
    $msg = 'Obrigado por usar o ART Utility, ' + $env:USERNAME + '.' + [char]10 + [char]10 + 'Para que todos os ajustes sejam aplicados corretamente, reinicie o PC.' + [char]10 + [char]10 + 'Deseja reiniciar agora?'
    $r = [System.Windows.Forms.MessageBox]::Show($msg, 'ART Tweaking Utility', 'YesNo', [System.Windows.Forms.MessageBoxIcon]::Information)
    if ($r -eq 'Yes') { exit 1 } else { exit 0 }
}

