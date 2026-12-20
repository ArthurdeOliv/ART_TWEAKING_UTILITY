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

Opção **R** (Reverter Categoria): abre o menu **Reversões / Correções**, que desfaz ajustes específicos de várias abas (planos de energia, apps, Xbox, GameDVR, notificações, Bluetooth, hibernação, manutenção, impressão e mapas, SmartScreen, diagnósticos, relatório de erros, ajustes do Windows 11, interface do Windows, Windows Update e de energia, Idle Power Management do StorPort, Rede, Jogos e Tela, Disco, CPU extra e GPU integrada Intel).

### Debloat

Reversão própria (opção **R**), com **A – Reverter tudo** ou item por item. Ela registra de novo apps que ainda existem no disco, mas não reinstala o que já foi removido de vez: para isso, use o ponto de restauração.

### Otimizações gerais, Memória/RAM, GPU, CPU, USB e Disco

Cada um tem a sua opção **R** (Reverter Categoria), com os mesmos números do menu. O ART guarda o valor original **antes** de aplicar e a reversão devolve só aquele item (nos menus com vários itens, **A** reverte tudo). Valores que não existiam são removidos. No Disco, Trim/Desfragmentar e a verificação de TRIM não têm volta, e a tela avisa. Só volta o que o ART registrou ao aplicar: ajustes de versões antigas dele não têm original guardado, e para esses vale o ponto de restauração.

### Rede

Reversão própria (opção **R** dentro da aba).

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
