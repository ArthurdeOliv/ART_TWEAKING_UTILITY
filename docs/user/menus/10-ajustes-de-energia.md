# 10. Ajustes de energia

- Plano de energia Desempenho Máximo.
- Desativação de Power Throttling, Link State Power Management, hibernação, Inicialização Rápida e telemetria de energia.
- **5, Relatório de Bateria:** gera o `powercfg /batteryreport` em `ART_Backups` e abre o arquivo. Só lê, por isso não tem reversão. Em PC sem bateria, apenas avisa.
- Opção **R** (Reverter Categoria): abre um menu com o mesmo banner e os mesmos números. O item **1** volta ao plano de energia que estava ativo antes, o **2** restaura Power Throttling e Link State, o **3** a telemetria de energia e o **4** a hibernação e a Inicialização Rápida; **A** reverte tudo e **M** volta. O ART guarda o valor original antes de aplicar; se não aplicou o item neste PC, nada muda. Reinicie o PC depois de reverter.

---

[← Índice dos menus](README.md) · [Níveis de risco](../niveis-de-risco.md) · [Como reverter](../../help/reverter-alteracoes.md)
