# templates/

Modelos fixos de arquivos que o utilitário vai gerar. O gerador ainda não existe.

Marcadores do `autounattend.xml.tpl`:

- `{{WINPE_EXTRA}}`: vazio, ou um bloco `<RunSynchronous>` (ex.: pular requisitos).
- `{{OOBE_OPCOES}}`: vazio, ou um bloco `<OOBE>`.
- `{{SCRIPT}}`: o PowerShell do primeiro logon, com escape de XML.

## O que vai ficar aqui

| Arquivo | Para quê |
| --- | --- |
| `autounattend.xml.tpl` | Modelo do `autounattend.xml`, o arquivo de instalação automática do Windows. O XML é fixo; só o trecho do script PowerShell, com as opções que a pessoa marcou, muda a cada geração. |

## Por que um modelo separado

Manter o XML em um arquivo próprio evita enterrá-lo no meio do código PowerShell. Quem gera o arquivo final lê o modelo, troca o marcador do script (por exemplo, `{{SCRIPT}}`) pelo conteúdo gerado e grava o resultado.

## Regras para o gerador (quando existir)

- Todo texto embutido no XML precisa de escape: `&` vira `&amp;`, `<` vira `&lt;` e `>` vira `&gt;`.
- Opções que mudam a instalação de forma séria, como pular os requisitos do Windows 11 ou particionar o disco automaticamente, ficam desmarcadas por padrão, com aviso. O particionamento apaga o disco.
- O arquivo gerado é gravado como `autounattend.xml`, em UTF-8, e só é lido se estiver na raiz do pendrive de instalação.
- Teste sempre em máquina virtual antes de usar em um PC real.
