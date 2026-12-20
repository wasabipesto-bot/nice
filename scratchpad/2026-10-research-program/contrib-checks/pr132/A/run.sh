#!/bin/bash
# Referee A PR132: compile the four contributed files and my check file, one at a time, under the shared lock,
# on top of a copy of ~/research/f12s-int/build (full package, 105 files). No lake command.
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/pr132-a || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
for m in ArcPair Gap Exhaust Apply CheckA132; do
  src="src/$m.lean"; out="build/$m.olean"
  avail=$(awk '/MemAvailable/{print $2}' /proc/meminfo); cap=$((avail - 3000000)); [ $cap -gt 7500000 ] && cap=7500000
  t0=$(date -u +%H:%M:%S)
  flock ~/research/pr-lean.lock systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 nice -n 15 timeout 900 lean -o "$out" "$src" > "logs/$m.log" 2>&1
  e=$?
  echo "=== $m ($src sha256 $(sha256sum "$src" | cut -c1-16)) exit $e $t0-$(date -u +%H:%M:%S) warnings $(grep -c warning logs/$m.log) sorry $(grep -ci 'declaration uses .sorry' logs/$m.log)"
  if [ $e -ne 0 ]; then grep -m12 -n -A4 "error" "logs/$m.log"; echo STOP; exit $e; fi
done
echo ALLDONE
