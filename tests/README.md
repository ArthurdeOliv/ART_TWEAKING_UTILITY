tests/

Pasta reservada para testes automáticos. Ainda está sem conteúdo.

O que já é verificado sem esta pasta

O scripts/lint.ps1, que roda em todo pull request pelo workflow lint, já confere final de linha (CRLF), BOM, labels duplicados, goto sem label e o parse do PowerShell embutido. Não repita essas checagens aqui.

O que vai ficar aqui
Tipo de teste	O que verifica
Simulação (-DryRun)	Roda o Debloat e suas reversões em modo de simulação e confere que o utilitário termina sem erro e sem alterar o sistema. O -DryRun cobre só o Debloat; os outros menus não têm simulação (veja Simulação e registros).
Sintaxe extra	Verificações do PowerShell embutido além do parse, como o PSScriptAnalyzer.
Geradores	Quando existirem, conferir o autounattend.xml gerado (XML válido, escape correto) e a lista de apps (IDs sem duplicados).
Regras
Um teste nunca altera o sistema de quem roda. Se precisar mexer em registro, serviço ou arquivos, use a simulação ou rode só no GitHub Actions, em windows-latest.
Cada teste termina com código de saída diferente de zero quando falha, para o workflow ficar vermelho.
Teste de menus completos (digitar opções no .cmd) continua sendo manual, em máquina virtual.