#!/bin/bash
# eseguito dentro il container, nella cartella dei sorgenti
set -e
git config --global --add safe.directory '*'
source "$DEVKITPRO/switch2vars.sh"
aarch64-none-elf-cmake -S port -B build-switch2
cmake --build build-switch2 -j4
cp build-switch2/openscreamer.nro /kit/out/
echo "OK: out/openscreamer.nro"
