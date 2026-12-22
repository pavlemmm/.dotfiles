#!/usr/bin/env bash
set -euo pipefail

HOST="${1:-$(hostname)}"
SRC="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../nixos" && pwd -P)"
DST="/etc/nixos"

if [[ ! "$HOST" =~ ^[[:alnum:]][[:alnum:]_-]*$ ]]; then
  printf 'Invalid NixOS host name: %s\n' "$HOST" >&2
  exit 1
fi

if ! nix eval --raw "$SRC#nixosConfigurations.$HOST.config.networking.hostName" >/dev/null; then
  printf 'Could not evaluate NixOS host %s in %s.\n' "$HOST" "$SRC" >&2
  exit 1
fi

if [[ -L "$DST" && "$(readlink -f -- "$DST")" == "$SRC" ]]; then
  printf 'Already linked: %s -> %s\n' "$DST" "$SRC"
else
  backup=""
  if [[ -e "$DST" || -L "$DST" ]]; then
    backup_dir="$(sudo mktemp -d -- "$DST.backup.XXXXXXXX")"
    backup="$backup_dir/nixos"
    sudo mv -T -- "$DST" "$backup"
    printf 'Previous configuration saved at %s\n' "$backup"
  fi

  if ! sudo ln -sT -- "$SRC" "$DST"; then
    if [[ -n "$backup" ]]; then
      if sudo mv -nT -- "$backup" "$DST" &&
         ! sudo test -e "$backup" && ! sudo test -L "$backup"; then
        printf 'Restored the previous configuration at %s.\n' "$DST" >&2
      else
        printf 'The previous configuration is still at %s.\n' "$backup" >&2
      fi
    fi
    exit 1
  fi
  printf 'Linked %s -> %s\n' "$DST" "$SRC"
fi

printf 'Rebuild with sudo nixos-rebuild switch --flake %s#%s\n' "$DST" "$HOST"
