#!/bin/bash
# PR 136 referee A: compile the 7 contributed files on top of the full conj12s build (copied from f12s-int/build)
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/pr136-a || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
mkdir -p logs
for m in ${MODS:-Pairs Roots DigitInputs SevenCheck Ledger CoverSeven SevenRow}; do
  echo "=== $m start $(date -u +%FT%TZ) sha $(sha256sum src/$m.lean | cut -c1-16)" | tee -a summary.txt
  flock ~/research/pr-lean.lock systemd-run --user --scope -q -p MemoryMax=7500M -p MemorySwapMax=0 \
    nice -n 15 python3 -I wrap.py timeout 900 lean -o build/$m.olean src/$m.lean > logs/$m.log 2>&1
  e=$?
  echo "=== $m end $(date -u +%FT%TZ) exit $e; $(tail -1 logs/$m.log)" | tee -a summary.txt
  [ $e -ne 0 ] && break
done
echo "=== done $(date -u +%FT%TZ)" | tee -a summary.txt
