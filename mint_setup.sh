#!/usr/bin/env bash

set -e  # Exit immediately if a command exits with a non-zero status.

echo "### Updating the system ###"
sudo apt update && sudo apt upgrade -y && sudo apt autoremove -y

echo "### Installing Flatpak ###"
sudo apt install flatpak -y

echo "### Configuring Flatpak remote for Flathub ###"
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

echo "### Installing Flatpak packages ###"
flatpak install flathub io.gitlab.librewolf-community -y
flatpak install flathub app.zen_browser.zen -y
flatpak install flathub com.discordapp.Discord -y
flatpak install flathub com.stremio.Stremio -y
flatpak install flathub org.gimp.GIMP -y
flatpak install flathub org.kde.kdenlive -y
flatpak install flathub org.localsend.localsend_app -y

echo "### Installing packages from Mint repositories ###"
sudo apt install chromium git alacritty superfile neovim tmux hyprland hyprlock hyprpaper hypridle wofi waybar -y

echo "### Installation complete! ###"
