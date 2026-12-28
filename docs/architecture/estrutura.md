# Estrutura do projeto

```
src/                  código-fonte (veja src/README.md)
  main.cmd            cabeçalho, perfil e menu principal
  lib/                sub-rotinas usadas por vários menus
    inline/           cores, administrador e ponto de restauração (inseridos no main.cmd)
  menus/              Batch, um arquivo por menu
  ps/                 PowerShell embutido
  data/               lista de chaves do backup
data/                 preset Recomendado e ids dos ajustes (veja data/README.md)
templates/            modelos de arquivos gerados, como o autounattend (ainda sem conteúdo)
tests/
  smoke.ps1           teste de fumaça: monta o .cmd, lista os menus e confere opções, modos e PowerShell embutido
scripts/
  build.ps1           monta dist/ART_TWEAKING_UTILITY.cmd
  lint.ps1            confere CRLF, BOM, labels, goto, funções duplicadas e o PowerShell embutido
install.ps1           instalador de uma linha (usa a última release)
.editorconfig         final de linha e codificação nos editores (CRLF em src/)
.github/workflows/    lint.yml (PR e main: lint e teste de fumaça), release.yml (tags v*), labeler.yml (rotula PRs) e stale.yml (issues paradas)
.github/SECURITY.md   política de segurança
docs/                 documentação: user/ (uso), help/ (problemas), architecture/ (código)
dist/                 arquivo montado pelo build (não vai para o Git; o usuário recebe o da release)
```

## Onde alterar

| Se você quer… | Olhe em… |
| --- | --- |
| Mudar um ajuste de um menu | o arquivo do menu em `src/menus/` |
| Mudar o relatório, backup, rede, GPU, jogos, disco, CPU, efeitos visuais ou debloat em PowerShell | `src/ps/` (um arquivo por assunto; a lista está em [`src/README.md`](../../src/README.md)) |
| Incluir uma chave de registro no backup | `src/data/backup-keys.txt` |
| Mudar a versão | `Set Version=` em `src/main.cmd` e o `CHANGELOG.md` |
| Criar um ajuste novo | o modelo em [`novo-ajuste.md`](novo-ajuste.md) |
| Mudar o que o preset Recomendado lista | `data/presets/recomendado.json` e `data/tweaks/ajustes.json` (junto com o `.cmd`) |
| Lista de apps do instalador (quando existir) | `data/` |
| Modelo do autounattend (quando existir) | `templates/` |
| Testes automáticos | `tests/` (veja [`tests/README.md`](../../tests/README.md)) |
| Mudar o build ou o lint | `scripts/` |
| Mudar final de linha ou codificação no editor | `.editorconfig` (e `.gitattributes` no Git) |
| Mudar as automações | `.github/workflows/` |
| Atualizar a documentação de um menu | `docs/user/menus/` |
| Atualizar perguntas frequentes ou reversões | `docs/help/` |

## Fluxo de trabalho

1. Edite os arquivos de `src/`.
2. Rode `.\scripts\lint.ps1` e `.\tests\smoke.ps1`.
3. Rode `.\scripts\build.ps1` para gerar `dist/ART_TWEAKING_UTILITY.cmd` e teste esse arquivo.
4. Faça o commit só dos arquivos de `src/` (e da documentação). O `dist/` está no `.gitignore`.

## Lançar uma versão

> Crie a release **enviando a tag**, e não pelo botão “Draft a new release” do GitHub. Se a release já existir quando o workflow rodar, ele só envia os arquivos por cima (`gh release upload --clobber`) e mantém as notas que você escreveu.

1. Atualize `Set Version=` e o `CHANGELOG.md`.
2. Faça o merge na `main`.
3. Crie e envie a tag: `git tag vX.Y.Z` e `git push --tags`.
4. O workflow `release.yml` roda o lint e o teste de fumaça, monta o arquivo, confere se a versão do script é a da tag, gera o `SHA256SUMS.txt` e cria a release.

## Instalador de uma linha

O `install.ps1` usa a **última release** e exige que ela tenha o arquivo `ART_TWEAKING_UTILITY.cmd`. O hash esperado vem do `SHA256SUMS.txt` da release ou, se ela não tiver esse arquivo, do campo `sha256` que o próprio GitHub publica no anexo. Por isso ele também funciona com releases anteriores à automação, como a v0.1.4.

## Onde fica o arquivo montado

O `ART_TWEAKING_UTILITY.cmd` não é versionado. Ele sai de `scripts/build.ps1` em `dist/` e, a cada tag `v*`, o `release.yml` o anexa à release junto com o `SHA256SUMS.txt`. Quem usa o utilitário recebe o arquivo da release, pelo `install.ps1` ou pelo download manual.