# Current setup

## NixOS and symlinks

- The existing NixOS flake has one host, `nix-pc`, whose hardware and suspend settings are for the Inspiron laptop. The workstation's NixOS host and hardware settings still need to be identified on that machine. Check those before rebuilding it with this repo.
- On the laptop, `/etc/nixos` links to the repository's `nixos` directory. The active Hyprland and Dux config directories link into `HOME/.config` in the same checkout. Switching branches can affect files read by the running session.
- Keep GNOME Keyring. The current Niri module supplies it. When Niri is removed, explicitly enable `services.gnome.gnome-keyring.enable` and verify unlock with greetd.

## Hyprland and Dux

- The laptop-specific Hyprland setting is `HDMI-A-1` mirroring `eDP-1`. Its source is `HOME/.config/hypr/modules/outputs.lua`. Check the actual output names on each machine before changing monitor rules.
- The laptop also had uncommitted Dux-generated Hyprland configuration while this branch split was set up. If the mirror fails, inspect whether the active `hyprland.lua` also loads `dms.outputs` after the manual monitor rules. Dux can write its own rules for the same connector.
- On a new machine, run `dms plugins restore` after linking the Dux config. Git tracks the plugin lockfile and the settings. Dux keeps its installed plugin checkouts and first-run markers locally.
- The Dux shell uses `HOME/.config/dms/settings.json` through the directory symlink. UI changes can appear as Git diffs. Review them before committing and keep workstation-specific preferences off the laptop unless they are meant to be shared.
- The branch split is a trial. Existing local changes to Hyprland, Dux, Niri, Sway, NixOS, and the linking script were already present. Check `git status` on the laptop to see what is still local before assuming another clone has it.
