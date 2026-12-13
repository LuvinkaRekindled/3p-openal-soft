#!/bin/bash
# Packs a finished build as an autobuild package. Usage: pack.sh <openal-soft source folder> <build folder> [build id]
set -e
SRC=$1
BLD=$2
ID=${3:-rk2}
[ -n "$BLD" ] || { echo "Usage: pack.sh <source folder> <build folder> [build id]"; exit 1; }
STAGE=$(mktemp -d)
trap 'rm -rf "$STAGE"' EXIT
mkdir -p "$STAGE/include/AL" "$STAGE/lib/release" "$STAGE/LICENSES"
for h in al.h alc.h alext.h efx.h efx-creative.h efx-presets.h; do cp "$SRC/include/AL/$h" "$STAGE/include/AL/"; done
cp "$BLD/Release/OpenAL32.dll" "$BLD/Release/OpenAL32.lib" "$STAGE/lib/release/"
cp "$SRC/COPYING" "$STAGE/LICENSES/openal-soft.txt"
echo 1.24.3 > "$STAGE/VERSION.txt"
OUT="$PWD/openal-1.24.3-windows64-$ID.tar.zst"
# no user or group names of the machine in the archive
tar -C "$STAGE" --owner=0 --group=0 --numeric-owner --sort=name -cf - include lib LICENSES VERSION.txt | zstd -19 -q -f -o "$OUT"
sha1sum "$OUT"
