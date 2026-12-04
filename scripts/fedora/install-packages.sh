#!/usr/bin/env bash

set -e

enable_copr() {
  sudo dnf -y copr enable lihaohong/yazi
  sudo dnf -y copr enable wezfurlong/wezterm-nightly
}

install_dnf_packages() {
  dnf_packages=(
    # Terminal
    zsh eza zoxide man tldr fzf yazi wl-clipboard

    # Development Tools
    neovim zed codex

    # Compilers/Interpreters
    nodejs
    
    # Apps
    transmission wezterm
    
    # Gnome
    gnome-tweaks gnome-extensions-app

    # WM
    sway noctalia # cliphist grim slurp libnotify playerctl

    # Fonts
  )

  sudo dnf -y upgrade
  sudo dnf -y install "${dnf_packages[@]}" --skip-unavailable

  echo "Fedora packages installed"
}

# ---------------------------------------------------------------------
enable_copr
install_dnf_packages
# ---------------------------------------------------------------------
