#!/bin/bash
# one Lean process at a time, in the foreground, in a systemd user scope with a memory cap.
# usage: ./run.sh <logname> build <module>...   |   ./run.sh <logname> lean <file.lean>
export PATH=$HOME/.elan/bin:$PATH
cd "$(dirname "$(readlink -f "$0")")"
mkdir -p logs
log=logs/$1.log; mode=$2; shift 2
avail=$(free -k | awk '/Mem:/{print $7}'); cap=$((avail - 3*1024*1024))
echo "=== start $(date -u +%FT%TZ) load $(cut -d' ' -f1 /proc/loadavg) avail_kB $avail cap_kB $cap mode $mode $*" > $log
if [ $cap -lt $((8*1024*1024)) ]; then echo "=== SKIPPED: cap below 8 GB" >> $log; echo SKIPPED; exit 3; fi
for m in "$@"; do
  t0=$(date +%s.%N)
  case $mode in
    build) systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 nice -n 19 timeout 540 lake build $m >> $log 2>&1 ;;
    lean)  systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 nice -n 19 timeout 540 lake env lean $m >> $log 2>&1 ;;
  esac
  e=$?
  echo "=== $m exit $e wall $(python3 -I -c "import sys,time; print(round(time.time()-float(sys.argv[1]),1))" $t0) s" >> $log
done
echo "ALL DONE" >> $log
tail -c 3000 $log
