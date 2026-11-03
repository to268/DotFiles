#!/usr/bin/env bash

dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP
gsettings set org.gnome.desktop.interface gtk-theme 'Arc-Dark'
gsettings set org.gnome.desktop.interface icon-theme 'Adwaita'
gsettings set org.gnome.desktop.interface cursor-theme 'Adwaita'
gsettings set org.gnome.desktop.interface font-name 'IntoneMonoNerdFontPropo'

/usr/lib/xdg-desktop-portal-hyprland &
/usr/lib/xdg-desktop-portal-gtk &
/usr/lib/xdg-desktop-portal &

hyprpaper &
dunst &
mpd &
eww daemon && eww open bar0 &

# Audio
pipewire &
pipewire-pulse &
wireplumber &

# CPU optimizations
doas intel-undervolt daemon &
#doas powertop --auto-tune &

# Home IPv6 Assigment
doas ip -6 addr add 2a02:8428:4e93:fb01::5/64 dev eth0
doas ip -6 route add default via 2a02:8428:4e93:fb01::1 dev eth0

# Misc
fcitx5 -d &
#espanso daemon &
