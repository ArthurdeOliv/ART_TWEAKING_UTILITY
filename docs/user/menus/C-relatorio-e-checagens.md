# C. Relatório / Checagens

- **Relatório do PC:** notebook ou desktop, CPU, GPU, RAM por módulo, tipo de armazenamento, driver de vídeo e espaço livre.
- **Medidor antes/depois:** salva RAM em uso, processos, serviços ativos, apps na inicialização, tempo em DPC e interrupções e tempo de boot, e compara as duas medições depois dos ajustes.
- **Verificações de hardware:** RAM abaixo da velocidade nominal (XMP/EXPO desligado), taxa de atualização do monitor abaixo do máximo, saúde do SSD e idade do driver de vídeo.
- **PC em uso:** mostra os processos que mais usam RAM, os itens de inicialização e os serviços de terceiros. Só exibe, quem decide o que desligar é você.
- **Saúde e velocidade dos discos (opção 6):** para cada disco, mostra o estado de saúde e, quando o disco informa, vida útil, temperatura, horas ligado e erros. Em SSD NVMe, vida útil, temperatura, horas e erros vêm do SMART do próprio disco. Mede leitura e escrita sequencial (8 requisições de 1 MB ao mesmo tempo) e aleatória 4K (uma por vez), sem o cache do Windows, com um arquivo temporário de até 1 GB apagado ao final (o teste grava cerca de 5 GB no total em um SSD rápido). Disco com problema de saúde, sem unidade com letra ou com menos de 1,3 GB livres não tem a velocidade medida. Leva até cerca de 1 minuto por disco.
- Este menu não tem a opção **R** (Reverter Categoria): ele só lê informações do PC e grava as medições em arquivo (a opção 6 cria só o arquivo temporário do teste), sem alterar nenhuma configuração.

---

[← Índice dos menus](README.md) · [Níveis de risco](../niveis-de-risco.md) · [Como reverter](../../help/reverter-alteracoes.md)
