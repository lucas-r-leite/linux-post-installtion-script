#!/usr/bin/env bash
set -e

echo "### Enabling multilib (required for many codecs & Steam) ###"
sudo pacman -Syu --noconfirm

echo "### Installing base system essentials ###"
sudo pacman -S --needed --noconfirm \
    base-devel \
    git \
    curl \
    wget \
    unzip \
    zip \
    neovim \
    tmux \
    alacritty \
    chromium

echo "### Installing Wayland + Hyprland stack ###"
sudo pacman -S --needed --noconfirm \
    hyprland \
    hyprlock \
    hypridle \
    hyprpaper \
    waybar \
    wofi \
    wl-clipboard \
    grim \
    slurp \
    xdg-desktop-portal-hyprland \
    xdg-desktop-portal \
    pipewire \
    pipewire-alsa \
    pipewire-pulse \
    pipewire-jack \
    wireplumber

echo "### Installing media codecs (Arch does NOT ship these by default) ###"
sudo pacman -S --needed --noconfirm \
    ffmpeg \
    gst-libav \
    gst-plugins-base \
    gst-plugins-good \
    gst-plugins-bad \
    gst-plugins-ugly \
    libdvdcss \
    libdvdnav \
    libdvdread \
    lame \
    flac \
    opus \
    x264 \
    x265

echo "### Installing fonts ###"
sudo pacman -S --needed --noconfirm \
    ttf-dejavu \
    ttf-liberation \
    noto-fonts \
    noto-fonts-emoji \
    ttf-jetbrains-mono

echo "### Installing Flatpak ###"
sudo pacman -S --needed --noconfirm flatpak
sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

echo "### Installing Flatpak apps ###"
flatpak install -y flathub \
    io.gitlab.librewolf-community \
    app.zen_browser.zen \
    com.discordapp.Discord \
    com.stremio.Stremio \
    org.gimp.GIMP \
    org.kde.kdenlive \
    org.localsend.localsend_app

echo "### Installing yay (AUR helper) ###"
cd /tmp
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si --noconfirm

echo "### Installing AUR essentials ###"
yay -S --needed --noconfirm \
    superfile \
    ttf-symbola

echo "### Enabling PipeWire services ###"
systemctl --user enable pipewire pipewire-pulse wireplumber
systemctl --user start pipewire pipewire-pulse wireplumber

echo "### Arch post-install complete. Reboot recommended. ###"
