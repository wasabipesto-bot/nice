#!/bin/bash
# Referee A, PR 72: compile Reduced.lean then AxCheck.lean, one attempt, inside a memory-capped user scope.
set -u
cd "$(dirname "$0")"
export PATH=$HOME/.elan/bin:$PATH
mkdir -p build
echo "=== start $(date -u +%FT%TZ) avail $(free -g | awk '/Mem:/{print $7}') GB load $(cut -d' ' -f1 /proc/loadavg)"
systemd-run --user --scope --quiet -p MemoryMax=7500M -p MemorySwapMax=0 \
  nice -n 15 timeout 540 lake env lean -DwarningAsError=true -o build/Reduced.olean src/Reduced.lean
echo "=== Reduced exit $?"
systemd-run --user --scope --quiet -p MemoryMax=7500M -p MemorySwapMax=0 \
  nice -n 15 timeout 300 lake env bash -c 'LEAN_PATH=$LEAN_PATH:build exec lean -DwarningAsError=true src/AxCheck.lean'
echo "=== AxCheck exit $?"
echo "=== end $(date -u +%FT%TZ)"
