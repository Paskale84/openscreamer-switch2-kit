# OpenScreamer per Nintendo Switch 2

Patch e script per compilare [OpenScreamer](https://github.com/ItsDanik/openscreamer) (Screamer e Screamer 2)
come homebrew per Switch 2 con kaiHEN. Compilato e provato su console.

Il repository **non contiene giochi, dati di gioco né binari**: servono i file della tua copia originale.

## Compilare (Linux o WSL, con git e Docker)

    bash build.sh

Se Docker richiede i permessi: `sudo bash build.sh`. Il risultato è `out/openscreamer.nro`.

## Scheda SD

    /switch/openscreamer/openscreamer.nro
    /switch/openscreamer/screamer/     (DATA, GFX)
    /switch/openscreamer/screamer2/    (DATA, GFX, music facoltativa)

Basta anche uno solo dei due giochi. Avvio da hbmenu. Log: `/switch/openscreamer/openscreamer.log`

## Note

- Uscita video a 1080p con filtro `linear`; nel gioco conviene scegliere la risoluzione 640x400.
- Su ARM64 parte dei calcoli di Screamer 2 usa una precisione diversa dall'originale.

## Avvertenze

Usare una console modificata può portare al ban online e gli homebrew possono danneggiarla.
Tutto a tuo rischio, senza alcuna garanzia. Progetto non affiliato a Nintendo né ai titolari dei giochi.

## Ringraziamenti

- [ItsDanik](https://github.com/ItsDanik/openscreamer): OpenScreamer
- [ouncebrew](https://github.com/ouncebrew): kaiHEN, libounce, ounce-devkit, OunceVK
- [devkitPro](https://devkitpro.org) e [switchbrew](https://github.com/switchbrew/libnx): devkitA64 e libnx
- [SDL](https://libsdl.org) e [Mesa](https://mesa3d.org)
- **Claude** (Anthropic): ha scritto l'adattamento per Switch 2 e gli script; compilazione e prove su console sono dell'autore del repository

## Licenza

GPL-3.0 (vedi `LICENSE`), come OpenScreamer.
