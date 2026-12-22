# Níveis de risco

Nem todo ajuste tem o mesmo impacto. Como referência:

| Nível | Exemplos | Observação |
| --- | --- | --- |
| Seguro | Relatórios, medidor antes/depois, verificações, gerenciador de inicialização, limpeza de temporários e caches | Não alteram o comportamento do sistema ou são facilmente refeitos. |
| Moderado | Ajustes do Windows, mouse e teclado, memória, USB, disco, energia, GPU e CPU | Alteram Registro e serviços. Cobertos por backup e reversões. |
| Avançado | Desativar mitigações de CPU, desativar Inicialização Rápida/hibernação, debloat, desinstalação de apps, remoção de recursos do Windows (Fax, Media Player, Hyper-V) | Podem reduzir a segurança ou remover recursos. Leia a descrição antes de aplicar. |

Os perfis seguem a mesma régua. O **Escritório** só usa ajustes Seguros e Moderados. O **Recomendado**, pensado para PC pessoal e de jogos, também inclui alguns ajustes Avançados (remover apps pré-instalados, desativar a hibernação, trocar o DNS), que aparecem no resumo antes de você aplicar. Veja [Perfis](perfis.md).

Antes de aplicar qualquer ajuste, leia [Como reverter alterações](../help/reverter-alteracoes.md).
