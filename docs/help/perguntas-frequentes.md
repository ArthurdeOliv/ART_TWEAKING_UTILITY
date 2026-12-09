# Perguntas frequentes

## Preciso executar como administrador?

Sim, para determinadas operações. Ao abrir, o utilitário verifica os privilégios de administrador; autorize a execução quando o Windows pedir.

## O que o perfil Recomendado não executa?

O **Gerenciador de inicialização (6)** e **Corrigir arquivos (13)** não são executados, e o submenu de mitigações de CPU é ignorado. Veja a lista completa em [Perfis](../user/perfis.md).

## Apliquei o Debloat, mas um app ainda aparece no Menu Iniciar.

Alguns itens só somem do Menu Iniciar, ou terminam de ser removidos, depois de reiniciar o PC.

## Os serviços pausados pelo Modo Jogo voltam sozinhos?

O Modo Jogo pausa serviços pesados enquanto você joga e retoma depois. No perfil Recomendado, a opção 9 do Debloat pausa esses serviços e eles voltam no próximo reinício.

## A conexão caiu ao aplicar as otimizações de rede.

É esperado: a placa de rede reinicia e a conexão cai por alguns segundos.

## Reverter o Debloat reinstala os apps?

Ela registra de novo apps que ainda existem no disco, mas não reinstala o que já foi removido de vez. Para isso, use o ponto de restauração. Veja [Como reverter alterações](reverter-alteracoes.md).

## O backup desfaz tudo?

Não. Os backups incluem chaves do Registro, tipos de inicialização de serviços e estado de tarefas agendadas. Não cobrem alterações feitas com `bcdedit`, planos de energia ou opções NTFS; para esses casos, use um ponto de restauração.

## A opção D (Baixar pasta Tools) não funcionou.

Ela exige conexão com a internet e o repositório público, e usa só o PowerShell do Windows. Veja [D. Baixar pasta Tools](../user/menus/D-baixar-pasta-tools.md).

## O modo de simulação testa todos os menus?

Não. Ele é limitado à página **Debloat** e às reversões correspondentes. Veja [Simulação e registros](simulacao-e-registros.md).

## Onde ficam os backups e os registros?

Em `ART_Backups`, dentro da sua pasta de usuário. Os registros de sessão ficam em `%USERPROFILE%\ART_Backups\Logs`.

## Como reportar um problema?

Antes de abrir uma issue, confira se já existe uma parecida e informe a versão do utilitário, a versão do Windows (10 ou 11) e o hardware (CPU e GPU). Veja o [guia de contribuição](../../CONTRIBUTING.md). Para problemas de segurança, **não abra uma issue pública**: siga a [política de segurança](../../SECURITY.md).
