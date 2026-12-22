# 11. Debloat do sistema

- Desativação de telemetria, telemetria do Office, impressão e mapas, autologgers e programa de experiência do cliente.
- Desinstalação de apps pré-instalados e recursos indesejados, pela opção **2** ou por **A – Aplicar tudo**. Cada item mostra se foi removido, se já não estava instalado ou se o Windows não deixou remover:
  - **Apps da Store:** 3D Viewer, Dev Home, Remote Desktop Client, Tips, Bing Search, Get Help, Mixed Reality, Microsoft 365 (Office), People, Skype, To Do, Copilot, Family, Filmes e TV, Outlook for Windows, Quick Assist, Sticky Notes, Phone Link, Cortana, Feedback Hub, News, OneNote, Solitaire Collection, Teams, Wallet, Weather, Maps e Apps Bing, além de pacotes antigos (Messaging, OneConnect, Print 3D, 3D Builder, CommsPhone, Drawboard, Sway e WindowsPhone). Os pacotes provisionados também são removidos, para os apps não voltarem em contas novas.
  - **Recursos do Windows:** WordPad, reconhecimento facial do Windows Hello, Gravador de Passos, Quick Assist, escrita à mão (todos os idiomas), Internet Explorer e Recall.
  - **OneDrive** (desinstalado) e **OneSync** (serviço de sincronização de Email, Calendário e Pessoas, desativado).
  - Alguns itens só somem do Menu Iniciar, ou terminam de ser removidos, depois de reiniciar o PC.
- **Otimizar Serviços** com preset seguro.
- **Modo Jogo:** pausa serviços pesados enquanto você joga e retoma depois.
- Desativação de **Game DVR e Game Bar**.
- **Recursos opcionais**, um por vez, com confirmação. Ficam fora do **A – Aplicar tudo** e dos perfis, e pedem reinício do PC:
  - **11, Remover Fax e Digitalização:** o app Fax e Scanner do Windows deixa de funcionar.
  - **12, Remover Windows Media Player:** remove o player clássico.
  - **13, Desativar Hyper-V:** máquinas virtuais do Hyper-V e o Windows Sandbox podem parar de funcionar. Não altera a Plataforma de Máquina Virtual (usada pelo WSL2) nem o `bcdedit`.
  - A reversão (itens **11** a **13**) só restaura o que o ART removeu ou desativou. Reinstalar o Fax ou o Media Player pode exigir internet e o Windows Update ativo.
- Reversão própria (opção **R**), com **A – Reverter tudo** ou item por item. Ela registra de novo apps que ainda existem no disco, mas não reinstala o que já foi removido de vez: para isso, use o ponto de restauração.

---

[← Índice dos menus](README.md) · [Níveis de risco](../niveis-de-risco.md) · [Como reverter](../../help/reverter-alteracoes.md)
