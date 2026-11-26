#!/bin/bash

CORE=(
  hyprland
  xdg-desktop-portal-hyprland
  xorg-xwayland
  ghostty
  waybar
  wofi
  hyprpaper
  swaync
  libcanberra
  ttf-jetbrains-mono-nerd
)

OPTIONAL=(
  hyprlock hypridle
  wl-clipboard cliphist
  grim slurp
  polkit-gnome
  thunar
)

sudo pacman -S --needed "${CORE[@]}"

sudo pacman -S --needed "${OPTIONAL[@]}"

# Enable audio session manager
systemctl --user enable --now wireplumber.service

# Dunst blocks swaync — disable it
systemctl --user stop dunst.service 2>/dev/null || true
systemctl --user mask dunst.service 2>/dev/null || true
