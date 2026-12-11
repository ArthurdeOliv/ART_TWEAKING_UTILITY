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

- O `ART_TWEAKING_UTILITY.cmd` é montado a partir de `src/`. **Edite os arquivos de `src/`**, não o `.cmd` montado (veja [a estrutura do projeto](docs/architecture/estrutura.md)).
- Mantenha o estilo do arquivo de `src/` que você está editando: textos em português do Brasil **sem acentos** nos menus.
- Salve os arquivos de `src/` com final de linha **CRLF** e **UTF-8 sem BOM**. O `.editorconfig` configura o editor (instale o suporte a EditorConfig, se o seu não tiver) e o `.gitattributes` protege no Git.
- Rode `.\scripts\lint.ps1` e `.\scripts\build.ps1 -UpdateRoot`, e inclua o `.cmd` da raiz no commit. O CI confere se `src/` e a raiz estão iguais.
- Não inclua código copiado de outros projetos sem licença compatível e sem crédito.
- Teste em uma máquina virtual ou em um PC com ponto de restauração criado.
- Quando alterar o Debloat ou suas reversões, confira também o modo de simulação (`-DryRun`); ele não cobre os demais menus.
- Para um ajuste novo, siga o [modelo de ajuste novo](docs/architecture/novo-ajuste.md): reversão e risco declarados.
- Atualize a documentação em `docs/` (uma página por menu em `docs/user/menus/`), o `README.md` se o resumo mudar, e acrescente as mudanças à seção **0.2.0** do `CHANGELOG.md`, enquanto esta versão continuar sendo a versão publicada/em desenvolvimento.