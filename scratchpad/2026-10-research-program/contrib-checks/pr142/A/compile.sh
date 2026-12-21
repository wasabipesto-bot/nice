#!/bin/bash
# referee A, PR 142: compile one file src/$1.lean -> build/$1.olean against the full package build (copied).
cd ~/research/pr142-a || exit 1
export PATH=$HOME/.elan/bin:$PATH
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
F=$1
echo "start $F $(date -u +%FT%TZ)" >> logs/summary.txt
flock ~/research/pr-lean.lock systemd-run --user --scope -q -p MemoryMax=7500M -p MemorySwapMax=0 \
  nice -n 10 timeout 900 lean -o build/$F.olean src/$F.lean > logs/$F.log 2>&1
rc=$?
echo "end $F $(date -u +%FT%TZ) exit $rc" >> logs/summary.txt
echo "exit $rc"; cat logs/$F.log
