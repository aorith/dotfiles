# vim: ft=bash

create_link "${PWD}/src/zellij" "$HOME/.config/zellij"

case $OSTYPE in
darwin*)
    # Move app menu items off Cmd+H/W/M/N (to Cmd+Opt+Ctrl+Shift+key) so the keys reach Zellij; applies on app restart
    defaults write dev.zellij.Zellij NSUserKeyEquivalents -dict \
        "Hide Zellij" '@~^$h' \
        "Close Window" '@~^$w' \
        "Minimize" '@~^$m' \
        "New Window" '@~^$n'
    ;;
linux*)
    command -v gsettings >/dev/null || exit 0
    while read -r schema key value; do
        gsettings get "$schema" "$key" &>/dev/null || continue
        gsettings set "$schema" "$key" "$value"
    done <<'EOF'
org.gnome.shell.keybindings switch-to-application-1 []
org.gnome.shell.keybindings switch-to-application-2 []
org.gnome.shell.keybindings switch-to-application-3 []
org.gnome.shell.keybindings switch-to-application-4 []
org.gnome.shell.keybindings switch-to-application-5 []
org.gnome.shell.keybindings switch-to-application-6 []
org.gnome.shell.keybindings switch-to-application-7 []
org.gnome.shell.keybindings switch-to-application-8 []
org.gnome.shell.keybindings switch-to-application-9 []
org.gnome.shell.keybindings toggle-message-tray ['<Super>v']
org.gnome.shell.keybindings focus-active-notification []
org.gnome.shell.keybindings toggle-quick-settings []
org.gnome.shell.keybindings toggle-overview []
org.gnome.desktop.wm.keybindings minimize []
org.gnome.desktop.wm.keybindings maximize []
org.gnome.desktop.wm.keybindings unmaximize ['<Alt>F5']
org.gnome.mutter.keybindings toggle-tiled-left []
org.gnome.mutter.keybindings toggle-tiled-right []
org.gnome.mutter.keybindings switch-monitor ['XF86Display']
org.gnome.settings-daemon.plugins.media-keys screensaver []
EOF
    ;;
*) ;;
esac
