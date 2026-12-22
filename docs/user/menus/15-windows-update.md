# 15. Windows Update

- Controla como o Windows Update baixa e instala as atualizações. As opções 1 a 5 usam **política ou valor de registro**; a 6 desativa o Windows Update.
- Fica só no menu **Manual**: nenhum perfil mexe no Windows Update, porque atualização é decisão de quem usa o PC (e, em empresa, da TI).
- As políticas valem na próxima verificação do Windows Update. Em Windows Home, ou em PC de empresa (WSUS, Intune, política de grupo), algumas podem ser ignoradas ou sobrepostas. Em PC de domínio o utilitário avisa.

| Opção | O que faz | Risco |
| --- | --- | --- |
| 1 | **Não enviar atualizações a outros PCs:** o PC só baixa da Microsoft e deixa de enviar ou receber partes de atualização de outros PCs (Otimização de Entrega). | Seguro |
| 2 | **Não baixar atualizações em rede limitada:** o Windows Update não baixa em rede com franquia. É o padrão do Windows; a opção só garante que fique assim. | Seguro |
| 3 | **Não instalar drivers pelo Windows Update:** o Windows Update não instala nem atualiza drivers sozinho. Você passa a atualizar pelo site do fabricante. | Moderado |
| 4 | **Adiar atualizações de recursos por 1 ano:** adia as atualizações grandes (como 23H2 e 24H2) por 365 dias. As de segurança continuam chegando. | Moderado |
| 5 | **Permitir pausar atualizações por mais tempo:** o Configurações passa a permitir pausar por até 3550 dias. Você ainda precisa pausar lá. | Moderado |
| 6 | **Desativar o Windows Update:** políticas, serviços (`wuauserv`, `UsoSvc`, `WaaSMedicSvc`) e tarefas agendadas. Pede confirmação. O PC fica sem correções de segurança, e a Microsoft Store e os recursos opcionais podem parar de funcionar. O Windows protege alguns serviços e tarefas; o que não puder ser mudado aparece na tela. | Avançado |
| **R** | **Reverter Categoria:** abre o menu de reversão do Windows Update (abaixo). | – |

## Reversão

A opção **R** abre um menu igual ao do Windows Update, mas para desfazer: cada item desfaz o item de **mesmo número** da página (1 a 6), e **A** reverte tudo. Cada função guarda o próprio estado, então dá para voltar uma só. Se o ART não aplicou o item neste PC, nada muda. A reversão volta ao valor que o Windows tinha antes, ou remove a política se ela não existia.

Também dá para reverter tudo pelo menu **Reversões / Correções** (opção **R** do menu 3), item 23.

Depois de reverter o item 6, reinicie o PC.

---

[← Índice dos menus](README.md) · [Níveis de risco](../niveis-de-risco.md) · [Como reverter](../../help/reverter-alteracoes.md)
