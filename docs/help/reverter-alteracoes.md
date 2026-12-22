# Como reverter alterações

O utilitário realiza alterações em configurações importantes do Windows, incluindo Registro, serviços e recursos do sistema.

Nem todas as alterações podem ser desfeitas automaticamente pelo utilitário. Algumas podem exigir restauração manual ou recuperação do Windows.

## Antes de aplicar ajustes

- Crie um ponto de restauração.
- Faça backup das configurações.
- Verifique a descrição de cada opção.
- Evite aplicar configurações experimentais sem conhecer seus efeitos.

Ao abrir, o utilitário pergunta se você quer criar um ponto de restauração. A opção **P** também cria um, a qualquer momento.

## Onde cada reversão fica

### Ajustes do Windows

Opção **R** (Reverter Categoria): abre o menu de reversão do próprio menu 3, com os mesmos números (item 1 desfaz o 1, e assim por diante), **A** para reverter tudo e **M** para voltar.

O menu geral **Reversões / Correções** continua disponível e desfaz ajustes específicos de várias abas (planos de energia, apps, Xbox, GameDVR, notificações, Bluetooth, hibernação, manutenção, impressão e mapas, SmartScreen, diagnósticos, relatório de erros, ajustes do Windows 11, interface do Windows, Windows Update e de energia, Idle Power Management do StorPort, Rede, Jogos e Tela, Disco, CPU extra e GPU integrada Intel).

### Mouse e teclado

Opção **R**: menu de reversão com o item **1** (ajustes de registro de mouse e teclado), o **2** (fila de dados) e **A** (reverter tudo). O ART restaura os valores que guardou antes de aplicar.

### Debloat

Reversão própria (opção **R**), com **A – Reverter tudo** ou item por item. Ela registra de novo apps que ainda existem no disco, mas não reinstala o que já foi removido de vez: para isso, use o ponto de restauração.

Os itens **11** (Fax e Digitalização), **12** (Windows Media Player) e **13** (Hyper-V) reinstalam ou reativam o que o ART removeu ou desativou. Reinicie o PC depois. Se o Fax ou o Media Player não voltarem, confira a internet e o Windows Update e tente de novo.

### Otimizações gerais, Memória/RAM, GPU, CPU, USB e Disco

Cada um tem a sua opção **R** (Reverter Categoria), com os mesmos números do menu. O ART guarda o valor original **antes** de aplicar e a reversão devolve só aquele item (nos menus com vários itens, **A** reverte tudo). Valores que não existiam são removidos. No Disco, Trim/Desfragmentar e a verificação de TRIM não têm volta, e a tela avisa. Só volta o que o ART registrou ao aplicar: ajustes de versões antigas dele não têm original guardado, e para esses vale o ponto de restauração.

### Energia

Opção **R**: menu de reversão com os itens **1** (plano de energia), **2** (Power Throttling e Link State), **3** (telemetria de energia), **4** (hibernação e Inicialização Rápida) e **A** (reverter tudo). O ART restaura o que guardou antes de aplicar; o item **1** ativa de novo o plano que estava ativo.

### Rede

Opção **R**: menu de reversão com os itens **1** (placa e TCP), **2** (DNS), **3** (Wi-Fi) e **A** (reverter tudo). Ajustes feitos por versões anteriores só voltam pelo **A**.

### Gerenciador de inicialização

Opção **R** dentro do gerenciador: mostra os itens que o ART ligou ou desligou, com os mesmos números da lista. Digite o número para restaurar aquele item, **A** para reverter tudo e **M** para voltar. Itens alterados por versões antigas do ART ou pelo Gerenciador de Tarefas não aparecem, e a mudança vale no próximo boot.

### Limpeza, Corrigir arquivos e Relatório

Esses três menus não têm a opção **R**. A limpeza apaga arquivos, os reparos trocam arquivos do sistema e o Relatório só lê informações, então não há configuração para desfazer. Para voltar a um estado anterior do sistema, use o ponto de restauração.

### Backup / Restauração (opção P)

- Criação de ponto de restauração do Windows.
- Backup de chaves de Registro, tipos de inicialização de serviços e estado de tarefas agendadas.
- Restauração de um backup salvo e acesso à pasta de backups (`ART_Backups`, dentro da sua pasta de usuário).
- Os backups incluem chaves do Registro, tipos de inicialização de serviços e estado de tarefas agendadas. Não cobrem alterações feitas com `bcdedit`, planos de energia ou opções NTFS; para esses casos, use um ponto de restauração.

## Resumo

| Situação | O que usar |
| --- | --- |
| Desfazer ajustes específicos | A opção **R** do menu correspondente (cada menu de ajustes tem a sua) |
| Voltar chaves de Registro, serviços e tarefas agendadas | Backup / Restauração (**P**) |
| Voltar apps removidos de vez, `bcdedit`, planos de energia ou opções NTFS | Ponto de restauração do Windows |
