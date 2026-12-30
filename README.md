# gnome-aqua

Configuração do ambiente **GNOME do Aqua** (base Arch, x86-64), versionada
para a organização Aqua com repositórios separados por ambiente — GNOME
primeiro, conforme o plano acordado a 2026-12-30.

Este repositório guarda **só a configuração do desktop**: defaults dconf,
skel do utilizador, entradas `.desktop`, autostart e a lista de pacotes do
ambiente. Não contém ISO, rootfs, binários, wallpapers/ícones (assets) nem
o instalador. A origem de cada ficheiro está em [`ORIGENS.md`](ORIGENS.md);
o que não foi possível verificar está lá como TODO nomeado, não inventado.

## Estado (2026-12-30)

- Reflete a build Aqua GNOME de 2026-12-30 (a mais recente à data da
  montagem deste repo): dock Dash2Dock com zoom e Lixo, Modo Tor nas
  Aplicações com ícone próprio, pontos de áreas de trabalho no canto
  esquerdo antes do emblema Aqua, menus pt-PT (barra global, Lixo e menu
  do ambiente de trabalho), Bluetooth ativado de origem, coleção de
  wallpapers alargada e wallpaper predefinido «Aqua Ano Novo 2027».
- Prova existente é sobretudo em **QEMU**: login que para e espera (só
  «Aqua»), desktop com dock completa e grelha de Aplicações, pesquisa
  «Modo Tor» com ícone, abertura da janela do Modo Tor, troca de área de
  trabalho pelos pontos, serviço Bluetooth `enabled` (sem adaptador em
  QEMU) e validações estáticas (ícones, `.desktop`, tradução pt-PT,
  XML de wallpapers).
- **Não provado**: hardware real (Ventoy/UEFI/Wi-Fi/touchpad/Bluetooth com
  adaptador), instalação e boot do sistema instalado neste checksum,
  desligar gráfico, ligar/desligar o Modo Tor pela GUI, pesquisa
  Flathub/AUR dentro das apps, tooltip/menu do Lixo na dock capturados
  visualmente, e os wallpapers novos na grelha das Definições.

## Regras que esta configuração reflete

- **pt-PT de origem**: língua (`etc/locale.conf`), teclado
  (`etc/X11/xorg.conf.d/00-keyboard.conf`, dconf `input-sources` = `pt`,
  consola `pt-latin1`) e menus em português desde o primeiro arranque.
  A proposta de inglês/teclado US por omissão está **pendente de decisão**
  — não foi aplicada aqui.
- **Dock de vidro com zoom** (Dash2Dock Animated + Blur my Shell),
  programas fixados nos favoritos, botão Mostrar Aplicações e Lixo na
  dock (`skel/etc/dconf/db/local.d/00-dock`, `01-shell-favorites`).
  Ajustes do utilizador ficam no user-db e sobrevivem ao login.
- **Sem atalho para assistentes de IA** em nenhuma versão — os favoritos
  não o contêm.
- **Octopi com yay ligado por omissão** (`Aur_Tool_Name=yay` no skel) e
  Octopi Notifier em autostart; **Flathub ligado por omissão** (o seed do
  remote não está neste repo — ver TODO em `ORIGENS.md`).
- **Wallpaper muda e persiste**: o default vem do system-db dconf sem
  locks (`02-aqua-interface`) e o autostart `aqua-theme.sh` não escreve
  `picture-uri` — a escolha do utilizador sobrevive a reiniciar.
- **Login só «Aqua»**, que para e espera, com imagem própria diferente do
  wallpaper do desktop (`skel/etc/dconf/db/gdm.d/00-background`; a imagem
  em si é um asset e não está neste repo).
- Botões semáforo à esquerda, tema WhiteSur, fonte Inter, DNS Google
  IPv4+IPv6 em todas as ligações (eficácia IPv6 ainda não provada em
  todos os casos).

## Decisões pendentes (não aplicadas)

- Língua/teclado por omissão (pt-PT atual vs. proposta inglês/US).
- Chaotic-AUR: **não** está configurado nem incluído.
- Licença: **por decidir** — este repo não tem ficheiro `LICENSE`.
- Próxima revisão GNOME: remover o atalho do Modo Tor do ambiente de
  trabalho, mantendo-o nas Aplicações. Por isso o skel aqui já não traz
  esse atalho (ver `ORIGENS.md`).

## Estrutura

```
packages-gnome.x86_64   pacotes do ambiente GNOME (incertos comentados)
skel/                   árvore que espelha a raiz do sistema:
  etc/skel/               ficheiros do utilizador novo (GTK, Octopi, Desktop)
  etc/dconf/              defaults do sistema (dock, favoritos, interface,
                          menu global) e do GDM (fundo do login)
  etc/xdg/autostart/      tema Aqua, Ollama 1.º arranque, Octopi Notifier
  etc/locale.conf, etc/vconsole.conf, etc/X11/, etc/NetworkManager/
  usr/share/applications/ Ajustes da Dock, Ollama, Modo Tor
  usr/local/bin/          aqua-theme.sh, aqua-lixo-propriedades
ORIGENS.md              fonte de cada ficheiro, reconstruções e TODOs
```

## Aplicar (reconstruído — ainda não é um instalador)

Sobre um rootfs Arch com os pacotes de `packages-gnome.x86_64`:

```sh
cp -a skel/. /caminho/do/rootfs/
chroot /caminho/do/rootfs /usr/bin/dconf update
```

Sem os assets (ícone/emblema Aqua, imagem de login, wallpapers, ícone do
Modo Tor), os helpers em falta e os patches de extensões listados em
`ORIGENS.md`, o resultado **não** reproduz a build de 2026-12-30 — é a
base de configuração a partir da qual ela se reconstrói.
