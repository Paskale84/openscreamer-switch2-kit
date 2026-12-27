#!/bin/bash
# Compila OpenScreamer per Switch 2 (servono git e Docker)
set -e
cd "$(dirname "$0")"
SRC=work/openscreamer
if [ ! -f "$SRC/.patched" ]; then
  rm -rf "$SRC"; mkdir -p work
  git clone -q https://github.com/ItsDanik/openscreamer "$SRC"
  git -C "$SRC" checkout -q 96109a8d1b1d80f8423ac3ca114caeb4a1b23366
  git -C "$SRC" apply "$PWD/switch2.patch"
  touch "$SRC/.patched"
fi
docker build -t openscreamer-switch2 .
mkdir -p out
docker run --rm -v "$PWD:/kit" -w "/kit/$SRC" openscreamer-switch2 bash /kit/compile.sh
