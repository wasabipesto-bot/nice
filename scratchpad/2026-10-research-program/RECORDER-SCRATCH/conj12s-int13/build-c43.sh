#!/bin/bash
# Compile the C43 discharge (DESIGN-ROUND4.md Part 2, file split of F12S/BRIEF-C43.md) on eventeo, one file at a
# time, in order, under the shared Lean lock. The rest of the package is taken already compiled: on first use ./build
# is seeded with real copies (never links: lean -o would write through a link) of ~/research/f12s-c55a/build, which
# holds Remaining4 (override with NABUILD=...).
# Remaining6 needs Remaining5: the script compiles Lumen/Hit.lean (top-level module Hit), F12S/C55/C55n.lean and
# F12S/Remaining5.lean (unmodified copies of the package's) into ./build before Remaining6.
# Usage (in the package directory on eventeo, default ~/research/f12s-l0a; override with C43DIR=...):
#   ./build-c43.sh [Module ...]     e.g. ./build-c43.sh F12S.C43.Engines
# Never lake update / cache get / lake build of Mathlib.
export PATH=$HOME/.elan/bin:$PATH
cd "${C43DIR:-$HOME/research/f12s-l0a}" || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
[ -f build/F12S/Remaining4.olean ] || { mkdir -p build && cp -r "${NABUILD:-$HOME/research/f12s-c55a/build}/." build/; }
lumen="Hit"
mods="$@"
[ -z "$mods" ] && mods="F12S.C43.Engines F12S.C43.ExclH F12S.C43.ExclI F12S.C43.StepsS1 F12S.C43.ClassesA F12S.C43.ClassesB F12S.C43.Final F12S.C43.ProbeC43 Hit F12S.C55.C55n F12S.Remaining5 F12S.Remaining6 CheckC43"
mkdir -p logs build/F12S/C43
status=0
for m in $mods; do
  case " $lumen " in
    *" $m "*) src="Lumen/$m.lean"; out="build/$m.olean" ;;
    *) src="$(echo $m | tr . /).lean"; out="build/$(echo $m | tr . /).olean" ;;
  esac
  if [ ! -f "$src" ]; then echo "=== $m: no source, skipped"; continue; fi
  echo "=== $m $(date -u +%H:%M:%S)"
  flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o "$out" "$src" 2>&1 | tee "logs/$m.log"
  e=${PIPESTATUS[0]}
  echo "=== $m exit $e $(date -u +%H:%M:%S)"
  [ $e -ne 0 ] && { status=$e; break; }
done
exit $status
