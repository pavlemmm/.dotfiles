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
| Win + Tab | Spoji redove fokusirane kolone u tabove ili vrati tabove u redove |
| Win + J / K | Sledeći ili prethodni tab, inače red ispod ili iznad |
| Win + H / L | Fokus levo ili desno izvan grupe |
| Win + [ ili Win + ] | Pomeri prozor levo ili desno, uz ulazak u grupu ili izlazak iz nje |
| Win + D / F | Sledeći ili prethodni workspace |
| Win + Shift + D / F | Izdvoji aktivni tab i pređi sa njim na susedni workspace |
| Win + Shift + H / J / K / L | Pomeri floating prozor za 80 px ili pomeri kolonu levo/desno i red dole/gore |
| Win + Plus / Minus | Promeni širinu kolone kroz 33%, 50% i 67% ili širinu floating prozora za 80 px |
| Win + Shift + Plus / Minus | Promeni visinu floating prozora ili aktivnog reda u koloni sa više prozora |

Plus označava taster `=` / `+`. Drži taster za ponavljanje promena u pikselima. Širina kolone prelazi za jedan korak po pritisku.

`actions/column_group.lua` koristi redosled iz `window.layout.column.windows`. Ako kolona već sadrži grupe, Win + Tab spaja njihove tabove u jednu grupu. Pri razgrupisavanju svaki tab dobija svoj red. Ranije podešene visine i granice između starih grupa se ne pamte. Za samostalan prozor ostaje ugrađeni `group.toggle()`.

## HyprExpo kao opcija

Podrazumevani pregled ostaje Dux. Polazni commit pre eksperimenta je `50a79fb`. Pri ranijem učitavanju plugina u aktivnu sesiju Hyprland je prestao da odgovara. Uzrok nije potvrđen.

Na Hyprlandu 0.57.2 je u zasebnoj ugnježdenoj sesiji testiran HyprExpo v0.57.2+1. Prošlo je svih pet testova paketa. Pozivi funkcija za Win + O i tastere 6, 0 i 1 prebacili su test sesiju na workspace 6, 10 i 1. Svaki izbor je vratio uobičajene prečice. Glavna sesija sa stvarnim prozorima nije testirana.

Za scrolling layout u `actions/overview.lua` ostavi `overview_mode = "grid"`. Režim `auto` u testu nije otvorio traženu mrežu. Mreža 5 × 2 koristi apsolutne brojeve 1–10. Opcija `cross_monitor = 1` uključuje i druge monitore, ali isključuje prevlačenje prozora između polja pregleda.

Za uključivanje na desktopu otkomentariši import `../../modules/hyprexpo.nix` u `nixos/hosts/nix-pc/configuration.nix`, pokreni `ns` i ponovo se prijavi. Za povratak na Dux zakomentariši import, ponovi rebuild i prijavu. Posle promene verzije Hyprlanda prvo proveri kompatibilnost u zasebnoj sesiji.

## Prva prijava na drugom računaru

1. Proveri linkove iz [[current-setup|trenutnog sistema]]. Posle povezivanja Dux konfiguracije pokreni `dms plugins restore` za dodatke iz zaključane liste.
2. Proveri da li postoji `~/.config/hypr/dms/outputs.lua`. Git ga ignoriše, a glavni config ga trenutno učitava bezuslovno. Ako nedostaje, proveri Dux Display Settings i generiši lokalna pravila.
3. Pokreni `hyprctl monitors` i proveri rezoluciju, frekvenciju i nazive izlaza. Stara beleška za Inspiron pominje preslikavanje `eDP-1` na `HDMI-A-1`. Potvrdi nazive na laptopu pre primene.
4. Proveri `hyprctl configerrors`. Ako je nov Lua fajl nastao posle automatskog učitavanja konfiguracije, pokreni `hyprctl reload` i ponovi proveru.

Dux upisuje promene u `HOME/.config/dms/settings.json`. Pregledaj diff pre commita jer deo podešavanja može da važi samo za taj računar.
