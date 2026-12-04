#!/usr/bin/env bash

set -euo pipefail

font_dir="/usr/local/share/fonts/jetbrains-nerd"

install_jetbrains_nerd_font() {
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT

  curl -fL --retry 3 -o "$tmp/JetBrainsMono.zip" "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip"

  unzip -q "$tmp/JetBrainsMono.zip" -d "$tmp"

  sudo install -d -m 755 "$font_dir"
  sudo install -m 644 "$tmp"/*.ttf "$font_dir/"

  if command -v restorecon >/dev/null 2>&1; then
    sudo restorecon -R "$font_dir"
  fi

  echo "JetBrains Mono Nerd Font installed"
}

cache_fonts() {
  # Refresh the system cache too; it takes precedence over the user cache.
  sudo fc-cache -fv "$font_dir"
  fc-cache -fv

  if ! fc-match -f '%{family}\n' 'JetBrainsMono Nerd Font Mono' | grep -Fq 'JetBrainsMono Nerd Font Mono'; then
    echo "JetBrains Mono Nerd Font is not available after refreshing the font cache" >&2
    return 1
  fi

  echo "Fonts have been successfully cached"
}

# ---------------------------------------------------------------------------
install_jetbrains_nerd_font
cache_fonts
# ---------------------------------------------------------------------------
