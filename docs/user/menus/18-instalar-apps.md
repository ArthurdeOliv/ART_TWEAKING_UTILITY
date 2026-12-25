# 18 – Instalar Apps

Instala programas a partir da lista de `data/apps.json`: navegadores, comunicação, jogos, periféricos, multimídia, utilitários, desenvolvimento, design, .NET e drivers.

1. Digite o número da categoria e marque os apps (vários de uma vez: `1 3 4`). **M** ou Enter volta.
2. Digite **I** para ver o resumo e confirmar.

| Tecla | Função |
| --- | --- |
| **I** | Instalar os marcados |
| **U** | Atualizar todos os apps (`winget upgrade --all`) |
| **G** | Trocar entre Winget (padrão) e Chocolatey |
| **L** | Abrir o log |
| **M** | Voltar ao menu |

- Se o Winget não responder, o utilitário oferece o App Installer.
- O Chocolatey baixa pacotes da internet, mantidos pela comunidade. Para escolhê-lo com **G**, ele precisa já estar instalado.
- **NVIDIA App** e **AMD Chipset Ryzen** não têm pacote no Winget e são instalados pelo Chocolatey. Se ele faltar, o utilitário oferece instalar pelo Winget.
- Itens marcados com **(site)** abrem a página oficial para download manual.
- Alguns instaladores (o Spotify, por exemplo) recusam rodar como administrador. Nesse caso, instale fora do utilitário.
- O log fica em `%temp%\ART_apps.log`.
- Os apps instalados entram no Exportar/Importar escolhas.
- Não há reversão: desinstale em Configurações > Aplicativos.
