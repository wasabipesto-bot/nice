#!/bin/bash
# Referee A PR134: compile the seven contributed files (unmodified, src/) on top of the full F12S build, then the check file.
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/pr134-a || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
for name in Pairs Roots Affine Six Classes DigitInputs DyadicRow CheckA134; do
  src="src/$name.lean"; out="build/$name.olean"
  avail=$(awk "/MemAvailable/{print \$2}" /proc/meminfo); cap=$((avail - 3000000)); [ $cap -gt 7500000 ] && cap=7500000
  t0=$(date -u +%FT%TZ)
  flock ~/research/pr-lean.lock systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 nice -n 15 timeout 900 lean -o "$out" "$src" > "logs/$name.log" 2>&1
  e=$?
  echo "=== $name (sha256 $(sha256sum "$src" | cut -c1-16)) exit $e $t0 - $(date -u +%FT%TZ) warnings $(grep -c "warning" logs/$name.log) sorry $(grep -ci "declaration uses .sorry" logs/$name.log)"
  if [ $e -ne 0 ]; then grep -m8 -n "error" "logs/$name.log"; echo STOP; exit $e; fi
done
echo ALLDONE
