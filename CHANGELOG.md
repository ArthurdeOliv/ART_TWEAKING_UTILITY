# Changelog

Todas as mudanças relevantes deste projeto são registradas aqui.
O formato segue o [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/) e o versionamento segue o [SemVer](https://semver.org/lang/pt-BR/).

## [Não lançado]

### Instalador de apps
- **Menu 18:** catálogo ampliado para 414 itens em 22 categorias.
- **B** busca na lista e no Winget; **D** instala por ID do Winget.
- Com o Chocolatey escolhido, apps sem pacote nele são instalados pelo Winget.

### Ajustes novos
- **Rede:** OpenDNS e AdGuard no teste de DNS, também no perfil Recomendado.
- **Perfil Recomendado:** passa a impedir o download e a atualização automática de mapas.
- **Energia, opção 5:** relatório de bateria.
- **Relatório, opção 6:** saúde e velocidade de todos os discos.
- **Windows, opções 27 a 29:** arquivos ocultos, relógio em UTC e logon detalhado.
- **Mouse e Teclado, opção 3:** NumLock ao iniciar.
- **Debloat, opções 24 a 26:** telemetria do VS Code, download de mapas e apps do Xbox.

### Projeto
- Cores, administrador e ponto de restauração saíram do `main.cmd` para `src/lib/inline/`.
- `tests/smoke.ps1 -DryRun` lista os comandos das opções do Debloat sem executá-los.
- Página de documentação do menu E.

### Instalar Apps
- **Menu 18:** instalação de apps por categoria com Winget ou Chocolatey, atualização geral, log e Exportar/Importar.
- **Drivers:** NVIDIA App e chipset AMD Ryzen instalam pelo Chocolatey; se ele faltar, o utilitário oferece instalar pelo Winget.

## [0.2.7] - 2026-12-24

### Debloat
- **Menu 11, opções 14 a 23:** remoção individual de apps, atualização da Store, usuário default0, Brave, Edge, Web Experience, apps de terceiros, extensões de mídia e remoção da Store e do Edge. Entram no Exportar/Importar.

### Exportar e importar escolhas
- **Menu principal, letra E:** salva as opções aplicadas em `ART_escolhas.json`, na área de trabalho.
- **Tela de perfil, opção 3:** importa o arquivo e repete as opções neste PC. O Manual passa a ser a opção 4.
- Só entram opções aplicadas a partir desta versão.

### Atalhos do Sistema
- **Menu F:** 18 atalhos para telas do Windows, entre elas Configurações, Gerenciador de Dispositivos, Memória Virtual, dxdiag e Gerenciamento de Disco.

### Rede e Limpeza
- **Menu 14, opção 5:** redefinir a rede (cache DNS e renovação do IP), com confirmação.
- **Menu 4, opção 4:** apagar o histórico do Chrome, Edge, Brave e Firefox, com confirmação. Senhas e favoritos são mantidos.

### Corrigido
- **Menu principal:** a borda direita da linha do rodapé voltou a ficar alinhada.

## [0.2.6] - 2026-12-22

### Perfil Recomendado
- Passa a aplicar as opções 1, 3, 4 e 5 do menu 16 (IA do Windows), sem a IA do Bloco de Notas. O resumo do perfil avisa que os dados do Recall são apagados.
- Passa a aplicar as opções 2, 4, 7 e 8 do menu 17 (Privacidade e Segurança), com aviso no resumo sobre BitLocker e atualizadores. O Windows Hello não é desligado.
- Passa a desativar o Sensor de Armazenamento, preferir IPv4 e limitar o Defender a 25% de CPU. O Isolamento de Núcleo fica de fora.
- Passa a remover Fax e Digitalização e o Windows Media Player (menu 11, opções 11 e 12). O Hyper-V não é desativado.
- **Corrigido:** o **R** do perfil não apaga mais o registro de Fax, Media Player e Hyper-V sem restaurar.

### Disco e Rede
- **Menu 12, opção 7:** desativar o Sensor de Armazenamento.
- **Menu 14, opção 4:** preferir IPv4 em vez de IPv6, sem desativar o IPv6.
- Cada uma tem o item de mesmo número no menu **R**.

### CPU e Privacidade
- **Menu 8, opção 2:** limitar o Defender a 25% de CPU nas verificações.
- **Menu 17, opção 10:** desativar o Isolamento de Núcleo (Integridade da Memória), com confirmação. Fica só no Manual.
- Cada uma tem o item de mesmo número no menu **R**.

### Debloat
- **Menu 11, opções 11 e 12:** remover Fax e Digitalização e remover o Windows Media Player, com confirmação.
- **Menu 11, opção 13:** desativar o Hyper-V, com confirmação.
- Cada uma tem o item de mesmo número no menu **R**, que só restaura o que o ART removeu ou desativou. Ficam fora do **Aplicar tudo** e do perfil Escritório. Exigem reiniciar o PC.

### Corrigido
- **Menu 1, opção 1:** depois de aplicar, a execução caía na tela de reversão, o que parava o perfil Recomendado no primeiro passo. Volta a passar pelo submenu de mitigações de CPU, que os perfis pulam.
- **Mitigações de CPU:** Enter sem escolher nada não repete mais a opção anterior.

### Privacidade e Segurança
- **Menu 17:** limitar o acesso dos apps (submenu), câmera na tela de bloqueio, DRM e fala na nuvem, feedback, WPBT, biometria, BitLocker automático, atualizadores do Google e da Adobe e telemetria de terceiros, com reversão por item.

### IA do Windows
- **Menu 16, IA do Windows:** desativar Click To Do, IA no Bloco de Notas e IA no Paint, remover pacotes de IA e arquivos de IA (modelos locais e dados do Recall). Menu **R** com um item de reversão por função. Fica só no Manual.
- **Relatório / Checagens** saiu do número 16 e passou para a letra **C**, ao lado de Sair.

### Windows Update
- **Menu 15, opção 6:** desativa o Windows Update, com confirmação. A reversão é o item **6** (ou **A**) do menu **R**. Fica só no Manual.

### Alterado
- **Perfil Escritório, serviços:** lista própria (Fax, WMPNetworkSvc, RetailDemo e, em SSD, SysMain). RemoteRegistry e relatórios de erro são mantidos.
- **Perfil Escritório, energia:** plano Alto desempenho só em desktop.
- **Perfil Escritório, disco:** PC só com HD também é desfragmentado.
- **Perfil Escritório, medição:** salva o ANTES automaticamente, sem substituir uma medição existente.

### Adicionado
- **Menu 3, opção 25:** modo escuro nos apps e no sistema. Entra na opção **A** do menu, mas não nos perfis.
- **Menu 3, opção 26:** BSOD detalhado. É aplicado também pelos perfis **Recomendado** e **Escritório**.
- As duas opções guardam o valor original e têm reversão no menu **R**, com o mesmo número.

## [0.2.5] - 2026-12-21

### Adicionado
- **Menu 15, Windows Update:** não enviar atualizações a outros PCs (Otimização de Entrega), não baixar atualizações em rede limitada, não instalar drivers pelo Windows Update, adiar atualizações de recursos por 1 ano e permitir pausar atualizações por mais tempo. Tudo por política ou registro. Fica só no Manual, fora dos perfis. "Desativar atualizações" ainda não existe.
- **Menu de reversão por menu:** a opção **R** do Windows Update abre um menu igual ao dele, em que cada item desfaz o item de mesmo número e **A** reverte tudo, como já era no Debloat. Cada função guarda o estado em um grupo próprio (`wu-entrega`, `wu-limitada`, `wu-drivers`, `wu-seguranca`, `wu-pausa`). A regra, e o que falta nos outros menus, está em `docs/architecture/reversao-por-menu.md`.
- **Interface do Windows no menu 3 (opções 18 a 24):** mostrar extensões de arquivos, remover Home e Galeria do painel lateral do Explorer, "Finalizar tarefa" no botão direito da barra, barra de tarefas à esquerda, ocultar apps recentes no Iniciar, ocultar a Home das Configurações e desativar o Snap Layout. Cada uma guarda o valor original (grupo `ui`) e volta pelo menu Reverter (item 22) ou pelo **R** do resumo do perfil. Os itens exclusivos do Windows 11 são pulados, com aviso, em builds sem o recurso.
- **Perfil Recomendado:** a opção **A** do menu 3, que o perfil aplica, passa a incluir essas sete opções, e o resumo do perfil avisa da mudança de interface. O Escritório não muda.
- `Remove-RegKey` em `src/ps/05-estado-dos-ajustes.ps1`: apaga uma chave simples e a recria na reversão.

- **Reverter Categoria (R) nos menus 1, 5, 7, 8, 9 e 12:** Otimizações gerais, Memória/RAM, Ajustes de GPU, Ajustes de CPU, Ajustes de USB e Ajustes de Disco ganham a opção **R**, com menu de reversão no mesmo padrão do Windows Update. GPU (itens 1 a 6 e **A**) e Disco (itens 1 a 6 e **A**) desfazem item por item; os outros têm o item **1**. O ART guarda o valor original **antes** de aplicar (modos `snap_*`) e a reversão devolve só aquele grupo. No Disco, os itens 1 (Trim/Desfragmentar) e 4 (verificar TRIM) avisam na tela que não têm volta. Novo `src/ps/21-reversao-menus.ps1`.
- **`Restore-ArtState` ganha os tipos `mma` (compressão de memória e combinação de páginas), `bcd` (`bcdedit`), `fsu` (`fsutil behavior`) e `dev` (reativar dispositivo, usado no HPET).**

- **Reverter Categoria (R) nos menus 2 e 3:** Mouse e teclado ganha o menu de reversão com os itens **1** (ajustes de registro), **2** (fila de dados) e **A**. Ajustes do Windows deixa de abrir o menu geral Reverter e passa a ter o próprio, com o mesmo banner e os mesmos números **1 a 24**, mais **A** e **M**. Os dois guardam o valor original **antes** de aplicar (modos `snap_kbm`, `snap_kbmq` e `snap_win`) e restauram só o grupo do item (`kbm-reg`, `kbm-fila`, `win-vfx`, `win-notif`, `win-search`, `win-transp`, `win-erros`, `win-sync`, `win-diag`, `win-bg`, `win-exp`, `win-track`, `win-popup`, `win-feed`, `win-smart`, `win-preinst`, `win-share`, `win-audit`). O item **1** do menu 3 reaproveita a reversão do Windows 11 (`:w11_revert_run`). A opção **A** e os perfis passam a guardar o original de todos os itens antes de aplicar.
- **Reverter Categoria (R) nos menus 10 e 14:** Energia ganha o menu de reversão com os itens **1** (plano de energia), **2** (Power Throttling, Link State e mais), **3** (telemetria de energia), **4** (hibernação e Inicialização Rápida) e **A**; Rede ganha o dos itens **1** (placa e TCP), **2** (DNS), **3** (Wi-Fi) e **A**. Mesmo banner e mesmos números do menu, **M** volta. O **R** de Energia deixa de chamar o menu geral Reverter e o de Rede deixa de reverter tudo de uma vez.
- **`Restore-ArtState` ganha os tipos `plan` (plano de energia ativo), `hib` (hibernação ligada, volta com `powercfg /h on`) e `tcp` (TCP global volta ao padrão do Windows).** Novos modos `snap_pwr_plan`, `snap_pwr_link`, `snap_pwr_tel`, `snap_pwr_hib`, `pwr_rev_*` e `net_rev_placa`, `net_rev_dns`, `net_rev_wifi`.
- **`Restore-ArtState` ganha o tipo `aud` (auditoria de eventos):** guarda sucesso e falha de cada subcategoria pelo GUID, sem depender do idioma do Windows.
- **Reverter Categoria (R) no menu 6, Gerenciador de inicialização:** a opção **R** do gerenciador abre a lista de reversão com os mesmos números da lista, só com os itens que o ART ligou ou desligou, com **A** para reverter tudo e **M** para voltar. Cada item guarda o valor original antes de ser alterado, em um grupo próprio (`startup-<hash>`, função `Get-StartupGroup`). Itens mudados por versões antigas ou pelo Gerenciador de Tarefas não aparecem.

### Alterado
- **Grupos de estado da Interface do Windows (menu 3, opções 18 a 24):** o grupo único `ui` se divide em `ui-ext`, `ui-homegal`, `ui-endtask`, `ui-left`, `ui-recent`, `ui-sethome` e `ui-snap`, para a reversão por item. `Invoke-UiRevert` (menu geral Reverter, item 22) continua restaurando todos, inclusive o `ui` antigo.
- **Menu 2, submenu da fila de dados:** a opção **R** (antes "Revert", que apagava os valores sem guardar o original) agora abre o menu de reversão do menu 2.
- **Numeração do menu principal:** **Windows Update** é a opção **15** e **Relatório / Checagens** passa para a **16**, que fica sempre como o último número.
- **Regra de novos ajustes:** `docs/architecture/novo-ajuste.md` passa a exigir o menu de reversão em cada menu (**R**, com um item por função) e o Relatório sempre como último número.
- **Grupos de estado da Rede (menu 14):** o antigo grupo `net` se divide em `net-placa` (placa, RSS, economia de energia e TCP global) e `net-dns` (DNS); `wifi` continua. O grupo `net` antigo segue sendo restaurado pelo **A** do menu de reversão, pelo menu geral e pelo revert de perfil, que desfaz todos os grupos.
- **Grupos de estado da Energia (menu 10):** `pwr-plan`, `pwr-link`, `pwr-tel` e `pwr-hib`, gravados por `call :artps snap_pwr_*` antes de aplicar cada item.
- **Grupos de estado do Disco:** o antigo grupo `disk` se divide em `disk-ssd` (indexação e desfragmentação agendada) e `disk-temp` (pasta Temp), para a reversão por item. O grupo `disk` continua sendo restaurado pelo "Reverter tudo" e pelo menu geral Reverter, então quem aplicou antes não perde a volta.
- **Reverter CPU** (menu geral, item 20) passa a desfazer também Core Parking, resfriamento e estado mínimo, não só os extras. O item 19 (**Disco**) passa a incluir cache de gravação e StorPort.
- **Regra da reversão por menu:** os menus **4** (Limpeza), **13** (Corrigir arquivos) e **16** (Relatório / Checagens) ficam sem a opção **R**, porque apagam arquivos, reparam o sistema ou só leem informações. A regra vale para todos os outros menus. No Gerenciador de inicialização, a tecla **R** deixa de atualizar a lista (use Enter) e passa a abrir a reversão.

## [0.2.4] - 2026-12-17

### Adicionado
- **Aviso de PC de empresa:** os resumos dos perfis Recomendado e Escritório detectam se o PC faz parte de um domínio ou de uma conta de trabalho (Entra ID). Nesse caso mostram um aviso e, ao aplicar, perguntam se a TI autorizou (S aplica, N volta).
- `scripts/banner-versao.ps1` e `scripts/banner-digitos.txt`: desenho dos dígitos do número da versão no banner do menu principal.

### Alterado
- **Regra de novos ajustes:** `docs/architecture/novo-ajuste.md` agora descreve o que cada perfil aceita. O Recomendado continua com todas as suas opções, inclusive as de risco Avançado que o resumo já mostra; o Escritório só aceita Seguro e Moderado.
- `scripts/release.ps1` passa a trocar também o número da versão desenhado em blocos no banner do menu principal, e o `tests/smoke.ps1` confere que ele bate com `Set Version=`.

### Corrigido
- **Perfil Escritório:** escolher o Escritório no resumo rodava o fluxo do Recomendado (e a reversão também), porque o perfil escolhido não era guardado. Agora cada resumo define o perfil antes de aplicar ou reverter.

## [0.2.3] - 2026-12-16

### Alterado
- **Resumo dos perfis:** o banner em ASCII agora mostra **RECOMENDADO** e **ESCRITORIO** (antes os dois mostravam o mesmo título). Título do menu principal (inclusive o banner em ASCII), rodapé, telas de abertura e demais referências atualizados para **0.2.3**, com a data de atualização em 16 de dezembro de 2026.
- **Perfil Escritório:** saíram do perfil Debloat 2 (remover apps), Energia 4 (hibernação), Disco 2, 5 e 6 (cache de gravação, indexação do SSD e mover a pasta Temp) e Rede 2 e 3 (DNS e Wi-Fi). Eles removem apps de trabalho, desativam a busca, mudam a rede da empresa ou arriscam dados. Os passos agora vão de `:off_s1` a `:off_s26`, e `data/presets/escritorio.json` foi atualizado.

### Adicionado
- **Resumo antes de aplicar** nos perfis Recomendado e Escritório, no mesmo visual da tela de perfil, com as opções **1** (aplicar), **R** (reverter tudo o que o perfil fez) e **M** (voltar). Aplicar salva antes um backup (`perfil_backup`); reverter restaura esse backup, desfaz o histórico do ART e as opções de Debloat do perfil (`perfil_revert`). Código em `src/ps/18-perfis.ps1` e `:pf_sum_reco`, `:pf_sum_office`, `:pf_go` e `:pf_revert` em `src/main.cmd`.
- **Perfil Escritório:** segunda opção na tela de perfis (`[2]`; o Manual passa a ser o `[3]`), para PC de trabalho, estudo e uso leve. Aplica sozinho, sem pausas: Windows (opções 2, 5, 8, 9, 10, 12, 13, 15 e 16), Limpeza (1 e 2), RAM (detecta e aplica a equivalente), USB (1), Energia (3 e 4), Debloat (1, 2, 3, 5, 6, 7, 8 e 10, mais desativar o Modo Jogo), Disco (2, 3, 5, 6 e 4, e o Trim/desfragmentar só se o TRIM for seguro) e Rede (2 e 3). Usa o mesmo mecanismo do Recomendado (`ART_RECO` e `reco_next`), com os passos `:off_s1` a `:off_s33` em `src/main.cmd`.
- **`disk_trim_safe`:** modo do PowerShell embutido (`Get-DiskTrimSafe`, em `src/ps/10-disco.ps1`) que só lê informações do sistema e diz se o Trim/desfragmentar é seguro: TRIM ativo e pelo menos um SSD/NVMe. Na dúvida, devolve "não seguro".
- **`data/presets/escritorio.json`** e 13 novos ids em `data/tweaks/ajustes.json` (opções do Windows, Limpeza de Disco, Game DVR, Modo Jogo retomar e Trim condicional).
- **Documentação:** `docs/user/perfis.md`, `primeiros-passos.md` e `data/README.md` descrevem o perfil Escritório.

## [0.2.2] - 2026-12-13

### Corrigido
- Documentação da ordem em que o `install.ps1` busca o hash.
- O lint passa a validar os arquivos `.json` de `data/`.

### Adicionado
- `data/apps.json` com a lista inicial de apps.

### Alterado
- `src/main.cmd` e `src/lib/` substituem os menus 00 a 02.
- `ajustes.json` ganhou descrição, risco e build mínimo.
- Novos `scripts/release.ps1` e `templates/autounattend.xml.tpl`.
- Removido o modo `gpudrivers`, que nenhum menu chamava.

### Adicionado
- **`data/presets/recomendado.json`:** lista dos ids de ajustes que o perfil Recomendado marca, na ordem em que o `.cmd` os aplica. Os presets Básico, Rigoroso e Extremo ainda não existem.
- **`data/tweaks/ajustes.json`:** nome, menu, opção, label no `.cmd` e condição de RAM ou GPU de cada id do preset. O `build.ps1` ainda não lê os arquivos de `data/`, então o comportamento do utilitário não muda.
- **`tests/smoke.ps1`:** teste de fumaça que roda no `lint.yml` e no `release.yml`. Ele monta o `.cmd` (duas vezes, para provar que o build é reproduzível) e confere: início `@echo off`, sem BOM, só CRLF, marcadores do PowerShell embutido, labels de entrada e a guarda do argumento `big`; versão do script presente no `CHANGELOG.md`; lista os menus e exige que toda opção mostrada na tela tenha tratamento depois do `set /p`; exige que todo `call :artps <modo>` tenha caso no `switch ($mode)`; recusa letras acentuadas nas linhas de batch (regra dos menus sem acentos); e faz o parse do PowerShell embutido no Windows PowerShell 5.1, o mesmo que o `.cmd` usa. Não altera o sistema de quem roda.
- **`.github/workflows/labeler.yml`:** aplica os rótulos `bug`, `new-feature`, `refactoring`, `style` e `documentation` ao pull request, conforme a seção "Tipo da mudança" marcada no modelo.
- **`.github/workflows/stale.yml`:** marca como paradas as issues sem resposta há 60 dias e fecha 14 dias depois. Issues com `bug`, `new-feature`, `help wanted`, `good first issue` ou `accessibility` ficam de fora, e pull requests não são afetados.
- **Modelo de pull request:** nova seção "Tipo da mudança".

### Alterado
- **`data/README.md` e `docs/architecture/estrutura.md`:** descrevem o conteúdo novo de `data/`.
- **`.github/workflows/lint.yml` e `release.yml`:** passam a rodar o `tests/smoke.ps1` depois do lint. A release não sai se o teste falhar.
- **`scripts/lint.ps1`:** o PSScriptAnalyzer passa a analisar também os `.ps1` de `tests/`.
- **`CONTRIBUTING.md`, `docs/architecture/` e modelo de pull request:** pedem o `tests/smoke.ps1` junto com o lint.
- **`SECURITY.md`:** movido da raiz para `.github/`. Os links do README, do `CODE_OF_CONDUCT.md` e de `docs/help/` foram ajustados.
- **Versões com suporte (`SECURITY.md`):** a tabela passa de `0.1.x` para `0.2.x`.

## [0.2.1] - 2026-12-12

Correções (Explorer e abertura como administrador) e reorganização do PowerShell embutido. Todas as alterações abaixo fazem parte da mesma versão **0.2.1**.

### Alterado
- Título do menu principal (inclusive o banner em ASCII), rodapé, telas de abertura e demais referências atualizados para **0.2.1**, com a data de atualização em 12 de dezembro de 2026.
- **PowerShell embutido separado por assunto:** o arquivo único de ajustes (mais de mil linhas) virou um arquivo por assunto em `src/ps/` (estado dos ajustes, rede e Wi-Fi, GPU integrada, jogos, serviços e Modo Jogo, disco e CPU). O comportamento não muda.
- **Efeitos visuais do Debloat:** o comando em Base64 que ficava no menu virou a função `Invoke-VfxApply` em `src/ps/12-efeitos-visuais.ps1`, chamada pelo modo `vfx_apply`. Os ajustes aplicados são os mesmos.
- **Comandos longos de PowerShell fora dos menus:** seis comandos que ficavam em uma linha só dentro de `.cmd` (fonte e janela do console, detecção de GPU, jogos em janela, pergunta de reinício, HPET e plano Ultimate Performance) viraram funções em `src/ps/` e são chamados com `call :artps <modo>`. O `switch ($mode)` foi para `98-modos.ps1`. O uso do utilitário não muda.
- **`scripts/build.ps1`:** perdeu as opções `-Check` e `-UpdateRoot`, que só serviam enquanto o `.cmd` ficava versionado na raiz.
- **`scripts/lint.ps1`:** passa a falhar quando o bloco PowerShell embutido tem funções com o mesmo nome (sinal de arquivo antigo esquecido em `src/ps/`).
- **`CONTRIBUTING.md`, `docs/` e modelo de pull request:** deixam de pedir o `.cmd` da raiz e o `build.ps1 -UpdateRoot`.

### Corrigido
- **Explorer fora do ar:** no menu de ajustes do Windows 11, o menu clássico do botão direito (opção 4 e "Aplicar todos") e a reversão fechavam o `explorer.exe` e dependiam de o Windows reabri-lo sozinho. Agora uma rotina espera o Explorer voltar e, se ele não voltar, abre de novo. Ao fim de qualquer opção desse menu, e ao fim das Otimizações Gerais, o utilitário confere se o Explorer está rodando e o abre se a barra de tarefas tiver sumido.
- **Abertura como administrador:** a verificação deixa de criar e apagar uma pasta em `System32` e passa a checar se o processo está elevado com `whoami /groups`. O resultado do pedido de elevação (UAC) agora é guardado antes do `chcp`, que zerava o código de saída: quem recusava o UAC não via a pergunta “Continuar mesmo assim?”, a janela só fechava. A tela de elevação avisa que é preciso confirmar o pedido do Windows, e as esperas de 1 segundo dessas telas usam `ping` no lugar de `timeout`.

### Removido
- O `ART_TWEAKING_UTILITY.cmd` da raiz do repositório e o passo do `lint.yml` que o comparava com `src/`. O arquivo montado agora vem só da release (ou de `scripts/build.ps1`, em `dist/`).

## [0.2.0] - 2026-12-10

Reorganização do repositório e remoção da pasta `tools`. Todas as alterações abaixo fazem parte da mesma versão **0.2.0**.

### Adicionado
- **`.editorconfig`:** final de linha e codificação nos editores (CRLF em `src/`), de acordo com o `.gitattributes` e o `scripts/lint.ps1`.
- **`docs/architecture/novo-ajuste.md`:** modelo (ficha) que todo ajuste novo precisa preencher e conferir antes do pull request.
- **Pastas `data/`, `templates/` e `tests/`**, ainda sem conteúdo, cada uma com um README que explica o que vai nela.
- **README:** comando de instalação de uma linha (`irm ... | iex`).
- **Formulário de bug:** campos para versão do utilitário, versão e build do Windows, hardware, opção do menu usada e mensagens exibidas na janela.
- **`scripts/lint.ps1`:** passa a rodar o PSScriptAnalyzer (se instalado) no bloco PowerShell embutido e nos `.ps1` de `scripts/` e no `install.ps1`. Os achados são avisos; `-StrictAnalyzer` falha em erros e `-Details` lista cada achado.
- **`install.ps1`:** a variável `ART_VERSION` instala uma versão específica em vez da última.

### Alterado
- Título do menu principal (inclusive o banner em ASCII), rodapé, telas de abertura e demais referências atualizados para **0.2.0**, com a data de atualização em 10 de dezembro de 2026.
- **Estrutura do repositório:** o código-fonte foi dividido em `src/menus/`, `src/ps/` e `src/data/`, e o `ART_TWEAKING_UTILITY.cmd` passa a ser gerado por `scripts/build.ps1` (resultado idêntico, byte a byte, ao arquivo anterior). Sem mudança de comportamento.
- **Automação:** `scripts/lint.ps1` (final de linha, BOM, labels, `goto` e PowerShell embutido), workflow `lint` para PRs e workflow `release` por tag `v*`, com `SHA256SUMS.txt`. Se a release da tag já existir, o workflow só envia os arquivos por cima (`--clobber`) e mantém as notas escritas à mão.
- **Distribuição e documentação:** `install.ps1` (instalador de uma linha: baixa a última release e confere o SHA256 publicado pelo GitHub no anexo ou, se existir, no `SHA256SUMS.txt`) e `CODE_OF_CONDUCT.md`.
- **Documentação:** o README foi dividido em `docs/user/` (primeiros passos, perfis, níveis de risco e uma página por menu), `docs/help/` (como reverter, perguntas frequentes, arquivos salvos) e `docs/architecture/` (estrutura e tecnologias). O README ficou resumido, com links para cada parte.

### Removido
- Opção **D – Baixar pasta Tools** do menu principal, o passo final do perfil **Recomendado** que a executava e a pasta `tools/` do repositório (ISLC, MSI util, MeasureSleep, nvidiaProfileInspector e o arquivo de perfis da NVIDIA). O repositório deixa de redistribuir binários de terceiros; baixe cada ferramenta da página oficial do autor.

### Corrigido
- A documentação deixa de afirmar que existe o modo de simulação `-DryRun` e arquivos de log da sessão em `ART_Backups\Logs`: o código atual não tem nenhum dos dois. A página `simulacao-e-registros.md` virou `arquivos-salvos.md`, e o formulário de bug pede as mensagens da janela em vez do log.
- Requisitos, tecnologias e `SECURITY.md` não citam mais o Winget nem o perfil “PC recém-formatado”: o utilitário não usa o Winget desde a 0.1.4 e não baixa nada desde a 0.2.0.

## [0.1.4] - 2026-12-06

Versão em desenvolvimento: troca os perfis da tela inicial por **Recomendado** e **Manual**, com aplicação automática dos ajustes recomendados, e passa a pedir confirmação nos menus de CPU e USB. Todas as alterações abaixo fazem parte da mesma versão **0.1.4**.

### Adicionado
- Perfil **Recomendado** (opção 1 da tela de perfil): aplica sozinho, sem pausas nem perguntas, uma sequência fixa de ajustes e, no fim, baixa a pasta `tools` (opção **D**) e pede para reiniciar.
  - **Otimizações gerais:** 1. **Mouse e teclado:** 1 e fila de dados no perfil 14. **Windows:** A. **Limpeza:** 1. **CPU:** todos os ajustes. **USB:** todos os ajustes. **Energia:** 1 a 4. **Debloat:** 1 a 9. **Disco:** 1 a 6. **Rede:** 1 a 3.
  - **RAM:** detecta a memória instalada e aplica o perfil equivalente (4, 8, 12, 16, 24, 32, 48, 64 ou 128 GB), usando o maior perfil que não passe da RAM detectada.
  - **GPU:** detecta a marca (NVIDIA, AMD ou Intel, inclusive vídeo integrado) e aplica o ajuste equivalente, mais **Jogos e Tela**. Em GPU integrada Intel, aplica também o ajuste de **GPU integrada Intel**. Sem GPU reconhecida, aplica só **Jogos e Tela**.
  - Gerenciador de inicialização e Corrigir arquivos não são executados, e o submenu de mitigações de CPU das Otimizações gerais é ignorado.
  - O teste de DNS e a mudança da pasta Temp, que pediam confirmação, passam a confirmar sozinhos nesse perfil. No modo Manual continuam perguntando.
  - O Debloat 9 (Modo Jogo) pausa os serviços pesados sem perguntar. Eles voltam no próximo reinício.
- **Ajustes de CPU** e **Ajustes de USB** passaram a abrir um submenu com **1 – Aplicar** e **M – Voltar ao menu**, em vez de aplicar tudo ao entrar.

### Alterado
- Tela de perfil: **PC recém-formatado** virou **Recomendado** e **PC em uso** virou **Manual**, com descrições novas.
- **Mouse e teclado > Tamanho da fila de dados:** a opção de voltar passou de **X** para **M – Voltar ao menu**, que volta ao menu principal como nos demais menus.
- Título do menu principal, rodapé, telas de abertura e demais referências atualizados para **0.1.4**, com a data de atualização em 6 de dezembro de 2026.

### Removido
- Tudo o que o antigo perfil **PC recém-formatado** fazia: instalação de VC++, DirectX e .NET via winget, abertura da página de driver da GPU, bloqueio de drivers no Windows Update, desativação de Delivery Optimization, Inicialização Rápida e apps em segundo plano.

## [0.1.3] - 2026-11-23

Versão em desenvolvimento: troca a opção **R** do menu principal pelo download da pasta `tools`, amplia a remoção de apps do Debloat e acrescenta ajustes de acessibilidade às Otimizações gerais. Todas as alterações abaixo fazem parte da mesma versão **0.1.3**.

### Adicionado
- Menu principal: opção **D – Baixar pasta Tools**. Baixa a pasta `tools` do repositório no GitHub (branch `main`) e a salva ao lado do `.cmd`, mantendo arquivos extras que já estejam lá, e abre a pasta no Explorer ao terminar. Se o download falhar, mostra uma mensagem e volta ao menu.
- **Otimizações gerais:** passaram a garantir as configurações de acessibilidade.
  - **Teclas de Aderência:** atalho do Shift cinco vezes, ícone na barra de tarefas, bloqueio com duas pressões, desligar com duas teclas e som, tudo desativado.
  - **Teclas do Mouse:** desativadas, sem atalho, aviso, som, ícone ou CTRL/SHIFT, com velocidade máxima (`MaximumSpeed`) e aceleração (`TimeToMaximumSpeed`) nos padrões do Windows.
- **Debloat > Desinstalar Apps Inuteis** (opção 2 e **A – Aplicar tudo**): passa a remover também estes itens.
  - **Apps da Store:** 3D Viewer, Dev Home, Remote Desktop Client, Tips, Bing Search, Get Help, Mixed Reality, Microsoft 365 (Office), People, Skype, To Do, Copilot, Family, Filmes e TV, Outlook for Windows, Quick Assist, Sticky Notes, Phone Link, Cortana, Feedback Hub, News, OneNote, Solitaire Collection, Teams e Wallet. Os pacotes provisionados também são removidos.
  - **Recursos do Windows:** WordPad, reconhecimento facial do Windows Hello, Gravador de Passos, Quick Assist, escrita à mão (todos os idiomas), Internet Explorer e Recall.
  - **OneDrive** (desinstalado) e **OneSync** (serviço de sincronização desativado).
- O Debloat mostra o progresso item por item: `[OK]` (removido), `[--]` (já não estava instalado) e `[CHECK]` (o Windows não deixou remover).

### Alterado
- Título do menu principal e demais referências atualizados para **0.1.3**.
- A opção **R – Reversões / Correções** deixou de existir no menu principal, já que cada menu tem a própria reversão. O menu de Reversões continua acessível pela opção **R** dentro de **Ajustes do Windows**.
- Texto da tela inicial atualizado: a reversão agora é indicada pela opção **Reverter** de cada menu, junto com **Backup / Restauração [P]**.
- A remoção de apps do Debloat passou a usar uma única rotina PowerShell, compartilhada pela opção 2 e por **A – Aplicar tudo**, no lugar dos dois blocos duplicados. Todos os apps que já eram removidos continuam na lista (Weather, Maps, Apps Bing e os pacotes antigos).
- **Otimizações gerais:** a linha que gravava `0` nas Teclas do Mouse e nas Teclas de Filtro foi separada; as Teclas de Filtro continuam em `0` e as Teclas do Mouse passam a ter configuração própria (`Flags` em `0`).

### Removido
- Opção **R** do menu principal (substituída pela **D**).

## [0.1.2] - 2026-11-22

Versão em desenvolvimento: reúne a nova aba de **Rede**, opções adicionais de **Disco**, **Jogos e Tela** e **CPU**, melhorias no Debloat, simulação, registros de sessão, backups e correções nos menus. Todas as alterações abaixo fazem parte da mesma versão **0.1.2**.

### Adicionado
- Nova aba **14 – Ajustes de Rede**:
  - Otimizações de rede: desativa a economia de energia da placa, Gigabit Lite, EEE e o algoritmo de Nagle, coloca velocidade e duplex no máximo e ajusta RSS e TCP.
  - Teste e aplicação do DNS mais rápido.
  - Aprimoramento de Wi-Fi: ajustes do adaptador, análise dos canais vizinhos e teste de estabilidade.
  - Reversão própria dentro da aba.
- **Ajustes de disco:** três opções novas.
  - **4 –** verificar TRIM e o modo do controlador (AHCI/NVMe).
  - **5 –** otimizar SSD, desativando indexação e desfragmentação agendada.
  - **6 –** mover a pasta Temp para a unidade mais rápida.
- **Ajustes de GPU:** três opções novas.
  - **4 – Jogos e Tela:** HAGS, MPO e otimizações de tela cheia.
  - **5 – Perfil por jogo:** prioridade de CPU e GPU para um jogo escolhido.
  - **6 – GPU integrada Intel:** plano gráfico, efeitos visuais e memória de vídeo.
- **Ajustes de CPU:** ajustes extras de boost agressivo, CPU híbrida e afinidade de interrupções.
- **Debloat:** novas opções **8 – Otimizar Serviços (preset seguro)**, **9 – Modo Jogo** (pausa serviços pesados enquanto você joga e retoma depois), **10 – Desativar Game DVR e Game Bar** e **11 – Remover OneDrive**.
  - A remoção do OneDrive preserva as pastas e os arquivos locais, verifica arquivos disponíveis somente na nuvem, bloqueia a sincronização e permite reinstalar o OneDrive pela reversão do Debloat.
- **Medidor antes/depois:** passou a medir também o tempo em DPC e em interrupções (a medição leva cerca de 5 segundos).
- **Reversões / Correções:** cinco opções novas.
  - **17 –** Rede.
  - **18 –** Jogos e Tela.
  - **19 –** Disco.
  - **20 –** CPU extra.
  - **21 –** GPU integrada Intel.
- Opção de reiniciar o PC na hora, direto na tela de saída do utilitário.
- Modo de simulação `-DryRun` ou `/DryRun` para visualizar, sem aplicar, as operações do Debloat e suas reversões. A simulação não abrange os demais menus.
- Logs por sessão em `%USERPROFILE%\ART_Backups\Logs`, com registro de ações, avisos e operações simuladas.
- Registro do estado original de ajustes reversíveis em `%USERPROFILE%\ART_Backups\ART_Tweaks_State.json`.
- Detecção de notebook pelo tipo de chassi SMBIOS, usando a presença de bateria como critério de desempate quando necessário.

### Alterado
- Título do menu principal atualizado para **0.1.2**.
- **Relatório / Checagens** passou da opção 14 para a **15**, e **Ajustes de Rede** ocupa a **14**.
- Mensagem de saída reescrita: agora mostra o nome do usuário, pergunta se deseja reiniciar o PC e fecha direto, sem esperar uma tecla.
- O MPO deixou de ser alterado pelas **Otimizações gerais** e passou a ser controlado em **GPU > Ajustes de Jogos e Tela**. As Otimizações gerais continuam respeitando a configuração de tela cheia de cada jogo.

### Corrigido
- Mensagem de saída aparecia cortada (", obrigado por usar...") porque o texto entre dois pontos de exclamação era consumido pelo Batch.
- A opção **3** dos Ajustes de disco (economia de energia do SSD/NVMe) voltava ao menu principal. Agora volta ao menu de disco.

### Removido
- Chaves de Latency Tolerance (energia e GPU) e limiares de idle do driver NVIDIA (`RMLpwr*`), por não terem ganho comprovado.

## [0.1.1] - 2026-11-21

Versão de limpeza: remove ajustes sem efeito comprovado nos testes, ou que mexiam em proteções do sistema sem necessidade, e organiza os menus.

### Alterado
- Título do menu principal atualizado para **0.1.1** e arte do título redimensionada para ocupar toda a largura da caixa.
- Alinhamento dos menus corrigido (borda do rodapé do menu principal) e opção **X – Sair** centralizada na mesma linha de **R** e **P**.
- Telas de boas-vindas, ponto de restauração e perfil redesenhadas e alinhadas.
- **Otimizações gerais:** passou a incluir os ajustes de jogos em janela, VRR e Overlay (MPO), que eram a antiga opção 14. Agora eles não apagam as outras opções gráficas do usuário.
- **Ajustes de CPU:** não pede mais para escolher entre AMD e Intel. Um único conjunto de ajustes (Core Parking, resfriamento, estado mínimo do processador em 100% e Throttle States).
- **Ajustes de disco:** a economia de energia do SSD agora é feita pelo Idle Power Management do StorPort (SSD/NVMe), com contagem de dispositivos ajustados. Trim/desfragmentação otimiza todas as unidades encontradas e informa erros.
- **Corrigir arquivos:** execução em 3 etapas (DISM RestoreHealth, SFC e limpeza de componentes do WinSxS), com mensagem de erro do DISM/defrag quando algo falha.
- **Ajustes de energia:** Timer Coalescing substituído por Link State Power Management.
- **Ajustes do Windows:** efeitos visuais aplicados direto em Personalizar, sem abrir a janela de Opções de Desempenho.
- **Debloat:** a lista de apps desinstalados foi reduzida e passou a incluir 3D Viewer e os apps Bing (`Microsoft.Bing*`).
- **Mitigações:** ao reativar, o utilitário também reativa o VirtualizationBasedSecurity.
- Otimização de **GPU**: adicionado ajuste de cache de memória do NTFS e, para AMD, Adaptive De-Interlacing.
- **USB:** aviso para reiniciar o PC depois de aplicar os ajustes.
- A numeração do menu mudou: **Relatório / Checagens** passou da opção 15 para a **14**.

### Adicionado
- Reversão própria do Debloat (opção **R** dentro do Debloat), com a opção **A – Reverter tudo** e uma reversão para cada item: telemetria, apps, telemetria do Office, impressão e mapas, Pesquisa/Cortana, autologgers e programa de experiência.
- Em **Reversões / Correções**, nova opção 16: reativar o Gerenciamento de Energia Ocioso do StorPort.
- Opção **X – Voltar** na tela de tamanho da fila de dados do mouse e teclado.

### Removido
- Opção **14 – Otimização de Tela Cheia** do menu principal (conteúdo movido para as Otimizações gerais).
- Escolha entre Windows 10 e Windows 11 do ajuste de tela cheia (FSE).
- **Modo Jogo** como opção separada (ativar/desativar) e a pergunta de Modo Jogo ao aplicar a categoria Windows.
- **Desativar Bluetooth** e **Desativar Manutenção** dos Ajustes do Windows (a reversão continua disponível em Reversões / Correções).
- **Desativar GameDVR** e **Desativar Xbox** do Debloat (a reversão continua disponível em Reversões / Correções).
- **Excluir planos de energia inúteis**.
- **Mitigações:** deixaram de ser desativados ExceptionChainValidation, SEHOP, CFG, Protection Mode e ASLR.
- **CPU:** Distribute Timers, TSX, Event Processor, todos os processadores lógicos, C-States e P-States.
- **Otimizações gerais:** prioridade de IRQ8/IRQ16, IO Time Stamp e redução do tempo de encerramento de processos.
- **Memória/RAM:** ajuste de Cache de Sistema Grande e "Otimizando Memory Management".
- **GPU:** alocação de memória contígua, Write Combining, Preemption, consulta de VRAM, Anti-Aliasing, Anisotropic Filtering, redução automática de profundidade de cor, De-Lag, Frame Rate Target, DMA e Thermal Throttling.
- **USB:** Thread Priority, MSI Mode e prioridade de dispositivos USB.
- **Mouse e teclado:** CSRSS em tempo real.
- Da lista de desinstalação do Debloat: Alarmes, Câmera, Email e Calendário, Gravador de Voz, Seu Telefone, Groove Música e as extensões HEIF, WebP e Web Media.
- Atalho **[T] Abrir Gerenciador de Tarefas** das telas de GPU, CPU, RAM e fila de dados.

## [0.1.0] - 2026-11-19

### Adicionado
- Tela de perfil logo após a criação do ponto de restauração: **PC recém-formatado** ou **PC em uso**.
  - PC recém-formatado: instala VC++, DirectX e .NET via winget, abre a página oficial de driver da GPU, impede o Windows Update de trocar o driver de vídeo e desativa Delivery Optimization, Inicialização Rápida e apps em segundo plano.
- Aba **15 – Relatório / Checagens**:
  - Relatório do PC (notebook ou desktop, CPU, GPU, RAM, discos, drivers, espaço livre).
  - Medidor antes/depois (RAM em uso, processos, serviços, apps na inicialização e tempo de boot).
  - Verificações de hardware (XMP/EXPO, taxa de atualização do monitor, saúde do SSD, idade do driver de vídeo).
  - Visão "PC em uso" (processos que mais usam RAM, itens de inicialização e serviços de terceiros), sem alterar nada.
- Backup e restauração de chaves de registro, tipos de inicialização de serviços e estado de tarefas agendadas.
- Interface totalmente em português do Brasil, sem acentos para evitar caracteres quebrados no console.
- Fonte maior e janela maximizada na inicialização.
- Cores da interface em verde.

### Removido
- Remoção do Microsoft Edge (opção do Debloat e a opção correspondente em Reversões), por ser código de terceiros.
- Ajustes de Superfetch/Prefetch e `ClearPageFileAtShutdown` na otimização de RAM.