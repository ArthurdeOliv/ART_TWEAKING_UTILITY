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
- **14 a 23**, cada uma com confirmação e tentativa de ponto de restauração antes:
  - **14** apps do Windows (inclui Clipchamp, Groove, Mail e Calendário e Whiteboard), **19** Web Experience (Windows 11), **20** apps de terceiros e **21** extensões de mídia. Os apps voltam pela Microsoft Store.
  - **15** parar a atualização automática da Store (pode não ter efeito no Windows Home), **17** Brave e **18** Edge. Revertidas pelo **R**, nos mesmos números.
  - **16** apagar o usuário `default0` (sem volta).
  - **22** remover a Store e **23** remover o Edge (risco alto; o Windows pode bloquear).
  - Todas entram no Exportar/Importar escolhas, e nenhuma entra no **A – Aplicar tudo** nem nos perfis.
- **24 a 26**, com as mesmas regras (fora do **A – Aplicar tudo** e dos perfis, com Exportar/Importar):
  - **24** desativa a telemetria do VS Code (também Insiders e VSCodium) no `settings.json` do usuário, sem mexer no resto do arquivo. Revertida pelo **R**.
  - **25** impede o download e a atualização automática de mapas offline. Revertida pelo **R**.
  - **26** remove os apps do Xbox. Afeta jogos e Game Pass. Os Gaming Services ficam. O **R** tenta reinstalar pela Microsoft Store (precisa do Winget e de internet); o Xbox Console Companion foi descontinuado e pode não voltar.
- Reversão própria (opção **R**), com **A – Reverter tudo** ou item por item. Ela registra de novo apps que ainda existem no disco, mas não reinstala o que já foi removido de vez: para isso, use o ponto de restauração.

---

[← Índice dos menus](README.md) · [Níveis de risco](../niveis-de-risco.md) · [Como reverter](../../help/reverter-alteracoes.md)
