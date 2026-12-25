#!/bin/bash
# Compile the package on eventeo, one file at a time, in order, under the shared Lean lock.
# Usage (in ~/research/f12s): ./build.sh [Module ...]   e.g. ./build.sh F12S.Defs F12S.Inputs
# Without arguments: every file in dependency order. Uses the resolved packages by link (.lake/packages,
# leanpath.txt) and plain `lean -o`; never lake update / cache get / lake build of Mathlib.
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/f12s || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
mods="$@"
[ -z "$mods" ] && mods="F12S.Defs F12S.Inputs F12S.Units F12S.NonUnits F12S.Assembly F12S.Endpoints F12S.Probe F12S.Main Check"
mkdir -p logs build/F12S
status=0
for m in $mods; do
  src="$(echo $m | tr . /).lean"
  out="build/$(echo $m | tr . /).olean"
  if [ ! -f "$src" ]; then echo "=== $m: no source, skipped"; continue; fi
  echo "=== $m $(date -u +%H:%M:%S)"
  flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o "$out" "$src"
  e=$?
  echo "=== $m exit $e $(date -u +%H:%M:%S)"
  [ $e -ne 0 ] && { status=$e; break; }
done
exit $status
