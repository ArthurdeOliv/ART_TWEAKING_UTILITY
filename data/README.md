# data/

Pasta reservada para **listas e configurações**, ou seja, dados e não lógica. Ainda está sem conteúdo; ela existe para deixar o lugar definido antes de as funções chegarem.

> Não confunda com `src/data/`. Aquela pasta guarda arquivos que o `build.ps1` já cola dentro do `.cmd` (hoje, `backup-keys.txt`). Esta aqui é para dados novos, que ainda não são lidos pelo build.

## O que vai ficar aqui

| Arquivo ou pasta | Para quê |
| --- | --- |
| `apps.json` | Lista do instalador de apps. Uma entrada por app: nome, categoria, ID do Winget e nome do Chocolatey (deixe vazio o gerenciador em que o app não existe). Acrescentar um app é acrescentar uma linha. |
| `presets/` | Um arquivo por preset (`recomendado`, `basico`, `rigoroso`, `extremo`), cada um com a lista de ids de ajustes que ele marca. |
| `tweaks/*.json` | Opcional: a ficha de cada ajuste (id, nome, descrição, risco, build mínimo), conforme o [modelo de ajuste novo](../docs/architecture/novo-ajuste.md). |

## Exemplo de uma entrada de `apps.json`

Só para mostrar o formato; o arquivo ainda não existe.

```json
{ "nome": "7-Zip", "categoria": "Compressão", "winget": "7zip.7zip", "choco": "7zip" }
```

## Regras

- **Dados aqui, lógica em `src/`.** Nenhum comando de aplicar ou reverter fica neste diretório.
- Confira cada ID com `winget search` antes de incluir, e mantenha a lista enxuta, só com o que você realmente usa.
- Os presets citam **ids** de ajustes, nunca comandos.
- Arquivos em UTF-8 sem BOM e final de linha LF (o `.editorconfig` cuida disso).