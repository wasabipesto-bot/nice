#!/bin/bash
# sequential build on eventeo, one Lean process at a time, in the foreground;
# usage: ./build.sh <module> (Witness, AtPin, F6W11, F6W14, F6W15, Check). Logs in logs/<m>.log.
# Caps: timeout 540 s; memory capped at 12 GB of real memory by a systemd user scope (MemoryMax=12G,
# MemorySwapMax=0). `ulimit -v 12000000` was tried first: it counts address space, and the mmapped Mathlib
# oleans (6.2 GB) plus Lean's reservations exceed it, so any module importing NicenessConjectures.Basic fails to
# read an olean under it. Peak memory = largest ru_maxrss among the waited-for children (the lean process).
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/conj6w2
mkdir -p build logs
m=$1
src=src/$m.lean; [ "$m" = Check ] && src=Check.lean
echo "=== $m start $(date -u +%H:%M:%S)" >> logs/$m.log
s=$(date +%s)
systemd-run --user --scope --quiet -p MemoryMax=12G -p MemorySwapMax=0 \
nice -n 10 timeout 540 python3 -I -c '
import resource, subprocess, sys
r = subprocess.run(sys.argv[1:])
print("=== peak RSS (max over children) %d MiB" % (resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss // 1024))
sys.exit(r.returncode)' lake env bash -c 'LEAN_PATH=$LEAN_PATH:build lean -o build/'$m'.olean -i build/'$m'.ilean '$src >> logs/$m.log 2>&1
e=$?
echo "=== $m exit $e wall $(( $(date +%s) - s )) s end $(date -u +%H:%M:%S)" >> logs/$m.log
tail -12 logs/$m.log | cut -c1-300
