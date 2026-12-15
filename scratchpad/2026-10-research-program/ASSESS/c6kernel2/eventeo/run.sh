#!/bin/bash
# C6-KERNEL2 runner (eventeo). usage: ./run.sh <module path without .lean> [core|mathlib] [timeout_s]
# Detached; one Lean process at a time; nice 19. core: ulimit -v = (available - 3 GB), -j1 -s 65536.
# mathlib: systemd user scope MemoryMax = (available - 3 GB). Wall + peak RSS -> logs/<name>.log, PID -> logs/<name>.pid.
cd ~/research/leanc/scratch-6k2
m=$1; kind=${2:-core}; to=${3:-3000}; b=$(basename $m)
LEAN=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean
LEANOPTS=${LEANOPTS:--j1 -s 65536}
avail=$(free -k | awk '/Mem:/{print $7}'); cap=$((avail - 3*1024*1024))
if [ $avail -lt $((6*1024*1024)) ]; then echo "avail $avail kB < 6 GB: not started"; exit 1; fi
log=logs/$b.log; mkdir -p build/$(dirname $m)
echo "=== $m start $(date -u +%T) avail_kB $avail cap_kB $cap kind $kind opts $LEANOPTS" > $log
if [ "$kind" = core ]; then
  nohup nice -n 19 bash -c "ulimit -v $cap; LEAN_PATH=build exec timeout $to python3 -I $PWD/wrap.py $LEAN $LEANOPTS -o build/$m.olean $m.lean" >> $log 2>&1 &
else
  nohup systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 nice -n 19 \
    $HOME/.elan/bin/lake env bash -c "LEAN_PATH=\$LEAN_PATH:build exec timeout $to python3 -I $PWD/wrap.py $LEAN $LEANOPTS -o build/$m.olean $m.lean" >> $log 2>&1 &
fi
echo $! > logs/$b.pid; echo "pid $(cat logs/$b.pid) log $log cap_kB $cap"
