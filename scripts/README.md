# scripts/

Scripts de desenvolvimento. Não vão para o `.cmd` distribuído.

| Script | Para quê |
| --- | --- |
| `build.ps1` | Junta os arquivos de `src/` e grava `dist/ART_TWEAKING_UTILITY.cmd`. |
| `release.ps1` | Troca a versão (`-Version 0.2.4`), inclusive o número desenhado em blocos no banner do menu principal, roda lint, smoke e build e gera o `SHA256SUMS.txt`. |
| `banner-versao.ps1` e `banner-digitos.txt` | Funções e desenhos dos dígitos do banner da versão. Usados pelo `release.ps1` e pelo `smoke.ps1`. A versão precisa ter um dígito em cada parte (0.2.3); com dois dígitos, redesenhe o banner à mão. |
| `lint.ps1` | Confere final de linha, BOM, labels, `goto` e o PowerShell embutido. |

```powershell
.\scripts\lint.ps1
.\scripts\build.ps1
```

O teste de fumaça fica em `tests/`.
