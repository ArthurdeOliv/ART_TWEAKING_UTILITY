# ---------- INTERFACE DO WINDOWS (Explorer, barra de tarefas, Iniciar, Configuracoes) ----------
# Grupos de estado: um por ajuste (ui-ext, ui-homegal, ui-endtask, ui-left, ui-recent, ui-sethome, ui-snap, ui-dark, ui-bsod), para o menu 3
# reverter item por item. Cada ajuste guarda o valor original com Set-RegVal e volta com Restore-ArtState.
# O grupo antigo 'ui' (tudo junto) continua sendo restaurado por Invoke-UiRevert.
# O .cmd escolhe o que aplicar pela variavel ART_UI: all, ext, homegal, endtask, left, recent, sethome, snap, dark, bsod,
# hidden, utc ou verbose.
# O modo escuro (dark) fica fora do 'all' de proposito: os perfis usam o 'all' e nao devem trocar o tema.
# Itens que so existem no Windows 11 sao pulados, com aviso, em builds mais antigas.

function Get-UiBuild {
    $b = 0
    if ($env:WINBUILD -match '^\d+$') { $b = [int]$env:WINBUILD }
    if ($b -eq 0) { $b = [int](Get-CimInstance Win32_OperatingSystem).BuildNumber }
    return $b
}

# Calcula o novo valor de SettingsPageVisibility para esconder a pagina Home das Configuracoes.
# Devolve $null quando nao da para juntar com a regra que ja existe (showonly:...).
function Get-UiSettingsHideValue([string]$atual) {
    if ([string]::IsNullOrEmpty($atual)) { return 'hide:home' }
    if ($atual -like 'hide:*') {
        $paginas = @(($atual.Substring(5)) -split ';' | Where-Object { $_ -ne '' })
        if ($paginas -contains 'home') { return $atual }
        return ($atual.TrimEnd(';') + ';home')
    }
    return $null
}

function Invoke-UiApply {
    $what = [string]$env:ART_UI
    if (-not $what) { $what = 'all' }
    $build = Get-UiBuild
    $adv = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
    Write-Title 'INTERFACE DO WINDOWS'

    if (($what -eq 'all') -or ($what -eq 'ext')) {
        Set-RegVal 'ui-ext' $adv 'HideFileExt' 0 'DWord'
        Write-Ok 'Extensoes de arquivos visiveis no Explorer'
    }

    if (($what -eq 'all') -or ($what -eq 'homegal')) {
        if ($build -lt 22000) {
            Write-Warn2 ('Home e Galeria do Explorer: so no Windows 11 (build 22000 ou mais). Sua build: ' + $build)
        } else {
            Set-RegVal 'ui-homegal' 'HKCU:\Software\Classes\CLSID\{e88865ea-0e1c-4e20-9aa6-edcd0212c87c}' 'System.IsPinnedToNameSpaceTree' 0 'DWord'
            $home1 = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Desktop\NameSpace_36354489\{f874310e-b6b7-47dc-bc84-b9e6b38f5903}'
            if (Remove-RegKey 'ui-homegal' $home1) {
                # Sem a Home, o Explorer deve abrir em Este Computador
                Set-RegVal 'ui-homegal' $adv 'LaunchTo' 1 'DWord'
                Write-Ok 'Home e Galeria removidas do painel lateral do Explorer (o Explorer passa a abrir em Este Computador)'
            } else {
                Write-Ok 'Galeria removida do painel lateral do Explorer (a Home nao foi encontrada nesta build)'
            }
        }
    }

    if (($what -eq 'all') -or ($what -eq 'endtask')) {
        if ($build -lt 22631) {
            Write-Warn2 ('Finalizar tarefa na barra: precisa do Windows 11 23H2 (build 22631) ou mais. Sua build: ' + $build)
        } else {
            Set-RegVal 'ui-endtask' ($adv + '\TaskbarDeveloperSettings') 'TaskbarEndTask' 1 'DWord'
            Write-Ok 'Finalizar tarefa disponivel no botao direito da barra de tarefas'
        }
    }

    if (($what -eq 'all') -or ($what -eq 'left')) {
        if ($build -lt 22000) {
            Write-Warn2 ('Barra de tarefas a esquerda: so no Windows 11 (build 22000 ou mais). Sua build: ' + $build)
        } else {
            Set-RegVal 'ui-left' $adv 'TaskbarAl' 0 'DWord'
            Write-Ok 'Barra de tarefas alinhada a esquerda'
        }
    }

    if (($what -eq 'all') -or ($what -eq 'recent')) {
        Set-RegVal 'ui-recent' 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Start' 'ShowRecentList' 0 'DWord'
        Set-RegVal 'ui-recent' 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Start' 'ShowFrequentList' 0 'DWord'
        Set-RegVal 'ui-recent' $adv 'Start_TrackProgs' 0 'DWord'
        Write-Ok 'Apps recentes e mais usados ocultos no Iniciar'
    }

    if (($what -eq 'all') -or ($what -eq 'sethome')) {
        if ($build -lt 22621) {
            Write-Warn2 ('Home das Configuracoes: so no Windows 11 22H2 (build 22621) ou mais. Sua build: ' + $build)
        } else {
            $pol = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'
            $atual = ''
            if (Test-Path -LiteralPath $pol) {
                $v = (Get-ItemProperty -LiteralPath $pol -ErrorAction SilentlyContinue).SettingsPageVisibility
                if ($v) { $atual = [string]$v }
            }
            $novo = Get-UiSettingsHideValue $atual
            if ($null -eq $novo) {
                Write-Warn2 ('Home das Configuracoes: ja existe uma regra de paginas visiveis neste PC (' + $atual + '). Nada foi alterado.')
            } else {
                Set-RegVal 'ui-sethome' $pol 'SettingsPageVisibility' $novo 'String'
                Write-Ok 'Pagina Home das Configuracoes oculta'
            }
        }
    }

    if (($what -eq 'all') -or ($what -eq 'snap')) {
        if ($build -lt 22000) {
            Write-Warn2 ('Snap Layout: so no Windows 11 (build 22000 ou mais). Sua build: ' + $build)
        } else {
            Set-RegVal 'ui-snap' $adv 'EnableSnapAssistFlyout' 0 'DWord'
            Write-Ok 'Menu de Snap Layout do botao maximizar desativado'
        }
    }

    if ($what -eq 'dark') {
        $tema = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize'
        Set-RegVal 'ui-dark' $tema 'AppsUseLightTheme' 0 'DWord'
        Set-RegVal 'ui-dark' $tema 'SystemUsesLightTheme' 0 'DWord'
        Write-Ok 'Modo escuro ativado nos apps e no sistema'
    }

    # hidden, utc e verbose, como o dark, ficam fora do 'all': os perfis nao devem liga-los.
    if ($what -eq 'hidden') {
        Set-RegVal 'ui-hidden' $adv 'Hidden' 1 'DWord'
        Write-Ok 'Arquivos e pastas ocultos visiveis no Explorer'
    }

    if ($what -eq 'utc') {
        Set-RegVal 'ui-utc' 'HKLM:\SYSTEM\CurrentControlSet\Control\TimeZoneInformation' 'RealTimeIsUniversal' 1 'DWord'
        Write-Ok 'Relogio da placa-mae tratado como UTC (reinicie e sincronize a hora)'
        Write-Warn2 'Use so em dual boot. O outro sistema tambem precisa usar UTC.'
    }

    if ($what -eq 'verbose') {
        Set-RegVal 'ui-verbose' 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System' 'verbosestatus' 1 'DWord'
        Write-Ok 'Mensagens detalhadas ao ligar, desligar e entrar na conta'
    }

    if (($what -eq 'all') -or ($what -eq 'bsod')) {
        Set-RegVal 'ui-bsod' 'HKLM:\SYSTEM\CurrentControlSet\Control\CrashControl' 'DisplayParameters' 1 'DWord'
        Write-Ok 'BSOD detalhado ativado (vale apos reiniciar o PC)'
    }
}

function Invoke-UiRevert {
    Write-Title 'INTERFACE DO WINDOWS: voltando ao padrao'
    $n = @(Restore-ArtState @('ui', 'ui-ext', 'ui-homegal', 'ui-endtask', 'ui-left', 'ui-recent', 'ui-sethome', 'ui-snap', 'ui-dark', 'ui-bsod', 'ui-hidden', 'ui-utc', 'ui-verbose'))[-1]
    Write-Ok ('Itens restaurados: ' + $n)
}
