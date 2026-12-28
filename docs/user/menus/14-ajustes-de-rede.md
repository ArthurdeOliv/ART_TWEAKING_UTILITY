# 14. Ajustes de rede

- **Otimizações de rede:** desativa a economia de energia da placa, Gigabit Lite, EEE e Nagle, coloca velocidade e duplex no máximo e ajusta RSS e TCP. A placa reinicia e a conexão cai por alguns segundos.
- **DNS:** testa Cloudflare, Google, Quad9, OpenDNS e AdGuard (e o atual) e aplica o mais rápido. O AdGuard também bloqueia anúncios e rastreadores, inclusive quando o perfil Recomendado ou o Importar o escolhem por ser o mais rápido.
- **Wi-Fi:** ajustes do adaptador, análise dos canais vizinhos e teste de estabilidade.
- **Preferir IPv4:** o Windows passa a usar IPv4 antes do IPv6, sem desativar o IPv6. Reinicie o PC.
- Opção **R** (Reverter Categoria): abre um menu com o mesmo banner e os mesmos números. O item **1** restaura as otimizações da placa e do TCP, o **2** restaura o DNS, o **3** os ajustes de Wi-Fi e o **4** a preferência de IPv6; **A** reverte tudo e **M** volta. Reverter a placa ou o Wi-Fi reinicia o adaptador, e a conexão pode cair por alguns segundos. O ART guarda o valor original antes de aplicar; se não aplicou o item neste PC, nada muda. Ajustes feitos por versões anteriores (que guardavam placa e DNS juntos) só voltam pelo **A**.

---

[← Índice dos menus](README.md) · [Níveis de risco](../niveis-de-risco.md) · [Como reverter](../../help/reverter-alteracoes.md)
- Redefinir rede (opção 5): limpa o cache DNS e renova o IP. A conexão cai por alguns segundos.
