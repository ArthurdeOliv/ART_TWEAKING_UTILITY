# 18 – Instalar Apps

Instala programas a partir da lista de `data/apps.json`: mais de 400 itens em 22 categorias, entre navegadores, comunicação, jogos, periféricos, multimídia, segurança, utilitários, desenvolvimento, design, .NET, runtimes e drivers.

1. Digite o número da categoria e marque os apps (vários de uma vez: `1 3 4`). **M** ou Enter volta.
2. Digite **I** para ver o resumo e confirmar.

| Tecla | Função |
| --- | --- |
| **I** | Instalar os marcados |
| **B** | Buscar por nome ou ID na lista do ART e, se quiser, no Winget |
| **D** | Instalar digitando um ID do Winget (ex.: `Mozilla.Firefox`) |
| **U** | Atualizar todos os apps (`winget upgrade --all`) |
| **G** | Trocar entre Winget (padrão) e Chocolatey |
| **L** | Abrir o log |
| **M** | Voltar ao menu |

- Se o Winget não responder, o utilitário oferece o App Installer.
- O Chocolatey baixa pacotes da internet, mantidos pela comunidade. Para escolhê-lo com **G**, ele precisa já estar instalado.
- **NVIDIA App** e **AMD Chipset Ryzen** não têm pacote no Winget e são instalados pelo Chocolatey. Se ele faltar, o utilitário oferece instalar pelo Winget.
- Se você escolher o Chocolatey e o app não tiver pacote lá, o ART avisa e usa o Winget.
- O que é instalado por ID digitado não entra no Exportar/Importar.
- Itens marcados com **(site)** abrem a página oficial para download manual.
- Alguns instaladores (o Spotify, por exemplo) recusam rodar como administrador. Nesse caso, instale fora do utilitário.
- O log fica em `%temp%\ART_apps.log`.
- Os apps instalados entram no Exportar/Importar escolhas.
- Não há reversão: desinstale em Configurações > Aplicativos.
