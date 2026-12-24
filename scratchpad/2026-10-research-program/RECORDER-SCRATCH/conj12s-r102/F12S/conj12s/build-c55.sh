#!/bin/bash
# Compile the C55 files (DESIGN-C55.md §3) on eventeo, one file at a time, in order, under the shared Lean lock.
# The rest of the package is taken already compiled: on first use ./build is seeded with real copies (never links:
# lean -o would write through a link) of ~/research/f12s-c57e/build, which holds Remaining3 (override with NABUILD=...).
# Usage (in the package directory on eventeo, default ~/research/f12s-c55a; override with C55DIR=...):
#   ./build-c55.sh [Module ...]     e.g. ./build-c55.sh F12S.C55.Smooth
# Never lake update / cache get / lake build of Mathlib.
export PATH=$HOME/.elan/bin:$PATH
cd "${C55DIR:-$HOME/research/f12s-c55a}" || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
[ -f build/F12S/Remaining3.olean ] || { mkdir -p build && cp -r "${NABUILD:-$HOME/research/f12s-c57e/build}/." build/; }
mods="$@"
[ -z "$mods" ] && mods="F12S.C55.Defs F12S.C55.Smooth F12S.C55.Table F12S.C55.Assembly F12S.Remaining4 CheckC55"
mkdir -p logs build/F12S/C55
status=0
for m in $mods; do
  src="$(echo $m | tr . /).lean"; out="build/$(echo $m | tr . /).olean"
  if [ ! -f "$src" ]; then echo "=== $m: no source, skipped"; continue; fi
  echo "=== $m $(date -u +%H:%M:%S)"
  flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o "$out" "$src" 2>&1 | tee "logs/$m.log"
  e=${PIPESTATUS[0]}
  echo "=== $m exit $e $(date -u +%H:%M:%S)"
  [ $e -ne 0 ] && { status=$e; break; }
done
exit $status
