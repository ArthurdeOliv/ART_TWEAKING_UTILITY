# Reversão por menu

Regra do projeto: **todo menu de ajustes tem a opção R**, e ela abre o menu de reversão desse menu.

## Como o menu de reversão deve ser

- **Mesmo banner** do menu, para o usuário saber onde está.
- **Mesmos números:** cada item desfaz o item de mesmo número do menu, com texto começando por "Restaurar", "Reativar" ou "Reinstalar".
- **[A] Reverter tudo** do menu, e **[M] Voltar** para o menu de onde veio.
- Rodapé: "Cada item aqui desfaz o que o item de mesmo numero da pagina X fez".
- **Reversão por função:** cada função guarda o estado em um grupo próprio de `Set-RegVal` (ex.: `wu-entrega`, `wu-limitada`) e a reversão chama `Restore-ArtState` só com aquele grupo. O revert de perfil (R do resumo) continua desfazendo todos os grupos.
- Se a função **não tem volta** (apaga arquivos, remove apps), o item de reversão mostra isso na tela, em vez de fingir que desfaz.

Modelos para copiar: `:debloat_revert` em `src/menus/07-debloat.cmd` e `:wupd_rev` em `src/menus/22-windows-update.cmd`.

## Situação dos menus

| Menu | **R** hoje | Falta |
| --- | --- | --- |
| 1 Otimizações gerais | não tem | menu de reversão |
| 2 Mouse e teclado | restaura só a fila de dados | uma reversão por função |
| 3 Ajustes do Windows | abre o menu geral Reverter (todos os menus) | menu próprio, uma reversão por opção (1 a 24) |
| 4 Limpeza do PC | não tem | sem volta por natureza (apaga arquivos): avisar na tela |
| 5 Memória/RAM | não tem | menu de reversão |
| 6 Gerenciador de inicialização | não tem | conferir se a própria tela já liga e desliga cada item |
| 7 Ajustes de GPU | não tem (há o item 18 no menu geral) | menu de reversão |
| 8 Ajustes de CPU | não tem (há o item 20 no menu geral) | menu de reversão |
| 9 Ajustes de USB | não tem | menu de reversão |
| 10 Ajustes de energia | reverte tudo de uma vez | uma reversão por função |
| 11 Debloat | **menu de reversão por item** | nada (é o modelo) |
| 12 Ajustes de disco | não tem (há o item 19 no menu geral) | menu de reversão |
| 13 Corrigir arquivos | não tem | sem volta por natureza (repara arquivos): avisar na tela |
| 14 Ajustes de rede | reverte tudo de uma vez | uma reversão por função |
| 15 Windows Update | **menu de reversão por item** | nada |
| 16 Relatório / Checagens | não tem | não se aplica: só lê informações |

Cada menu pendente entra em um pull request próprio, com a reversão testada em máquina virtual.

---

[← Como criar um ajuste novo](novo-ajuste.md)
