# 16. Windows Update

- Controla como o Windows Update baixa e instala as atualizações. Todos os ajustes são feitos por **política ou valor de registro**, não desligam serviços, e são desfeitos pela opção **R**.
- Fica só no menu **Manual**: nenhum perfil mexe no Windows Update, porque atualização é decisão de quem usa o PC (e, em empresa, da TI).
- As políticas valem na próxima verificação do Windows Update. Em Windows Home, ou em PC de empresa (WSUS, Intune, política de grupo), algumas podem ser ignoradas ou sobrepostas. Em PC de domínio o utilitário avisa.

| Opção | O que faz | Risco |
| --- | --- | --- |
| 1 | **Otimização de Entrega:** o PC só baixa da Microsoft e deixa de enviar ou receber partes de atualização de outros PCs. | Seguro |
| 2 | **Conexão limitada:** o Windows Update não baixa atualizações em rede com franquia. É o padrão do Windows; a opção só garante que ele fique assim. | Seguro |
| 3 | **Drivers:** o Windows Update não instala nem atualiza drivers sozinho. Você passa a atualizar pelo site do fabricante. | Moderado |
| 4 | **Só segurança:** adia as atualizações de recursos (as grandes, como 23H2 e 24H2) por 365 dias. As atualizações de segurança continuam chegando. | Moderado |
| 5 | **Estender o limite de pausa:** o Configurações passa a permitir pausar as atualizações por até 3550 dias. Você ainda precisa pausar lá. | Moderado |
| **R** | **Modo padrão:** desfaz tudo o que o ART mudou nesta página. | – |

Também dá para desfazer pelo menu **Reversões / Correções** (opção **R** do menu 3), item 23.

**Fora desta versão:** "Desativar atualizações" (risco Alto, deixa o PC sem correções de segurança) ainda não existe.

---

[← Índice dos menus](README.md) · [Níveis de risco](../niveis-de-risco.md) · [Como reverter](../../help/reverter-alteracoes.md)
