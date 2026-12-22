# Reversão por menu

Regra do projeto: **todo menu de ajustes tem a opção R**, e ela abre o menu de reversão desse menu.

**Exceção:** os menus que não alteram configurações ficam sem R: **4 Limpeza** (apaga arquivos), **13 Corrigir arquivos** (repara o sistema) e **16 Relatório / Checagens** (só lê informações). A página de cada um em `docs/user/menus/` explica o motivo. Um menu novo só entra nessa exceção se também não tiver nada para desfazer.

## Como o menu de reversão deve ser

- **Mesmo banner** do menu, para o usuário saber onde está.
- **Mesmos números:** cada item desfaz o item de mesmo número do menu, com texto começando por "Restaurar", "Reativar" ou "Reinstalar".
- **[A] Reverter tudo** do menu, e **[M] Voltar** para o menu de onde veio.
- Rodapé: "Cada item aqui desfaz o que o item de mesmo numero da pagina X fez".
- **Reversão por função:** cada função guarda o estado em um grupo próprio de `Set-RegVal` (ex.: `wu-entrega`, `wu-limitada`) e a reversão chama `Restore-ArtState` só com aquele grupo. O revert de perfil (R do resumo) continua desfazendo todos os grupos.
- **Menu com um item só** mostra apenas o **[1]** e o **[M]**: o **[A]** seria igual ao item 1, então só aparece em menus com dois ou mais itens (GPU e Disco).
- **Gerenciador de inicialização (menu 6):** não tem tela em Batch. O **R** fica dentro do próprio gerenciador (PowerShell) e mostra a lista de reversão com os mesmos números da lista, só dos itens que o ART alterou. Cada item tem o seu grupo de estado (`startup-<hash>`, função `Get-StartupGroup` em `src/ps/01-gerenciador-inicializacao.ps1`), gravado por `Save-RegSnap` antes de ligar ou desligar; o número restaura aquele grupo e **A** restaura todos os `startup-*`.
- **Guardar o original antes de aplicar:** nos menus feitos em Batch (Otimizações gerais, RAM, GPU, CPU, USB, Disco), o `.cmd` chama `call :artps snap_<menu>` **antes** do primeiro ajuste. O modo `snap_*` (`src/ps/21-reversao-menus.ps1`) só lê o valor atual e grava no estado (`Save-RegSnap`, `Save-BcdSnap`, `Save-FsuSnap`, `Save-MmaSnap`, `Save-TaskSnap`, `Save-PowerSnap`). O `.cmd` continua aplicando como antes.
- **Estados que não são valor de Registro:** `plan` (plano de energia ativo antes do ART trocar; a reversão ativa esse plano de novo), `hib` (hibernação ligada antes do `powercfg /h off`; a reversão faz `powercfg /h on`) `mpcpu` (limite de CPU do Defender, restaurado com `Set-MpPreference`) e `tcp` (o ART mexeu no TCP global; a reversão volta ao padrão do Windows com `Reset-NetTcpGlobal`). Os dois primeiros são gravados pelos modos `snap_pwr_*` (menu 10); o `tcp` é gravado por `Invoke-NetApply`.
- **Recursos do Windows (menu 11, opções 11 a 13):** usam os tipos `cap` (capability) e `feat` (recurso opcional) nos grupos `fax`, `wmp` e `hyperv`. O `Restore-ArtState` não trata esses tipos: quem restaura são `Restore-ArtRecurso` (`src/ps/25-fax-e-media-player.ps1`) e `Enable-ArtHyperV` (`src/ps/24-hyperv.ps1`), que mantêm o registro se a restauração falhar.
- **Menus feitos em PowerShell (Rede, Windows Update):** a própria função grava o estado ao aplicar, em um grupo por função (`net-placa`, `net-dns`, `wifi` e `net-ipv4` no menu 14), sem modo `snap_*`. O grupo antigo `net` (placa e DNS juntos) só é restaurado por **[A]**.
- **Valor que dois menus mexem** (ex.: `GpuEnergyDrv`, `memoryusage`) fica registrado só no menu que guardou primeiro. Assim a reversão nunca grava de volta um valor que já era ajuste do ART.
- **Limite:** só volta o que o ART registrou antes de aplicar. Ajustes feitos por versões anteriores, que não guardavam o original, aparecem como "nada para restaurar"; para esses, use o ponto de restauração.
- Se a função **não tem volta** (apaga arquivos, remove apps), o item de reversão mostra isso na tela, em vez de fingir que desfaz.

No menu 3, os snapshots usam um só modo (`snap_win`) e as reversões outro (`win_revert`), escolhidos pela variável `ART_WIN` (`call :win_snap <opcao>` e `call :win_rev_do <opcao>` em `src/menus/05-windows.cmd`). A opção 1 (Windows 11) usa a subrotina `:w11_revert_run`, a mesma do menu geral Reverter. Os efeitos visuais (2) guardam o original dentro de `Invoke-VfxApply` e a interface (18 a 26) dentro de `Invoke-UiApply`, então valem para qualquer caminho que chame essas funções. A auditoria de eventos (17) usa o tipo `aud` do estado, que identifica cada subcategoria pelo GUID (não depende do idioma do Windows).

Modelos para copiar: `:debloat_revert` em `src/menus/07-debloat.cmd` e `:wupd_rev` em `src/menus/22-windows-update.cmd`. Para menus em Batch com `snap_*`: `:usb_rev` (um item) e `:disk_rev` (vários itens, com avisos de "sem volta").

## Situação dos menus

| Menu | **R** hoje | Falta |
| --- | --- | --- |
| 1 Otimizações gerais | **menu de reversão** (item 1) | nada |
| 2 Mouse e teclado | **menu de reversão por item** (1, 2 e A) | nada |
| 3 Ajustes do Windows | **menu de reversão por item** (1 a 26 e A) | nada |
| 4 Limpeza do PC | sem R (exceção da regra) | nada: apaga arquivos, não há o que desfazer |
| 5 Memória/RAM | **menu de reversão** (item 1 desfaz as opções 1 a 9) | nada |
| 6 Gerenciador de inicialização | **lista de reversão dentro do gerenciador** (itens alterados pelo ART e A) | nada |
| 7 Ajustes de GPU | **menu de reversão por item** (1 a 6 e A) | nada |
| 8 Ajustes de CPU | **menu de reversão por item** (1, 2 e A) | nada |
| 9 Ajustes de USB | **menu de reversão** (item 1) | nada |
| 10 Ajustes de energia | **menu de reversão por item** (1 a 4 e A) | nada |
| 11 Debloat | **menu de reversão por item** | nada (é o modelo) |
| 12 Ajustes de disco | **menu de reversão por item** (1 a 7 e A; 1 e 4 avisam que não têm volta) | nada |
| 13 Corrigir arquivos | sem R (exceção da regra) | nada: repara arquivos do sistema |
| 14 Ajustes de rede | **menu de reversão por item** (1 a 4 e A) | nada |
| 15 Windows Update | **menu de reversão por item** | nada |
| 16 Relatório / Checagens | sem R (exceção da regra) | nada: só lê informações |

Nenhum menu está pendente. Cada menu novo entra em um pull request próprio, com a reversão testada em máquina virtual.

---

[← Como criar um ajuste novo](novo-ajuste.md)
