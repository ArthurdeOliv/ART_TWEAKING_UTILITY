# tests/

Testes automáticos do projeto. Rodam em todo pull request pelo workflow `lint` e antes de cada release pelo `release`.

## smoke.ps1

Teste de fumaça: monta o `.cmd` e confere que ele está inteiro, lista os menus e confere que cada opção e cada modo do PowerShell tem tratamento. **Não executa o utilitário e não altera o sistema de quem roda**: só lê arquivos de `src\` e escreve em uma pasta temporária, apagada no fim.

```powershell
.\tests\smoke.ps1          # lista os menus e confere tudo
.\tests\smoke.ps1 -Quiet   # só o resultado, sem a lista de menus
```

| # | O que confere | Falha quando |
| --- | --- | --- |
| 1 | `scripts/build.ps1`, duas vezes seguidas | o build quebra ou os dois arquivos têm SHA256 diferente |
| 2 | Estrutura do `.cmd` montado | não começa com `@echo off`, tem BOM, LF ou CR soltos, menos de 100 KB, marcadores `#PS_ART_BEGIN`/`#PS_ART_END` fora de 1 de cada, falta `:artps`, `:Menu` ou `:ART_big_done`, ou falta a guarda do argumento `big` (sem ela a janela reabre em loop) |
| 3 | Versão | `Set Version=` não existe, não tem a seção `## [versão]` no `CHANGELOG.md`, ou o número desenhado em blocos no banner do menu principal é diferente dele |
| 4 | Menus | uma opção aparece na tela (`[%w%N%p%]`) e não tem `if ... %input% == N` depois do `set /p`. A opção tratada e não exibida é só aviso |
| 5 | Modos do PowerShell | um `call :artps <modo>` não tem caso no `switch ($mode)` (o menu chamaria e nada aconteceria). Caso sem chamada é só aviso |
| 6 | Acentos | letra acentuada em linha de batch que não seja comentário (os menus são sem acentos) |
| 7 | PowerShell embutido | erro de sintaxe no **Windows PowerShell 5.1**. Pulado, com aviso, se o `powershell.exe` não existir |

O teste complementa o `scripts/lint.ps1` e não repete o que ele já confere: final de linha e BOM dos arquivos de `src\`, labels duplicados, `goto` sem label, funções PowerShell duplicadas e o PSScriptAnalyzer.

### Quando o teste falha

| Mensagem | O que fazer |
| --- | --- |
| `Menu ':X' ... a opcao [N] aparece na tela, mas nao tem tratamento` | Falta a linha `if /i %input% == N goto ...` no menu, ou a opção foi mostrada por engano |
| `'call :artps modo' ... nao tem caso no switch` | Acrescente `'modo' { Funcao }` em `src/ps/98-modos.ps1` ou corrija o nome no menu |
| `A versao do script (X) nao tem uma secao` | Atualize `Set Version=` e o `CHANGELOG.md` juntos |
| `Linha N ... tem letra acentuada` | Tire o acento da linha (veja a regra em `CONTRIBUTING.md`) |
| `O PowerShell embutido tem erro de sintaxe` | Corrija o arquivo de `src/ps/` indicado pela linha do bloco |
| `Build nao reproduzivel` | Alguma etapa do `build.ps1` depende de data, pasta ou ordem do sistema |

## O que fica de fora

| Tipo de teste | Situação |
| --- | --- |
| Simulação (`-DryRun`) | O utilitário **não tem** modo de simulação na versão atual, então não há o que testar. Se o modo for implementado, o teste do Debloat e das reversões fica aqui. |
| Geradores | Quando existirem, conferir o `autounattend.xml` gerado (XML válido, escape correto) e a lista de apps (IDs sem duplicados). |
| Menus completos | Digitar opções no `.cmd` continua sendo manual, em máquina virtual. |

## Regras

- Um teste nunca altera o sistema de quem roda. Se precisar mexer em registro, serviço ou arquivos, rode só no GitHub Actions, em `windows-latest`.
- Cada teste termina com código de saída diferente de zero quando falha, para o workflow ficar vermelho.
- Arquivos `.ps1` daqui são só ASCII (o Windows PowerShell 5.1 lê UTF-8 sem BOM como ANSI) e entram na análise do PSScriptAnalyzer pelo `scripts/lint.ps1`.
