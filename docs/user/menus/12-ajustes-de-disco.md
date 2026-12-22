# 12. Ajustes de disco

- Trim nos SSDs e desfragmentação nos HDs, em todas as unidades encontradas.
- Cache de gravação do usuário.
- Desativação da economia de energia do SSD/NVMe (Idle Power Management do StorPort).
- Verificação de TRIM e do modo do controlador (AHCI/NVMe).
- Otimização de SSD: desativa a indexação e a desfragmentação agendada.
- Mover a pasta Temp para a unidade mais rápida.
- Desativar o Sensor de Armazenamento do usuário.

## Reversão

A opção **R** (Reverter Categoria) abre o menu de reversão, com os mesmos números do menu. **2** cache de gravação, **3** economia de energia do SSD/NVMe, **5** indexação e desfragmentação agendada, **6** pasta Temp e **7** Sensor de Armazenamento voltam ao que eram; **A** reverte tudo. Os itens **1** (Trim/Desfragmentar) e **4** (verificação de TRIM) **não têm volta**: um só otimiza as unidades e o outro só lê informações. A tela avisa isso em vez de fingir que desfaz. O TRIM ativo não é desfeito, porque já é o padrão do Windows. Reinicie o PC depois.

---

[← Índice dos menus](README.md) · [Níveis de risco](../niveis-de-risco.md) · [Como reverter](../../help/reverter-alteracoes.md)
