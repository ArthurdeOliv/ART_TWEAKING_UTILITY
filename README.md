<h1 align="center">ART Tweaking Utility</h1>

<p align="center">
  <strong>Ferramenta para otimização, personalização e diagnóstico do Windows.</strong>
</p>

Utilitário desenvolvido em Batch e PowerShell que reúne ferramentas de otimização, manutenção e diagnóstico do Windows em um único lugar. Permite aplicar ajustes no sistema, gerenciar configurações de hardware e software, fazer limpezas, criar backups e medir o efeito das alterações no desempenho do computador.

> **Versão atual: 0.2.7.** Consulte o [CHANGELOG](CHANGELOG.md) para ver o que mudou em cada versão.

## Como utilizar

**Instalação com uma linha (recomendado).** Abra o PowerShell **como administrador** e execute:

```powershell
irm https://raw.githubusercontent.com/ArthurdeOliv/ART_TWEAKING_UTILITY/main/install.ps1 | iex
```

O comando baixa a última versão publicada, confere o SHA256 e abre o utilitário. Se o hash não bater, o arquivo é descartado. Ele executa o [`install.ps1`](install.ps1) deste repositório, que você pode ler antes. Para instalar uma versão específica, defina `ART_VERSION` na mesma janela antes do comando:

```powershell
$env:ART_VERSION = '0.2.7'
```

**Download manual.** Baixe o `ART_TWEAKING_UTILITY.cmd` na [última release](https://github.com/ArthurdeOliv/ART_TWEAKING_UTILITY/releases/latest), confira o hash (`Get-FileHash .\ART_TWEAKING_UTILITY.cmd -Algorithm SHA256`) com o `sha256` mostrado na release e execute o arquivo como administrador.

Requisitos: Windows 10 ou 11, permissões de administrador e PowerShell. Veja [Primeiros passos](docs/user/primeiros-passos.md).

## Perfis

Ao abrir, o utilitário pergunta se você quer criar um ponto de restauração e, em seguida, qual perfil usar:

- **Recomendado:** aplica sozinho, em sequência e sem pausas nem perguntas, o conjunto recomendado de ajustes de todos os menus.
- **Escritório:** também aplica sozinho, sem pausas, mas só o que faz sentido num PC de trabalho, estudo e uso leve (Windows, Limpeza, RAM, USB, Energia, Debloat e Disco).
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
| **15** | [Windows Update](docs/user/menus/15-windows-update.md) |
| **16** | [IA do Windows](docs/user/menus/16-ia-do-windows.md) |
| **17** | [Privacidade e Segurança](docs/user/menus/17-privacidade-e-seguranca.md) |
| **C** | [Relatório / Checagens](docs/user/menus/C-relatorio-e-checagens.md) |
| **P** | [Backup / Restauração](docs/user/menus/P-backup-e-restauracao.md) |
| **18** | [Instalar Apps](docs/user/menus/18-instalar-apps.md) |
| **E** | [Exportar e importar](docs/user/menus/E-exportar-e-importar.md) |
| **X** | Sair do utilitário |

## Segurança e restauração

O utilitário altera configurações importantes do Windows, incluindo Registro, serviços e recursos do sistema. Antes de aplicar ajustes, leia a descrição de cada opção, crie um ponto de restauração, faça backup das configurações e evite ajustes experimentais que você não conheça.

Nem todas as alterações podem ser desfeitas automaticamente. Algumas exigem restauração manual ou recuperação do Windows. Veja [como reverter alterações](docs/help/reverter-alteracoes.md), os [níveis de risco](docs/user/niveis-de-risco.md) e a [política de segurança](.github/SECURITY.md).

## Documentação

| Para quem | Onde |
| --- | --- |
| Usa o utilitário | [Primeiros passos](docs/user/primeiros-passos.md), [Perfis](docs/user/perfis.md), [Menus](docs/user/menus/README.md) |
| Teve um problema | [Perguntas frequentes](docs/help/perguntas-frequentes.md), [Como reverter](docs/help/reverter-alteracoes.md), [Arquivos que o utilitário salva](docs/help/arquivos-salvos.md) |
| Vai mexer no código | [Estrutura do projeto](docs/architecture/estrutura.md), [Tecnologias](docs/architecture/tecnologias.md) |

## Contribuindo e licença

Sugestões e correções são bem-vindas. Leia o [guia de contribuição](CONTRIBUTING.md) antes de abrir uma issue ou um pull request.

Este projeto está licenciado sob a licença MIT. Consulte o arquivo [LICENSE](LICENSE) para mais informações.