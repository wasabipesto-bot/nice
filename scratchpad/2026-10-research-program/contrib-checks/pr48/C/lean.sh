#!/bin/bash
# Referee C, PR 48: compile the contributed Local.lean and an axioms file, one at a time, in a systemd user scope.
# Starts only with >= 8 GB available; MemoryMax = available - 1 GB.
set -u
cd ~/research/contrib-check-pr48-c/lean
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
export PATH=$TC/bin:$HOME/.elan/bin:$PATH
for F in Local Ax; do
  avail=$(free -k | awk '/Mem:/{print $7}')
  if [ "$avail" -lt $((8*1024*1024)) ]; then echo "$F NOT STARTED: available ${avail} kB < 8 GB"; exit 3; fi
  cap=$((avail - 1024*1024))
  echo "=== $F start $(date -u +%FT%TZ) avail_kB $avail cap_kB $cap"
  systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 \
    nice -n 10 timeout 540 lake env bash -c "LEAN_PATH=\$LEAN_PATH:build exec lean -o build/$F.olean src/$F.lean" > $F.log 2>&1
  echo "=== $F exit $? end $(date -u +%FT%TZ)"
  cat $F.log
done
