#!/bin/sh
set -eu

CACHE_DIR=".shochu-cache"
BIN="${CACHE_DIR}/sbuild"

mkdir -p "${CACHE_DIR}"

rebuild=0
if [ ! -x "${BIN}" ]; then
  rebuild=1
else
  for f in shochu/build/main.hln shochu/build/runner.hln shochu/build/specs.hln shochu/build/dll_manifest.hln; do
    if [ "${f}" -nt "${BIN}" ]; then
      rebuild=1
      break
    fi
  done
fi

if [ "${rebuild}" -eq 1 ]; then
  hlc -O2 -I shochu/build shochu/build/main.hln -o "${BIN}"
fi

exec "${BIN}" "$@"
