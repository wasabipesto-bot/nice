#!/bin/bash
# one file at a time, dependencies first; systemd scope MemoryMax=7500M MemorySwapMax=0; nice 10; flock
cd ~/research/contrib-check-pr78-a/lean
export PATH=$HOME/.elan/bin:$PATH
for F in Nine Wall Translate Large Combine AxCheck; do
  echo "=== $F start $(date -u +%T) avail_kB $(free -k | awk "/Mem:/{print \$7}")"
  flock ~/research/pr-lean.lock systemd-run --user --scope --quiet -p MemoryMax=7500M -p MemorySwapMax=0 \
    nice -n 10 timeout 900 lake env bash -c "LEAN_PATH=\$LEAN_PATH:build exec lean -o build/$F.olean src/$F.lean" > log_$F.txt 2>&1
  e=$?
  echo "=== $F exit $e end $(date -u +%T)"
  [ $e -ne 0 ] && break
done
echo BUILDDONE
