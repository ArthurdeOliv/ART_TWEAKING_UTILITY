# Como contribuir

Obrigado pelo interesse em melhorar o ART Tweaking Utility.

## Antes de abrir uma issue

- Confira se já existe uma issue parecida.
- Informe a versão do utilitário, a versão do Windows (10 ou 11) e o hardware (CPU e GPU).
- Descreva qual opção do menu foi usada e o que aconteceu.

## Sugerindo um ajuste novo

Preencha a ficha do [modelo de ajuste novo](docs/architecture/novo-ajuste.md). Em resumo, para cada ajuste proposto, descreva:

1. O que ele altera (chave de registro, serviço, tarefa ou comando).
2. O ganho esperado e como foi medido (use a aba 15 para medir antes e depois).
3. O risco e como reverter.

Ajustes sem efeito comprovado, que reduzam a segurança sem aviso claro ou que sejam apenas "placebo" não serão aceitos.

## Pull requests

- O `ART_TWEAKING_UTILITY.cmd` não fica no repositório: ele é montado a partir de `src/` por `scripts/build.ps1` e publicado nas releases. **Edite os arquivos de `src/`** (veja [a estrutura do projeto](docs/architecture/estrutura.md)).
- Mantenha o estilo do arquivo de `src/` que você está editando: textos em português do Brasil **sem acentos** nos menus.
- Salve os arquivos de `src/` com final de linha **CRLF** e **UTF-8 sem BOM**. O `.editorconfig` configura o editor (instale o suporte a EditorConfig, se o seu não tiver) e o `.gitattributes` protege no Git.
- Rode `.\scripts\lint.ps1`, `.\tests\smoke.ps1` e `.\scripts\build.ps1`, e teste o arquivo gerado em `dist/`. O lint e o teste de fumaça rodam sozinhos em todo pull request e precisam ficar verdes. A pasta `dist/` não vai para o commit.
- Não copie código de outros projetos. Veja [Licença e código de outros projetos](#licença-e-código-de-outros-projetos).
- Teste em uma máquina virtual ou em um PC com ponto de restauração criado.
- Para um ajuste novo, siga o [modelo de ajuste novo](docs/architecture/novo-ajuste.md): reversão e risco declarados.
- Atualize a documentação em `docs/` (uma página por menu em `docs/user/menus/`), o `README.md` se o resumo mudar, e acrescente as mudanças à seção **Não lançado** do `CHANGELOG.md`.

## Licença e código de outros projetos

Este projeto usa a licença **MIT**. Todo o código do utilitário é original, e não se copia código de outros projetos.

- Escreva o seu próprio código, a partir da documentação da Microsoft e de testes em máquina virtual.
- Uma chave de registro ou um comando do Windows é um fato técnico e pode ser usado. O que não pode ser copiado é o texto do código de outra pessoa.
- Não cole código, listas ou modelos de projetos com licença incompatível com a MIT (por exemplo, GPL).
- Se o seu pull request usa uma ferramenta ou um arquivo de terceiros, informe o nome, o link e a licença dele na descrição.