#!/bin/bash
# auditor rebuild (C55 / C55n / Remaining4 / Remaining5 / integration audit), eventeo ~/research/f12s-audit5.
# Dan's files from dan/ (copied from f12s-audit4/dan, hashes as recorded), package from src/ (ivory source of
# record, rsync), from an EMPTY build/, one file at a time under the shared Lean lock; plain lean -o, no lake.
# Order: the MODS list of build-all.sh (read, not executed), preceded by Dan's three files.
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/f12s-audit5 || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
mkdir -p build/NicenessConjectures logs
comp() { # src out (relative to cwd)
  local t0=$(date -u +%H:%M:%S)
  local lg=~/research/f12s-audit5/logs/$(echo $1 | tr / _).log
  mkdir -p "$(dirname "$2")"
  flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o "$2" "$1" > "$lg" 2>&1
  local e=$?
  local s=$(grep -ci "declaration uses .sorry" "$lg")
  echo "=== $1 sha256 $(sha256sum "$1" | cut -c1-16) exit $e sorry-warnings $s $t0-$(date -u +%H:%M:%S)"
  [ $e -eq 0 ] && [ "$s" -eq 0 ]
}
echo "start $(date -u +%Y-%m-%dT%H:%M:%SZ) lean $(lean --version | head -1)"
cd dan
for f in Basic Machine Statements; do comp NicenessConjectures/$f.lean ../build/NicenessConjectures/$f.olean || exit 1; done
cd ../src
LUMEN=" Nine Wall Scaled Translate Integral Small Large Combine Short Hit "
MODS="Nine Wall Scaled Translate Integral Small Large Combine Short Hit F12S.Defs F12S.Inputs F12S.Units F12S.NonUnits F12S.Assembly F12S.Endpoints F12S.Probe F12S.Main F12S.PropV F12S.C70.Bridge F12S.C70.Shapes F12S.C70.Final F12S.C70.ProbeC70 F12S.Remaining F12S.Next.Defs F12S.Next.Fields F12S.Next.Shapes59 F12S.Next.Assembly59 F12S.Next.Assembly63 F12S.Remaining2 F12S.Next.C0 F12S.Next.C56 F12S.C57.Engines F12S.C57.Cases37 F12S.C57.Cases48 F12S.C57.Final F12S.C57.ProbeC57 F12S.Remaining3 F12S.C55.Defs F12S.C55.Smooth F12S.C55.Table F12S.C55.Assembly F12S.C55.C55n F12S.Remaining4 F12S.Remaining5 Check AxiomsY CheckV CheckC70 CheckNext CheckC0 CheckC56 CheckC57 CheckC55 CheckC55n CheckAll"
n=0
for m in $MODS; do
  case "$LUMEN" in
    *" $m "*) s="Lumen/$m.lean"; o="../build/$m.olean" ;;
    *) if [ "$m" = AxiomsY ]; then s="probe-tools/AxiomsY.lean"; o="../build/AxiomsY.olean"
       else s="$(echo $m | tr . /).lean"; o="../build/$(echo $m | tr . /).olean"; fi ;;
  esac
  comp "$s" "$o" || { echo FAILED at $m; exit 1; }
  n=$((n+1))
done
echo "ALL-OK $n package files + 3 Dan files $(date -u +%Y-%m-%dT%H:%M:%SZ)"
