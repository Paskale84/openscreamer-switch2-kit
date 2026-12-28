# OpenScreamer for Nintendo Switch 2

Patch and scripts to build [OpenScreamer](https://github.com/ItsDanik/openscreamer) (Screamer and Screamer 2)
as Switch 2 homebrew for kaiHEN. Built and tested on real hardware.

This repository **contains no games, game data or binaries**: you need the files from your own original copy.

## Building (Linux or WSL, with git and Docker)

    bash build.sh

If Docker requires root: `sudo bash build.sh`. The result is `out/openscreamer.nro`.

## SD card

    /switch/openscreamer/openscreamer.nro
    /switch/openscreamer/screamer/     (DATA, GFX)
    /switch/openscreamer/screamer2/    (DATA, GFX, optional music)

Either game alone is enough. Launch from hbmenu. Log file: `/switch/openscreamer/openscreamer.log`

## Vibration fix (Screamer 2)

The player's car no longer shakes at speed. It is now placed relative to the camera (floating point was
too coarse far from the middle of the map), and the movement of the body on its springs is smoothed for
display only; the game's physics is unchanged. If you built an earlier version of this kit, delete the
`work/` folder before building again.

## Notes

- Video output is 1080p with `linear` filtering; selecting the 640x400 resolution in game is recommended.
- On ARM64, some Screamer 2 calculations use a different precision from the original.

## Warning

Using a modified console can get you banned online, and homebrew can damage it.
Use at your own risk, with no warranty. Not affiliated with Nintendo or the game rights holders.

## Credits

- [ItsDanik](https://github.com/ItsDanik/openscreamer): OpenScreamer
- [ouncebrew](https://github.com/ouncebrew): kaiHEN, libounce, ounce-devkit, OunceVK
- [devkitPro](https://devkitpro.org) and [switchbrew](https://github.com/switchbrew/libnx): devkitA64 and libnx
- [SDL](https://libsdl.org) and [Mesa](https://mesa3d.org)
- **Claude** (Anthropic): wrote the Switch 2 adaptation and the scripts; building and console testing were done by the repository author

## License

GPL-3.0 (see `LICENSE`), same as OpenScreamer.
