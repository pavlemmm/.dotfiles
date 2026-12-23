#!/usr/bin/env bash

set -e

setup_flathub() {
  flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
  echo "Flathub remote added"
}

# ---------------------------------------------------------------------------
setup_flathub
# ---------------------------------------------------------------------------

## INSTALLATION EXAMPLE
install_discord() {
  flatpak install flathub com.discordapp.Discord
  echo "Discord installed"
}

# ---------------------------------------------------------------------------
# install_discord
# ---------------------------------------------------------------------------
