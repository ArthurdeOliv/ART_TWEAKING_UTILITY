# 1. Otimizações gerais

- Ajustes gerais de latência e desempenho no Registro e no `bcdedit`.
- Ajustes de inicialização e de execução do sistema.
- Respeita a configuração de tela cheia de cada jogo, sem apagar as outras opções gráficas. HAGS e MPO ficam em **GPU > Ajustes de Jogos e Tela**.
- Acessibilidade: desativa as **Teclas de Aderência** (atalho do Shift cinco vezes, ícone na barra, bloqueio com duas pressões, desligar com duas teclas e som) e as **Teclas do Mouse** (desativadas, sem atalho, aviso, som, ícone ou CTRL/SHIFT), com velocidade e aceleração no padrão do Windows. As **Teclas de Filtro** também ficam desativadas.

## Reversão

A opção **R** (Reverter Categoria) abre o menu de reversão. O item **1** desfaz o que a opção 1 fez: o ART guarda o valor original de cada item **antes** de aplicar e a reversão devolve tudo (Registro, `bcdedit`, opções NTFS e o HPET no Gerenciador de Dispositivos). Valores que não existiam são removidos. Se o ART não aplicou o item neste PC, nada muda. Reinicie o PC depois.

---

[← Índice dos menus](README.md) · [Níveis de risco](../niveis-de-risco.md) · [Como reverter](../../help/reverter-alteracoes.md)
