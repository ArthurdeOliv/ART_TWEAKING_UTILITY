# tests/

Pasta reservada para testes automáticos. Ainda está sem conteúdo.

## O que já é verificado sem esta pasta

O `scripts/lint.ps1`, que roda em todo pull request pelo workflow `lint`, já confere final de linha (CRLF), BOM, labels duplicados, `goto` sem label, o parse do PowerShell embutido e, se o módulo estiver instalado, o PSScriptAnalyzer. Não repita essas checagens aqui.

## O que vai ficar aqui

| Tipo de teste | O que verifica |
| --- | --- |
| Simulação (`-DryRun`) | O utilitário **não tem** modo de simulação na versão atual, então não há o que testar. Se o modo for implementado, o teste do Debloat e das reversões fica aqui. |
| Geradores | Quando existirem, conferir o `autounattend.xml` gerado (XML válido, escape correto) e a lista de apps (IDs sem duplicados). |

## Regras

- Um teste nunca altera o sistema de quem roda. Se precisar mexer em registro, serviço ou arquivos, rode só no GitHub Actions, em `windows-latest`.
- Cada teste termina com código de saída diferente de zero quando falha, para o workflow ficar vermelho.
- Teste de menus completos (digitar opções no `.cmd`) continua sendo manual, em máquina virtual.
