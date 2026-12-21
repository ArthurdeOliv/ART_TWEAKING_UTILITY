# Como criar um ajuste novo

Esta página é o **modelo** de cada ajuste do utilitário: o que preencher antes de escrever o código e o que conferir antes de abrir o pull request. Ela não é uma lista de funções planejadas; é a régua que todo ajuste novo precisa passar.

## 1. Ficha do ajuste

Preencha antes de programar (na issue de sugestão ou na descrição do pull request).

| Campo | O que escrever |
| --- | --- |
| **id** | Nome curto, minúsculo, sem espaços. Ex.: `ext-arquivos`. |
| **Nome** | Como aparece no menu (em português **sem acentos**). |
| **O que altera** | Chave de registro, serviço, tarefa agendada ou comando, com o caminho completo. |
| **Efeito e como medir** | O que muda de verdade e como foi conferido (use o menu 16 para medir antes e depois). Ajuste sem efeito comprovado é placebo e não é aceito. |
| **Risco** | Seguro, Moderado ou Avançado, conforme [Níveis de risco](../user/niveis-de-risco.md). |
| **Build mínimo do Windows** | `0` se vale para Windows 10 e 11, `22000` se for só do Windows 11. |
| **Aplicar** | O comando ou a chave exata. |
| **Reverter** | Como voltar ao estado original. Se não tem volta, escreva "sem reversão" e o aviso que aparece antes. |
| **Reinicia?** | Precisa reiniciar o PC, o Explorer ou nada. |
| **Perfil** | Entra no **Recomendado**, no **Escritório** ou só no **Manual**. |

## 2. Regras

- **Todo ajuste nasce com reversão.** Remoções que não voltam (apps, Store, Edge) só entram com aviso claro e pedido de confirmação antes de aplicar.
- **Registro pelo PowerShell:** use `Set-RegVal` (em `src/ps/05-estado-dos-ajustes.ps1`). Ela grava o valor original em `%USERPROFILE%\ART_Backups\ART_Tweaks_State.json` uma única vez, então aplicar de novo não apaga o original. A reversão chama `Restore-ArtState` com o nome do grupo do ajuste.
- **Reversão por menu:** todo menu de ajustes tem a opção **R** (Reverter Categoria), que abre o **menu de reversão desse menu**: o mesmo banner, os mesmos números, e cada item desfaz **só** o item de mesmo número do menu. Também tem **A** (Reverter tudo) e **M** (Voltar ao menu). Os menus que não alteram configurações (Limpeza, Corrigir arquivos e Relatório) são a única exceção e ficam sem **R**. Para isso, cada função guarda o estado em um grupo próprio de `Set-RegVal` (ex.: `wu-entrega`). O modelo é o menu Debloat e o Windows Update; os detalhes e o que ainda falta estão em [Reversão por menu](reversao-por-menu.md).
- **Ajustes em Batch:** a reversão vai no menu de reversão do próprio menu. Antes do primeiro ajuste, chame `call :artps snap_<menu>` (funções `Save-*Snap` em `src/ps/21-reversao-menus.ps1`) para guardar o valor original; o menu de reversão chama o modo `*_revert` do mesmo grupo. O menu geral Reverter (`src/menus/08-reverter.cmd`) continua existindo, mas não substitui o do menu.
- **Relatório / Checagens é sempre o último número do menu principal.** Menu novo entra antes dele, e o Relatório passa para o número seguinte.
- **Versão do Windows:** compare com `%WINBUILD%` (definido em `src/main.cmd`) e não mostre nem aplique o ajuste onde ele não existe.
- **Perfis Recomendado e Escritório:** aplicam sozinhos, sem perguntas, e mostram um resumo antes de aplicar. Qual risco cada um aceita:
  - **Recomendado** (PC pessoal e de jogos): aceita Seguro e Moderado e também os ajustes Avançados que **já constam no resumo do perfil** (hoje: remover apps pré-instalados, plano Desempenho Máximo, desativar a hibernação, trocar o DNS e ajustes de Wi-Fi e de rede), desde que tenham reversão. Um ajuste Avançado novo só entra no Recomendado se o texto do resumo passar a avisar dele.
  - **Escritório** (PC de trabalho): só Seguro ou Moderado. Nunca remove apps, mexe em impressão, DNS, Wi-Fi, hibernação, cache de gravação ou indexação do SSD.
  - Os dois avisam e pedem o aval da TI quando o PC faz parte de um domínio ou de uma conta de trabalho.
  - Ajustes Avançados que não se encaixam nisso ficam só no **Manual**.
- **Textos de menu sem acentos**, e arquivos de `src/` em CRLF e UTF-8 sem BOM (o `.editorconfig` já configura o editor).
- **Não copie código de outros projetos.** Escreva o seu a partir da documentação da Microsoft e de testes.

## 3. Exemplo preenchido

| Campo | Valor |
| --- | --- |
| id | `ext-arquivos` |
| Nome | Mostrar extensoes de arquivos |
| O que altera | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced`, valor `HideFileExt` (DWord) |
| Efeito e como medir | Visível: o Explorer passa a mostrar `.exe`, `.pdf` etc. Não é ajuste de desempenho. |
| Risco | Seguro |
| Build mínimo | `0` |
| Aplicar | `Set-RegVal 'ui' 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' 'HideFileExt' 0 'DWord'` |
| Reverter | `Restore-ArtState @('ui')` |
| Reinicia? | Reiniciar o `explorer.exe` |
| Perfil | Manual |

## 4. Checklist antes do pull request

- [ ] A ficha está preenchida e o risco está declarado.
- [ ] Aplicar duas vezes não perde o valor original.
- [ ] Aplicar, reverter e conferir: o sistema voltou ao estado de antes.
- [ ] O menu tem o **R** e o item de reversão da função nova, com o mesmo número do item que aplica.
- [ ] Testado em máquina virtual ou em PC com ponto de restauração criado.
- [ ] A versão mínima do Windows é checada, quando houver.
- [ ] `.\scripts\lint.ps1` e `.\tests\smoke.ps1` passam e o `.cmd` gerado por `.\scripts\build.ps1` (em `dist/`) foi testado.
- [ ] A página do menu em `docs/user/menus/` e o `CHANGELOG.md` foram atualizados.