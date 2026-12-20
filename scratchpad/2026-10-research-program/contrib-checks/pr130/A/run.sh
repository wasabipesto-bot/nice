#!/bin/bash
# Referee A PR130: compile everything one file at a time under the shared lock, unmodified sources in src/.
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/contrib-check-pr130-a || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
MODS="WeylTop.Basic WeylTop.Expo WeylTop.Vinogradov WeylTop.VanDerCorput WeylTop.Main WeylTop F12.Defs F12.Digits F12.Forms F12.Expsum fejer-all/Residues fejer-all/Quadratic fejer-all/Tent fejer-all/LemmaC off-line/Denominator square-address/Address square-address/Labels square-address/Windows square-address/Arc finite-square/Block finite-square/Kernel finite-square/Physical finite-square/Tail finite-square/Cost finite-square/Pairing finite-square/Zero finite-square/Upper finite-square/Compare finite-square/Grid finite-square/Exclusion CheckA130"
for m in $MODS; do
  case $m in
    */*) src="src/$m.lean"; name="${m##*/}"; out="build/$name.olean" ;;
    WeylTop|CheckA130) src="src/$m.lean"; name=$m; out="build/$m.olean" ;;
    *) src="src/$(echo $m | tr . /).lean"; name=$m; out="build/$(echo $m | tr . /).olean" ;;
  esac
  mkdir -p "$(dirname "$out")"
  avail=$(awk "/MemAvailable/{print \$2}" /proc/meminfo); cap=$((avail - 3000000)); [ $cap -gt 7500000 ] && cap=7500000
  t0=$(date -u +%H:%M:%S)
  flock ~/research/pr-lean.lock systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 nice -n 15 timeout 900 lean -o "$out" "$src" > "logs/$name.log" 2>&1
  e=$?
  echo "=== $m ($src sha256 $(sha256sum "$src" | cut -c1-16)) exit $e $t0-$(date -u +%H:%M:%S) warnings $(grep -c "warning" logs/$name.log) sorry $(grep -ci "declaration uses .sorry" logs/$name.log)"
  if [ $e -ne 0 ]; then grep -m8 -n "error" "logs/$name.log"; echo STOP; exit $e; fi
done
echo ALLDONE
