# ===================== EXPORTAR E IMPORTAR ESCOLHAS (letra E e perfil 3) =====================
# Somente os ids desta tabela sao aceitos na importacao: o arquivo nunca e executado como comando.
function Get-ArtChoiceNames {
  $t = New-Object System.Collections.Specialized.OrderedDictionary ([StringComparer]::OrdinalIgnoreCase)
  $src = @{
    '14v' = 'Teclado: 14 (CPU topo)'
    '17v' = 'Teclado: 17 (CPU media)'
    '20v' = 'Teclado: 20 (CPU basica)'
    'c1' = 'Limpeza: Limpar Dados Temporarios'
    'c2' = 'Limpeza: Limpeza de Disco do Windows'
    'c3' = 'Limpeza: Limpeza Completa: temp, cache do Update, shaders, navegadores, lixeira, DNS'
    'c4' = 'Limpeza: Limpar Historico dos Navegadores: Chrome, Edge, Brave e Firefox'
    'cpu1' = 'CPU: Aplicar Ajustes de CPU'
    'cpu2' = 'CPU: Limitar o Defender a 25% de CPU nas verificacoes'
    'd10' = 'Debloat: Desativar Programa de Experiencia'
    'd11' = 'Debloat: Otimizar Servicos (preset seguro)'
    'd12' = 'Debloat: Modo Jogo (pausar ou retomar servicos pesados)'
    'd13' = 'Debloat: Desativar Game DVR e Game Bar'
    'd2' = 'Debloat: Desativar Telemetria'
    'd4' = 'Debloat: Desinstalar Apps Inuteis'
    'd5' = 'Debloat: Desativar Telem. Office'
    'd6' = 'Debloat: Desativar Impressao e Mapas'
    'd7' = 'Debloat: Desinstalar Cortana'
    'd9' = 'Debloat: Desativar Autologgers'
    'd_fax' = 'Debloat: Remover Fax e Digitalizacao'
    'd_hyperv' = 'Debloat: Desativar Hyper-V'
    'd_wmp' = 'Debloat: Remover Windows Media Player'
    'DA' = 'Debloat: Aplicar tudo'
    'f1' = 'Reparo: Corrigir Arquivos Corrompidos'
    'g1' = 'GPU: Aplicar Otimizacoes para GPU NVIDIA'
    'g2' = 'GPU: Aplicar Otimizacoes para GPU AMD'
    'g3' = 'GPU: Aplicar Otimizacoes para GPU Intel'
    'general' = 'Gerais: Aplicar Otimizacoes Gerais de Latencia e Desempenho'
    'gm_apply' = 'GPU: Ajustes de Jogos e Tela (HAGS, MPO, tela cheia)'
    'gm_igpu' = 'GPU: GPU integrada Intel (plano grafico, efeitos visuais, memoria de video)'
    'gm_prof' = 'GPU: Perfil por jogo (prioridade de CPU e GPU de um jogo)'
    'ia:arquivos' = 'IA: APAGAR arquivos de IA e dados do Recall'
    'ia:clicktodo' = 'IA: Click To Do'
    'ia:notepad' = 'IA: IA do Bloco de Notas'
    'ia:pacotes' = 'IA: remover pacotes de IA'
    'ia:paint' = 'IA: IA do Paint'
    'k1' = 'Mouse e Teclado: Aplicar Otimizacoes de Registro (Mouse/Teclado)'
    'mitioff' = 'Gerais: DESATIVAR mitigacoes de CPU'
    'mition' = 'Gerais: ativar mitigacoes de CPU'
    'net_do1' = 'Rede: Aplicar otimizacoes de rede (placa e TCP)'
    'net_do2' = 'Rede: Testar e aplicar o DNS mais rapido'
    'net_do3' = 'Rede: Aprimorar Wi-Fi (ajustes, canais vizinhos, teste de estabilidade)'
    'net_do4' = 'Rede: Preferir IPv4 em vez de IPv6'
    'net_do5' = 'Rede: Redefinir rede (limpar cache DNS e renovar o IP)'
    'off_svc' = 'Escritorio: ajuste de servicos'
    'p1' = 'Energia: Plano de Energia Desempenho Maximo (nativo)'
    'p2' = 'Energia: Desativar Power Throttling, Link State e mais'
    'p3' = 'Energia: Desativar Telemetria de Energia'
    'p5' = 'Energia: Desativar Hibernacao, Inicializacao Rapida e mais'
    'pf:office_plan' = 'Escritorio: plano de energia'
    'pv:acc-account' = 'Privacidade: bloquear acesso a conta'
    'pv:acc-all' = 'Privacidade: bloquear acesso a TODOS (camera e microfone)'
    'pv:acc-calendar' = 'Privacidade: bloquear acesso a calendario'
    'pv:acc-calls' = 'Privacidade: bloquear acesso a chamadas'
    'pv:acc-contacts' = 'Privacidade: bloquear acesso a contatos'
    'pv:acc-diag' = 'Privacidade: bloquear acesso a diagnostico'
    'pv:acc-email' = 'Privacidade: bloquear acesso a e-mail'
    'pv:acc-files' = 'Privacidade: bloquear acesso a arquivos'
    'pv:acc-location' = 'Privacidade: bloquear acesso a localizacao'
    'pv:acc-messages' = 'Privacidade: bloquear acesso a mensagens'
    'pv:acc-microphone' = 'Privacidade: bloquear acesso a microfone'
    'pv:acc-motion' = 'Privacidade: bloquear acesso a movimento'
    'pv:acc-radios' = 'Privacidade: bloquear acesso a radios'
    'pv:acc-tasks' = 'Privacidade: bloquear acesso a tarefas'
    'pv:acc-webcam' = 'Privacidade: bloquear acesso a camera'
    'pv:bio' = 'Privacidade: desativar biometria'
    'pv:bitlocker' = 'Privacidade: impedir BitLocker automatico'
    'pv:camlock' = 'Privacidade: camera na tela de bloqueio'
    'pv:drm' = 'Privacidade: DRM e fala na nuvem'
    'pv:feedback' = 'Privacidade: feedback'
    'pv:isolation' = 'Privacidade: DESATIVAR Isolamento de Nucleo'
    'pv:telemetry' = 'Privacidade: telemetria de terceiros'
    'pv:updaters' = 'Privacidade: desativar atualizadores Google e Adobe'
    'pv:wpbt' = 'Privacidade: WPBT'
    'ram' = 'RAM: ajuste conforme a memoria do PC'
    'reco_gm' = 'Debloat: pausar servicos (Modo Jogo)'
    's1' = 'Disco: Trim/Desfragmentar Unidades'
    's2' = 'Disco: Ativar Cache de Gravacao do Usuario'
    's3' = 'Disco: Desativar Economia de Energia do SSD/NVMe (StorPort)'
    's4' = 'Disco: Verificar TRIM e modo do controlador (AHCI/NVMe)'
    's5' = 'Disco: Otimizar SSD: desativar indexacao e defrag agendado'
    's6' = 'Disco: Mover pasta Temp para a unidade mais rapida'
    's7' = 'Disco: Desativar Sensor de Armazenamento'
    'ui1' = 'Windows: Mostrar Extensoes de Arquivos'
    'ui2' = 'Windows: Remover Home e Galeria do Explorer'
    'ui3' = 'Windows: Finalizar Tarefa no Botao Direito'
    'ui4' = 'Windows: Barra de Tarefas a Esquerda'
    'ui5' = 'Windows: Ocultar Apps Recentes no Iniciar'
    'ui6' = 'Windows: Ocultar Home das Configuracoes'
    'ui7' = 'Windows: Desativar Snap Layout'
    'ui8' = 'Windows: Ativar Modo Escuro'
    'ui9' = 'Windows: Mostrar BSOD Detalhado'
    'ui10' = 'Windows: Mostrar Arquivos Ocultos'
    'ui11' = 'Windows: Relogio em UTC (dual boot)'
    'ui12' = 'Windows: Logon Detalhado'
    'numlock' = 'Mouse e Teclado: Ligar o NumLock ao Iniciar'
    'usb1' = 'USB: Aplicar Ajustes de USB'
    'w1' = 'Windows: Desativar Transparencia'
    'w10' = 'Windows: Desativar Apps em 2o Plano'
    'w11' = 'Windows: Desativar Experimentos'
    'w11_1' = 'Windows 11: Desativar Copilot'
    'w11_2' = 'Windows 11: Desativar Recall e analise de dados por IA'
    'w11_3' = 'Windows 11: Desativar Widgets'
    'w11_4' = 'Windows 11: Menu classico do botao direito'
    'w11_all' = 'Windows 11: Aplicar todos os ajustes do Windows 11'
    'w14' = 'Windows: Desativar Rastreamento'
    'w15' = 'Windows: Desativar Pop-ups e mais'
    'w16' = 'Windows: Desativar Feed de Atividades'
    'w17' = 'Windows: Desativar SmartScreen'
    'w18' = 'Windows: Impedir Reinstalar Apps Pre-inst.'
    'w19' = 'Windows: Desativar Exp. Compart.'
    'w2' = 'Windows: Desativar Notificacoes'
    'w20' = 'Windows: Registrar So Falhas Importantes'
    'w3' = 'Windows: Desativar Animacoes Inuteis'
    'w4' = 'Windows: Otimizar Pesquisa do Windows'
    'w7' = 'Windows: Desativar Rel. de Erros'
    'w8' = 'Windows: Desativar Sincronizacao'
    'w9' = 'Windows: Desativar Diagnosticos'
    'WAA' = 'Windows: Aplicar todas as otimizacoes da categoria Windows'
    'wu:desativar' = 'Windows Update: DESATIVAR o Windows Update'
    'wu:drivers' = 'Windows Update: drivers pelo Update'
    'wu:entrega' = 'Windows Update: otimizacao de entrega'
    'wu:limitada' = 'Windows Update: entrega limitada'
    'wu:pausa' = 'Windows Update: pausar'
    'wu:seguranca' = 'Windows Update: so atualizacoes de seguranca'
  }
  foreach ($k in $src.Keys) { $t[$k] = $src[$k] }
  foreach ($d in Get-ArtDbxTable) { $t[$d.Id] = 'Debloat: ' + $d.Name }
  foreach ($p in Get-ArtAppList) { $t[$p.Id] = 'Instalar: ' + $p.Name }
  return $t
}

# Le o registro na ordem: "id" entra no fim, "-id" sai, "-*" limpa tudo.
function Get-ArtChoices([string]$Log) {
    $names = Get-ArtChoiceNames
    $list = New-Object System.Collections.Generic.List[string]
    if (-not (Test-Path -LiteralPath $Log)) { return @() }
    foreach ($line in Get-Content -LiteralPath $Log) {
        $x = $line.Trim()
        if ($x -eq '-*') { $list.Clear(); continue }
        $off = $x.StartsWith('-'); if ($off) { $x = $x.Substring(1) }
        if (-not $names.Contains($x)) { continue }
        [void]$list.Remove($x)
        if (-not $off) { $list.Add($x) }
    }
    return $list.ToArray()
}

function Get-ArtChoiceFile { Join-Path ([Environment]::GetFolderPath('Desktop')) 'ART_escolhas.json' }

# Janela de salvar do Windows: a pessoa escolhe a pasta (e o nome, se quiser).
function Select-ArtSaveFile {
    $def = Get-ArtChoiceFile
    try {
        Add-Type -AssemblyName System.Windows.Forms -ErrorAction Stop
        $owner = New-Object System.Windows.Forms.Form
        $owner.TopMost = $true
        $dlg = New-Object System.Windows.Forms.SaveFileDialog
        try {
            $dlg.Title = 'ART - Onde salvar as escolhas'
            $dlg.Filter = 'Escolhas do ART (*.json)|*.json'
            $dlg.DefaultExt = 'json'
            $dlg.InitialDirectory = Split-Path -Parent $def
            $dlg.FileName = Split-Path -Leaf $def
            if ($dlg.ShowDialog($owner) -eq [System.Windows.Forms.DialogResult]::OK) { return $dlg.FileName }
            return ''
        } finally { $dlg.Dispose(); $owner.Dispose() }
    } catch {
        Write-Warn2 ('A janela nao abriu: ' + $_.Exception.Message)
        Write-Warn2 ('Salvando em ' + $def)
        return $def
    }
}

function Export-ArtChoices {
    Write-Title 'EXPORTAR ESCOLHAS'
    $log = Join-Path $env:USERPROFILE 'ART_Backups\ART_escolhas.log'
    $ids = @(Get-ArtChoices $log)
    if (-not $ids.Count) {
        Write-Warn2 'Nenhuma escolha registrada ainda: o arquivo sera salvo vazio.'
        Write-Warn2 ('Registro: ' + $log)
    }
    $names = Get-ArtChoiceNames
    foreach ($i in $ids) { Write-Host ('   ' + $names[$i]) }
    Write-Host '   Escolha na janela a pasta onde salvar.' -ForegroundColor Cyan
    $file = Select-ArtSaveFile
    if (-not $file) { Write-Host '   Exportacao cancelada.' -ForegroundColor Yellow; return }
    try {
        @{ app = 'ART'; formato = 1; ids = $ids } | ConvertTo-Json | Set-Content -LiteralPath $file -Encoding UTF8 -ErrorAction Stop
        Write-Ok ('Salvo em ' + $file)
    } catch { Write-Warn2 'Nao foi possivel salvar o arquivo.' }
}

# Janela do Windows para escolher o arquivo. Se ela nao puder abrir, pede o caminho no console.
function Select-ArtChoiceFile {
    $def = Get-ArtChoiceFile
    try {
        Add-Type -AssemblyName System.Windows.Forms -ErrorAction Stop
        $owner = New-Object System.Windows.Forms.Form
        $owner.TopMost = $true
        $dlg = New-Object System.Windows.Forms.OpenFileDialog
        try {
            $dlg.Title = 'ART - Escolha o arquivo de escolhas'
            $dlg.Filter = 'Escolhas do ART (*.json)|*.json|Todos os arquivos (*.*)|*.*'
            $dlg.InitialDirectory = Split-Path -Parent $def
            if (Test-Path -LiteralPath $def) { $dlg.FileName = Split-Path -Leaf $def }
            if ($dlg.ShowDialog($owner) -eq [System.Windows.Forms.DialogResult]::OK) { return $dlg.FileName }
            return ''
        } finally { $dlg.Dispose(); $owner.Dispose() }
    } catch {
        $typed = (Read-Host ('   Caminho do arquivo (Enter = ' + $def + ')')).Trim().Trim('"')
        if ($typed) { return $typed }
        return $def
    }
}

function Import-ArtChoices {
    Write-Title 'IMPORTAR ESCOLHAS'
    Write-Host '   Escolha o arquivo na janela que abriu.' -ForegroundColor Cyan
    $file = Select-ArtChoiceFile
    if (-not $file) { Write-Host '   Nenhum arquivo escolhido.' -ForegroundColor Yellow; return }
    try { $data = Get-Content -LiteralPath $file -Raw -Encoding UTF8 -ErrorAction Stop | ConvertFrom-Json -ErrorAction Stop }
    catch { Write-Warn2 'Arquivo nao encontrado ou invalido.'; return }
    if ($data.app -ne 'ART') { Write-Warn2 'Este arquivo nao foi gerado pelo ART.'; return }
    $names = Get-ArtChoiceNames
    $risk = @('ui11', 'mitioff', 'pv:isolation', 'pv:bio', 'pv:bitlocker', 'pv:updaters', 'pv:acc-all', 'wu:desativar', 'ia:pacotes', 'ia:arquivos') + @(Get-ArtDbxTable | Where-Object { $_.Group -eq 'media' -or $_.Key -in 'default0', 'store', 'edge', 'webexp', 'xbox' } | ForEach-Object { $_.Id })
    $ok = New-Object System.Collections.Generic.List[string]
    foreach ($i in @($data.ids)) {
        $key = @($names.Keys | Where-Object { $_ -eq [string]$i })
        if ($key.Count -ne 1) { Write-Warn2 'Item desconhecido ignorado.'; continue }
        if (-not $ok.Contains($key[0])) { $ok.Add($key[0]); Write-Host ('   ' + $names[$key[0]]) }
    }
    if (-not $ok.Count) { Write-Warn2 'O arquivo nao tem nenhuma opcao valida.'; return }
    if ((Read-Host '   Digite S para aplicar esta lista neste PC').Trim() -notmatch '^[Ss]$') { Write-Host '   Cancelado.'; return }
    foreach ($r in $risk) {
        if ($ok.Contains($r) -and ((Read-Host ('   Risco alto. Aplicar "' + $names[$r] + '"? [S/N]')).Trim() -notmatch '^[Ss]$')) { [void]$ok.Remove($r) }
    }
    # Ajustes de GPU so rodam se a placa existir neste PC (passos reco_s7 a reco_s11).
    $gpu = @{ 'g1' = 'reco_s8'; 'g2' = 'reco_s9'; 'g3' = 'reco_s10'; 'gm_igpu' = 'reco_s11' }
    $out = @()
    $seen = $false
    foreach ($i in $ok) {
        if ($gpu.ContainsKey($i)) { if (-not $seen) { $out += 'reco_s7'; $seen = $true }; $out += $gpu[$i] }
        elseif ($i -eq 'ram') { $out += 'reco_s6' }
        else { $out += $i }
    }
    if ($out.Count) { Set-Content -LiteralPath $env:ART_OUT -Value $out -Encoding ASCII }
}

