#!/bin/bash
# Auditor rebuild (C43 / Remaining6 audit), eventeo ~/research/f12s-audit6, from an EMPTY build/.
# Dan's files from dan/ (copied from f12s-audit4/dan, hashes as recorded in AUDIT.md), the package from src/
# (rsync of the ivory source of record). One file at a time under the shared Lean lock, plain `lean -o`, no lake.
# Order: Dan's three files, then exactly the module list of src/build-all.sh (which contains build-c43.sh's list
# Engines ExclH ExclI StepsS1 ClassesA ClassesB Final ProbeC43 Hit C55n Remaining5 Remaining6 CheckC43 in the same
# relative order). Stops at the first non-zero exit or "declaration uses 'sorry'".
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/f12s-audit6 || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
echo "audit6-build start $(date -u +%Y-%m-%dT%H:%M:%SZ) lean $(lean --version | head -1)"
comp() { # src out (relative to cwd)
  mkdir -p "$(dirname "$2")"
  local lg="$HOME/research/f12s-audit6/logs/$(echo $1 | tr / _).log"
  local t0=$(date -u +%H:%M:%S)
  flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o "$2" "$1" > "$lg" 2>&1
  local e=$?
  echo "=== $1 sha256 $(sha256sum "$1" | cut -c1-16) exit $e $t0-$(date -u +%H:%M:%S)"
  if [ $e -ne 0 ]; then grep -m5 -n error "$lg"; return $e; fi
  if grep -qi "declaration uses .sorry" "$lg"; then echo "SORRY in $1"; return 3; fi
  return 0
}
cd dan
for f in Basic Machine Statements; do comp NicenessConjectures/$f.lean ../build/NicenessConjectures/$f.olean || exit 1; done
cd ../src
MODS=$(grep '^MODS=' build-all.sh | sed 's/^MODS="//; s/"$//')
LUMEN=" Nine Wall Scaled Translate Integral Small Large Combine Short Hit "
n=0
for m in $MODS; do
  case "$LUMEN" in
    *" $m "*) src="Lumen/$m.lean"; out="../build/$m.olean" ;;
    *) if [ "$m" = AxiomsY ]; then src="probe-tools/AxiomsY.lean"; out="../build/AxiomsY.olean"
       else src="$(echo $m | tr . /).lean"; out="../build/$(echo $m | tr . /).olean"; fi ;;
  esac
  comp "$src" "$out" || { echo "STOP at $m"; exit 1; }
  n=$((n+1))
done
echo "package files compiled: $n of $(echo $MODS | wc -w)"
echo "ALL-OK $(date -u +%Y-%m-%dT%H:%M:%SZ)"
