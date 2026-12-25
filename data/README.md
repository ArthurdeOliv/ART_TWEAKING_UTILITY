# data/

Pasta reservada para **listas e configurações**, ou seja, dados e não lógica. Hoje tem o preset Recomendado, o catálogo de ids dele e a lista de apps. Nada daqui é lido pelo `build.ps1` ainda: mudar estes arquivos não muda o `.cmd`.

> Não confunda com `src/data/`. Aquela pasta guarda arquivos que o `build.ps1` já cola dentro do `.cmd` (hoje, `backup-keys.txt`). Esta aqui é para dados novos, que ainda não são lidos pelo build.

## O que vai ficar aqui

| Arquivo ou pasta | Para quê |
| --- | --- |
| `apps.json` | Lista do instalador de apps. Uma entrada por app: nome, categoria, ID do Winget e nome do Chocolatey (deixe vazio o gerenciador em que o app não existe; só com Chocolatey, o menu usa o Chocolatey). O campo opcional `url` abre a página oficial quando não há pacote. Acrescentar um app é acrescentar uma linha. |
| `presets/` | Um arquivo por preset, com a lista de ids de ajustes que ele marca. Hoje existem `recomendado.json` e `escritorio.json`; `basico`, `rigoroso` e `extremo` ainda não foram feitos. |
| `tweaks/ajustes.json` | Um id por opção de menu usada no preset (ou passo exclusivo de um perfil, com `menu` igual a `perfil`), com nome, menu, opção, label no `.cmd` e a condição (`quando`) de RAM ou GPU. Tem também `descricao`, `risco` e `build_minimo`, do [modelo de ajuste novo](../docs/architecture/novo-ajuste.md). |

## Como ler o preset

- A ordem de `ajustes` é a mesma do perfil no `.cmd`: `:reco_s1` em diante para o Recomendado e `:off_s1` em diante para o Escritório, ambos em `src/main.cmd`.
- Um id com `quando` só vale se o PC atender à condição. `ramGB` é a faixa de RAM (só uma se aplica) e `gpu` é a marca detectada (pode haver mais de uma) e `trimSeguro` vale quando o TRIM está ativo e há SSD/NVMe (o `.cmd` decide com o modo `disk_trim_safe`).
- Ao mudar um perfil no `.cmd`, atualize o JSON dele e o `ajustes.json` junto.

## Exemplo de uma entrada de `apps.json`

O arquivo começa com poucos apps; o instalador que vai lê-lo ainda não existe.

```json
{ "nome": "7-Zip", "categoria": "Compressão", "winget": "7zip.7zip", "choco": "7zip" }
```

## Regras

- **Dados aqui, lógica em `src/`.** Nenhum comando de aplicar ou reverter fica neste diretório.
- Confira cada ID com `winget search` antes de incluir, e mantenha a lista enxuta, só com o que você realmente usa.
- Os presets citam **ids** de ajustes, nunca comandos.
- Arquivos em UTF-8 sem BOM e final de linha LF (o `.editorconfig` cuida disso).