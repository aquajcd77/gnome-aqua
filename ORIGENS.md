# Origens

Montagem local de 2026-12-30. Fontes consultadas:

- Receitas `edit_aquajc_gnome_20261227.py` e `edit_aquajc_gnome_20261228.py`
  (repo anterior `aquajcd77-repo/receitas/arch-gnome/`) — caminhos e
  configs reais aplicados ao rootfs.
- `aquajcd77-repo/docs/estado-e-regras.md` (estado/regras, 2026-12-29).
- Status da build GNOME mais recente, `rebuild-aqua-gnome-2026-12-30-status.md`
  (dock Dash2Dock/Lixo, Modo Tor, áreas de trabalho, pt-PT, Bluetooth,
  wallpapers; prova QEMU e lacunas).
- Scripts de trabalho de 2026-12-29/30 (`edit_aqua_gnome_20261229.py`,
  `edit_tor_icon.py`) e o rootfs final dessa build
  (`iso/rootfs-gnome-final/`), de onde os ficheiros pequenos de
  config/skel abaixo foram **extraídos verbatim**. O rootfs inteiro,
  binários e assets não foram copiados.

## Extraído verbatim do rootfs da build 2026-12-30

| Ficheiro | Corroboração |
|---|---|
| `skel/etc/dconf/db/local.d/00-dock` | Dash2Dock zoom/vidro + Blur my Shell; status 2026-12-30 (dock com Lixo) |
| `skel/etc/dconf/db/local.d/01-shell-favorites` | Receita 2026-12-27 (Software + Octopi nos favoritos, sem atalho de assistente); receita 2026-12-29 (sem Epiphany, com Firefox) |
| `skel/etc/dconf/db/local.d/02-aqua-interface` | Receita 2026-12-28 (default de wallpaper no system-db, sem locks); default atual «Ano Novo 2027» conforme status 2026-12-30 |
| `skel/etc/dconf/db/local.d/04-aqua-globalmenu` | Status 2026-12-30: `hide-overview-button=false`, `keep-activities-left=true`, emblema Aqua, «Ficheiros» |
| `skel/etc/dconf/db/gdm.d/00-background` | Receita 2026-12-27 (fundo GDM via dconf) + 2026-12-29 (`login-aqua-simples.jpg`, login só «Aqua») |
| `skel/etc/dconf/profile/user`, `skel/etc/dconf/profile/gdm` | Perfis que ligam user-db/system-db local e gdm |
| `skel/etc/skel/.config/octopi/octopi.conf` | Receita 2026-12-27: `[General] Aur_Tool_Name=yay` (yay ligado por omissão) |
| `skel/etc/skel/.config/gtk-3.0/settings.ini`, `gtk-4.0/settings.ini` | Tema WhiteSur, semáforo à esquerda, `appmenu-gtk-module` (menu global) |
| `skel/etc/skel/Desktop/aqua-install.desktop` | Atalho do instalador no ambiente de trabalho (ver divergência abaixo) |
| `skel/etc/locale.conf`, `skel/etc/vconsole.conf` | pt-PT / `pt-latin1`; receita 2026-12-27 verifica `pt_PT` em `locale.conf` |
| `skel/etc/X11/xorg.conf.d/00-keyboard.conf` | Teclado `pt` (pc105) de origem |
| `skel/etc/NetworkManager/conf.d/10-aqua-dns-google.conf` | Receita 2026-12-27 verifica `8.8.8.8` neste ficheiro (DNS Google IPv4+IPv6) |
| `skel/etc/xdg/autostart/aqua-theme.desktop` | Arranca `aqua-theme.sh` na sessão GNOME |
| `skel/etc/xdg/autostart/aqua-ollama-primeiro-arranque.desktop` | Helper do Ollama (janela −30% verificada nas receitas 2026-12-27/28) |
| `skel/etc/xdg/autostart/octopi-notifier.desktop` | Octopi Notifier na barra superior |
| `skel/usr/share/applications/aqua-dock-settings.desktop` | «Ajustes da Dock» nas Aplicações |
| `skel/usr/share/applications/aqua-ollama.desktop` | Entrada Ollama (favorito da dock) |
| `skel/usr/share/applications/aqua-tor-modo.desktop` | Status/`edit_tor_icon.py` 2026-12-30: `Icon=aqua-tor-modo`, Keywords Tor/Privacidade/Onion, nas Aplicações e fora da dock |
| `skel/usr/local/bin/aqua-theme.sh` | Receita 2026-12-28 (sem escritas de wallpaper) + 2026-12-29 (emblema, «Ficheiros») + status 2026-12-30 (pontos de áreas); ativa extensões instaladas e aplica tema/semáforo/teclado pt |
| `skel/usr/local/bin/aqua-lixo-propriedades` | Status 2026-12-30: helper do menu Lixo > Propriedades |

## Reconstruído (não extraído)

- `README.md`, este `ORIGENS.md`, `.gitignore` — escritos na montagem.
- `packages-gnome.x86_64` — lista curada a partir dos pacotes presentes
  no rootfs da build (base de dados pacman local) e das receitas/docs;
  nomes incertos ou fora do âmbito do desktop estão comentados.
- Instruções de aplicação no README (`cp -a skel/.` + `dconf update`) —
  procedimento reconstruído; a nota de recompilar as bases dconf vem do
  script de 2026-12-29.

## Omitido de propósito

- **Atalho do Modo Tor no ambiente de trabalho**
  (`etc/skel/Desktop/aqua-tor-modo.desktop` existia na build): a fila da
  próxima revisão GNOME (2026-12-30) manda removê-lo e manter o Modo Tor
  nas Aplicações — o skel aqui já reflete isso.
- `etc/dconf/db/local.d/03-aqua-privacy` (sem montagem automática) e as
  ferramentas da variante de privacidade: fora do âmbito deste repo.
- Seed do Flathub em `etc/skel/.local/share/flatpak/` e
  `var/lib/flatpak/`: dezenas de MB de appstream/ícones gerados; o
  mecanismo (remote `flathub` ligado de origem, seed system+user) está
  descrito na receita 2026-12-27 — ver TODO.
- Assets binários: ícone/emblema Aqua, imagem de login, wallpapers e
  coleção (`usr/share/gnome-background-properties/aqua.xml`), ícone do
  Modo Tor. Pertencem a um repo de assets/build, não a este.
- ISO, rootfs, dados pessoais, links de descarga, conteúdo das variantes
  Privacy/Security e do guzzinit.

## Divergências encontradas (não corrigidas em silêncio)

- `aqua-install.desktop` do skel ainda diz «Instalar o Aqua Linux»,
  enquanto as receitas renomeiam `aqua-installer.desktop` (outro ficheiro)
  para o nome da linha. TODO: alinhar nome visível com a regra atual
  (login/ícone só «Aqua») e confirmar qual dos dois atalhos fica.
- Comentário em `aqua-theme.sh` diz que o default é «Onda 2026-12-29»,
  mas o `02-aqua-interface` atual aponta para «Ano Novo 2027» (status
  2026-12-30 confirma). Comentário desatualizado; comportamento correto.
- `IMAGE_VERSION` da build ficou em `2026.12.29` apesar da correção de
  2026-12-30. Não versionado aqui (identidade da imagem é da build).

## TODO nomeados (não inventados)

- TODO assets: ícone/emblema Aqua, `login-aqua-simples.jpg`, wallpapers
  (incl. «Ano Novo 2027» e Exclusivo 1–4) + `aqua.xml`, ícone
  `aqua-tor-modo` — referenciados pelas configs, ausentes deste repo.
- TODO helpers em falta referenciados por entradas `.desktop`:
  `/usr/local/bin/aqua-ollama-primeiro-arranque`,
  `/usr/local/bin/aqua-tor-modo` (+ helper), `aqua-welcome`, `aqua-info`,
  scripts de firstboot/limpeza do instalador.
- TODO patches de extensões aplicados na build e ainda não extraídos
  como patches: menu do Lixo na Dash2Dock (`services.js`/`dockItems.js`),
  tradução pt-PT do menu do DING, menus pt-PT do globalmenu
  (`menuModel.js`/`menuManager.js`/`systemMenu.js`).
- TODO origem das extensões Dash2Dock Animated e Global Menu: presentes
  no rootfs mas sem pacote pacman correspondente identificado
  (instalação manual/AUR por confirmar) — ver comentários em
  `packages-gnome.x86_64`. O `aqua-theme.sh` também refere
  `caffeine@patapon.info`, que não estava instalado na build.
- TODO Flathub: reproduzir «remote ligado de origem» sem copiar o seed
  gerado (ex.: `flatpak remote-add --if-not-exists` em firstboot) e
  provar pesquisa/instalação.
- TODO Bluetooth: serviço `enabled` (multi-user + bluetooth.target) e
  `AutoEnable = true` em `/etc/bluetooth/main.conf` verificados na
  build; os symlinks systemd e o `main.conf` completo (upstream) não
  estão versionados — decidir a forma (preset/tmpfiles/patch mínimo).
- TODO `etc/os-release` e branding do instalador: identidade da imagem,
  a decidir onde vive na organização de repos separados.
- TODO decisões pendentes: língua/teclado por omissão (proposta
  inglês/US), Chaotic-AUR, licença do repo.
