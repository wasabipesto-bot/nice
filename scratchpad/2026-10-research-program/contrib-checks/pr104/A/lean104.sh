#!/bin/bash
# PR 104 referee A: compile the unmodified dependencies, then Integral, Small, then Ax (own), one at a time.
cd ~/research/contrib-check-pr104-a/lean
export PATH=$HOME/.elan/bin:$PATH
sha256sum src/*.lean
for F in Nine Wall Scaled Translate Integral Small Ax; do
  echo "=== $F start $(date -u +%T) avail_GB $(free -g | awk '/Mem:/{print $7}')"
  systemd-run --user --scope --quiet -p MemoryMax=7500M -p MemorySwapMax=0 \
    nice -n 15 timeout 540 lake env bash -c "LEAN_PATH=\$LEAN_PATH:build exec lean -DwarningAsError=true -o build/$F.olean src/$F.lean"
  e=$?
  echo "=== $F exit $e $(date -u +%T)"
  if [ $e -ne 0 ]; then exit $e; fi
done
echo "=== all done"
