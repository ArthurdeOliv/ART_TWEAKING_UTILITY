# Arquivos que o utilitário salva

O utilitário grava tudo na pasta `ART_Backups`, dentro da sua pasta de usuário (`%USERPROFILE%\ART_Backups`). A opção **P** abre essa pasta no Explorer.

| O quê | Onde | Para quê |
| --- | --- | --- |
| Backups | `ART_Backups` | Chaves de Registro, tipos de inicialização de serviços e estado de tarefas agendadas, criados e restaurados pela opção **P**. |
| Medições antes/depois | `ART_Backups\Measurements` | O medidor da opção **16** guarda as duas medições para compará-las depois dos ajustes. |
| Estado original dos ajustes | `ART_Backups\ART_Tweaks_State.json` | Valor original dos ajustes compatíveis com reversão, usado pelas reversões. |
| Log do instalador | `%temp%\ART_apps.log` | Apps instalados e falhas do menu **18**. |
| Serviços pausados pelo Modo Jogo | `ART_Backups\ART_GameMode.json` | Lista dos serviços que o Modo Jogo pausou, para poder retomá-los. |

## O que o utilitário não tem

- **Não há modo de simulação (`-DryRun`).** Para testar uma alteração com segurança, use uma máquina virtual ou crie um ponto de restauração antes.
- **Não há arquivo de log da sessão.** As mensagens aparecem na janela. Ao abrir uma issue, copie as mensagens da janela ou anexe uma captura de tela.

Veja também [Como reverter alterações](reverter-alteracoes.md).
