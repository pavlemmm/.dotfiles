# Git grane i uređaji

[[start-here|Početna]] · [[nixos-hosts|NixOS na više računara]]

Za sve računare koristimo jednu granu, `main`, koja prati `origin/main`. Nastavlja istoriju grane `workstation`. Grana `laptop` je obrisana bez spajanja.

## Sinhronizacija

Prvo proveri lokalne izmene, posebno podešavanja koja Dux upisuje kroz interfejs.

```sh
git status --short --branch
git diff
```

Kada si na grani `main` i radno stablo je čisto, preuzmi objavljene izmene sa `git pull --ff-only`.

## Laptop

Konfiguraciju laptopa ćemo pripremiti zasebno u okviru iste grane. [[nixos-hosts|Plan za zajednički flake]] je predlog za kasnije. Pre aktivacije na laptopu proveri njegov hardver i lokalna pravila monitora.
