#!/bin/bash
set -e

echo "🔹 Actualizando sistema..."
sudo pacman -Syu --noconfirm

echo "🔹 Instalando servidor gráfico y drivers..."
sudo pacman -S --noconfirm \
xorg-server \
xorg-xinit \
mesa \
xf86-video-intel

echo "🔹 Instalando Cinnamon mínimo..."
sudo pacman -S --noconfirm \
cinnamon \
lightdm \
lightdm-gtk-greeter

echo "🔹 Instalando aplicaciones base..."
sudo pacman -S --noconfirm \
dolphin \
alacritty

echo "🔹 Instalando red y bluetooth..."
sudo pacman -S --noconfirm \
networkmanager \
network-manager-applet \
bluez \
bluez-utils \
blueman

echo "🔹 Instalando PipeWire (audio)..."
sudo pacman -S --noconfirm \
pipewire \
pipewire-alsa \
pipewire-pulse \
pipewire-jack \
wireplumber

echo "🔹 Habilitando servicios..."
sudo systemctl enable NetworkManager
sudo systemctl enable bluetooth
sudo systemctl enable lightdm

echo "🔹 Configurando PipeWire para el usuario..."
systemctl --user enable pipewire pipewire-pulse wireplumber

echo "✅ Instalación finalizada"
echo "➡️ Reinicia y selecciona Cinnamon en LightDM"
