# src/

O `ART_TWEAKING_UTILITY.cmd` é **gerado** a partir desta pasta por `scripts/build.ps1`.
Edite os arquivos daqui, nunca o `.cmd` montado.

| Pasta | Conteúdo | Ordem de montagem |
| --- | --- | --- |
| `menus/` | Código em Batch, um arquivo por menu | 1º |
| `ps/` | Bloco PowerShell embutido (entre `#PS_ART_BEGIN` e `#PS_ART_END`) | 2º |
| `data/` | Lista `#BKEY` das chaves de registro do backup | 3º |

## Regras

1. **A ordem é a do nome do arquivo.** Por isso todos começam com `NN-`. Em `menus/` a numeração segue a ordem original do script, e não a numeração dos menus que o usuário vê.
2. **CRLF e UTF-8 sem BOM** em tudo. O `.gitattributes` impede o Git de converter; o `scripts/lint.ps1` confere.
3. **Não separe um bloco no meio de um `if (` ou `for (`.** Cada arquivo deve começar e terminar fora de qualquer bloco.
4. **`ps/00-inicio.ps1` começa com `#PS_ART_BEGIN` e `ps/99-fim.ps1` é só `#PS_ART_END`.** O script lê a si mesmo procurando esses marcadores. Não renomeie nem mova.
5. **`data/backup-keys.txt` não termina com quebra de linha**, de propósito, para o resultado continuar idêntico ao original. Ao acrescentar chaves, ponha CRLF no fim da última linha atual.
6. O arquivo `menus/15-gpu-nvidia-amd.cmd` guarda os menus de GPU NVIDIA e AMD que, no script original, ficavam depois do bloco de RAM. Foram mantidos nessa posição para o build ser idêntico.
