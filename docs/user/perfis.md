# Perfis: Recomendado, Escritório e Manual

Ao abrir, o utilitário pergunta se você quer criar um ponto de restauração e, em seguida, qual é o perfil do seu PC (**1** Recomendado, **2** Escritório, **3** Manual):

- **Recomendado:** aplica sozinho, em sequência e sem pausas nem perguntas, o conjunto recomendado de ajustes de todos os menus. No fim, pede para reiniciar o PC. O que é aplicado:
  - **1 Otimizações gerais:** opção 1.
  - **2 Mouse e teclado:** opção 1 e fila de dados no perfil 14.
  - **3 Windows:** **A** (aplicar tudo), que inclui a interface do Windows: extensões de arquivos visíveis, Home e Galeria fora do Explorer, "Finalizar tarefa" na barra, barra à esquerda, apps recentes ocultos no Iniciar, Home das Configurações oculta, Snap Layout desativado e BSOD detalhado. O modo escuro não é aplicado. Quem não quiser essas mudanças pode desfazê-las no menu 3, opção **R**, item 22.
  - **4 Limpeza:** opção 1.
  - **5 RAM:** detecta a memória instalada e aplica o perfil equivalente (4, 8, 12, 16, 24, 32, 48, 64 ou 128 GB).
  - **7 GPU:** detecta a marca (NVIDIA, AMD ou Intel, inclusive vídeo integrado) e aplica o ajuste equivalente, mais **Jogos e Tela**. Em GPU integrada Intel, aplica também o ajuste de GPU integrada.
  - **8 CPU, 9 USB:** todos os ajustes.
  - **10 Energia:** opções 1 a 4.
  - **11 Debloat:** opções 1 a 9 (a 9 pausa os serviços pesados, que voltam no próximo reinício).
  - **12 Disco:** opções 1 a 6.
  - **14 Rede:** opções 1 a 3.
  - **6 Gerenciador de inicialização e 13 Corrigir arquivos** não são executados, e o submenu de mitigações de CPU é ignorado.
  - Nas etapas que pediam confirmação (teste de DNS e mover a pasta Temp), o Recomendado confirma sozinho. O DNS (Cloudflare, Google, Quad9, OpenDNS ou AdGuard, que bloqueia anúncios e rastreadores) só muda se um servidor for mais rápido e sem falhas, e a pasta Temp só muda se houver outra unidade mais rápida com 20 GB livres.
  - **16 IA do Windows** (só no Recomendado): opções 1, 3, 4 e 5, como último passo. A opção 2 (IA do Bloco de Notas) não é aplicada. A opção 5 **apaga os dados do Recall**, sem volta.
  - **17 Privacidade e Segurança** (só no Recomendado): opções 2, 4, 7 e 8. A 7 impede a **criptografia automática** do disco e a 8 faz Google e Adobe **pararem de se atualizar**. O **R** do perfil desfaz.
  - **Último passo** (só no Recomendado): **12 Disco** opção 7 (desativa o Sensor de Armazenamento), **14 Rede** opção 4 (prefere IPv4) e **8 CPU** opção 2 (limita o Defender a 25% de CPU). Também **11 Debloat** opções 11 e 12: remove Fax e Digitalização e o Windows Media Player, e a opção 25 impede o download e a atualização automática de mapas. O **R** do perfil desfaz; reinstalar pode exigir internet.
- **Escritório:** para PC de trabalho, estudo e uso leve. Também aplica sozinho, em sequência e sem pausas nem perguntas, e no fim pede para reiniciar o PC. Não mexe em GPU, CPU, Mouse e teclado nem Otimizações gerais. O que é aplicado, na ordem:
  - **3 Windows:** opções 2, 5, 8, 9, 10, 12, 13, 15, 16 e 26 (animações, transparência, diagnósticos, apps em segundo plano, experimentos, pop-ups, feed de atividades, reinstalação de apps pré-instalados experiências compartilhadas e BSOD detalhado).
  - **4 Limpeza:** opções 1 e 2. A opção 2 abre a **Limpeza de Disco do Windows** e espera você fechar a janela; o perfil só segue depois disso.
  - **5 RAM:** detecta a memória instalada e aplica o perfil equivalente (4, 8, 12, 16, 24, 32, 48, 64 ou 128 GB).
  - **9 USB:** opção 1.
  - **10 Energia:** opção 3 e, só em desktop, o plano **Alto desempenho** (notebook ou tipo não confirmado mantém o plano atual). Não desativa a hibernação.
  - **11 Debloat:** opções 1, 3, 5, 6, 7 e 10 (não remove apps; a opção 1 mantém o envio de relatórios de erro), serviços próprios (Fax, WMPNetworkSvc, RetailDemo e, em SSD, SysMain; mantém RemoteRegistry e relatórios de erro), e depois **desativa o Modo Jogo** (retoma os serviços pesados, se estiverem pausados).
  - **12 Disco:** opções 3 e 4, nessa ordem, e por último a opção 1 (Trim/desfragmentar), se houver SSD/NVMe com TRIM ativo, ou se o PC só tiver HD (pode demorar). A opção 4 vem antes porque ela ativa o TRIM quando está desativado e há SSD.
  - Antes de aplicar, o perfil salva a medição **ANTES** (se ainda não houver uma). Depois de reiniciar, use o menu C, opção 3.
  - Os menus **1, 2, 6, 7, 8, 13 e 14** não são executados. Ficam de fora de propósito: remover apps (Teams, Outlook, OneNote, OneDrive), DNS e Wi-Fi, cache de gravação, mover a pasta Temp, desativar a indexação do SSD e desativar a hibernação.
- **Manual:** segue direto para o menu principal, para você escolher o que aplicar, categoria por categoria. O relatório do que está pesando no sistema fica na opção 15.

## Resumo antes de aplicar e reverter

Ao escolher **Recomendado** ou **Escritório**, o utilitário mostra um resumo do que o perfil faz e três opções:

- **1, Aplicar:** salva um backup (registro, serviços e tarefas agendadas) e aplica o perfil. Se o perfil já tiver um backup, ele continua sendo o ponto de volta.
- **R, Reverter:** restaura esse backup, desfaz os ajustes que o ART registrou (rede, jogos, serviços, disco, CPU e GPU integrada) e reverte as opções de Debloat que o perfil aplicou. No Recomendado também volta os planos de energia ao padrão.
- **M, Voltar:** volta à escolha de perfil.

**PC de empresa:** se o PC fizer parte de um domínio ou de uma conta de trabalho (Entra ID/Azure AD), o resumo mostra um aviso e, ao escolher **1**, o utilitário pergunta se a TI autorizou (**S** aplica, **N** volta ao resumo). As políticas da empresa podem desfazer os ajustes ou ir contra as regras da TI. Reverter não pergunta. O aviso não aparece em PC gerenciado de outra forma, como só por Intune sem ingresso na conta.

Limites da reversão: apps apagados pelo Debloat não voltam por aqui, e valores de registro que não existiam antes do perfil podem continuar no PC. Para um retorno completo, use também o ponto de restauração do Windows.

