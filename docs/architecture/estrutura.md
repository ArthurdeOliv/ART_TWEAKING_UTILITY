# Estrutura do projeto

```
src/                  código-fonte (veja src/README.md)
  menus/              Batch, um arquivo por menu
  ps/                 PowerShell embutido
  data/               lista de chaves do backup
data/                 listas e presets (ainda sem conteúdo; veja data/README.md)
templates/            modelos de arquivos gerados, como o autounattend (ainda sem conteúdo)
tests/                testes automáticos (ainda sem conteúdo)
scripts/
  build.ps1           monta dist/ART_TWEAKING_UTILITY.cmd
  lint.ps1            confere CRLF, BOM, labels, goto e o PowerShell embutido
install.ps1           instalador de uma linha (usa a última release)
.editorconfig         final de linha e codificação nos editores (CRLF em src/)
.github/workflows/    lint.yml (PR e main) e release.yml (tags v*)
docs/                 documentação: user/ (uso), help/ (problemas), architecture/ (código)
ART_TWEAKING_UTILITY.cmd   arquivo montado (fase de transição; veja abaixo)
```

## Onde alterar

| Se você quer… | Olhe em… |
| --- | --- |
| Mudar um ajuste de um menu | o arquivo do menu em `src/menus/` |
| Mudar o relatório, backup, rede, GPU, jogos, disco, CPU, efeitos visuais ou debloat em PowerShell | `src/ps/` (um arquivo por assunto; a lista está em [`src/README.md`](../../src/README.md)) |
| Incluir uma chave de registro no backup | `src/data/backup-keys.txt` |
| Mudar a versão | `Set Version=` em `src/menus/00-cabecalho.cmd` e o `CHANGELOG.md` |
| Criar um ajuste novo | o modelo em [`novo-ajuste.md`](novo-ajuste.md) |
| Lista de apps do instalador ou presets (quando existirem) | `data/` |
| Modelo do autounattend (quando existir) | `templates/` |
| Testes automáticos (quando existirem) | `tests/` |
| Mudar o build ou o lint | `scripts/` |
| Mudar final de linha ou codificação no editor | `.editorconfig` (e `.gitattributes` no Git) |
| Mudar as automações | `.github/workflows/` |
| Atualizar a documentação de um menu | `docs/user/menus/` |
| Atualizar perguntas frequentes ou reversões | `docs/help/` |

## Fluxo de trabalho

1. Edite os arquivos de `src/`.
2. Rode `.\scripts\lint.ps1`.
3. Rode `.\scripts\build.ps1` para gerar `dist/ART_TWEAKING_UTILITY.cmd` e teste esse arquivo.
4. Enquanto o `.cmd` da raiz ainda for versionado, rode `.\scripts\build.ps1 -UpdateRoot` e inclua a raiz no commit. O CI roda `build.ps1 -Check` e falha se a raiz estiver diferente de `src/`.

## Lançar uma versão

> Crie a release **enviando a tag**, e não pelo botão “Draft a new release” do GitHub. Se a release já existir quando o workflow rodar, ele só envia os arquivos por cima (`gh release upload --clobber`) e mantém as notas que você escreveu.

1. Atualize `Set Version=` e o `CHANGELOG.md`.
2. Faça o merge na `main`.
3. Crie e envie a tag: `git tag vX.Y.Z` e `git push --tags`.
4. O workflow `release.yml` roda o lint, monta o arquivo, confere se a versão do script é a da tag, gera o `SHA256SUMS.txt` e cria a release.

## Instalador de uma linha

O `install.ps1` usa a **última release** e exige que ela tenha o arquivo `ART_TWEAKING_UTILITY.cmd`. O hash esperado vem do campo `sha256` que o próprio GitHub mostra no anexo ou, se não houver, do `SHA256SUMS.txt` da release. Por isso ele também funciona com releases anteriores à automação, como a v0.1.4.

## Fim da transição

Quando existir uma release e o `install.ps1` estiver testado, remova o `ART_TWEAKING_UTILITY.cmd` da raiz, tire o passo `build.ps1 -Check` do `lint.yml` e aponte o README para a release.