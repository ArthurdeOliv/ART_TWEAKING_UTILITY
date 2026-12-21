# ---------- EFEITOS VISUAIS ----------
# Aplica direto os efeitos visuais em Personalizar, sem abrir a janela Opcoes de Desempenho.
# Antes este codigo ficava no menu de Debloat como um comando em Base64; aqui ele pode ser lido e revisado.
# Desmarca: caixas de combinacao, animacoes da barra de tarefas, controles e janelas, itens de menu, dicas, menus,
#           Peek, retangulo de selecao translucido, sombras sob janelas e mouse, rolagem suave, miniaturas salvas da barra.
# Marca: conteudo da janela ao arrastar, miniaturas em vez de icones, fontes suaves, sombras nos rotulos de icones.
function Invoke-VfxApply {
    # Guarda o valor original (grupo win-vfx) antes de mexer: e o que o menu 3, item 2 da reversao restaura
    Save-VfxSnap
    # O comando antigo rodava em um processo proprio, com os erros visiveis; mantemos esse comportamento.
    $ErrorActionPreference = 'Continue'
    Add-Type -Name N -Namespace U -MemberDefinition '[DllImport("user32.dll")] public static extern bool SystemParametersInfo(uint a, uint b, IntPtr c, uint d);'
    function SetSpi($a,$b,$c){[U.N]::SystemParametersInfo($a,$b,[IntPtr]$c,3)|Out-Null}
    foreach($a in 0x1042,0x1044,0x1003,0x1015,0x1017,0x1007,0x101B,0x1025){SetSpi $a 0 0}
    SetSpi 0x25 1 0
    SetSpi 0x4B 1 0
    $m=[Runtime.InteropServices.Marshal]::AllocHGlobal(8)
    [Runtime.InteropServices.Marshal]::WriteInt32($m,0,8)
    [Runtime.InteropServices.Marshal]::WriteInt32($m,4,0)
    SetSpi 0x49 8 $m
    function SetReg($k,$n,$v){if(!(Test-Path $k)){New-Item $k -Force|Out-Null};New-ItemProperty -Path $k -Name $n -Value $v -PropertyType DWord -Force|Out-Null}
    $e='HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer'
    SetReg "$e\VisualEffects" VisualFXSetting 3
    SetReg "$e\Advanced" TaskbarAnimations 0
    SetReg "$e\Advanced" ListviewAlphaSelect 0
    SetReg "$e\Advanced" ListviewShadow 1
    SetReg "$e\Advanced" IconsOnly 0
    SetReg 'HKCU:\Software\Microsoft\Windows\DWM' EnableAeroPeek 0
    SetReg 'HKCU:\Software\Microsoft\Windows\DWM' AlwaysHibernateThumbnails 0
}

