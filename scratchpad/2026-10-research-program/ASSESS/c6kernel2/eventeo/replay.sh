#!/bin/bash
# leanchecker replay, one module per process, sequential; systemd scope MemoryMax = available - 3 GB.
cd ~/research/leanc/scratch-6k2
B=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin
for m in "$@"; do
  avail=$(free -k | awk '/Mem:/{print $7}'); cap=$((avail - 3*1024*1024))
  [ $avail -lt $((6*1024*1024)) ] && { echo "$m not started: avail $avail" >> logs/replay.txt; exit 1; }
  out=$(systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 nice -n 19 \
    env PATH=$B:$PATH LEAN_PATH=build timeout 600 python3 -I $PWD/wrap.py $B/leanchecker $m 2>&1 | tail -3 | tr '\n' ' ')
  echo "$m cap_kB $cap $out" >> logs/replay.txt
done
echo "replay done $(date -u +%T)" >> logs/replay.txt
