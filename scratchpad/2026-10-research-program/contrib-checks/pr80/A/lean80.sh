#!/bin/bash
# PR 80 referee A: compile Wall.lean (two-pair, unmodified), Short.lean, Scaled.lean, then AxCheck.lean, one at a time.
cd ~/research/contrib-check-pr80-a/lean
export PATH=$HOME/.elan/bin:$PATH
for F in Wall Short Scaled AxCheck; do
  echo "=== $F start $(date -u +%T) avail_GB $(free -g | awk '/Mem:/{print $7}')"
  systemd-run --user --scope --quiet -p MemoryMax=7500M -p MemorySwapMax=0 \
    nice -n 15 timeout 540 lake env bash -c "LEAN_PATH=\$LEAN_PATH:build exec lean -DwarningAsError=true -o build/$F.olean src/$F.lean"
  e=$?
  echo "=== $F exit $e $(date -u +%T)"
  if [ $e -ne 0 ]; then exit $e; fi
done
echo "=== all done"
