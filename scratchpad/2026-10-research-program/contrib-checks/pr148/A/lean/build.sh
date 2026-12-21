#!/bin/bash
# Referee A, PR 148: compile Root (Dan's Basic.lean slice), Leading, Rigid (unmodified), CheckA, one at a time,
# against Mathlib v4.36.0 (fc4f59e) alone through leanpath.txt (copied from ~/research/f12s-int). Never lake.
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/pr148-a || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
mkdir -p build logs
for f in ${FILES:-Root Leading Rigid CheckA}; do
  t0=$(date -u +%H:%M:%S)
  flock ~/research/pr-lean.lock systemd-run --user --scope --quiet -p MemoryMax=7500M -p MemorySwapMax=0 \
    nice -n 15 timeout 900 lean -DwarningAsError=true -o build/$f.olean src/$f.lean > logs/$f.log 2>&1
  e=$?
  echo "=== $f sha256 $(sha256sum src/$f.lean | cut -c1-16) exit $e $t0-$(date -u +%H:%M:%S)"
  [ $e -ne 0 ] && { head -20 logs/$f.log; exit $e; }
done
cat logs/CheckA.log
