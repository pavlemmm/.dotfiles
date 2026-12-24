# Hyprland i Dux

[[start-here|Početna]] · [[current-setup|Desktop servisi]]

## Gde se šta menja

Putanje su relativne u odnosu na `HOME/.config/hypr/`.

| Fajl | Namena |
| --- | --- |
| `hyprland.lua` | Učitavanje modula i Dux pravila za monitore |
| `modules/binds.lua` | Prečice i gestovi |
| `actions/` | Lua funkcije za fokus, Dux IPC i premeštanje taba |
| `modules/workspaces.lua` | Scrolling layout i širine kolona |
| `modules/animations.lua` | Vertikalni prelazi i pomeranje prozora |
| `modules/outputs.lua` | Opšte pravilo za monitore |
| `dms/outputs.lua` | Lokalna pravila koja generiše Dux |

## Grupe i kolone

| Prečica | Radnja |
| --- | --- |
| Win + O | Dux Overview |
| Win + Tab | Grupisanje fokusirane kolone sa više redova ili celog workspace-a iz samostalnog prozora. Ponovni pritisak razgrupiše tabove |
| Win + J / K | Prethodni / sledeći tab u grupi, inače red ispod / iznad |
| Win + H / L | Fokus levo ili desno izvan grupe |
| Win + [ ili Win + ] | Pomeri prozor levo ili desno, uz ulazak u grupu ili izlazak iz nje |
| Win + D / F | Sledeći ili prethodni workspace |
| Win + Shift + D / F | Izdvoji aktivni tab i pređi sa njim na susedni workspace |
| Win + Shift + H / J / K / L | Pomeri floating prozor za 80 px ili pomeri kolonu levo/desno i red dole/gore |
| Win + Plus / Minus | Promeni širinu kolone kroz 33%, 50% i 67% ili širinu floating prozora za 80 px |
| Win + Shift + Plus / Minus | Promeni visinu floating prozora ili aktivnog reda u koloni sa više prozora |

Plus označava taster `=` / `+`. Drži taster za ponavljanje promena u pikselima. Širina kolone prelazi za jedan korak po pritisku.

**Win + Tab** radi iz tiled prozora van fullscreen i maximized režima. Ako je u fokusiranoj koloni više redova, spaja samo njih. U grupisanoj koloni isti taster vraća svaki tab u zaseban red. Ako je fokus na samostalnom prozoru, spaja sve tiled prozore workspace-a sleva nadesno, uključujući one van ekrana. Floating prozore preskače.

Za grupu celog workspace-a `actions/column_group.lua` pamti raspored redova i postojeće grupe dok se ne promeni sastav ili redosled tabova. Ako se promene, svaki tab dobija svoju kolonu. Tačne širine i visine se ne čuvaju. Posle ponovnog učitavanja konfiguracije gubi se podatak o poreklu grupe pa se postojeće grupe otvaraju kao redovi jedne kolone.

Veličina naslova tabova podešava se u `modules/looks.lua` u bloku `group.groupbar`. Za veći tekst probaj `font_size = 11` i `height = 20`. Opcija `indicator_height` menja debljinu indikatora.

### Povratak na prethodne prečice

Commit `0fb0d18` čuva stanje u kojem Win + Tab grupiše samo kolonu. Za povratak iz korena repozitorijuma, ako nema kasnijih izmena koje želiš da sačuvaš u ova dva fajla, pokreni

```sh
git restore --source=0fb0d18 -- HOME/.config/hypr/actions/column_group.lua HOME/.config/hypr/modules/binds.lua
hyprctl reload
```

Za pregled workspace-ova koristi se Dux preko prečice Win + O.

## Prva prijava na drugom računaru

1. Proveri linkove iz [[current-setup|trenutnog sistema]]. Posle povezivanja Dux konfiguracije pokreni `dms plugins restore` za dodatke iz zaključane liste.
2. Proveri da li postoji `~/.config/hypr/dms/outputs.lua`. Git ga ignoriše, a glavni config ga trenutno učitava bezuslovno. Ako nedostaje, proveri Dux Display Settings i generiši lokalna pravila.
3. Pokreni `hyprctl monitors` i proveri rezoluciju, frekvenciju i nazive izlaza. Stara beleška za Inspiron pominje preslikavanje `eDP-1` na `HDMI-A-1`. Potvrdi nazive na laptopu pre primene.
4. Proveri `hyprctl configerrors`. Ako je nov Lua fajl nastao posle automatskog učitavanja konfiguracije, pokreni `hyprctl reload` i ponovi proveru.

Dux upisuje promene u `HOME/.config/dms/settings.json`. Pregledaj diff pre commita jer deo podešavanja može da važi samo za taj računar.
