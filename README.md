<h1 align="center">ART Tweaking Utility</h1>

<p align="center">
  <strong>Ferramenta para otimização, personalização e diagnóstico do Windows.</strong>
</p>

<!--
  Adicione aqui um print do menu principal:
  <p align="center"><img src="assets/menu.png" alt="Menu principal do ART Tweaking Utility" width="800"></p>
-->

Utilitário desenvolvido em Batch e PowerShell que reúne ferramentas de otimização, manutenção e diagnóstico do Windows em um único lugar.

Permite aplicar ajustes no sistema, gerenciar configurações de hardware e software, fazer limpezas, criar backups e medir o efeito das alterações no desempenho do computador.

> O projeto está em desenvolvimento. Consulte o [CHANGELOG](CHANGELOG.md) para ver o que mudou em cada versão.

## Como utilizar

1. Execute o arquivo `ART_TWEAKING_UTILITY.cmd`.
2. Autorize a execução como administrador quando necessário.
3. Escolha o perfil: **Recomendado** (aplicação automática) ou **Manual** (você escolhe no menu).
4. Navegue pelos menus e selecione os ajustes desejados.

**Recomendação:** leia as descrições e os avisos antes de aplicar qualquer alteração.

Requisitos: Windows 10 ou 11, permissões de administrador para determinadas operações e PowerShell. Veja [Primeiros passos](docs/user/primeiros-passos.md).

## Perfis

Ao abrir, o utilitário pergunta se você quer criar um ponto de restauração e, em seguida, qual é o perfil do seu PC:

- **Recomendado:** aplica sozinho, em sequência e sem pausas nem perguntas, o conjunto recomendado de ajustes de todos os menus.
- **Manual:** segue direto para o menu principal, para você escolher o que aplicar, categoria por categoria.

O que cada perfil executa está em [Perfis](docs/user/perfis.md).

## Menus

| Opção | Menu |
| --- | --- |
| **1** | [Otimizações gerais](docs/user/menus/01-otimizacoes-gerais.md) |
| **2** | [Otimização de mouse e teclado](docs/user/menus/02-mouse-e-teclado.md) |
| **3** | [Ajustes do Windows](docs/user/menus/03-ajustes-do-windows.md) |
| **4** | [Limpeza do PC](docs/user/menus/04-limpeza-do-pc.md) |
| **5** | [Otimização de memória/RAM](docs/user/menus/05-memoria-ram.md) |
| **6** | [Gerenciador de inicialização](docs/user/menus/06-gerenciador-de-inicializacao.md) |
| **7** | [Ajustes de GPU](docs/user/menus/07-ajustes-de-gpu.md) |
| **8** | [Ajustes de CPU](docs/user/menus/08-ajustes-de-cpu.md) |
| **9** | [Ajustes de USB](docs/user/menus/09-ajustes-de-usb.md) |
| **10** | [Ajustes de energia](docs/user/menus/10-ajustes-de-energia.md) |
| **11** | [Debloat do sistema](docs/user/menus/11-debloat-do-sistema.md) |
| **12** | [Ajustes de disco](docs/user/menus/12-ajustes-de-disco.md) |
| **13** | [Corrigir arquivos](docs/user/menus/13-corrigir-arquivos.md) |
| **14** | [Ajustes de rede](docs/user/menus/14-ajustes-de-rede.md) |
| **15** | [Relatório / Checagens](docs/user/menus/15-relatorio-e-checagens.md) |
| **D** | [Baixar pasta Tools](docs/user/menus/D-baixar-pasta-tools.md) |
| **P** | [Backup / Restauração](docs/user/menus/P-backup-e-restauracao.md) |
| **X** | Sair do utilitário |

## Segurança e restauração

O utilitário realiza alterações em configurações importantes do Windows, incluindo Registro, serviços e recursos do sistema.

Antes de aplicar ajustes:

- Crie um ponto de restauração.
- Faça backup das configurações.
- Verifique a descrição de cada opção.
- Evite aplicar configurações experimentais sem conhecer seus efeitos.

Nem todas as alterações podem ser desfeitas automaticamente pelo utilitário. Algumas podem exigir restauração manual ou recuperação do Windows.

Para reportar um problema de segurança, veja a [política de segurança](SECURITY.md). Veja também [como reverter alterações](docs/help/reverter-alteracoes.md) e os [níveis de risco](docs/user/niveis-de-risco.md).

## Documentação

| Para quem | Onde |
| --- | --- |
| Usa o utilitário | [Primeiros passos](docs/user/primeiros-passos.md), [Perfis](docs/user/perfis.md), [Menus](docs/user/menus/README.md) |
| Teve um problema | [Perguntas frequentes](docs/help/perguntas-frequentes.md), [Como reverter](docs/help/reverter-alteracoes.md), [Simulação e registros](docs/help/simulacao-e-registros.md) |
| Vai mexer no código | [Estrutura do projeto](docs/architecture/estrutura.md), [Tecnologias](docs/architecture/tecnologias.md) |

## Contribuindo

Sugestões e correções são bem-vindas. Leia o [guia de contribuição](CONTRIBUTING.md) antes de abrir uma issue ou um pull request. Para mexer no código, veja a [estrutura do projeto](docs/architecture/estrutura.md).

## Licença

Este projeto está licenciado sob a licença MIT. Consulte o arquivo [LICENSE](LICENSE) para mais informações.

## Status do projeto

**Versão atual: 0.1.4 — Em desenvolvimento.**

A versão 0.1.4 continua em desenvolvimento e reúne as funcionalidades, melhorias e correções descritas neste README e no CHANGELOG.
