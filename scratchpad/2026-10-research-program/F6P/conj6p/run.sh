#!/bin/bash
# one Lean process at a time, in a systemd user scope with a memory cap (available - 3 GB, refused below 8 GB).
# usage: ./run.sh <logname> build <module>...   |   ./run.sh <logname> lean <file.lean>
# run detached: nohup ./run.sh <logname> build F6P.X > /dev/null 2>&1 & echo $! > logs/run.pid
export PATH=$HOME/.elan/bin:$PATH
cd "$(dirname "$(readlink -f "$0")")"
mkdir -p logs
log=logs/$1.log; mode=$2; shift 2
avail=$(free -k | awk '/Mem:/{print $7}'); cap=$((avail - 3*1024*1024))
echo "=== start $(date -u +%FT%TZ) load $(cut -d' ' -f1 /proc/loadavg) avail_kB $avail cap_kB $cap mode $mode $*" > $log
if [ $cap -lt $((8*1024*1024)) ]; then echo "=== SKIPPED: cap below 8 GB" >> $log; echo SKIPPED; exit 3; fi
for m in "$@"; do
  case $mode in
    build) systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 nice -n 19 timeout 540 python3 -I tools/wrap.py lake build $m >> $log 2>&1 ;;
    lean)  systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 nice -n 19 timeout 540 python3 -I tools/wrap.py lake env lean $m >> $log 2>&1 ;;
  esac
  echo "=== $m exit $?" >> $log
done
echo "ALL DONE" >> $log
tail -c 3000 $log
