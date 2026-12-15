#!/bin/bash
# C6-KERNEL spike runner (eventeo). usage: ./run.sh <module path without .lean, e.g. C6K/K13> [core|mathlib]
# Detached; one Lean process at a time; nice 19. core: ulimit -v = (available - 3 GB).
# mathlib: same cap as a systemd user scope MemoryMax (ulimit -v cannot hold the mmapped Mathlib oleans).
# Wall time and peak RSS (ru_maxrss of the lean child) go to logs/<name>.log; the PID to logs/<name>.pid.
cd ~/research/leanc/scratch-6k
m=$1; kind=${2:-core}; b=$(basename $m)
LEAN=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean
LEANOPTS=${LEANOPTS:--j1 -s 65536}
avail=$(free -k | awk '/Mem:/{print $7}'); cap=$((avail - 3*1024*1024))
log=logs/$b.log; mkdir -p build/$(dirname $m)
echo "=== $m start $(date -u +%T) avail_kB $avail cap_kB $cap kind $kind opts $LEANOPTS" > $log
if [ "$kind" = core ]; then
  nohup nice -n 19 bash -c "ulimit -v $cap; LEAN_PATH=build exec python3 -I $PWD/wrap.py $LEAN $LEANOPTS -o build/$m.olean $m.lean" >> $log 2>&1 &
else
  nohup systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 nice -n 19 \
    $HOME/.elan/bin/lake env bash -c "LEAN_PATH=\$LEAN_PATH:build exec python3 -I $PWD/wrap.py $LEAN $LEANOPTS -o build/$m.olean $m.lean" >> $log 2>&1 &
fi
echo $! > logs/$b.pid; echo "pid $(cat logs/$b.pid) log $log cap_kB $cap"
