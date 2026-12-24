# Trenutni sistem

[[start-here|Početna]] · [[nixos-hosts|Plan za laptop]] · [[hyprland-dux|Hyprland i Dux]]

## Desktop · nix-pc

Na grani `main` flake definiše jedan host, `nix-pc`. Dux Greeter pokreće Hyprland. XWayland ostaje dostupan za starije aplikacije.

| Aktivna putanja | Odredište u repozitorijumu |
| --- | --- |
| `/etc/nixos` | `nixos/` |
| `~/.config/hypr` | `HOME/.config/hypr/` |
| `~/.config/dms` | `HOME/.config/dms/` |

Zbog ovih linkova preuzimanje izmena može odmah promeniti konfiguraciju aktivne sesije. Pre toga proveri [[branches-and-devices|lokalne izmene]].

## Ažuriranje sistema

| Zsh komanda | Efekat |
| --- | --- |
| `ns` | Gradi i aktivira konfiguraciju za trenutni hostname sa postojećim `flake.lock`. |
| `nf` | Ažurira ulaze u `flake.lock`. Sistem ostaje nepromenjen do rebuilda. |
| `nixup` | Pokreće `nf`, a zatim `ns` ako je ažuriranje uspelo. |

Kada testiraš promenu konfiguracije, prvo koristi `ns`. Tako možeš lakše da utvrdiš da li problem dolazi od izmene ili od nove verzije paketa.

## Šta Dux koristi

Podešavanja ispod su u `nixos/modules/desktop.nix`. Posle rebuilda proveri aktivne servise ako neka kontrola nedostaje.

- **Bluetooth** koristi BlueZ. `powerOnBoot = false` ostavlja uključivanje adaptera korisniku.
- **Profili napajanja** dolaze iz `power-profiles-daemon`. UPower daje podatke o baterijama koje sistem otkrije.
- **Diskovi i telefoni** koriste UDisks2 za montiranje diskova i GVFS za GIO lokacije, uključujući MTP i mrežne foldere. GVFS i fwupd već uključuju UDisks2.
- **GNOME Keyring** je eksplicitno uključen. Ako se posle prijave ponovo traži lozinka, proveri otključavanje keyringa kroz greetd i PAM.

GNOME je ranije uključivao deo ovih servisa. Zadržavamo pojedinačne servise kako bi radili i bez cele GNOME sesije.
