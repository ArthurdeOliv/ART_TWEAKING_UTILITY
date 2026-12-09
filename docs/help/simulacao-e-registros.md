# Simulação e registros

- É possível iniciar o utilitário com `-DryRun` ou `/DryRun` para simular as operações da página **Debloat** e suas reversões, sem aplicar as alterações simuladas.
- A simulação não representa uma execução de teste de todos os menus: ela é limitada ao Debloat e às reversões correspondentes.
- As ações e avisos registrados pelas rotinas PowerShell são salvos em arquivos de sessão em `%USERPROFILE%\ART_Backups\Logs`, com data e hora no nome.
- O estado original de ajustes compatíveis com reversão é registrado em `%USERPROFILE%\ART_Backups\ART_Tweaks_State.json`.
