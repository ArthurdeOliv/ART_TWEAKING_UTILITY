# scripts/

Scripts de desenvolvimento. Não vão para o `.cmd` distribuído.

| Script | Para quê |
| --- | --- |
| `build.ps1` | Junta os arquivos de `src/` e grava `dist/ART_TWEAKING_UTILITY.cmd`. |
| `release.ps1` | Troca a versão (`-Version 0.2.2`), roda lint, smoke e build e gera o `SHA256SUMS.txt`. |
| `lint.ps1` | Confere final de linha, BOM, labels, `goto` e o PowerShell embutido. |

```powershell
.\scripts\lint.ps1
.\scripts\build.ps1
```

O teste de fumaça fica em `tests/`.
