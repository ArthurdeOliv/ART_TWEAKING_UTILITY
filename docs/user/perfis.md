# Perfis: Recomendado e Manual

Ao abrir, o utilitário pergunta se você quer criar um ponto de restauração e, em seguida, qual é o perfil do seu PC:

- **Recomendado:** aplica sozinho, em sequência e sem pausas nem perguntas, o conjunto recomendado de ajustes de todos os menus. No fim, baixa a pasta `tools` (opção **D**) e pede para reiniciar o PC. O que é aplicado:
  - **1 Otimizações gerais:** opção 1.
  - **2 Mouse e teclado:** opção 1 e fila de dados no perfil 14.
  - **3 Windows:** **A** (aplicar tudo).
  - **4 Limpeza:** opção 1.
  - **5 RAM:** detecta a memória instalada e aplica o perfil equivalente (4, 8, 12, 16, 24, 32, 48, 64 ou 128 GB).
  - **7 GPU:** detecta a marca (NVIDIA, AMD ou Intel, inclusive vídeo integrado) e aplica o ajuste equivalente, mais **Jogos e Tela**. Em GPU integrada Intel, aplica também o ajuste de GPU integrada.
  - **8 CPU, 9 USB:** todos os ajustes.
  - **10 Energia:** opções 1 a 4.
  - **11 Debloat:** opções 1 a 9 (a 9 pausa os serviços pesados, que voltam no próximo reinício).
  - **12 Disco:** opções 1 a 6.
  - **14 Rede:** opções 1 a 3.
  - **6 Gerenciador de inicialização e 13 Corrigir arquivos** não são executados, e o submenu de mitigações de CPU é ignorado.
  - Nas etapas que pediam confirmação (teste de DNS e mover a pasta Temp), o Recomendado confirma sozinho. O DNS só muda se um servidor for mais rápido e sem falhas, e a pasta Temp só muda se houver outra unidade mais rápida com 20 GB livres.
- **Manual:** segue direto para o menu principal, para você escolher o que aplicar, categoria por categoria. O relatório do que está pesando no sistema fica na opção 15.
