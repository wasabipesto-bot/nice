#!/bin/bash
# Compile the C70 discharge on eventeo, one file at a time, in order, under the shared Lean lock
# (DESIGN-DISCHARGE.md §1(a), (e)). The audited build.sh is unchanged; this script does what it does, with the six
# contributed modules (Lumen/, compiled as top-level modules Nine Wall Scaled Translate Integral Small, as their
# reproduce.sh does) prepended and the C70 files appended.
# Usage (in the package directory on eventeo, default ~/research/f12s; override with C70DIR=...):
#   ./build-c70.sh [Module ...]     e.g. ./build-c70.sh Wall F12S.C70.Bridge
# Never lake update / cache get / lake build of Mathlib.
export PATH=$HOME/.elan/bin:$PATH
cd "${C70DIR:-$HOME/research/f12s}" || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
lumen="Nine Wall Scaled Translate Integral Small"
mods="$@"
[ -z "$mods" ] && mods="$lumen F12S.Defs F12S.Inputs F12S.Units F12S.NonUnits F12S.Assembly F12S.Endpoints F12S.Probe F12S.Main F12S.PropV F12S.C70.Bridge F12S.C70.Shapes F12S.C70.Final F12S.C70.ProbeC70 F12S.Remaining CheckC70"
mkdir -p logs build/F12S/C70
status=0
for m in $mods; do
  case " $lumen " in
    *" $m "*) src="Lumen/$m.lean"; out="build/$m.olean" ;;
    *) src="$(echo $m | tr . /).lean"; out="build/$(echo $m | tr . /).olean" ;;
  esac
  if [ ! -f "$src" ]; then echo "=== $m: no source, skipped"; continue; fi
  echo "=== $m $(date -u +%H:%M:%S)"
  flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o "$out" "$src"
  e=$?
  echo "=== $m exit $e $(date -u +%H:%M:%S)"
  [ $e -ne 0 ] && { status=$e; break; }
done
exit $status
