#!/bin/bash
# Compile the next round (DESIGN-NEXT.md Part 1) on eventeo, one file at a time, in order, under the shared Lean
# lock, against the built package in build/ (copied from ~/research/f12s-c70a/build, which build-c70.sh made).
# Usage (in the package directory on eventeo, default ~/research/f12s-na; override with NEXTDIR=...):
#   ./build-next.sh [Module ...]     e.g. ./build-next.sh F12S.Next.Assembly59
# Never lake update / cache get / lake build of Mathlib.
export PATH=$HOME/.elan/bin:$PATH
cd "${NEXTDIR:-$HOME/research/f12s-na}" || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
mods="$@"
[ -z "$mods" ] && mods="F12S.Next.Defs F12S.Next.Fields F12S.Next.Shapes59 F12S.Next.Assembly59 F12S.Next.Assembly63 F12S.Remaining2 CheckNext"
mkdir -p logs build/F12S/Next
status=0
for m in $mods; do
  src="$(echo $m | tr . /).lean"; out="build/$(echo $m | tr . /).olean"
  if [ ! -f "$src" ]; then echo "=== $m: no source, skipped"; continue; fi
  echo "=== $m $(date -u +%H:%M:%S)"
  flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o "$out" "$src"
  e=$?
  echo "=== $m exit $e $(date -u +%H:%M:%S)"
  [ $e -ne 0 ] && { status=$e; break; }
done
exit $status
