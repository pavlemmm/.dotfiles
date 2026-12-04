#!/usr/bin/env bash

set -euo pipefail

install_oh_my_posh() {
  curl -s https://ohmyposh.dev/install.sh | bash -s
  echo "Oh-my-posh installed"
}

# --------------------------------------------------------------------------------------
install_oh_my_posh
# --------------------------------------------------------------------------------------
