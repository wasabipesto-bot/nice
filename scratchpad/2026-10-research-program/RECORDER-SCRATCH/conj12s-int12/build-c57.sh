#!/bin/bash
# Compile the C57 discharge (DESIGN-C57.md §1(e)) on eventeo, one file at a time, in order, under the shared Lean
# lock. The rest of the package (Defs ... Remaining2, the contributed Nine Wall Scaled Translate Integral Small) is
# taken already compiled: on first use ./build is seeded with real copies (never links: lean -o would write through
# a link) of ~/research/f12s-na/build (override with NABUILD=...), since Lean resolves the prefix F12S in a single
# search-path entry. This script then compiles the contributed six-classes Short.lean (as the top-level module
# Short, unmodified) and the C57 files into ./build.
# Usage (in the package directory on eventeo, default ~/research/f12s-c57e; override with C57DIR=...):
#   ./build-c57.sh [Module ...]     e.g. ./build-c57.sh Short F12S.C57.Engines
# Never lake update / cache get / lake build of Mathlib.
export PATH=$HOME/.elan/bin:$PATH
cd "${C57DIR:-$HOME/research/f12s-c57e}" || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
[ -f build/F12S/Remaining2.olean ] || { mkdir -p build && cp -r "${NABUILD:-$HOME/research/f12s-na/build}/." build/; }
lumen="Short Large Combine"
mods="$@"
[ -z "$mods" ] && mods="$lumen F12S.C57.Engines F12S.C57.Cases37 F12S.C57.Cases48 F12S.C57.Final F12S.C57.ProbeC57 F12S.Next.C56 F12S.Next.C0 F12S.Remaining3 CheckC57"
mkdir -p logs build/F12S/C57 build/F12S/Next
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
