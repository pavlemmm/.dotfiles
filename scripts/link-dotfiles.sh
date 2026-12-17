#!/usr/bin/env bash
set -euo pipefail

DOT="$HOME/.dotfiles"

HOME_DIR="$DOT/HOME"
CFG_DIR="$HOME_DIR/.config"

link() {
  local src="$1" dst="$2"

  mkdir -p "$(dirname "$dst")" # make parent dir if not exists

  if [[ -L "$dst" ]]; then # if symlink already exists, skip
    echo "skip: symlink exists: $dst"
    return 0
  elif [[ -e "$dst" ]]; then # if dir exists and not a symlink, backup
    echo "backup: $dst -> ${dst}.bak"
    mv "$dst" "${dst}.bak"
  fi

  ln -s "$src" "$dst"
  echo "linked: $dst -> $src"
}

# ~/.config/<name>
link_cfg() {
  local name="$1"
  link "$CFG_DIR/$name" "$HOME/.config/$name"
}

# $HOME/<file>
link_home() {
  local name="$1"
  link "$HOME_DIR/$name" "$HOME/$name"
}

link_manual() {
  ## ~/*
  link_home ".zshrc"

  ## ~/.config/*
  link_cfg niri
  # link_cfg sway
  # link_cfg hypr
  # link_cfg hyprun

  link_cfg dms
  link_cfg dfiles
  # link_cfg noctalia
  # link_cfg dconf
  
  link_cfg nvim
  # link_cfg zed

  link_cfg git
  link_cfg gh
  # link_cfg tmux
  link_cfg yazi
  link_cfg oh-my-posh
  
  link_cfg wezterm
  # link_cfg alacritty
  # link_cfg ghostty

  echo "Dotfiles linked manually"
}

link_stow() {
  (
    cd "$DOT"
    stow -t "$HOME" HOME
  )
  echo "Dotfiles linked with stow"
}

# ------------------------------------------------
# link_stow
link_manual
# ------------------------------------------------
