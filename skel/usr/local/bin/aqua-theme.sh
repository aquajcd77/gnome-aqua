#!/usr/bin/env bash
# Aqua Linux — aplica o visual "estilo macOS" na sessão do usuário.
# Executado automaticamente no login (ver /etc/xdg/autostart/aqua-theme.desktop).
# É seguro rodar de novo: todas as chaves são sobrescritas de forma idempotente.

set -u

have_theme() { [ -d "/usr/share/themes/$1" ]; }
have_icons() { [ -d "/usr/share/icons/$1" ]; }

pick_theme() {
    for t in "$@"; do
        have_theme "$t" && { printf '%s' "$t"; return; }
    done
    printf 'Adwaita'
}

pick_icons() {
    for t in "$@"; do
        have_icons "$t" && { printf '%s' "$t"; return; }
    done
    printf 'Adwaita'
}

GTK_THEME=$(pick_theme WhiteSur-Light WhiteSur adw-gtk3 Adwaita)
SHELL_THEME=""
for t in WhiteSur-Light WhiteSur WhiteSur-Dark; do
    [ -d "/usr/share/themes/$t/gnome-shell" ] && { SHELL_THEME=$t; break; }
done
ICON_THEME=$(pick_icons WhiteSur WhiteSur-light Papirus Adwaita)
CURSOR_THEME=$(pick_icons WhiteSur-cursors Adwaita adwaita)

g() { gsettings set "$@" >/dev/null 2>&1 || true; }

# --- interface ---
g org.gnome.desktop.interface gtk-theme "$GTK_THEME"
g org.gnome.desktop.interface icon-theme "$ICON_THEME"
g org.gnome.desktop.interface cursor-theme "$CURSOR_THEME"
g org.gnome.desktop.interface cursor-size 24
g org.gnome.desktop.interface font-name 'Inter 11'
g org.gnome.desktop.interface document-font-name 'Inter 11'
g org.gnome.desktop.interface monospace-font-name 'Monospace 10'
g org.gnome.desktop.interface color-scheme 'prefer-light'
g org.gnome.desktop.interface clock-show-seconds false
g org.gnome.desktop.interface clock-show-weekday true
g org.gnome.desktop.interface show-battery-percentage true
g org.gnome.desktop.interface text-scaling-factor 1.0
# Canto superior esquerdo = Mission Control, como no macOS.
g org.gnome.desktop.interface enable-hot-corners true
g org.gnome.desktop.interface enable-animations true

# --- janelas: "semáforo" do macOS à esquerda ---
g org.gnome.desktop.wm.preferences button-layout 'close,minimize,maximize:'
g org.gnome.desktop.wm.preferences theme "$GTK_THEME"
g org.gnome.desktop.wm.preferences action-double-click-titlebar 'toggle-maximize'
g org.gnome.desktop.wm.preferences resize-with-right-button true
g org.gnome.mutter center-new-windows true

# --- atalhos: Spotlight e troca de fonte de entrada ---
# Super+Space abre a busca (Spotlight); Ctrl+Space alterna o teclado, como no
# macOS. Sem isso o Super+Space do GNOME trocaria o layout de teclado.
g org.gnome.shell.keybindings toggle-overview "['<Super>space']"
g org.gnome.desktop.wm.keybindings switch-input-source "['<Control>space']"
g org.gnome.desktop.wm.keybindings switch-input-source-backward "['<Control><Shift>space']"

# --- papel de parede ---
# NÃO escrever picture-uri/picture-uri-dark/picture-options/primary-color
# nem screensaver picture-uri aqui: este script corre a cada login e
# sobrescreveria a escolha do utilizador (bug corrigido 2026-12-28).
# O default inicial (Onda 2026-12-29) vem do system-db dconf
# /etc/dconf/db/local.d/02-aqua-interface, sem locks; a escolha do
# utilizador fica no user-db e sobrevive a reboot/login.
g org.gnome.desktop.screensaver lock-enabled false

# --- área de trabalho e layout ---
g org.gnome.desktop.input-sources sources "[('xkb', 'pt')]"
g org.gnome.desktop.calendar show-weekdate true
g org.gnome.desktop.sound event-sounds true
g org.gnome.nautilus.preferences default-folder-viewer 'icon-view'
g org.gnome.nautilus.preferences show-hidden-files false
g org.gnome.nautilus.preferences use-tree-view false

# --- extensões disponíveis (ativa apenas as que estiverem instaladas) ---
EXT_DIR=/usr/share/gnome-shell/extensions
EXT_LIST=""
add_ext() {
    [ -d "$EXT_DIR/$1" ] || return 0
    EXT_LIST="${EXT_LIST:+$EXT_LIST, }'$1'"
}

add_ext "user-theme@gnome-shell-extensions.gcampax.github.com"
add_ext "blur-my-shell@aunetx"
add_ext "appindicatorsupport@rgcjonas.gmail.com"
add_ext "caffeine@patapon.info"
add_ext "globalmenu@ShiroOSL.github.io"
# Ícones na área de trabalho (o atalho do instalador fica em ~/Desktop).
add_ext "ding@rastersoft.com"
# Dock: Dash2Dock Animated (zoom EXPERIMENTAL em GNOME 51, a pedido
# do José) com vidro via Blur my Shell. Dash to Dock fica DESATIVADO
# de propósito: a dock animada substitui-o e os dois sobrepunham-se.
# Se o zoom der problemas:
#   gnome-extensions disable dash2dock-lite@icedman.github.com
add_ext "dash2dock-lite@icedman.github.com"

if [ -n "$EXT_LIST" ]; then
    g org.gnome.shell enabled-extensions "[$EXT_LIST]"
fi
if [ -n "$SHELL_THEME" ]; then
    g org.gnome.shell.extensions.user-theme name "$SHELL_THEME"
fi

# --- desfoque (Blur my Shell) ----------------------------------------------
# Blur atrás da barra superior. O blur da dock vem dos defaults dconf
# (/etc/dconf/db/local.d/00-dock) para os ajustes do utilizador em
# "Ajustes da Dock" sobreviverem ao login — não escrever aqui.
BMS=org.gnome.shell.extensions.blur-my-shell
if [ -d "$EXT_DIR/blur-my-shell@aunetx" ]; then
    g $BMS.panel blur true
fi

# --- menu global (barra de menus do app focado) ---
# A extensão mostra App/File/Edit/View/Go/Window/Help do app em foco na barra
# superior e esconde o botão "Activities", deixando a barra com o menu do
# sistema à esquerda — que é o desenho da barra do macOS.
GM=org.gnome.shell.extensions.globalmenu
g $GM show-indicator true
# Como na release 2026-12-28: pontos de áreas de trabalho (Atividades)
# visíveis no canto esquerdo, antes do emblema Aqua; clique abre a vista
# de áreas/janelas e troca de área.
g $GM hide-overview-button false
g $GM keep-activities-left true
g $GM show-activities-item true
g $GM show-menu-icons false
g $GM logo-icon-name 'aqua-logo'
g $GM logo-custom-icon-path '/usr/share/pixmaps/aqua-emblema.png'
g $GM logo-icon-size 20
g $GM desktop-app-name 'Ficheiros'
g $GM terminal-command 'gnome-terminal'
g $GM show-software-center true
g $GM show-force-quit true

# --- área de trabalho ---
# O GNOME/Ding só abre um .desktop da área de trabalho depois de marcá-lo como
# confiável; sem isso o atalho do instalador pede confirmação ao clicar.
if [ -f "$HOME/Desktop/aqua-install.desktop" ] && command -v gio >/dev/null 2>&1; then
    gio set "$HOME/Desktop/aqua-install.desktop" metadata::trusted true 2>/dev/null || true
fi
# Ding desenha ~/Desktop sobre o papel de parede, como o Finder do macOS.
DING=org.gnome.shell.extensions.ding
if [ -d "$EXT_DIR/ding@rastersoft.com" ]; then
    g $DING show-home false
    g $DING show-trash true
    g $DING show-volumes false
    g $DING icon-size 'small'
    g $DING start-corner 'top-left'
    g $DING keep-aligned true
fi

# --- dock (GNOME) -----------------------------------------------------------
# A dock é a extensão Dash to Dock, ativada acima. Vidro, tamanho e
# comportamento: defaults em /etc/dconf/db/local.d/00-dock, ajustes do
# utilizador no menu de aplicações > "Ajustes da Dock".

exit 0
