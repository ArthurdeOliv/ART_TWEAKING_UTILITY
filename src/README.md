# src/

O `ART_TWEAKING_UTILITY.cmd` é **gerado** a partir desta pasta por `scripts/build.ps1`, em `dist/`, e não fica no repositório: o usuário o recebe pela release.
Edite os arquivos daqui.

| Pasta | Conteúdo | Ordem de montagem |
| --- | --- | --- |
| `main.cmd` | Cabeçalho, perfil, perfil Recomendado e menu principal | 1º |
| `lib/inline/` | Cores, administrador e ponto de restauração, inseridos no `main.cmd` por `::#incluir` | no lugar da marca |
| `lib/` | Sub-rotinas chamadas com `call` (PowerShell, aviso de concluído, Explorer) | 2º |
| `menus/` | Código em Batch, um arquivo por menu | 3º |
| `ps/` | Bloco PowerShell embutido (entre `#PS_ART_BEGIN` e `#PS_ART_END`) | 2º |
| `data/` | Lista `#BKEY` das chaves de registro do backup | 3º |

## Regras

1. **A ordem é a do nome do arquivo.** Por isso todos começam com `NN-`. Em `menus/` a numeração segue a ordem original do script, e não a numeração dos menus que o usuário vê.
2. **CRLF e UTF-8 sem BOM** em tudo. O `.gitattributes` impede o Git de converter; o `scripts/lint.ps1` confere.
3. **Não separe um bloco no meio de um `if (` ou `for (`.** Cada arquivo deve começar e terminar fora de qualquer bloco.
4. **`ps/00-inicio.ps1` começa com `#PS_ART_BEGIN` e `ps/99-fim.ps1` é só `#PS_ART_END`.** O script lê a si mesmo procurando esses marcadores. Não renomeie nem mova.
5. **`data/backup-keys.txt` não termina com quebra de linha**, de propósito, para o resultado continuar idêntico ao original. Ao acrescentar chaves, ponha CRLF no fim da última linha atual.
6. O arquivo `menus/15-gpu-nvidia-amd.cmd` guarda os menus de GPU NVIDIA e AMD que, no script original, ficavam depois do bloco de RAM. Foram mantidos nessa posição para o build ser idêntico.

## Arquivos de `ps/`

Cada arquivo cobre um assunto. As funções são chamadas pelo `switch ($mode)` de `98-modos.ps1`, e o `.cmd` as aciona com `call :artps <modo>`.

| Arquivo | Assunto |
| --- | --- |
| `00-inicio.ps1` | Abertura do bloco (`#PS_ART_BEGIN`) |
| `01-gerenciador-inicializacao.ps1` | Gerenciador de inicialização |
| `02-backup.ps1`, `03-restauracao.ps1` | Backup e restauração |
| `04-relatorio-pc.ps1` | Relatório do PC e medidor antes/depois |
| `05-estado-dos-ajustes.ps1` | Registro do valor original dos ajustes (`Set-RegVal`, `Restore-ArtState`) |
| `06-rede.ps1` | Rede, DNS e Wi-Fi |
| `07-gpu-integrada.ps1` | GPU integrada Intel |
| `08-jogos-e-dvr.ps1` | Jogos, tela, Game DVR e jogos em janela |
| `09-servicos-e-modo-jogo.ps1` | Serviços e Modo Jogo |
| `10-disco.ps1` | Disco |
| `11-cpu.ps1` | CPU e latência DPC |
| `12-efeitos-visuais.ps1` | Efeitos visuais (opção Personalizar do menu Windows) |
| `13-debloat-apps.ps1` | Remoção de apps |
| `14-otimizacoes-gerais.ps1` | HPET (menu Otimizações Gerais) |
| `15-energia.ps1` | Plano de energia Ultimate Performance |
| `16-deteccao-de-gpu.ps1` | Detecção de GPU do perfil Recomendado |
| `17-janela-e-avisos.ps1` | Fonte e janela do console, pergunta de reinício ao sair |
| `18-perfis.ps1` | Backup antes de aplicar um perfil e reversão (`perfil_backup`, `perfil_revert`) |
| `19-interface-windows.ps1` | Interface do Windows (menu 3, opções 18 a 24) |
| `20-windows-update.ps1` | Windows Update (menu 15) |
| `21-reversao-menus.ps1` | Guarda o valor original antes de aplicar (`Save-*Snap`, modos `snap_*`) e reverte por menu: Otimizações gerais, RAM, GPU, CPU, USB e Disco |
| `24-hyperv.ps1` | Desativar e reativar o Hyper-V (menu Debloat, opção 13) |
| `25-fax-e-media-player.ps1` | Remover e reinstalar Fax e Media Player (menu Debloat, opções 11 e 12) |
| `29-debloat-extra.ps1` | Debloat: opções 14 a 23 do menu 11 |
| `30-instalar-apps.ps1` | Instalar Apps (menu 18) |
| `98-modos.ps1` | O `switch ($mode)`: liga cada modo à sua função |
| `99-fim.ps1` | Fechamento do bloco (`#PS_ART_END`) |

Para criar um assunto novo, crie o arquivo com um número livre (de `18` a `97`, antes do `98-modos.ps1`) e acrescente o modo no `switch` de `98-modos.ps1`.

Nunca coloque comandos de PowerShell longos dentro dos menus `.cmd`: crie uma função em `ps/` e chame com `call :artps <modo>`. Se o `.cmd` precisa de um valor de volta, a função grava o valor em um arquivo (veja `Get-RecoGpu`, que escreve em `%ART_OUT%`) e o `.cmd` lê o arquivo. Se basta um código de saída, use `exit` na função e leia o `errorlevel` logo depois do `call` (veja `Show-RebootPrompt`).
