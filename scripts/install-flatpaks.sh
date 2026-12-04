#!/usr/bin/env bash

set -e

setup_flathub() {
  flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
  echo "Flathub remote added"
}

install_discord() {
  flatpak install flathub com.discordapp.Discord
  echo "Discord installed"
}

# ---------------------------------------------------------------------------
setup_flathub
# install_discord
# ---------------------------------------------------------------------------
