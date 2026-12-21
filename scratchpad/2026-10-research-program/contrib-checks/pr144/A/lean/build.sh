#!/bin/bash
# PR 144 referee A: compile Coordinates (unit-residuals, unmodified), Orbit (unmodified), then AxOrbit (mine)
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/pr144-a || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
mkdir -p logs
for m in Coordinates Orbit AxOrbit; do
  echo "=== $m start $(date -u +%FT%TZ) sha $(sha256sum src/$m.lean | cut -c1-16)" | tee -a summary.txt
  flock ~/research/pr-lean.lock systemd-run --user --scope -q -p MemoryMax=7500M -p MemorySwapMax=0 \
    nice -n 15 timeout 900 lean -o build/$m.olean src/$m.lean > logs/$m.log 2>&1
  e=$?
  echo "=== $m end $(date -u +%FT%TZ) exit $e" | tee -a summary.txt
  [ $e -ne 0 ] && break
done
echo "=== done $(date -u +%FT%TZ)" | tee -a summary.txt
