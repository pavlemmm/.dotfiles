# NixOS na više računara

[[start-here|Početna]] · [[current-setup|Trenutni sistem]] · [[branches-and-devices|Git grane]]

## Odluka

Jedan flake za desktop i laptop. Zajedničke opcije održavamo na jednom mestu. Kada se računari razlikuju, razliku zapisujemo uz odgovarajući host.

| Putanja od korena repozitorijuma | Šta pripada ovde |
| --- | --- |
| `nixos/modules/core.nix` | Korisnik, mreža, audio i osnovna grafička podrška |
| `nixos/modules/system.nix` | Nix, održavanje sistema i zajedničke boot opcije |
| `nixos/modules/desktop.nix` | Hyprland, Dux Greeter, portali i desktop servisi |
| `nixos/modules/packages.nix` | Programi i fontovi |
| `nixos/hosts/nix-pc/` | Postojeći desktop i njegov hardver |
| `nixos/hosts/nix-laptop/` | Planirani laptop, njegov hardver i odstupanja |

## Kada koristiti lib.mkDefault

Ako oba računara treba da imaju istu vrednost, dovoljna je obična definicija. Kada host treba da promeni zajedničku vrednost, u argumente zajedničkog modula dodaj `lib` i upotrebi `lib.mkDefault`.

Primer za buduću podelu, ako na laptopu poželiš drugačije ponašanje Bluetooth-a:

```nix
# Zajednički modul
hardware.bluetooth.powerOnBoot = lib.mkDefault false;
```

```nix
# Samo na hostu koji treba da uključi adapter pri pokretanju
hardware.bluetooth.powerOnBoot = true;
```

Za sada ostaje ugašen pri pokretanju. Obična definicija ima prioritet 100, a `mkDefault` 1000. Manji broj pobeđuje. Dve suprotne obične definicije za istu logičku opciju izazivaju konflikt bez obzira na redosled importa.

## Kada laptop bude spreman

- [ ] Proveri hostname, boot režim i diskove. Sačuvaj laptopov `hardware-configuration.nix` i postojeći `system.stateVersion`.
- [ ] Dodaj host u `nixos/hosts/` i uvezi zajedničke module. Proveri suspend, zatvaranje poklopca i upravljanje baterijom.
- [ ] Registruj host u `nixos/flake.nix` uz `nix-pc`. Ime mora odgovarati hostname-u da bi alias `ns` radio.
- [ ] Dodaj nove Nix fajlove u Git da ih flake vidi. Iz korena repozitorijuma proveri oba hosta pre aktivacije.
- [ ] Proveri [[hyprland-dux|lokalni raspored monitora]] i otključavanje keyringa na laptopu.

```sh
nix eval --raw ./nixos#nixosConfigurations.nix-pc.config.system.build.toplevel.drvPath
nix eval --raw ./nixos#nixosConfigurations.nix-laptop.config.system.build.toplevel.drvPath
```

Druga komanda važi tek kada je laptop registrovan. Evaluacija proverava konfiguraciju, a pokretanje i suspend proveri na samom uređaju.
