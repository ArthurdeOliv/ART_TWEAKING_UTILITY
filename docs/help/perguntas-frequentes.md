# Perguntas frequentes

## Preciso executar como administrador?

Sim, para determinadas operações. Ao abrir, o utilitário verifica os privilégios de administrador. Se você abriu sem eles, aparece o pedido de permissão do Windows (UAC): confirme, e o utilitário reabre sozinho como administrador, fechando a janela antiga. Se você recusar, ele pergunta se quer continuar mesmo assim, sabendo que algumas otimizações não vão funcionar.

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

## Cadê a opção D (Baixar pasta Tools)?

Foi removida. O repositório não distribui mais binários de terceiros; baixe cada ferramenta direto da página oficial do autor.

## Existe um modo de simulação (`-DryRun`)?

Não na versão atual. Para testar uma alteração com segurança, use uma máquina virtual ou crie um ponto de restauração antes. Veja [Arquivos que o utilitário salva](arquivos-salvos.md).

## Onde ficam os backups e os arquivos salvos?

Em `ART_Backups`, dentro da sua pasta de usuário. O utilitário não grava arquivo de log da sessão. Veja [Arquivos que o utilitário salva](arquivos-salvos.md).

## Como reportar um problema?

Antes de abrir uma issue, confira se já existe uma parecida e informe a versão do utilitário, a versão do Windows (10 ou 11) e o hardware (CPU e GPU). Veja o [guia de contribuição](../../CONTRIBUTING.md). Para problemas de segurança, **não abra uma issue pública**: siga a [política de segurança](../../.github/SECURITY.md).
