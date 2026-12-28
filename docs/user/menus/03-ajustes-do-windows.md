# 3. Ajustes do Windows

- Configurações para Windows 10 e Windows 11.
- Efeitos visuais personalizados, transparência, notificações, Pesquisa do Windows, sincronização, diagnósticos, rastreamento, apps em segundo plano, SmartScreen, feed de atividades e relatório de erros.
- Submenu de ajustes do Windows 11: Copilot, Recall, Widgets e menu clássico do botão direito.
- **Interface do Windows (opções 18 a 26):** ajustes de uso, não de desempenho. Todos têm reversão. A maioria reinicia o Explorer (a barra de tarefas some por alguns segundos).

  | Opção | O que faz | Windows |
  | --- | --- | --- |
  | 18 | Mostrar extensões de arquivos (`.exe`, `.pdf`) no Explorer | 10 e 11 |
  | 19 | Remover Home e Galeria do painel lateral do Explorer; o Explorer passa a abrir em Este Computador | 11 |
  | 20 | "Finalizar tarefa" no botão direito dos apps na barra de tarefas | 11 23H2 ou mais |
  | 21 | Barra de tarefas à esquerda | 11 |
  | 22 | Ocultar apps recentes e mais usados no menu Iniciar | 10 e 11 |
  | 23 | Ocultar a página Home das Configurações (se o PC já tiver uma regra de páginas visíveis, nada é alterado) | 11 22H2 ou mais |
  | 24 | Desativar o menu de Snap Layout do botão maximizar | 11 |
  | 25 | Modo escuro nos apps e no sistema | 10 e 11 |
  | 26 | BSOD detalhado (parâmetros do erro na tela azul); vale após reiniciar | 10 e 11 |
  | 27 | Mostrar arquivos e pastas ocultos | 10 e 11 |
  | 28 | Relógio da placa-mãe em UTC, para dual boot com Linux; reinicie e sincronize a hora | 10 e 11 |
  | 29 | Logon detalhado: mensagens de status ao ligar, desligar e entrar | 10 e 11 |

  As opções 27 a 29 têm reversão no mesmo número e ficam fora do **A** e dos perfis.

  Em uma build que não tem o recurso, o ajuste é pulado com um aviso. A opção **A** (aplicar tudo) também aplica as opções 18 a 26. Os perfis aplicam as opções 18 a 24 e 26 (Recomendado) ou só a 26 (Escritório), nunca o modo escuro. Para desfazer, use a opção **R**: cada opção de 18 a 26 tem a sua reversão, com o mesmo número.
- Opção **R** (Reverter Categoria): abre um menu com o mesmo banner e os mesmos números (1 a 26), em que cada item desfaz o item de mesmo número. **A** reverte tudo e **M** volta. O ART guarda o valor original de cada ajuste **antes** de aplicar (inclusive pela opção **A** do menu e pelos perfis); se o ART não aplicou o item neste PC, nada muda. O item **1** desfaz os ajustes do Windows 11 (Copilot, Recall, Widgets e menu clássico). Os itens **18** a **25** (exceto o 23) reiniciam o Explorer. Efeitos visuais, notificações e outros itens só voltam por completo após sair e entrar na conta ou reiniciar o PC. O menu geral **Reversões / Correções** (tecla no menu principal) continua existindo para os demais menus.

---

[← Índice dos menus](README.md) · [Níveis de risco](../niveis-de-risco.md) · [Como reverter](../../help/reverter-alteracoes.md)
